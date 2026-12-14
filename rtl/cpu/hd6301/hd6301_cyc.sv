// HD6301 CPU core with the chip's bus timing: one bus cycle per E cycle, in
// the order and on the cycle that Hitachi's "Cycle by Cycle Operation" table
// gives (HD6301V1 user's manual, Table 3-3-1; interrupt sequence Fig. 2-7-1;
// sleep Fig. 2-12-1).
//
// The chip is pipelined: the last bus cycle of an instruction fetches the next
// opcode, and every instruction's first cycle reads the byte after its own
// opcode (the operand, or for one-byte instructions the next opcode, which
// some of them read again at the end). Internal cycles read $FFFF. So the
// bus sequence is, for example:
//   LDAA ext   PC+1  PC+2  ea  next-op           (4 cycles)
//   INC  idx   PC+1  FFFF  ea  FFFF  ea(w)  next  (6 cycles)
//   CLR  ext   PC+1  PC+2  ea  ea(w 00)  next     (5: CLR reads its target)
//
// Each e_ce ends the bus cycle in progress (data_in is sampled then) and
// starts the next one: addr, rw and data_out change right after e_ce and
// stay put for the whole E cycle. The memory side commits a write (and any
// read side effect) once per E cycle, in the middle of it (mid_ce).
//
// Interrupts are tested at the end of each opcode fetch, except right after
// TAP, CLI and SEI (the next instruction runs first, Fig. 3-4-1). The
// sequence after the fetch: PC+1, FFFF, push PC, X, A, B, CCR (7 writes),
// vector MSB, vector LSB, then the first opcode: 12 cycles. SWI and TRAP use
// the same cycles. Undefined opcodes and $00 TRAP to $FFEE.
// SLP: PC+1, FFFF, then no bus cycles until an interrupt request (masked or
// not), then FFFF and the next opcode fetch. WAI stacks the registers, then
// waits for an unmasked interrupt and fetches its vector.
module hd6301_cyc #(
    parameter ENABLE_EXT_IRQ = 1'b1
)(
    input  wire        clk,
    input  wire        e_ce,
    // Once per E cycle between two e_ce (on the board in the middle of the
    // cycle, so every path into and out of the core spans >= 20 clocks):
    // applies the register effect of a one-cycle instruction.
    input  wire        mid_ce,
    input  wire        reset,
    output reg  [15:0] addr,
    input  wire [7:0]  data_in,
    output reg  [7:0]  data_out,
    output reg         rw,
    input  wire        irq_sci,
    input  wire        irq_icf,
    input  wire        irq_ocf,
    input  wire        irq_tof,
    input  wire        irq,        // IRQ1, active high
    input  wire        nmi,        // active high, edge triggered
    output wire [15:0] pc_dbg,     // address of the current instruction
    output wire [5:0]  state_dbg,
    output wire [7:0]  ccr_dbg,
    output wire [15:0] sp_dbg,
    output wire [7:0]  a_dbg,
    output wire [7:0]  b_dbg,
    output wire [15:0] x_dbg,
    output wire        wai_dbg,    // in SLP or WAI
    output wire        boundary_dbg // one clk: an instruction starts (opa, regs valid)
);
    // ---- Registers ----
    reg [7:0]  A, B;
    reg [15:0] X, SP, PC;          // PC: next byte of the instruction stream
    reg        fh, fi, fn, fz, fv, fc;
    wire [7:0] CCR = {2'b11, fh, fi, fn, fz, fv, fc};
    wire [15:0] D = {A, B};

    reg [7:0]  ir;                 // current opcode
    reg [15:0] opa;                // its address
    reg [7:0]  pf;                 // next opcode, read early (implied instr.)
    reg [15:0] ea;                 // effective address
    reg [7:0]  imm;                // AIM/OIM/EIM/TIM immediate
    reg [7:0]  t8;                 // operand / high byte
    reg [15:0] fetch_a;            // address of the fetch in progress
    reg [15:0] push_pc;            // PC stacked by an interrupt sequence
    reg [15:0] vec;                // interrupt vector address
    reg [3:0]  cyc;                // row within the current phase
    reg [5:0]  seq;
    reg        inhibit;            // no interrupt test at the next boundary
    reg        nmi_q, nmi_pend;
    reg        bnd;
    reg        x1;                 // exec1 due (at the next mid_ce)

    localparam S_RST1  = 6'd0,     // reading $FFFE
               S_RST2  = 6'd1,     // reading $FFFF
               S_FETCH = 6'd2,     // opcode fetch in progress
               S_ADDR  = 6'd3,     // address phase of a memory instruction
               S_DATA  = 6'd4,     // data phase of a memory instruction
               S_IMP   = 6'd5,     // multi-cycle implied / branch
               S_INT   = 6'd6,     // interrupt / SWI / TRAP sequence
               S_SLEEP = 6'd7,
               S_WAIT  = 6'd8,     // WAI, registers stacked
               S_WAKE  = 6'd9;     // SLP: internal cycle after waking

    assign pc_dbg = opa;
    assign state_dbg = seq;
    assign ccr_dbg = CCR;
    assign sp_dbg = SP;
    assign a_dbg = A;
    assign b_dbg = B;
    assign x_dbg = X;
    assign wai_dbg = (seq == S_SLEEP) || (seq == S_WAIT);
    assign boundary_dbg = bnd;

    // ---- Opcode classes ----
    // Addressing modes of the memory instructions.
    localparam M_IMM = 3'd0, M_DIR = 3'd1, M_IDX = 3'd2, M_EXT = 3'd3,
               M_IDIR = 3'd4, M_IIDX = 3'd5;   // AIM/OIM/EIM/TIM forms
    // Data-phase kinds.
    localparam K_R8 = 4'd0, K_W8 = 4'd1, K_R16 = 4'd2, K_W16 = 4'd3,
               K_JSR = 4'd4, K_RMW = 4'd5, K_TST = 4'd6, K_CLR = 4'd7,
               K_JMP = 4'd8, K_XIM = 4'd9, K_TIM = 4'd10;

    function automatic legal(input [7:0] op);
        case (op)
            8'h00, 8'h02, 8'h03, 8'h12, 8'h13, 8'h14, 8'h15,
            8'h1C, 8'h1D, 8'h1E, 8'h1F,
            8'h41, 8'h42, 8'h45, 8'h4B, 8'h4E,
            8'h51, 8'h52, 8'h55, 8'h5B, 8'h5E,
            8'h87, 8'h8F, 8'hC7, 8'hCD, 8'hCF: legal = 1'b0;
            default: legal = 1'b1;
        endcase
    endfunction

    // Memory instruction? ($6x, $7x, $8x-$FF except BSR, and the 16-bit
    // immediates.)
    function automatic is_mem(input [7:0] op);
        is_mem = (op[7:4] == 4'h6) || (op[7:4] == 4'h7) ||
                 (op[7] && (op != 8'h8D));
    endfunction

    function automatic [2:0] mode_of(input [7:0] op);
        if (op[7:4] == 4'h6)
            mode_of = (op[3:0] == 4'h1 || op[3:0] == 4'h2 || op[3:0] == 4'h5 || op[3:0] == 4'hB) ? M_IIDX : M_IDX;
        else if (op[7:4] == 4'h7)
            mode_of = (op[3:0] == 4'h1 || op[3:0] == 4'h2 || op[3:0] == 4'h5 || op[3:0] == 4'hB) ? M_IDIR : M_EXT;
        else
            mode_of = {1'b0, op[5:4]};
    endfunction

    function automatic [3:0] kind_of(input [7:0] op);
        if (op[7:5] == 3'b011) begin
            case (op[3:0])
                4'h1, 4'h2, 4'h5: kind_of = K_XIM;
                4'hB: kind_of = K_TIM;
                4'hD: kind_of = K_TST;
                4'hE: kind_of = K_JMP;
                4'hF: kind_of = K_CLR;
                default: kind_of = K_RMW;
            endcase
        end else begin
            case (op[3:0])
                4'h3: kind_of = K_R16;                      // SUBD / ADDD
                4'h7: kind_of = K_W8;                       // STA
                4'hC: kind_of = K_R16;                      // CPX / LDD
                4'hD: kind_of = op[6] ? K_W16 : K_JSR;      // STD / JSR
                4'hE: kind_of = K_R16;                      // LDS / LDX
                4'hF: kind_of = K_W16;                      // STS / STX
                default: kind_of = K_R8;
            endcase
        end
    endfunction

    // ---- ALU ----
    // 8-bit two-operand ops for $8x-$Fx low nibbles 0-2, 4-6, 8-B.
    // Returns {write_reg, h, n, z, v, c, result}; flags not affected keep
    // their current value.
    function automatic [13:0] alu8(input [3:0] f, input [7:0] a, input [7:0] m,
                                   input h0, input c0, input v0);
        reg [8:0] r;
        reg h, n, z, v, c, wr;
        begin
            h = h0; c = c0; v = 1'b0; wr = 1'b1;
            case (f)
                4'h0, 4'h1, 4'h2: begin          // SUB CMP SBC
                    r = {1'b0, a} - {1'b0, m} - ((f == 4'h2) ? {8'd0, c0} : 9'd0);
                    v = (a[7] & ~m[7] & ~r[7]) | (~a[7] & m[7] & r[7]);
                    c = r[8];
                    wr = (f != 4'h1);
                end
                4'h4, 4'h5: begin                // AND BIT
                    r = {1'b0, a & m};
                    wr = (f == 4'h4);
                end
                4'h6: r = {1'b0, m};              // LDA
                4'h8: r = {1'b0, a ^ m};          // EOR
                4'h9, 4'hB: begin                 // ADC ADD
                    r = {1'b0, a} + {1'b0, m} + ((f == 4'h9) ? {8'd0, c0} : 9'd0);
                    h = (a[3] & m[3]) | (m[3] & ~r[3]) | (~r[3] & a[3]);
                    v = (a[7] & m[7] & ~r[7]) | (~a[7] & ~m[7] & r[7]);
                    c = r[8];
                end
                4'hA: r = {1'b0, a | m};          // ORA
                default: r = {1'b0, a};
            endcase
            n = r[7];
            z = (r[7:0] == 8'h00);
            alu8 = {wr, h, n, z, v, c, r[7:0]};
        end
    endfunction

    // 8-bit unary ops ($4x/$5x/$6x/$7x low nibble). Returns {n, z, v, c, r}.
    function automatic [11:0] un8(input [3:0] f, input [7:0] m, input c0, input v0);
        reg [7:0] r;
        reg n, z, v, c;
        begin
            c = c0; v = v0;
            case (f)
                4'h0: begin r = 8'h00 - m; c = (r != 8'h00); v = (r == 8'h80); end  // NEG
                4'h3: begin r = ~m; c = 1'b1; v = 1'b0; end                        // COM
                4'h4: begin r = {1'b0, m[7:1]}; c = m[0]; end                      // LSR
                4'h6: begin r = {c0, m[7:1]}; c = m[0]; end                        // ROR
                4'h7: begin r = {m[7], m[7:1]}; c = m[0]; end                      // ASR
                4'h8: begin r = {m[6:0], 1'b0}; c = m[7]; end                      // ASL
                4'h9: begin r = {m[6:0], c0}; c = m[7]; end                        // ROL
                4'hA: begin r = m - 8'd1; v = (m == 8'h80); end                    // DEC
                4'hC: begin r = m + 8'd1; v = (m == 8'h7F); end                    // INC
                4'hD: begin r = m; v = 1'b0; c = 1'b0; end                         // TST
                4'hF: begin r = 8'h00; v = 1'b0; c = 1'b0; end                     // CLR
                default: r = m;
            endcase
            n = r[7];
            z = (r == 8'h00);
            if (f == 4'h4 || f == 4'h6 || f == 4'h7 || f == 4'h8 || f == 4'h9) v = n ^ c;
            un8 = {n, z, v, c, r};
        end
    endfunction

    // Branch condition for $2x.
    function automatic br_take(input [3:0] f, input n, input z, input v, input c);
        reg t;
        begin
            case (f[3:1])
                3'd0: t = 1'b1;             // BRA / BRN
                3'd1: t = ~(c | z);         // BHI / BLS
                3'd2: t = ~c;               // BCC / BCS
                3'd3: t = ~z;               // BNE / BEQ
                3'd4: t = ~v;               // BVC / BVS
                3'd5: t = ~n;               // BPL / BMI
                3'd6: t = ~(n ^ v);         // BGE / BLT
                default: t = ~(z | (n ^ v));// BGT / BLE
            endcase
            br_take = f[0] ? ~t : t;
        end
    endfunction

    // ---- Interrupt requests ----
    wire ext_irq = ENABLE_EXT_IRQ & irq;
    wire any_irq = ext_irq | irq_icf | irq_ocf | irq_tof | irq_sci;
    function automatic [15:0] irq_vector(input nm, input e, input icf, input ocf, input tof);
        if (nm)       irq_vector = 16'hFFFC;
        else if (e)   irq_vector = 16'hFFF8;
        else if (icf) irq_vector = 16'hFFF6;
        else if (ocf) irq_vector = 16'hFFF4;
        else if (tof) irq_vector = 16'hFFF2;
        else          irq_vector = 16'hFFF0;
    endfunction

    // ---- Bus helpers (start the next bus cycle) ----
    task automatic bus_rd(input [15:0] a);
        begin addr <= a; rw <= 1'b1; data_out <= 8'h00; end
    endtask
    task automatic bus_wr(input [15:0] a, input [7:0] d);
        begin addr <= a; rw <= 1'b0; data_out <= d; end
    endtask
    task automatic bus_idle;     // internal cycle: the chip reads $FFFF
        begin addr <= 16'hFFFF; rw <= 1'b1; data_out <= 8'h00; end
    endtask
    task automatic do_fetch(input [15:0] a);
        begin bus_rd(a); fetch_a <= a; seq <= S_FETCH; end
    endtask

    // Push byte k (0..6) of an interrupt frame: PCL PCH XL XH A B CCR.
    function automatic [7:0] frame_byte(input [2:0] k, input [15:0] p,
                                        input [15:0] x, input [7:0] a,
                                        input [7:0] b, input [7:0] ccr);
        case (k)
            3'd0: frame_byte = p[7:0];
            3'd1: frame_byte = p[15:8];
            3'd2: frame_byte = x[7:0];
            3'd3: frame_byte = x[15:8];
            3'd4: frame_byte = a;
            3'd5: frame_byte = b;
            default: frame_byte = ccr;
        endcase
    endfunction

    // ---- Instruction start ----
    // Called when the opcode `op` at address `oa` is available. Tests for
    // interrupts, then starts the instruction's first bus cycle (always a
    // read of oa+1; one-cycle instructions execute here and that read is
    // the next opcode fetch).
    reg [15:0] r16;
    reg [16:0] r17;
    reg [13:0] a8r;
    reg [11:0] u8r;
    reg [7:0]  m8;

    task automatic start_instr(input [7:0] op, input [15:0] oa);
        reg take;
        reg [15:0] p1;
        begin
            ir  <= op;
            opa <= oa;
            p1 = oa + 16'd1;
            bnd <= 1'b1;
            take = !inhibit && (nmi_pend || (!fi && any_irq));
            inhibit <= 1'b0;
            if (take) begin
                // Hardware interrupt: the fetched opcode is dropped and
                // its address stacked.
                push_pc <= oa;
                vec <= irq_vector(nmi_pend, ext_irq, irq_icf, irq_ocf, irq_tof);
                if (nmi_pend) nmi_pend <= 1'b0;
                PC <= p1;
                bus_rd(p1);
                cyc <= 4'd1;
                seq <= S_INT;
            end else if (!legal(op) || op == 8'h3F) begin
                // TRAP (undefined opcode) or SWI: same cycles as an interrupt,
                // stacking the address after the opcode.
                push_pc <= p1;
                vec <= (op == 8'h3F) ? 16'hFFFA : 16'hFFEE;
                PC <= p1;
                bus_rd(p1);
                cyc <= 4'd1;
                seq <= S_INT;
            end else if (is_mem(op) || op[7:4] == 4'h2 || op == 8'h8D) begin
                PC <= p1;
                bus_rd(p1);
                cyc <= 4'd1;
                seq <= (op[7:4] == 4'h2 || op == 8'h8D) ? S_IMP : S_ADDR;
            end else begin
                // Implied. One-cycle instructions: their only cycle is the
                // read of oa+1, which fetches the next opcode; their register
                // effect is applied at mid_ce (exec1), so it also sees the
                // result of an instruction that ended in this clock.
                PC <= p1;
                if (one_cycle(op)) begin
                    if (op == 8'h06 || op == 8'h0E || op == 8'h0F) inhibit <= 1'b1; // TAP CLI SEI
                    x1 <= 1'b1;
                    do_fetch(p1);
                end else begin
                    // Multi-cycle implied: first cycle reads oa+1 (the next
                    // opcode, kept in pf).
                    bus_rd(p1);
                    cyc <= 4'd1;
                    seq <= S_IMP;
                end
            end
        end
    endtask

    function automatic one_cycle(input [7:0] op);
        case (op)
            8'h01, 8'h04, 8'h05, 8'h06, 8'h07, 8'h08, 8'h09, 8'h0A, 8'h0B,
            8'h0C, 8'h0D, 8'h0E, 8'h0F, 8'h10, 8'h11, 8'h16, 8'h17, 8'h1B,
            8'h30, 8'h31, 8'h34, 8'h35, 8'h3A: one_cycle = 1'b1;
            default: one_cycle = (op[7:5] == 3'b010) && legal(op);   // $4x/$5x
        endcase
    endfunction

    // Register effect of a one-cycle implied instruction (ir), one clock
    // after it started.
    task automatic exec1;
        begin
                case (ir)
                    8'h01: ;                                     // NOP
                    8'h04: begin r16 = {1'b0, D[15:1]};                        // LSRD
                                 A <= r16[15:8]; B <= r16[7:0];
                                 fn <= 1'b0; fz <= (r16 == 16'h0); fc <= D[0]; fv <= D[0];
                                  end
                    8'h05: begin r16 = {D[14:0], 1'b0};                        // ASLD
                                 A <= r16[15:8]; B <= r16[7:0];
                                 fn <= r16[15]; fz <= (r16 == 16'h0); fc <= D[15]; fv <= r16[15] ^ D[15];
                                  end
                    8'h06: begin {fh, fi, fn, fz, fv, fc} <= A[5:0];  end // TAP
                    8'h07: begin A <= CCR;  end                   // TPA
                    8'h08: begin X <= X + 16'd1; fz <= (X == 16'hFFFF);  end // INX
                    8'h09: begin X <= X - 16'd1; fz <= (X == 16'h0001);  end // DEX
                    8'h0A: begin fv <= 1'b0;  end                 // CLV
                    8'h0B: begin fv <= 1'b1;  end                 // SEV
                    8'h0C: begin fc <= 1'b0;  end                 // CLC
                    8'h0D: begin fc <= 1'b1;  end                 // SEC
                    8'h0E: begin fi <= 1'b0;  end // CLI
                    8'h0F: begin fi <= 1'b1;  end // SEI
                    8'h10, 8'h11: begin                                        // SBA CBA
                        a8r = alu8(4'h0, A, B, fh, fc, fv);
                        if (ir == 8'h10) A <= a8r[7:0];
                        fn <= a8r[11]; fz <= a8r[10]; fv <= a8r[9]; fc <= a8r[8];
                         end
                    8'h16: begin B <= A; fn <= A[7]; fz <= (A == 8'h0); fv <= 1'b0;  end // TAB
                    8'h17: begin A <= B; fn <= B[7]; fz <= (B == 8'h0); fv <= 1'b0;  end // TBA
                    8'h1B: begin                                               // ABA
                        a8r = alu8(4'hB, A, B, fh, fc, fv);
                        A <= a8r[7:0];
                        fh <= a8r[12]; fn <= a8r[11]; fz <= a8r[10]; fv <= a8r[9]; fc <= a8r[8];
                         end
                    8'h30: begin X <= SP + 16'd1;  end            // TSX
                    8'h31: begin SP <= SP + 16'd1;  end           // INS
                    8'h34: begin SP <= SP - 16'd1;  end           // DES
                    8'h35: begin SP <= X - 16'd1;  end            // TXS
                    8'h3A: begin X <= X + {8'h00, B};  end        // ABX
                    default: begin
                        if (ir[7:5] == 3'b010) begin                           // $4x/$5x unary
                            m8 = ir[4] ? B : A;
                            u8r = un8(ir[3:0], m8, fc, fv);
                            if (ir[3:0] != 4'hD) begin
                                if (ir[4]) B <= u8r[7:0]; else A <= u8r[7:0];
                            end
                            fn <= u8r[11]; fz <= u8r[10]; fv <= u8r[9]; fc <= u8r[8];
                        end
                    end
                endcase
        end
    endtask

    // Finish an instruction whose next opcode was read early (pf at addr a).
    task automatic finish_pf(input [15:0] a);
        begin start_instr(pf, a); end
    endtask

    // ---- Main sequencer ----
    reg [15:0] tgt;
    reg [2:0]  md;
    reg [3:0]  kd;
    reg [3:0]  dc;     // data-phase row
    always @(posedge clk) begin
        bnd <= 1'b0;
        if (reset) begin
            A <= 8'h00; B <= 8'h00; X <= 16'h0000; SP <= 16'h0000; PC <= 16'h0000;
            fh <= 1'b0; fi <= 1'b1; fn <= 1'b0; fz <= 1'b0; fv <= 1'b0; fc <= 1'b0;
            ir <= 8'h01; opa <= 16'hFFFE; pf <= 8'h00; ea <= 16'h0000; imm <= 8'h00;
            t8 <= 8'h00; fetch_a <= 16'h0000; push_pc <= 16'h0000; vec <= 16'hFFFE;
            cyc <= 4'd0; dc <= 4'd0; inhibit <= 1'b0; x1 <= 1'b0; nmi_q <= 1'b0; nmi_pend <= 1'b0;
            addr <= 16'hFFFE; rw <= 1'b1; data_out <= 8'h00;
            seq <= S_RST1;
        end else begin
            nmi_q <= nmi;
            if (nmi && !nmi_q) nmi_pend <= 1'b1;

            if (x1 && mid_ce) begin
                x1 <= 1'b0;
                exec1();
            end
            if (e_ce) begin
                md = mode_of(ir);
                kd = kind_of(ir);
                case (seq)
                    S_RST1: begin t8 <= data_in; bus_rd(16'hFFFF); seq <= S_RST2; end
                    S_RST2: begin do_fetch({t8, data_in}); end
                    S_FETCH: start_instr(data_in, fetch_a);

                    // ---- Address phase of memory instructions ----
                    S_ADDR: begin
                        case (md)
                            M_IMM: begin
                                if (kd == K_R16) begin
                                    if (cyc == 4'd1) begin
                                        t8 <= data_in; PC <= PC + 16'd1;
                                        bus_rd(PC + 16'd1); cyc <= 4'd2;
                                    end else begin
                                        PC <= PC + 16'd1;
                                        exec16({t8, data_in});
                                        do_fetch(PC + 16'd1);
                                    end
                                end else begin
                                    PC <= PC + 16'd1;
                                    exec8(data_in);
                                    do_fetch(PC + 16'd1);
                                end
                            end
                            M_DIR: begin
                                ea <= {8'h00, data_in};
                                PC <= PC + 16'd1;
                                start_data({8'h00, data_in}, PC + 16'd1);
                            end
                            M_IDX: begin
                                if (cyc == 4'd1) begin
                                    ea <= X + {8'h00, data_in};
                                    PC <= PC + 16'd1;
                                    bus_idle; cyc <= 4'd2;
                                end else begin
                                    start_data(ea, PC);
                                end
                            end
                            M_EXT: begin
                                if (cyc == 4'd1) begin
                                    t8 <= data_in; PC <= PC + 16'd1;
                                    bus_rd(PC + 16'd1); cyc <= 4'd2;
                                end else begin
                                    ea <= {t8, data_in};
                                    PC <= PC + 16'd1;
                                    start_data({t8, data_in}, PC + 16'd1);
                                end
                            end
                            M_IDIR: begin
                                if (cyc == 4'd1) begin
                                    imm <= data_in; PC <= PC + 16'd1;
                                    bus_rd(PC + 16'd1); cyc <= 4'd2;
                                end else begin
                                    ea <= {8'h00, data_in};
                                    PC <= PC + 16'd1;
                                    start_data({8'h00, data_in}, PC + 16'd1);
                                end
                            end
                            default: begin // M_IIDX
                                if (cyc == 4'd1) begin
                                    imm <= data_in; PC <= PC + 16'd1;
                                    bus_rd(PC + 16'd1); cyc <= 4'd2;
                                end else if (cyc == 4'd2) begin
                                    ea <= X + {8'h00, data_in};
                                    PC <= PC + 16'd1;
                                    bus_idle; cyc <= 4'd3;
                                end else begin
                                    start_data(ea, PC);
                                end
                            end
                        endcase
                    end

                    // ---- Data phase ----
                    S_DATA: begin
                        case (kd)
                            K_R8: begin exec8(data_in); do_fetch(PC); end
                            K_W8: do_fetch(PC);
                            K_R16: begin
                                if (dc == 4'd1) begin
                                    t8 <= data_in; bus_rd(ea + 16'd1); dc <= 4'd2;
                                end else begin
                                    exec16({t8, data_in}); do_fetch(PC);
                                end
                            end
                            K_W16: begin
                                if (dc == 4'd1) begin
                                    bus_wr(ea + 16'd1, st16_lo(ir)); dc <= 4'd2;
                                end else do_fetch(PC);
                            end
                            K_JSR: begin
                                // dc: 0 internal cycle (dir/ext), 1 PCL, 2 PCH.
                                if (dc == 4'd0) begin
                                    bus_wr(SP, PC[7:0]); SP <= SP - 16'd1; dc <= 4'd1;
                                end else if (dc == 4'd1) begin
                                    bus_wr(SP, PC[15:8]); SP <= SP - 16'd1; dc <= 4'd2;
                                end else begin
                                    PC <= ea; do_fetch(ea);
                                end
                            end
                            K_RMW, K_XIM: begin
                                if (dc == 4'd1) begin
                                    if (kd == K_XIM) begin
                                        case (ir[3:0])
                                            4'h1: m8 = data_in & imm;
                                            4'h2: m8 = data_in | imm;
                                            default: m8 = data_in ^ imm;
                                        endcase
                                        fn <= m8[7]; fz <= (m8 == 8'h00); fv <= 1'b0;
                                        t8 <= m8;
                                    end else begin
                                        u8r = un8(ir[3:0], data_in, fc, fv);
                                        fn <= u8r[11]; fz <= u8r[10]; fv <= u8r[9]; fc <= u8r[8];
                                        t8 <= u8r[7:0];
                                    end
                                    bus_idle; dc <= 4'd2;
                                end else if (dc == 4'd2) begin
                                    bus_wr(ea, t8); dc <= 4'd3;
                                end else do_fetch(PC);
                            end
                            K_TST, K_TIM: begin
                                m8 = (kd == K_TIM) ? (data_in & imm) : data_in;
                                fn <= m8[7]; fz <= (m8 == 8'h00); fv <= 1'b0;
                                if (kd == K_TST) fc <= 1'b0;
                                do_fetch(PC);
                            end
                            K_CLR: begin
                                if (dc == 4'd1) begin
                                    fn <= 1'b0; fz <= 1'b1; fv <= 1'b0; fc <= 1'b0;
                                    bus_wr(ea, 8'h00); dc <= 4'd2;
                                end else do_fetch(PC);
                            end
                            default: do_fetch(PC);
                        endcase
                    end

                    // ---- Multi-cycle implied instructions and branches ----
                    S_IMP: begin
                        case (ir)
                            8'h18, 8'h19: begin               // XGDX DAA: pf, FFFF
                                if (cyc == 4'd1) begin
                                    pf <= data_in; bus_idle; cyc <= 4'd2;
                                end else begin
                                    if (ir == 8'h18) begin
                                        A <= X[15:8]; B <= X[7:0]; X <= D;
                                    end else daa_exec();
                                    finish_pf(PC);
                                end
                            end
                            8'h32, 8'h33: begin               // PULA PULB
                                if (cyc == 4'd1) begin
                                    pf <= data_in; bus_idle; cyc <= 4'd2;
                                end else if (cyc == 4'd2) begin
                                    bus_rd(SP + 16'd1); SP <= SP + 16'd1; cyc <= 4'd3;
                                end else begin
                                    if (ir[0]) B <= data_in; else A <= data_in;
                                    finish_pf(PC);
                                end
                            end
                            8'h36, 8'h37: begin               // PSHA PSHB
                                if (cyc == 4'd1) begin
                                    bus_idle; cyc <= 4'd2;
                                end else if (cyc == 4'd2) begin
                                    bus_wr(SP, ir[0] ? B : A); SP <= SP - 16'd1; cyc <= 4'd3;
                                end else do_fetch(PC);
                            end
                            8'h38: begin                      // PULX
                                if (cyc == 4'd1) begin
                                    pf <= data_in; bus_idle; cyc <= 4'd2;
                                end else if (cyc == 4'd2) begin
                                    bus_rd(SP + 16'd1); cyc <= 4'd3;
                                end else if (cyc == 4'd3) begin
                                    t8 <= data_in; bus_rd(SP + 16'd2); cyc <= 4'd4;
                                end else begin
                                    X <= {t8, data_in}; SP <= SP + 16'd2;
                                    finish_pf(PC);
                                end
                            end
                            8'h3C: begin                      // PSHX
                                if (cyc == 4'd1) begin
                                    bus_idle; cyc <= 4'd2;
                                end else if (cyc == 4'd2) begin
                                    bus_wr(SP, X[7:0]); cyc <= 4'd3;
                                end else if (cyc == 4'd3) begin
                                    bus_wr(SP - 16'd1, X[15:8]); SP <= SP - 16'd2; cyc <= 4'd4;
                                end else do_fetch(PC);
                            end
                            8'h39: begin                      // RTS
                                if (cyc == 4'd1) begin
                                    bus_idle; cyc <= 4'd2;
                                end else if (cyc == 4'd2) begin
                                    bus_rd(SP + 16'd1); cyc <= 4'd3;
                                end else if (cyc == 4'd3) begin
                                    t8 <= data_in; bus_rd(SP + 16'd2); cyc <= 4'd4;
                                end else begin
                                    SP <= SP + 16'd2;
                                    PC <= {t8, data_in};
                                    do_fetch({t8, data_in});
                                end
                            end
                            8'h3B: begin                      // RTI
                                if (cyc == 4'd1) begin
                                    bus_idle; cyc <= 4'd2;
                                end else if (cyc == 4'd2) begin
                                    bus_rd(SP + 16'd1); cyc <= 4'd3;
                                end else if (cyc <= 4'd8) begin
                                    case (cyc)
                                        4'd3: {fh, fi, fn, fz, fv, fc} <= data_in[5:0];
                                        4'd4: B <= data_in;
                                        4'd5: A <= data_in;
                                        4'd6: t8 <= data_in;
                                        4'd7: X <= {t8, data_in};
                                        default: t8 <= data_in;      // PCH
                                    endcase
                                    bus_rd(SP + {12'd0, cyc} - 16'd1); cyc <= cyc + 4'd1;
                                end else begin
                                    SP <= SP + 16'd7;
                                    PC <= {t8, data_in};
                                    do_fetch({t8, data_in});
                                end
                            end
                            8'h3D: begin                      // MUL: pf, 6 internal
                                if (cyc == 4'd1) pf <= data_in;
                                if (cyc < 4'd7) begin
                                    bus_idle; cyc <= cyc + 4'd1;
                                end else begin
                                    r16 = A * B;
                                    A <= r16[15:8]; B <= r16[7:0]; fc <= r16[7];
                                    finish_pf(PC);
                                end
                            end
                            8'h3E: begin                      // WAI: pf, FFFF, 7 pushes
                                if (cyc == 4'd1) begin
                                    push_pc <= PC; bus_idle; cyc <= 4'd2;
                                end else if (cyc <= 4'd8) begin
                                    bus_wr(SP, frame_byte(cyc[2:0] - 3'd2, push_pc, X, A, B, CCR));
                                    SP <= SP - 16'd1;
                                    cyc <= cyc + 4'd1;
                                end else begin
                                    bus_idle; seq <= S_WAIT;
                                end
                            end
                            8'h1A: begin                      // SLP
                                if (cyc == 4'd1) begin
                                    bus_idle; cyc <= 4'd2;
                                end else begin
                                    // Sleep until an interrupt request
                                    // (masked or not); a pending one ends
                                    // it at once.
                                    bus_idle;
                                    seq <= (nmi_pend || any_irq) ? S_WAKE : S_SLEEP;
                                end
                            end
                            8'h8D: begin                      // BSR
                                if (cyc == 4'd1) begin
                                    t8 <= data_in; PC <= PC + 16'd1;
                                    bus_idle; cyc <= 4'd2;
                                end else if (cyc == 4'd2) begin
                                    bus_wr(SP, PC[7:0]); SP <= SP - 16'd1; cyc <= 4'd3;
                                end else if (cyc == 4'd3) begin
                                    bus_wr(SP, PC[15:8]); SP <= SP - 16'd1; cyc <= 4'd4;
                                end else begin
                                    tgt = PC + {{8{t8[7]}}, t8};
                                    PC <= tgt; do_fetch(tgt);
                                end
                            end
                            default: begin                    // Bcc
                                if (cyc == 4'd1) begin
                                    t8 <= data_in; PC <= PC + 16'd1;
                                    bus_idle; cyc <= 4'd2;
                                end else begin
                                    tgt = br_take(ir[3:0], fn, fz, fv, fc) ? (PC + {{8{t8[7]}}, t8}) : PC;
                                    PC <= tgt; do_fetch(tgt);
                                end
                            end
                        endcase
                    end

                    // ---- Interrupt, SWI and TRAP sequence ----
                    // cyc 1: PC+1 read done; 2: FFFF; 3-9: pushes; 10, 11: vector.
                    S_INT: begin
                        if (cyc == 4'd1) begin
                            bus_idle; cyc <= 4'd2;
                        end else if (cyc <= 4'd8) begin
                            bus_wr(SP, frame_byte(cyc[2:0] - 3'd2, push_pc, X, A, B, CCR));
                            SP <= SP - 16'd1;
                            cyc <= cyc + 4'd1;
                        end else if (cyc == 4'd9) begin
                            fi <= 1'b1;
                            bus_rd(vec); cyc <= 4'd10;
                        end else if (cyc == 4'd10) begin
                            t8 <= data_in; bus_rd(vec + 16'd1); cyc <= 4'd11;
                        end else begin
                            PC <= {t8, data_in};
                            do_fetch({t8, data_in});
                        end
                    end

                    // Asleep: no bus activity (the address bus reads $FFFF).
                    S_SLEEP: begin
                        bus_idle;
                        if (nmi_pend || any_irq) seq <= S_WAKE;
                    end

                    S_WAIT: begin
                        bus_idle;
                        if (nmi_pend || (!fi && any_irq)) begin
                            vec <= irq_vector(nmi_pend, ext_irq, irq_icf, irq_ocf, irq_tof);
                            if (nmi_pend) nmi_pend <= 1'b0;
                            fi <= 1'b1;
                            bus_rd(irq_vector(nmi_pend, ext_irq, irq_icf, irq_ocf, irq_tof));
                            cyc <= 4'd10;
                            seq <= S_INT;
                        end
                    end

                    // SLP wake: the internal (FFFF) cycle is done; fetch PC.
                    S_WAKE: do_fetch(PC);

                    default: seq <= S_RST1;
                endcase
            end
        end
    end

    // ---- Data phase start (after the address phase) ----
    // a: effective address; pc_next: PC after the operand bytes.
    task automatic start_data(input [15:0] a, input [15:0] pc_next);
        begin
            seq <= S_DATA;
            dc <= 4'd1;
            case (kind_of(ir))
                K_R8, K_R16, K_RMW, K_XIM, K_TST, K_TIM, K_CLR: bus_rd(a);
                K_W8: begin
                    m8 = ir[6] ? B : A;
                    fn <= m8[7]; fz <= (m8 == 8'h00); fv <= 1'b0;
                    bus_wr(a, m8);
                end
                K_W16: begin
                    r16 = st16_val(ir);
                    fn <= r16[15]; fz <= (r16 == 16'h0); fv <= 1'b0;
                    bus_wr(a, r16[15:8]);
                end
                K_JSR: begin
                    if (mode_of(ir) == M_IDX) begin
                        bus_wr(SP, pc_next[7:0]); SP <= SP - 16'd1; dc <= 4'd1;
                    end else begin
                        bus_idle; dc <= 4'd0;
                    end
                end
                default: begin  // K_JMP
                    PC <= a; do_fetch(a);
                end
            endcase
        end
    endtask

    function automatic [15:0] st16_val(input [7:0] op);
        if (op[6]) st16_val = op[1] ? X : D;     // STX ($xF) / STD ($xD)
        else       st16_val = SP;                // STS
    endfunction
    function automatic [7:0] st16_lo(input [7:0] op);
        reg [15:0] v;
        begin v = st16_val(op); st16_lo = v[7:0]; end
    endfunction

    // 8-bit register ops: $8x-$Fx, low nibbles 0-2, 4-6, 8-B.
    task automatic exec8(input [7:0] m);
        reg [7:0] r;
        begin
            r = ir[6] ? B : A;
            a8r = alu8(ir[3:0], r, m, fh, fc, fv);
            if (a8r[13]) begin
                if (ir[6]) B <= a8r[7:0]; else A <= a8r[7:0];
            end
            if (ir[3:0] == 4'h9 || ir[3:0] == 4'hB) fh <= a8r[12];
            fn <= a8r[11]; fz <= a8r[10]; fv <= a8r[9];
            if (ir[3:0] <= 4'h2 || ir[3:0] == 4'h9 || ir[3:0] == 4'hB) fc <= a8r[8];
        end
    endtask

    // 16-bit ops: SUBD ($83) ADDD ($C3) CPX ($8C) LDD ($CC) LDS ($8E) LDX ($CE).
    task automatic exec16(input [15:0] m);
        begin
            case ({ir[6], ir[3:0]})
                5'h03: begin    // SUBD
                    r17 = {1'b0, D} - {1'b0, m};
                    A <= r17[15:8]; B <= r17[7:0];
                    fn <= r17[15]; fz <= (r17[15:0] == 16'h0); fc <= r17[16];
                    fv <= (D[15] & ~m[15] & ~r17[15]) | (~D[15] & m[15] & r17[15]);
                end
                5'h13: begin    // ADDD
                    r17 = {1'b0, D} + {1'b0, m};
                    A <= r17[15:8]; B <= r17[7:0];
                    fn <= r17[15]; fz <= (r17[15:0] == 16'h0); fc <= r17[16];
                    fv <= (D[15] & m[15] & ~r17[15]) | (~D[15] & ~m[15] & r17[15]);
                end
                5'h0C: begin    // CPX
                    r17 = {1'b0, X} - {1'b0, m};
                    fn <= r17[15]; fz <= (r17[15:0] == 16'h0); fc <= r17[16];
                    fv <= (X[15] & ~m[15] & ~r17[15]) | (~X[15] & m[15] & r17[15]);
                end
                5'h1C: begin A <= m[15:8]; B <= m[7:0]; fn <= m[15]; fz <= (m == 16'h0); fv <= 1'b0; end // LDD
                5'h0E: begin SP <= m; fn <= m[15]; fz <= (m == 16'h0); fv <= 1'b0; end                 // LDS
                default: begin X <= m; fn <= m[15]; fz <= (m == 16'h0); fv <= 1'b0; end               // LDX
            endcase
        end
    endtask

    task automatic daa_exec;
        reg [3:0] lo, hi;
        reg [7:0] cf;
        reg       cn;
        reg [8:0] s;
        begin
            lo = A[3:0]; hi = A[7:4];
            cf = 8'h00; cn = fc;
            if (fh || lo > 4'h9) cf[3:0] = 4'h6;
            if (fc || hi > 4'h9 || (hi > 4'h8 && lo > 4'h9)) begin cf[7:4] = 4'h6; cn = 1'b1; end
            s = {1'b0, A} + {1'b0, cf};
            A <= s[7:0];
            // The table marks V as affected without a rule; MAME and the
            // 6800 family clear it.
            fn <= s[7]; fz <= (s[7:0] == 8'h00); fv <= 1'b0; fc <= cn | s[8];
        end
    endtask
endmodule
