module emu
(
    input         CLK_50M,
    input         RESET,
    inout  [48:0] HPS_BUS,

    output        CLK_VIDEO,
    output        CE_PIXEL,
    output [12:0] VIDEO_ARX,
    output [12:0] VIDEO_ARY,

    output  [7:0] VGA_R,
    output  [7:0] VGA_G,
    output  [7:0] VGA_B,
    output        VGA_HS,
    output        VGA_VS,
    output        VGA_DE,
    output        VGA_F1,
    output [1:0]  VGA_SL,
    output        VGA_SCALER,
    output        VGA_DISABLE,

    input  [11:0] HDMI_WIDTH,
    input  [11:0] HDMI_HEIGHT,
    output        HDMI_FREEZE,
    output        HDMI_BLACKOUT,
    output        HDMI_BOB_DEINT,

`ifdef MISTER_FB
    output        FB_EN,
    output  [4:0] FB_FORMAT,
    output [11:0] FB_WIDTH,
    output [11:0] FB_HEIGHT,
    output [31:0] FB_BASE,
    output [13:0] FB_STRIDE,
    input         FB_VBL,
    input         FB_LL,
    output        FB_FORCE_BLANK,
`ifdef MISTER_FB_PALETTE
    output        FB_PAL_CLK,
    output  [7:0] FB_PAL_ADDR,
    output [23:0] FB_PAL_DOUT,
    input  [23:0] FB_PAL_DIN,
    output        FB_PAL_WR,
`endif
`endif

    output        LED_USER,
    output  [1:0] LED_POWER,
    output  [1:0] LED_DISK,
    output  [1:0] BUTTONS,

    input         CLK_AUDIO,
    output [15:0] AUDIO_L,
    output [15:0] AUDIO_R,
    output        AUDIO_S,
    output  [1:0] AUDIO_MIX,

    inout   [3:0] ADC_BUS,

    output        SD_SCK,
    output        SD_MOSI,
    input         SD_MISO,
    output        SD_CS,
    input         SD_CD,

    output        DDRAM_CLK,
    input         DDRAM_BUSY,
    output  [7:0] DDRAM_BURSTCNT,
    output [28:0] DDRAM_ADDR,
    input  [63:0] DDRAM_DOUT,
    input         DDRAM_DOUT_READY,
    output        DDRAM_RD,
    output [63:0] DDRAM_DIN,
    output  [7:0] DDRAM_BE,
    output        DDRAM_WE,

    output        SDRAM_CLK,
    output        SDRAM_CKE,
    output [12:0] SDRAM_A,
    output  [1:0] SDRAM_BA,
    inout  [15:0] SDRAM_DQ,
    output        SDRAM_DQML,
    output        SDRAM_DQMH,
    output        SDRAM_nCS,
    output        SDRAM_nCAS,
    output        SDRAM_nRAS,
    output        SDRAM_nWE,

`ifdef MISTER_DUAL_SDRAM
    input         SDRAM2_EN,
    output        SDRAM2_CLK,
    output [12:0] SDRAM2_A,
    output  [1:0] SDRAM2_BA,
    inout  [15:0] SDRAM2_DQ,
    output        SDRAM2_nCS,
    output        SDRAM2_nCAS,
    output        SDRAM2_nRAS,
    output        SDRAM2_nWE,
`endif

    input         UART_CTS,
    output        UART_RTS,
    input         UART_RXD,
    output        UART_TXD,
    output        UART_DTR,
    input         UART_DSR,

    input   [6:0] USER_IN,
    output  [6:0] USER_OUT,

    input         OSD_STATUS
);

`include "build_id.v"
`ifndef BUILD_TIME
`define BUILD_TIME "000000"
`endif
// System clock: 50 MHz from the core PLL. All HX-20 timing is derived
// from it with clock enables.
wire clk_sys;
pll pll
(
    .refclk(CLK_50M),
    .rst(0),
    .outclk_0(clk_sys)
);

localparam CONF_STR = {
    "HX20;;",
    "SC0,RAM,Battery RAM file;",
    "S1,WAV,Cassette (CAS1:);",
    "S2,WAV,Microcassette (CAS0:);",
    "SC3,IMGDSK,Floppy A:;",
    "SC4,IMGDSK,Floppy B:;",
    "R9,Rewind Cassette;",
    "R10,Cassette Rewind 10s;",
    "R11,Cassette Fast Fwd 10s;",
    "O2,RAM expansion,16 KB (32 KB total),None;",
    "O1,Aspect ratio,4:3,Full Screen;",
    "O3,HDMI view,Deck,Screen only;",
    "O45,External display,Off,32x16,80x24;",
    "O7,TF-20 floppy unit,Off,On;",
    "R0,Reset;",
    "R6,Reset CPUs;",
    "V,v",`BUILD_DATE
};

wire [127:0] status;
wire  [1:0] buttons;
wire [10:0] ps2_key_raw;   // from hps_io
wire [10:0] ps2_key;       // paced, see hx20_key_pacer
wire        kbd_scan_done; // ROM finished a keyboard matrix scan
wire        kbd_scan_start; // ROM started one
wire        forced_scandoubler;
wire [21:0] gamma_bus;
wire        hps_ioctl_download;
wire [15:0] hps_ioctl_index;
wire        hps_ioctl_wr;
wire [26:0] hps_ioctl_addr;
wire  [7:0] hps_ioctl_dout;
wire [31:0] ioctl_file_ext;
wire [64:0] hps_rtc;
wire [32:0] hps_timestamp;
wire [31:0] sd_lba;
wire  [5:0] sd_blk_cnt;
wire        sd_rd;
wire        sd_wr;
wire        sd_ack;
wire  [4:0] sd_ack_v;
wire  [4:0] img_mounted_v;
assign      sd_ack = sd_ack_v[0];
// External cassette (CAS1:) tape player on virtual drive 1 (OSD "S1").
wire [31:0] tape_sd_lba;
wire        tape_sd_rd;
wire        tape_mounted;
wire        tape_inserted;
wire        tape_level;
wire [16:0] tape_rate;
wire        tape_step;
wire        tape_motor;
wire  [3:0] tape_state;
wire        tape_blk_dbg;
wire [15:0] tape_counter_bcd;
wire [15:0] tape_total_bcd;
wire        tape_out;
wire        tape_out_en;
wire        tape_recording;
wire        tape_sd_wr;
wire  [7:0] tape_sd_buff_din;
// Microcassette (CAS0:) on virtual drive 2 (OSD "S2"): a second deck driven
// by the microcassette controller model instead of the CAS1 motor line.
wire [31:0] cas0_sd_lba;
wire        cas0_sd_rd, cas0_sd_wr;
wire  [7:0] cas0_sd_buff_din;
wire        cas0_mounted, cas0_inserted, cas0_level, cas0_step, cas0_recording;
wire        cas0_at_bot, cas0_at_eot, cas0_motor, cas0_rec;
wire        cas0_wind_back, cas0_wind_fwd;
wire [16:0] cas0_rate;
wire  [3:0] cas0_state;
wire        cas0_blk_dbg;
wire [15:0] cas0_counter_bcd, cas0_total_bcd;
wire        cas0_p40, cas0_p46, cas0_mi1;
// DEBUG: microcassette drive state shown in the CAS0 counter box
wire [15:0] slave_cycles;
wire  [7:0] slave_p4;
wire        slave_p21;
wire [13:0] sd_buff_addr;
wire  [7:0] sd_buff_dout;
wire  [7:0] sd_buff_din;
wire        sd_buff_wr;
wire        img_readonly;
wire [63:0] img_size;
// ROMs are loaded by MiSTer at core start from games/HX20/:
//   boot0.rom (ioctl index 0x00, 32 KB): main ROMs $8000-$FFFF in address
//             order, i.e. ROM slot 3, 2, 1, 0 (8 KB each)
//   boot1.rom (ioctl index 0x40,  4 KB): slave CPU ROM, slot 4
// Each 8 KB piece is presented to the ROM-load logic as its own slot with
// addresses starting at 0, so each slot gets its own size and CRC check.
wire        hps_rom_main  = (hps_ioctl_index[7:0] == 8'h00) && (hps_ioctl_addr[26:15] == 12'd0);
wire        hps_rom_slave = (hps_ioctl_index[7:0] == 8'h40) && (hps_ioctl_addr[26:12] == 15'd0);
wire        hps_rom_ioctl = hps_rom_main || hps_rom_slave;
wire  [2:0] hps_rom_slot  = hps_rom_slave ? 3'd4 : {1'b0, ~hps_ioctl_addr[14:13]};
wire        rom_ioctl_download = hps_ioctl_download && ((hps_ioctl_index[7:0] == 8'h00) || (hps_ioctl_index[7:0] == 8'h40));
wire        rom_ioctl_wr       = hps_ioctl_wr && hps_rom_ioctl;
wire [15:0] rom_ioctl_index    = {13'd0, hps_rom_slot};
wire [26:0] rom_ioctl_addr     = {14'd0, hps_ioctl_addr[12:0]};
// SD slot 0: the battery-backed RAM file (hx20_backup); the tape decks use
// slots 1 and 2, the TF-20's drives 3 and 4. "SC" makes MiSTer mount the
// last chosen file again at every core start.
assign sd_blk_cnt = 6'd0;
wire [31:0] fd_sd_lba      [0:1];
wire  [5:0] fd_sd_blk_cnt  [0:1];
wire  [7:0] fd_sd_buff_din [0:1];
wire  [1:0] fd_sd_rd, fd_sd_wr;
wire        fd_busy;
wire [14:0] bk_addr;
wire        bk_we;
wire  [7:0] bk_wdata;
wire  [7:0] bk_rdata;
wire        bk_hold;
// The downloads into the core are the boot ROMs (above), the optional deck
// picture boot2.rom (index 0x80, see hx20_deck) and the optional boot ROM of
// the TF-20, boot3.rom (index 0xC0, 2 KB, see tf20); cassettes are WAV
// images on the tape decks.
wire        deck_dl = hps_ioctl_download && (hps_ioctl_index[7:0] == 8'h80);
wire        deck_dl_wait;
wire        ioctl_download = rom_ioctl_download;
wire [15:0] ioctl_index = rom_ioctl_index;
wire        ioctl_wr = rom_ioctl_wr;
wire [26:0] ioctl_addr = rom_ioctl_addr;
wire  [7:0] ioctl_dout = hps_ioctl_dout;

hps_io #(.CONF_STR(CONF_STR), .VDNUM(5)) hps_io
(
    .clk_sys(clk_sys),
    .HPS_BUS(HPS_BUS),
    .status(status),
    .status_in(128'd0),
    .status_set(1'b0),
    .status_menumask(16'd0),
    .buttons(buttons),
    .ps2_key(ps2_key_raw),
    .forced_scandoubler(forced_scandoubler),
    .gamma_bus(gamma_bus),
    .ps2_kbd_clk_in(1'b1),
    .ps2_kbd_data_in(1'b1),
    .ps2_kbd_led_status(3'b000),
    .ps2_kbd_led_use(3'b000),
    .ps2_mouse_clk_in(1'b1),
    .ps2_mouse_data_in(1'b1),
    .info_req(1'b0),
    .info(8'd0),
    .sd_lba('{sd_lba, tape_sd_lba, cas0_sd_lba, fd_sd_lba[0], fd_sd_lba[1]}),
    .sd_blk_cnt('{sd_blk_cnt, 6'd0, 6'd0, fd_sd_blk_cnt[0], fd_sd_blk_cnt[1]}),
    .sd_rd({fd_sd_rd, cas0_sd_rd, tape_sd_rd, sd_rd}),
    .sd_wr({fd_sd_wr, cas0_sd_wr, tape_sd_wr, sd_wr}),
    .sd_ack(sd_ack_v),
    .sd_buff_addr(sd_buff_addr),
    .sd_buff_dout(sd_buff_dout),
    .sd_buff_din('{sd_buff_din, tape_sd_buff_din, cas0_sd_buff_din, fd_sd_buff_din[0], fd_sd_buff_din[1]}),
    .sd_buff_wr(sd_buff_wr),
    .img_mounted(img_mounted_v),
    .img_readonly(img_readonly),
    .img_size(img_size),
    .ioctl_download(hps_ioctl_download),
    .ioctl_index(hps_ioctl_index),
    .ioctl_wr(hps_ioctl_wr),
    .ioctl_addr(hps_ioctl_addr),
    .ioctl_dout(hps_ioctl_dout),
    .ioctl_upload(),
    .ioctl_upload_req(1'b0),
    .ioctl_upload_index(8'd0),
    .ioctl_din(8'd0),
    .ioctl_rd(),
    .ioctl_file_ext(ioctl_file_ext),
    .ioctl_wait(deck_dl_wait),
    .RTC(hps_rtc),
    .TIMESTAMP(hps_timestamp),
    .new_vmode(1'b0),
    .video_rotated(1'b0)
);

hx20_backup backup
(
    .clk(clk_sys),
    .reset(RESET),
    .img_mounted(img_mounted_v[0]),
    .img_readonly(img_readonly),
    .img_size(img_size),
    .sd_lba(sd_lba),
    .sd_rd(sd_rd),
    .sd_wr(sd_wr),
    .sd_ack(sd_ack_v[0]),
    .sd_buff_addr(sd_buff_addr[8:0]),
    .sd_buff_dout(sd_buff_dout),
    .sd_buff_din(sd_buff_din),
    .sd_buff_wr(sd_buff_wr),
    .cpu_addr(cpu0_addr),
    .cpu_rw(cpu0_rw),
    .defer(tape_motor | cas0_motor),
    .hold(bk_hold),
    .active(),
    .bk_addr(bk_addr),
    .bk_we(bk_we),
    .bk_wdata(bk_wdata),
    .bk_rdata(bk_rdata)
);

hx20_tape_player tape_player
(
    .clk(clk_sys),
    .reset(RESET),
    .img_mounted(img_mounted_v[1]),
    .img_readonly(img_readonly),
    .img_size(img_size),
    .sd_lba(tape_sd_lba),
    .sd_rd(tape_sd_rd),
    .sd_wr(tape_sd_wr),
    .sd_ack(sd_ack_v[1]),
    .sd_buff_addr(sd_buff_addr[8:0]),
    .sd_buff_dout(sd_buff_dout),
    .sd_buff_din(tape_sd_buff_din),
    .sd_buff_wr(sd_buff_wr),
    .rewind(status[9]),
    .wind_back(status[10]),
    .wind_fwd(status[11]),
    .wind_secs(8'd10),
    .rec_req(1'b0),
    .at_bot(),
    .at_eot(),
    .step(tape_step),
    .motor(tape_motor),
    .tape_out(tape_out),
    .tape_out_en(tape_out_en),
    .recording(tape_recording),
    .level(tape_level),
    .inserted(tape_inserted),
    .mounted(tape_mounted),
    .rate(tape_rate),
    .state_dbg(tape_state),
    .blk_dbg(tape_blk_dbg),
    .counter_bcd(tape_counter_bcd),
    .total_bcd(tape_total_bcd)
);

hx20_microcassette cas0_ctrl
(
    .clk(clk_sys),
    .reset(RESET),
    .active(cas0_mounted),
    .slave_cycles(slave_cycles),
    .p4_out(slave_p4),
    .p40(cas0_p40),
    .p46(cas0_p46),
    .mi1(cas0_mi1),
    .deck_at_bot(cas0_at_bot),
    .deck_at_eot(cas0_at_eot),
    .deck_inserted(cas0_inserted),
    .deck_rate(cas0_rate),
    .deck_step(cas0_step),
    .deck_motor(cas0_motor),
    .deck_rec(cas0_rec),
    .deck_wind_back(cas0_wind_back),
    .deck_wind_fwd(cas0_wind_fwd),
    .deck_rewind(),
    .state_dbg()
);

hx20_tape_player cas0_deck
(
    .clk(clk_sys),
    .reset(RESET),
    .img_mounted(img_mounted_v[2]),
    .img_readonly(img_readonly),
    .img_size(img_size),
    .sd_lba(cas0_sd_lba),
    .sd_rd(cas0_sd_rd),
    .sd_wr(cas0_sd_wr),
    .sd_ack(sd_ack_v[2]),
    .sd_buff_addr(sd_buff_addr[8:0]),
    .sd_buff_dout(sd_buff_dout),
    .sd_buff_din(cas0_sd_buff_din),
    .sd_buff_wr(sd_buff_wr),
    .rewind(1'b0),
    .wind_back(cas0_wind_back),
    .wind_fwd(cas0_wind_fwd),
    .wind_secs(8'd1),
    .rec_req(cas0_rec),
    .at_bot(cas0_at_bot),
    .at_eot(cas0_at_eot),
    .step(cas0_step),
    .motor(cas0_motor),
    .tape_out(slave_p21),
    .tape_out_en(1'b0),
    .recording(cas0_recording),
    .level(cas0_level),
    .inserted(cas0_inserted),
    .mounted(cas0_mounted),
    .rate(cas0_rate),
    .state_dbg(cas0_state),
    .blk_dbg(cas0_blk_dbg),
    .counter_bcd(cas0_counter_bcd),
    .total_bcd(cas0_total_bcd)
);

function automatic [2:0] rom_slot_from_ioctl(input [15:0] idx);
    begin
        rom_slot_from_ioctl = 3'd7;
        // Boot ROM downloads carry direct slot IDs 0..4 (see rom_ioctl_index).
        if ((idx[15:3] == 13'd0) && (idx[2:0] <= 3'd4)) rom_slot_from_ioctl = idx[2:0];
    end
endfunction

wire rom_boot_kick_reset;
reg  rom_boot_kick_issued = 1'b0;
wire ioctl_session_start = ioctl_download && ioctl_wr && (ioctl_addr == 27'd0);
wire ext_reset = RESET | status[0] | buttons[1];
wire core_reset;
localparam [22:0] CPU_RESET_PULSE_LEN = 23'd5_000_000; // ~100ms @ 50MHz
reg        cpu_reset_menu_prev = 1'b0;
reg        cpu_reset_pulse_active = 1'b0;
reg [22:0] cpu_reset_pulse_ctr = 23'd0;
wire       cpu_reset_menu = status[6];
wire       cpu_reset_req = cpu_reset_pulse_active;

reg [79:0] kbd_matrix_raw;
reg        ps2_strobe_d;
reg        ps2_lshift_down;
reg        ps2_rshift_down;
reg        quote_key_active;
reg        quote_use_two;
reg        quote_force_shift;
reg        shifted_symbol_active;
reg  [7:0] shifted_symbol_target_bit;
reg        shifted_symbol_suppress_shift;
reg        minus_key_active;
reg        minus_use_zero;
reg        equals_key_active;
reg  [7:0] equals_target_bit;
reg        equals_force_shift;
reg        arrow_up_shift_active;
reg        arrow_down_shift_active;
// Trace storage is disabled by default; keep dimensions minimal so synthesis
// cannot retain unnecessary ring-buffer state.

// HX20 keyboard matrix: 8 columns x 10 rows, flat-packed as (col*10 + row).
// Row 9 of cols 0-2 are DIP switches and are injected by HX20_memory_shared.
// Shift key is col=5, row=9.
localparam integer HX20_SHIFT_BIT = 5 * 10 + 9; // bit 59

// Map PS/2 scancodes to HX20 matrix bit positions.
// Returns 255 for unmapped keys.
function automatic [7:0] ps2_to_hx20_bit(input [7:0] sc, input ext);
    begin
    if (ext) begin
        case (sc)
            8'h14: ps2_to_hx20_bit = 8'd69;  // Right Ctrl -> CTRL col6 row9
            default: ps2_to_hx20_bit = 8'd255;
        endcase
    end else begin
    case (sc)
        // Digits
        8'h45: ps2_to_hx20_bit = 8'd0;   // 0  col0 row0
        8'h16: ps2_to_hx20_bit = 8'd1;   // 1  col0 row1
        8'h1E: ps2_to_hx20_bit = 8'd2;   // 2  col0 row2
        8'h26: ps2_to_hx20_bit = 8'd3;   // 3  col0 row3
        8'h25: ps2_to_hx20_bit = 8'd4;   // 4  col0 row4
        8'h2E: ps2_to_hx20_bit = 8'd5;   // 5  col0 row5
        8'h36: ps2_to_hx20_bit = 8'd6;   // 6  col0 row6
        8'h3D: ps2_to_hx20_bit = 8'd7;   // 7  col0 row7
        8'h3E: ps2_to_hx20_bit = 8'd10;  // 8  col1 row0
        8'h46: ps2_to_hx20_bit = 8'd11;  // 9  col1 row1
        // Punctuation
        8'h0E: ps2_to_hx20_bit = 8'd12;  // `/~ host key -> :/* HX-20 key (col1 row2)
        8'h4C: ps2_to_hx20_bit = 8'd13;  // ;    col1 row3
        8'h41: ps2_to_hx20_bit = 8'd14;  // ,    col1 row4
        8'h4E: ps2_to_hx20_bit = 8'd15;  // -    col1 row5
        8'h49: ps2_to_hx20_bit = 8'd16;  // .    col1 row6
        8'h4A: ps2_to_hx20_bit = 8'd17;  // /    col1 row7
        8'h54: ps2_to_hx20_bit = 8'd53;  // [    col5 row3
        8'h5B: ps2_to_hx20_bit = 8'd54;  // ]    col5 row4
        8'h5D: ps2_to_hx20_bit = 8'd55;  // \    col5 row5
        8'h61: ps2_to_hx20_bit = 8'd55;  // ISO 102nd key -> \  col5 row5
        // Alpha
        8'h1C: ps2_to_hx20_bit = 8'd21;  // A  col2 row1
        8'h32: ps2_to_hx20_bit = 8'd22;  // B  col2 row2
        8'h21: ps2_to_hx20_bit = 8'd23;  // C  col2 row3
        8'h23: ps2_to_hx20_bit = 8'd24;  // D  col2 row4
        8'h24: ps2_to_hx20_bit = 8'd25;  // E  col2 row5
        8'h2B: ps2_to_hx20_bit = 8'd26;  // F  col2 row6
        8'h34: ps2_to_hx20_bit = 8'd27;  // G  col2 row7
        8'h33: ps2_to_hx20_bit = 8'd30;  // H  col3 row0
        8'h43: ps2_to_hx20_bit = 8'd31;  // I  col3 row1
        8'h3B: ps2_to_hx20_bit = 8'd32;  // J  col3 row2
        8'h42: ps2_to_hx20_bit = 8'd33;  // K  col3 row3
        8'h4B: ps2_to_hx20_bit = 8'd34;  // L  col3 row4
        8'h3A: ps2_to_hx20_bit = 8'd35;  // M  col3 row5
        8'h31: ps2_to_hx20_bit = 8'd36;  // N  col3 row6
        8'h44: ps2_to_hx20_bit = 8'd37;  // O  col3 row7
        8'h4D: ps2_to_hx20_bit = 8'd40;  // P  col4 row0
        8'h15: ps2_to_hx20_bit = 8'd41;  // Q  col4 row1
        8'h2D: ps2_to_hx20_bit = 8'd42;  // R  col4 row2
        8'h1B: ps2_to_hx20_bit = 8'd43;  // S  col4 row3
        8'h2C: ps2_to_hx20_bit = 8'd44;  // T  col4 row4
        8'h3C: ps2_to_hx20_bit = 8'd45;  // U  col4 row5
        8'h2A: ps2_to_hx20_bit = 8'd46;  // V  col4 row6
        8'h1D: ps2_to_hx20_bit = 8'd47;  // W  col4 row7
        8'h22: ps2_to_hx20_bit = 8'd50;  // X  col5 row0
        8'h35: ps2_to_hx20_bit = 8'd51;  // Y  col5 row1
        8'h1A: ps2_to_hx20_bit = 8'd52;  // Z  col5 row2
        // Controls
        8'h5A: ps2_to_hx20_bit = 8'd60;  // Enter     col6 row0
        8'h29: ps2_to_hx20_bit = 8'd61;  // Space     col6 row1
        8'h0D: ps2_to_hx20_bit = 8'd62;  // Tab       col6 row2
        8'h66: ps2_to_hx20_bit = 8'd74;  // Backspace col7 row4
        8'h0B: ps2_to_hx20_bit = 8'd73;  // F6 -> PAUSE col7 row3
        8'h83: ps2_to_hx20_bit = 8'd75;  // F7 -> MENU  col7 row5
        8'h0A: ps2_to_hx20_bit = 8'd72;  // F8 -> BREAK col7 row2
        // Shift (both left and right map to col5 row9 = bit 59)
        8'h12: ps2_to_hx20_bit = 8'd59; // Left shift
        8'h14: ps2_to_hx20_bit = 8'd69; // Left Ctrl -> CTRL col6 row9
        8'h59: ps2_to_hx20_bit = 8'd59; // Right shift
        default: ps2_to_hx20_bit = 8'd255; // unmapped
    endcase
    end
    end
endfunction


always @(posedge clk_sys or posedge ext_reset) begin
    if (ext_reset) begin
        cpu_reset_menu_prev <= 1'b0;
        cpu_reset_pulse_active <= 1'b0;
        cpu_reset_pulse_ctr <= 23'd0;
    end else begin
        cpu_reset_menu_prev <= cpu_reset_menu;

        if (cpu_reset_menu && !cpu_reset_menu_prev) begin
            cpu_reset_pulse_active <= 1'b1;
            cpu_reset_pulse_ctr <= CPU_RESET_PULSE_LEN;
        end else if (cpu_reset_pulse_active) begin
            if (cpu_reset_pulse_ctr != 23'd0) begin
                cpu_reset_pulse_ctr <= cpu_reset_pulse_ctr - 23'd1;
            end else begin
                cpu_reset_pulse_active <= 1'b0;
            end
        end
    end
end

// Hand key events on one at a time, each held until the ROM's keyboard
// scan has seen it.
hx20_key_pacer key_pacer (
    .clk(clk_sys),
    .reset(ext_reset),
    .scan_done(kbd_scan_done),
    .scan_start(kbd_scan_start),
    .ps2_key_in(ps2_key_raw),
    .ps2_key_out(ps2_key)
);

always @(posedge clk_sys or posedge ext_reset) begin : kbd_proc
    reg [7:0] mapped_bit;
    reg       shift_down_now;
    reg [79:0] quote_raw_mat;
    reg [79:0] arrow_raw_mat;
    reg [79:0] release_mask;
    reg [7:0]  arrow_bit;
    reg        arrow_with_shift;
    reg        keep_shift_down;
    if (ext_reset) begin
        ps2_strobe_d <= 1'b0;
        kbd_matrix_raw <= 80'd0;
        ps2_lshift_down <= 1'b0;
        ps2_rshift_down <= 1'b0;
        quote_key_active <= 1'b0;
        quote_use_two <= 1'b0;
        quote_force_shift <= 1'b0;
        shifted_symbol_active <= 1'b0;
        shifted_symbol_target_bit <= 8'hFF;
        shifted_symbol_suppress_shift <= 1'b0;
        minus_key_active <= 1'b0;
        minus_use_zero <= 1'b0;
        equals_key_active <= 1'b0;
        equals_target_bit <= 8'hFF;
        equals_force_shift <= 1'b0;
        arrow_up_shift_active <= 1'b0;
        arrow_down_shift_active <= 1'b0;
    end else begin
        ps2_strobe_d <= ps2_key[10];
        // Update matrix only on strobe edge (new key event from HPS)
        if (ps2_strobe_d != ps2_key[10]) begin
            if (!ps2_key[8] && ps2_key[7:0] == 8'h12) ps2_lshift_down <= ps2_key[9];
            if (!ps2_key[8] && ps2_key[7:0] == 8'h59) ps2_rshift_down <= ps2_key[9];

            shift_down_now = ps2_lshift_down | ps2_rshift_down;

            // Extended arrows are special: LEFT/RIGHT map directly, while
            // UP/DOWN map to SHIFT+LEFT/RIGHT like hex20.
            if (ps2_key[8] && ((ps2_key[7:0] == 8'h6B) || (ps2_key[7:0] == 8'h74) ||
                               (ps2_key[7:0] == 8'h75) || (ps2_key[7:0] == 8'h72))) begin
                arrow_raw_mat = kbd_matrix_raw;
                release_mask = 80'd0;
                arrow_bit = 8'hFF;
                arrow_with_shift = 1'b0;
                keep_shift_down = ps2_lshift_down | ps2_rshift_down;

                case (ps2_key[7:0])
                    8'h6B: arrow_bit = 8'd57; // Left
                    8'h74: arrow_bit = 8'd56; // Right
                    8'h75: begin arrow_bit = 8'd57; arrow_with_shift = 1'b1; end // Up -> SHIFT+Left
                    8'h72: begin arrow_bit = 8'd56; arrow_with_shift = 1'b1; end // Down -> SHIFT+Right
                    default: ;
                endcase

                if (arrow_bit != 8'hFF) begin
                    if (ps2_key[9]) begin
                        arrow_raw_mat = arrow_raw_mat | (80'd1 << arrow_bit);
                        if (arrow_with_shift) arrow_raw_mat = arrow_raw_mat | (80'd1 << HX20_SHIFT_BIT);
                        kbd_matrix_raw <= arrow_raw_mat;
                        release_mask = (80'd1 << arrow_bit);
                        if (arrow_with_shift) release_mask = release_mask | (80'd1 << HX20_SHIFT_BIT);
                        if (ps2_key[7:0] == 8'h75) arrow_up_shift_active <= 1'b1;
                        if (ps2_key[7:0] == 8'h72) arrow_down_shift_active <= 1'b1;
                    end else begin
                        arrow_raw_mat = arrow_raw_mat & ~(80'd1 << arrow_bit);
                        release_mask = release_mask | (80'd1 << arrow_bit);
                        if (ps2_key[7:0] == 8'h75) arrow_up_shift_active <= 1'b0;
                        if (ps2_key[7:0] == 8'h72) arrow_down_shift_active <= 1'b0;
                        if (arrow_with_shift) begin
                            keep_shift_down = keep_shift_down |
                                              ((ps2_key[7:0] == 8'h75) ? arrow_down_shift_active : arrow_up_shift_active);
                            if (!keep_shift_down) begin
                                arrow_raw_mat = arrow_raw_mat & ~(80'd1 << HX20_SHIFT_BIT);
                                release_mask = release_mask | (80'd1 << HX20_SHIFT_BIT);
                            end
                        end
                        kbd_matrix_raw <= arrow_raw_mat;
                    end
                end else begin
                end
            end
            // Host shifted punctuation that doesn't line up with HX-20's
            // physical shift layer is translated by intended character.
            else if (!ps2_key[8] && ps2_key[9] && shift_down_now &&
                     ((ps2_key[7:0] == 8'h1E) || // 2 -> @
                      (ps2_key[7:0] == 8'h36) || // 6 -> ^
                      (ps2_key[7:0] == 8'h3E) || // 8 -> *
                      (ps2_key[7:0] == 8'h46) || // 9 -> (
                      (ps2_key[7:0] == 8'h45) || // 0 -> )
                      (ps2_key[7:0] == 8'h4C))) begin // ; -> :
                shifted_symbol_active <= 1'b1;
                shifted_symbol_target_bit <= 8'hFF;
                shifted_symbol_suppress_shift <= 1'b0;
                case (ps2_key[7:0])
                    8'h1E: begin shifted_symbol_target_bit <= 8'd20; shifted_symbol_suppress_shift <= 1'b1; end // @
                    8'h36: begin shifted_symbol_target_bit <= 8'd20; shifted_symbol_suppress_shift <= 1'b0; end // ^
                    8'h3E: begin shifted_symbol_target_bit <= 8'd12; shifted_symbol_suppress_shift <= 1'b0; end // *
                    8'h46: begin shifted_symbol_target_bit <= 8'd10; shifted_symbol_suppress_shift <= 1'b0; end // (
                    8'h45: begin shifted_symbol_target_bit <= 8'd11; shifted_symbol_suppress_shift <= 1'b0; end // )
                    8'h4C: begin shifted_symbol_target_bit <= 8'd12; shifted_symbol_suppress_shift <= 1'b1; end // :
                    default: ;
                endcase
                quote_raw_mat = kbd_matrix_raw;
                release_mask = 80'd0;
                case (ps2_key[7:0])
                    8'h1E,
                    8'h36: release_mask = (80'd1 << 20);
                    8'h3E,
                    8'h4C: release_mask = (80'd1 << 12);
                    8'h46: release_mask = (80'd1 << 10);
                    8'h45: release_mask = (80'd1 << 11);
                    default: release_mask = 80'd0;
                endcase
                if ((ps2_key[7:0] == 8'h1E) || (ps2_key[7:0] == 8'h4C)) begin
                    quote_raw_mat = quote_raw_mat & ~(80'd1 << HX20_SHIFT_BIT);
                    release_mask = release_mask | (80'd1 << HX20_SHIFT_BIT);
                end
                quote_raw_mat = quote_raw_mat | (release_mask & ~(80'd1 << HX20_SHIFT_BIT));
                kbd_matrix_raw <= quote_raw_mat;
            end else if (!ps2_key[8] && !ps2_key[9] && shifted_symbol_active &&
                         ((ps2_key[7:0] == 8'h1E) || // 2 -> @
                          (ps2_key[7:0] == 8'h36) || // 6 -> ^
                          (ps2_key[7:0] == 8'h3E) || // 8 -> *
                          (ps2_key[7:0] == 8'h46) || // 9 -> (
                          (ps2_key[7:0] == 8'h45) || // 0 -> )
                          (ps2_key[7:0] == 8'h4C))) begin // ; -> :
                quote_raw_mat = kbd_matrix_raw;
                release_mask = 80'd0;
                if (shifted_symbol_target_bit != 8'hFF) begin
                    quote_raw_mat = quote_raw_mat & ~(80'd1 << shifted_symbol_target_bit);
                    release_mask = release_mask | (80'd1 << shifted_symbol_target_bit);
                end
                if (shifted_symbol_suppress_shift && shift_down_now) begin
                    quote_raw_mat = quote_raw_mat | (80'd1 << HX20_SHIFT_BIT);
                end else if (shifted_symbol_suppress_shift) begin
                    release_mask = release_mask | (80'd1 << HX20_SHIFT_BIT);
                end
                kbd_matrix_raw <= quote_raw_mat;
                shifted_symbol_active <= 1'b0;
                shifted_symbol_target_bit <= 8'hFF;
                shifted_symbol_suppress_shift <= 1'b0;
            end
            // Host quote key is translated to HX-20 quote characters:
            //   - quote (')  => SHIFT+7
            //   - dquote (") => SHIFT+2
            // Use host shift state at press time to choose target key.
            else if (!ps2_key[8] && ps2_key[7:0] == 8'h52) begin
                if (ps2_key[9]) begin
                    quote_key_active <= 1'b1;
                    if (shift_down_now) begin
                        quote_use_two <= 1'b1;
                        quote_force_shift <= 1'b0;
                        kbd_matrix_raw <= kbd_matrix_raw | (80'd1 << 2);
                    end else begin
                        quote_use_two <= 1'b0;
                        quote_force_shift <= 1'b1;
                        kbd_matrix_raw <= kbd_matrix_raw | (80'd1 << 7) | (80'd1 << HX20_SHIFT_BIT);
                        release_mask = (80'd1 << 7) | (80'd1 << HX20_SHIFT_BIT);
                    end
                end else if (quote_key_active) begin
                    quote_raw_mat = kbd_matrix_raw;
                    release_mask = 80'd0;
                    if (quote_use_two) begin
                        quote_raw_mat = quote_raw_mat & ~(80'd1 << 2);
                        release_mask = release_mask | (80'd1 << 2);
                    end else begin
                        quote_raw_mat = quote_raw_mat & ~(80'd1 << 7);
                        release_mask = release_mask | (80'd1 << 7);
                    end
                    if (quote_force_shift && !shift_down_now) begin
                        quote_raw_mat = quote_raw_mat & ~(80'd1 << HX20_SHIFT_BIT);
                        release_mask = release_mask | (80'd1 << HX20_SHIFT_BIT);
                    end
                    kbd_matrix_raw <= quote_raw_mat;
                    quote_key_active <= 1'b0;
                    quote_use_two <= 1'b0;
                    quote_force_shift <= 1'b0;
                end
            end else if (!ps2_key[8] && ps2_key[7:0] == 8'h4E) begin
                if (ps2_key[9]) begin
                    minus_key_active <= 1'b1;
                    if (shift_down_now) begin
                        minus_use_zero <= 1'b1;
                        kbd_matrix_raw <= kbd_matrix_raw | (80'd1 << 0);
                    end else begin
                        minus_use_zero <= 1'b0;
                        kbd_matrix_raw <= kbd_matrix_raw | (80'd1 << 15);
                    end
                end else if (minus_key_active) begin
                    quote_raw_mat = kbd_matrix_raw;
                    release_mask = 80'd0;
                    if (minus_use_zero) begin
                        quote_raw_mat = quote_raw_mat & ~(80'd1 << 0);
                        release_mask = release_mask | (80'd1 << 0);
                    end else begin
                        quote_raw_mat = quote_raw_mat & ~(80'd1 << 15);
                        release_mask = release_mask | (80'd1 << 15);
                    end
                    kbd_matrix_raw <= quote_raw_mat;
                    minus_key_active <= 1'b0;
                    minus_use_zero <= 1'b0;
                end
            end else if (!ps2_key[8] && ps2_key[7:0] == 8'h55) begin
                if (ps2_key[9]) begin
                    equals_key_active <= 1'b1;
                    if (shift_down_now) begin
                        equals_target_bit <= 8'd13;
                        equals_force_shift <= 1'b0;
                        kbd_matrix_raw <= kbd_matrix_raw | (80'd1 << 13);
                    end else begin
                        equals_target_bit <= 8'd15;
                        equals_force_shift <= 1'b1;
                        release_mask = (80'd1 << 15) | (80'd1 << HX20_SHIFT_BIT);
                        kbd_matrix_raw <= kbd_matrix_raw | release_mask;
                    end
                end else if (equals_key_active) begin
                    quote_raw_mat = kbd_matrix_raw;
                    release_mask = 80'd0;
                    if (equals_target_bit != 8'hFF) begin
                        quote_raw_mat = quote_raw_mat & ~(80'd1 << equals_target_bit);
                        release_mask = release_mask | (80'd1 << equals_target_bit);
                    end
                    if (equals_force_shift && !shift_down_now) begin
                        quote_raw_mat = quote_raw_mat & ~(80'd1 << HX20_SHIFT_BIT);
                        release_mask = release_mask | (80'd1 << HX20_SHIFT_BIT);
                    end
                    kbd_matrix_raw <= quote_raw_mat;
                    equals_key_active <= 1'b0;
                    equals_target_bit <= 8'hFF;
                    equals_force_shift <= 1'b0;
                end
            end else begin
                mapped_bit = ps2_to_hx20_bit(ps2_key[7:0], ps2_key[8]);
                if (mapped_bit != 8'd255) begin
                    // Set or clear the single mapped bit; all other bits hold.
                    if (ps2_key[9]) begin
                        kbd_matrix_raw <= kbd_matrix_raw | (80'd1 << mapped_bit);
                        release_mask = (80'd1 << mapped_bit);
                    end else begin
                        kbd_matrix_raw <= kbd_matrix_raw & ~(80'd1 << mapped_bit);
                    end
                end else begin
                end
                // else: unknown scancode – leave matrix unchanged
            end

        end
    end
end

// Feed the core the raw PS/2-derived matrix directly. Do not stretch released
// keys across extra scan windows; that suppression interferes with repeated
// identical keypresses.
wire [79:0] kbd_matrix = kbd_matrix_raw;

// DIP switch 4 of the HX-20 (column 3, row 9), ON: a TF-20 is connected, and
// BASIC loads Disk BASIC from it at its start.
wire        fd_on;
wire [79:0] core_key_matrix = kbd_matrix | {40'd0, fd_on, 39'd0} |
                              (80'h1 << 9) |
                              (80'h1 << 19) |
                              (80'h1 << 29);

reg ce_pix_div2 = 1'b0;
always @(posedge clk_sys or posedge ext_reset) begin
    if (ext_reset) ce_pix_div2 <= 1'b0;
    else ce_pix_div2 <= ~ce_pix_div2;
end

// 640 x 480 timing, counted in steps of two clocks. Each step is two pixels,
// so that the gaps between the dots of the LCDs can be drawn: 1280 x 480.
assign CLK_VIDEO = clk_sys;
assign CE_PIXEL  = 1'b1;

reg [9:0] hcnt = 10'd0;
reg [9:0] vcnt = 10'd0;

always @(posedge clk_sys or posedge ext_reset) begin
    if (ext_reset) begin
        hcnt <= 10'd0;
        vcnt <= 10'd0;
    end else if (ce_pix_div2) begin
        if (hcnt == 10'd799) begin
            hcnt <= 10'd0;
            if (vcnt == 10'd524) vcnt <= 10'd0;
            else vcnt <= vcnt + 10'd1;
        end else begin
            hcnt <= hcnt + 10'd1;
        end
    end
end

wire h_vis = (hcnt < 10'd640);
wire v_vis = (vcnt < 10'd480);
wire vis   = h_vis & v_vis;

// Video outputs are registered (see vga_out_q below) to keep the colour
// mux out of the framework's scanline path.
wire vga_hs_c = ~((hcnt >= 10'd656) && (hcnt < 10'd752));
wire vga_vs_c = ~((vcnt >= 10'd490) && (vcnt < 10'd492));
wire vga_de_c = vis;

// External display (OSD): it gets the picture from line 84 down, and the LCD
// moves above it at half its size.
wire ext_disp      = (status[5:4] == 2'd1) || (status[5:4] == 2'd2);
wire ext_disp_wide = (status[5:4] == 2'd2);

wire [9:0] LCD_X0 = ext_disp ? 10'd200 : 10'd80;
wire [9:0] LCD_Y0 = ext_disp ? 10'd8   : 10'd176;

wire       lcd_area;            // dots, in step with hcnt and vcnt
wire [6:0] lcd_x;
wire [5:0] lcd_y;
wire       lcd_px_on;
wire       lcd_area_q, lcd_px_on_q;
wire [1:0] lcd_gap0, lcd_gap1;
hx20_lcd_video lcd_video
(
    .clk(clk_sys),
    .ce_pix(ce_pix_div2),
    .hcnt(hcnt),
    .vcnt(vcnt),
    .half_size(ext_disp),
    .x0(LCD_X0),
    .y0(LCD_Y0),
    .dot_area(lcd_area),
    .dot_x(lcd_x),
    .dot_y(lcd_y),
    .dot_on(rom_boot_ready && !rom_boot_hold_active && lcd_px_on),
    .area(lcd_area_q),
    .on(lcd_px_on_q),
    .gap0(lcd_gap0),
    .gap1(lcd_gap1)
);
wire [15:0] cpu0_addr;
wire [7:0]  cpu0_dout;
wire        cpu0_rw;
wire [7:0]  ksc_out;
// The ROM scans columns with KSC = $FE, $FD, ... $7F, $FE, rescans while
// the result changes, and writes KSC = $00 after a stable scan.
reg  [7:0]  ksc_q = 8'hFF;
always @(posedge clk_sys) ksc_q <= ksc_out;
assign kbd_scan_done = (ksc_q == 8'hFE) && (ksc_out == 8'h00);
assign kbd_scan_start = (ksc_q == 8'h00) && (ksc_out == 8'hFE);
wire        piezo_out;

// On-screen ROM download HUD for MiSTer runtime loading.
reg        ioctl_download_d = 1'b0;
reg  [4:0] rom_loaded_ok = 5'b00000;
reg  [2:0] rom_session_slot = 3'd7;
reg [13:0] rom_session_count = 14'd0;
reg [31:0] rom_session_crc = 32'hFFFF_FFFF;
reg        rom_boot_kick_pending = 1'b0;
reg [24:0] rom_boot_kick_delay_ctr = 25'd0;
reg [22:0] rom_boot_kick_ctr = 23'd0;
reg        rom_boot_kick_active = 1'b0;
reg        rom_boot_hold_active = 1'b1;
reg [15:0] rom_ioctl_prev_index = 16'h0000;
reg        rom_ioctl_prev_valid = 1'b0;
// Runtime ROM loader mode switch:
// - 0: keep ioctl loader/state machine active.
// - 1: bypass runtime loader gating and boot from fixed embedded defaults.
localparam       ROM_EMBEDDED_BOOT = 1'b0;
// Keep runtime ROM loader active on MiSTer by default so autoload/manual
// transfers feed the actual core memories, and on-screen status reflects
// real transfer activity.
localparam       ROM_BOOT_FROM_INIT_FILES = 1'b0;
localparam       ROM_RUNTIME_LOADER_EN = !ROM_EMBEDDED_BOOT;
// Boot requires all ROM banks, including secondary CPU ROM4.
localparam [4:0] ROM_REQUIRED_MASK = 5'b11111;
wire             rom_boot_ready = ((rom_loaded_ok & ROM_REQUIRED_MASK) == ROM_REQUIRED_MASK);
localparam [22:0] ROM_BOOT_KICK_LEN = 23'd5_000_000; // ~100ms @ 50MHz
localparam [24:0] ROM_BOOT_KICK_PRE_DELAY = 25'd25_000_000; // ~500ms @ 50MHz
localparam [31:0] ROM_CRC0 = 32'h101C_B3E8;
localparam [31:0] ROM_CRC1 = 32'h26C2_03A1;
localparam [31:0] ROM_CRC2 = 32'h10D6_AE76;
localparam [31:0] ROM_CRC3 = 32'h4DE0_B4B6;
localparam [31:0] ROM_CRC4 = 32'hB36F_5B99;
// In embedded-boot mode, keep runtime loader/kick/reset machinery out of the
// CPU reset path so transient HPS download signalling cannot stall boot.
assign rom_boot_kick_reset = ROM_RUNTIME_LOADER_EN && rom_boot_kick_active;
// Keep bus/memory fabric running during ROM download; only CPUs are held.
assign core_reset = ext_reset | rom_boot_kick_reset;

function automatic [13:0] rom_expected_size(input [2:0] slot);
    begin
        case (slot)
            3'd0, 3'd1, 3'd2, 3'd3: rom_expected_size = 14'd8192;
            3'd4: rom_expected_size = 14'd4096;
            default: rom_expected_size = 14'd0;
        endcase
    end
endfunction

function automatic [31:0] rom_expected_crc(input [2:0] slot);
    begin
        case (slot)
            3'd0: rom_expected_crc = ROM_CRC0;
            3'd1: rom_expected_crc = ROM_CRC1;
            3'd2: rom_expected_crc = ROM_CRC2;
            3'd3: rom_expected_crc = ROM_CRC3;
            3'd4: rom_expected_crc = ROM_CRC4;
            default: rom_expected_crc = 32'h0000_0000;
        endcase
    end
endfunction

function automatic [31:0] crc32_next_byte(input [31:0] crc_in, input [7:0] data);
    reg [31:0] c;
    integer b;
    begin
        c = crc_in ^ {24'h000000, data};
        for (b = 0; b < 8; b = b + 1) begin
            if (c[0]) c = (c >> 1) ^ 32'hEDB8_8320;
            else c = (c >> 1);
        end
        crc32_next_byte = c;
    end
endfunction

function automatic [4:0] glyph5x7_row(input [7:0] ch, input [2:0] row);
    begin
        glyph5x7_row = 5'b00000;
        case (ch)
            "A": case (row) 0: glyph5x7_row=5'b01110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b11111; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b10001; default: ; endcase
            "B": case (row) 0: glyph5x7_row=5'b11110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b11110; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b11110; default: ; endcase
            "C": case (row) 0: glyph5x7_row=5'b01111; 1: glyph5x7_row=5'b10000; 2: glyph5x7_row=5'b10000; 3: glyph5x7_row=5'b10000; 4: glyph5x7_row=5'b10000; 5: glyph5x7_row=5'b10000; 6: glyph5x7_row=5'b01111; default: ; endcase
            "D": case (row) 0: glyph5x7_row=5'b11110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b10001; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b11110; default: ; endcase
            "E": case (row) 0: glyph5x7_row=5'b11111; 1: glyph5x7_row=5'b10000; 2: glyph5x7_row=5'b10000; 3: glyph5x7_row=5'b11110; 4: glyph5x7_row=5'b10000; 5: glyph5x7_row=5'b10000; 6: glyph5x7_row=5'b11111; default: ; endcase
            "F": case (row) 0: glyph5x7_row=5'b11111; 1: glyph5x7_row=5'b10000; 2: glyph5x7_row=5'b10000; 3: glyph5x7_row=5'b11110; 4: glyph5x7_row=5'b10000; 5: glyph5x7_row=5'b10000; 6: glyph5x7_row=5'b10000; default: ; endcase
            "G": case (row) 0: glyph5x7_row=5'b01111; 1: glyph5x7_row=5'b10000; 2: glyph5x7_row=5'b10000; 3: glyph5x7_row=5'b10111; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b01111; default: ; endcase
            "H": case (row) 0: glyph5x7_row=5'b10001; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b11111; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b10001; default: ; endcase
            "I": case (row) 0: glyph5x7_row=5'b11111; 1: glyph5x7_row=5'b00100; 2: glyph5x7_row=5'b00100; 3: glyph5x7_row=5'b00100; 4: glyph5x7_row=5'b00100; 5: glyph5x7_row=5'b00100; 6: glyph5x7_row=5'b11111; default: ; endcase
            "J": case (row) 0: glyph5x7_row=5'b00111; 1: glyph5x7_row=5'b00010; 2: glyph5x7_row=5'b00010; 3: glyph5x7_row=5'b00010; 4: glyph5x7_row=5'b10010; 5: glyph5x7_row=5'b10010; 6: glyph5x7_row=5'b01100; default: ; endcase
            "K": case (row) 0: glyph5x7_row=5'b10001; 1: glyph5x7_row=5'b10010; 2: glyph5x7_row=5'b10100; 3: glyph5x7_row=5'b11000; 4: glyph5x7_row=5'b10100; 5: glyph5x7_row=5'b10010; 6: glyph5x7_row=5'b10001; default: ; endcase
            "L": case (row) 0: glyph5x7_row=5'b10000; 1: glyph5x7_row=5'b10000; 2: glyph5x7_row=5'b10000; 3: glyph5x7_row=5'b10000; 4: glyph5x7_row=5'b10000; 5: glyph5x7_row=5'b10000; 6: glyph5x7_row=5'b11111; default: ; endcase
            "M": case (row) 0: glyph5x7_row=5'b10001; 1: glyph5x7_row=5'b11011; 2: glyph5x7_row=5'b10101; 3: glyph5x7_row=5'b10101; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b10001; default: ; endcase
            "N": case (row) 0: glyph5x7_row=5'b10001; 1: glyph5x7_row=5'b11001; 2: glyph5x7_row=5'b10101; 3: glyph5x7_row=5'b10011; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b10001; default: ; endcase
            "O": case (row) 0: glyph5x7_row=5'b01110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b10001; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b01110; default: ; endcase
            "P": case (row) 0: glyph5x7_row=5'b11110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b11110; 4: glyph5x7_row=5'b10000; 5: glyph5x7_row=5'b10000; 6: glyph5x7_row=5'b10000; default: ; endcase
            "Q": case (row) 0: glyph5x7_row=5'b01110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b10001; 4: glyph5x7_row=5'b10101; 5: glyph5x7_row=5'b10010; 6: glyph5x7_row=5'b01101; default: ; endcase
            "R": case (row) 0: glyph5x7_row=5'b11110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b11110; 4: glyph5x7_row=5'b10100; 5: glyph5x7_row=5'b10010; 6: glyph5x7_row=5'b10001; default: ; endcase
            "S": case (row) 0: glyph5x7_row=5'b01111; 1: glyph5x7_row=5'b10000; 2: glyph5x7_row=5'b10000; 3: glyph5x7_row=5'b01110; 4: glyph5x7_row=5'b00001; 5: glyph5x7_row=5'b00001; 6: glyph5x7_row=5'b11110; default: ; endcase
            "T": case (row) 0: glyph5x7_row=5'b11111; 1: glyph5x7_row=5'b00100; 2: glyph5x7_row=5'b00100; 3: glyph5x7_row=5'b00100; 4: glyph5x7_row=5'b00100; 5: glyph5x7_row=5'b00100; 6: glyph5x7_row=5'b00100; default: ; endcase
            "U": case (row) 0: glyph5x7_row=5'b10001; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b10001; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b01110; default: ; endcase
            "V": case (row) 0: glyph5x7_row=5'b10001; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b10001; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b01010; 6: glyph5x7_row=5'b00100; default: ; endcase
            "W": case (row) 0: glyph5x7_row=5'b10001; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b10101; 4: glyph5x7_row=5'b10101; 5: glyph5x7_row=5'b10101; 6: glyph5x7_row=5'b01010; default: ; endcase
            "X": case (row) 0: glyph5x7_row=5'b10001; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b01010; 3: glyph5x7_row=5'b00100; 4: glyph5x7_row=5'b01010; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b10001; default: ; endcase
            "Y": case (row) 0: glyph5x7_row=5'b10001; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b01010; 3: glyph5x7_row=5'b00100; 4: glyph5x7_row=5'b00100; 5: glyph5x7_row=5'b00100; 6: glyph5x7_row=5'b00100; default: ; endcase
            "Z": case (row) 0: glyph5x7_row=5'b11111; 1: glyph5x7_row=5'b00001; 2: glyph5x7_row=5'b00010; 3: glyph5x7_row=5'b00100; 4: glyph5x7_row=5'b01000; 5: glyph5x7_row=5'b10000; 6: glyph5x7_row=5'b11111; default: ; endcase
            "0": case (row) 0: glyph5x7_row=5'b01110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10011; 3: glyph5x7_row=5'b10101; 4: glyph5x7_row=5'b11001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b01110; default: ; endcase
            "1": case (row) 0: glyph5x7_row=5'b00100; 1: glyph5x7_row=5'b01100; 2: glyph5x7_row=5'b00100; 3: glyph5x7_row=5'b00100; 4: glyph5x7_row=5'b00100; 5: glyph5x7_row=5'b00100; 6: glyph5x7_row=5'b01110; default: ; endcase
            "2": case (row) 0: glyph5x7_row=5'b01110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b00001; 3: glyph5x7_row=5'b00010; 4: glyph5x7_row=5'b00100; 5: glyph5x7_row=5'b01000; 6: glyph5x7_row=5'b11111; default: ; endcase
            "3": case (row) 0: glyph5x7_row=5'b11110; 1: glyph5x7_row=5'b00001; 2: glyph5x7_row=5'b00001; 3: glyph5x7_row=5'b01110; 4: glyph5x7_row=5'b00001; 5: glyph5x7_row=5'b00001; 6: glyph5x7_row=5'b11110; default: ; endcase
            "4": case (row) 0: glyph5x7_row=5'b00010; 1: glyph5x7_row=5'b00110; 2: glyph5x7_row=5'b01010; 3: glyph5x7_row=5'b10010; 4: glyph5x7_row=5'b11111; 5: glyph5x7_row=5'b00010; 6: glyph5x7_row=5'b00010; default: ; endcase
            "5": case (row) 0: glyph5x7_row=5'b11111; 1: glyph5x7_row=5'b10000; 2: glyph5x7_row=5'b10000; 3: glyph5x7_row=5'b11110; 4: glyph5x7_row=5'b00001; 5: glyph5x7_row=5'b00001; 6: glyph5x7_row=5'b11110; default: ; endcase
            "6": case (row) 0: glyph5x7_row=5'b01110; 1: glyph5x7_row=5'b10000; 2: glyph5x7_row=5'b10000; 3: glyph5x7_row=5'b11110; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b01110; default: ; endcase
            "7": case (row) 0: glyph5x7_row=5'b11111; 1: glyph5x7_row=5'b00001; 2: glyph5x7_row=5'b00010; 3: glyph5x7_row=5'b00100; 4: glyph5x7_row=5'b01000; 5: glyph5x7_row=5'b01000; 6: glyph5x7_row=5'b01000; default: ; endcase
            "8": case (row) 0: glyph5x7_row=5'b01110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b01110; 4: glyph5x7_row=5'b10001; 5: glyph5x7_row=5'b10001; 6: glyph5x7_row=5'b01110; default: ; endcase
            "9": case (row) 0: glyph5x7_row=5'b01110; 1: glyph5x7_row=5'b10001; 2: glyph5x7_row=5'b10001; 3: glyph5x7_row=5'b01111; 4: glyph5x7_row=5'b00001; 5: glyph5x7_row=5'b00001; 6: glyph5x7_row=5'b01110; default: ; endcase
            "-": case (row) 3: glyph5x7_row=5'b11111; default: ; endcase
            ":": case (row) 1,5: glyph5x7_row=5'b00100; default: ; endcase
            "/": case (row) 0: glyph5x7_row=5'b00001; 1,2: glyph5x7_row=5'b00010; 3: glyph5x7_row=5'b00100; 4,5: glyph5x7_row=5'b01000; 6: glyph5x7_row=5'b10000; default: ; endcase
            default: glyph5x7_row = 5'b00000;
        endcase
    end
endfunction

// The ROM-load state must survive core resets: MiSTer sends boot0.rom and
// boot1.rom right at core start, around its own reset pulses, and a reset
// does not unload the ROMs. Only a power-up (FPGA configuration) clears it.
reg [3:0] rom_por_ctr = 4'd0;
wire      rom_por = (rom_por_ctr != 4'hF);
always @(posedge clk_sys) if (rom_por) rom_por_ctr <= rom_por_ctr + 4'd1;

always @(posedge clk_sys or posedge rom_por) begin
    reg [4:0] loaded_next;
    reg       finished_ok;
    reg       session_size_ok;
    reg       session_crc_ok;
    reg [2:0] start_slot;
    reg       start_event;
    reg [2:0] write_slot;
    reg [13:0] write_count_base;
    reg [31:0] write_crc_base;
    reg [13:0] expected_size;
    reg [31:0] expected_crc;
    reg       ioctl_index_change;
    reg       session_boundary;
    if (rom_por) begin
        ioctl_download_d <= 1'b0;
        rom_loaded_ok <= (ROM_EMBEDDED_BOOT || ROM_BOOT_FROM_INIT_FILES) ? ROM_REQUIRED_MASK : 5'b00000;
        rom_session_slot <= 3'd7;
        rom_session_count <= 14'd0;
        rom_session_crc <= 32'hFFFF_FFFF;
        rom_boot_kick_pending <= 1'b0;
        rom_boot_kick_delay_ctr <= 25'd0;
        rom_boot_hold_active <= (ROM_EMBEDDED_BOOT || ROM_BOOT_FROM_INIT_FILES) ? 1'b0 : 1'b1;
        rom_boot_kick_issued <= (ROM_EMBEDDED_BOOT || ROM_BOOT_FROM_INIT_FILES) ? 1'b1 : 1'b0;
        rom_boot_kick_ctr <= 23'd0;
        rom_boot_kick_active <= 1'b0;
        rom_ioctl_prev_index <= 16'h0000;
        rom_ioctl_prev_valid <= 1'b0;
    end else begin
        loaded_next = rom_loaded_ok;
        finished_ok = 1'b0;
        session_size_ok = 1'b0;
        session_crc_ok = 1'b0;
        ioctl_index_change = ROM_RUNTIME_LOADER_EN && ioctl_download && ioctl_wr && rom_ioctl_prev_valid &&
                     (rom_slot_from_ioctl(ioctl_index) != rom_slot_from_ioctl(rom_ioctl_prev_index));
        session_boundary = ioctl_session_start || ioctl_index_change;
        start_slot = rom_slot_from_ioctl(ioctl_index);
        start_event = ROM_RUNTIME_LOADER_EN && ioctl_download && ioctl_wr &&
                  (!ioctl_download_d || session_boundary || (rom_session_slot == 3'd7));
        write_slot = rom_session_slot;
        write_count_base = rom_session_count;
        write_crc_base = rom_session_crc;
        ioctl_download_d <= ioctl_download;

        if (rom_boot_kick_active) begin
            if (rom_boot_kick_ctr > 23'd1) begin
                rom_boot_kick_ctr <= rom_boot_kick_ctr - 23'd1;
            end else begin
                rom_boot_kick_ctr <= 23'd0;
                rom_boot_kick_active <= 1'b0;
            end
        end

        // Startup hold: keep counting down for telemetry, but do not fail-open.
        // CPUs are released only after all required ROM slots pass validation.

        if (rom_boot_kick_pending && !ioctl_download && !rom_boot_kick_active) begin
            if (rom_boot_kick_delay_ctr != 25'd0) begin
                rom_boot_kick_delay_ctr <= rom_boot_kick_delay_ctr - 25'd1;
            end else begin
                rom_boot_kick_ctr <= ROM_BOOT_KICK_LEN;
                rom_boot_kick_active <= 1'b1;
                rom_boot_kick_pending <= 1'b0;
                rom_boot_kick_issued <= 1'b1;
            end
        end

        // Keep the CPUs held until the delayed boot kick has either been
        // skipped or fully completed. Releasing early lets the machine start
        // executing for the pre-delay window and then get reset again.
        if (rom_boot_hold_active && rom_boot_ready &&
            !ioctl_download && !rom_boot_kick_pending && !rom_boot_kick_active) begin
            rom_boot_hold_active <= 1'b0;
        end

        if (start_event) begin
            rom_session_slot <= start_slot;
            rom_session_count <= 14'd0;
            rom_session_crc <= 32'hFFFF_FFFF;
            if (start_slot != 3'd7) begin
                rom_boot_hold_active <= 1'b1;
                case (start_slot)
                    3'd0: begin rom_loaded_ok[0] <= 1'b0; ; end
                    3'd1: begin rom_loaded_ok[1] <= 1'b0; ; end
                    3'd2: begin rom_loaded_ok[2] <= 1'b0; ; end
                    3'd3: begin rom_loaded_ok[3] <= 1'b0; ; end
                    3'd4: begin rom_loaded_ok[4] <= 1'b0; ; end
                    default: begin
                    end
                endcase
                // A new transfer of a primary ROM invalidates boot qualification.
                // Optional secondary ROM slot (4) may be refreshed without forcing reboot.
                if (start_slot < 3'd4) begin
                    rom_boot_kick_issued <= 1'b0;
                    rom_boot_kick_pending <= 1'b0;
                    rom_boot_kick_delay_ctr <= 25'd0;
                    rom_boot_kick_ctr <= 23'd0;
                    rom_boot_kick_active <= 1'b0;
                end
            end
        end

        if (ioctl_download && ioctl_wr) begin
            write_slot = start_event ? start_slot : rom_session_slot;
            write_count_base = start_event ? 14'd0 : rom_session_count;
            write_crc_base = start_event ? 32'hFFFF_FFFF : rom_session_crc;
            if (write_slot != 3'd7) begin
                if (write_count_base != 14'h3FFF) rom_session_count <= write_count_base + 14'd1;
                rom_session_crc <= crc32_next_byte(write_crc_base, ioctl_dout);
            end
        end

        if ((!ioctl_download && ioctl_download_d) ||
            (session_boundary && (rom_session_slot != 3'd7) && (rom_session_count != 14'd0))) begin
            expected_size = rom_expected_size(rom_session_slot);
            expected_crc = rom_expected_crc(rom_session_slot);
            session_size_ok = (expected_size != 14'd0) && (rom_session_count == expected_size);
            session_crc_ok = ((rom_session_crc ^ 32'hFFFF_FFFF) == expected_crc);
            case (rom_session_slot)
                3'd0: begin
                    if (session_size_ok && session_crc_ok) begin loaded_next[0] = 1'b1; finished_ok = 1'b1; end
                end
                3'd1: begin
                    if (session_size_ok && session_crc_ok) begin loaded_next[1] = 1'b1; finished_ok = 1'b1; end
                end
                3'd2: begin
                    if (session_size_ok && session_crc_ok) begin loaded_next[2] = 1'b1; finished_ok = 1'b1; end
                end
                3'd3: begin
                    if (session_size_ok && session_crc_ok) begin loaded_next[3] = 1'b1; finished_ok = 1'b1; end
                end
                3'd4: begin
                    if (session_size_ok && session_crc_ok) begin loaded_next[4] = 1'b1; finished_ok = 1'b1; end
                end
                default: begin
                end
            endcase

            rom_loaded_ok <= loaded_next;

            if (finished_ok &&
                ((loaded_next & ROM_REQUIRED_MASK) == ROM_REQUIRED_MASK) &&
                !rom_boot_kick_issued &&
                !rom_boot_kick_pending &&
                !rom_boot_kick_active) begin
                rom_boot_kick_pending <= 1'b1;
                rom_boot_kick_delay_ctr <= ROM_BOOT_KICK_PRE_DELAY;
            end

            // At a slot boundary inside one download (boot0.rom holds four
            // ROMs) the next slot's session starts in this same cycle.
            if (!start_event) begin
                rom_session_slot <= 3'd7;
                rom_session_count <= 14'd0;
                rom_session_crc <= 32'hFFFF_FFFF;
            end
        end

        if (ioctl_download && ioctl_wr) begin
            rom_ioctl_prev_index <= ioctl_index;
            rom_ioctl_prev_valid <= 1'b1;
        end else if (!ioctl_download) begin
            rom_ioctl_prev_valid <= 1'b0;
        end

    end
end

localparam [9:0] ROM_STAT_X0 = 10'd536;
localparam [9:0] ROM_STAT_Y0 = 10'd16;
localparam [9:0] ROM_STAT_W  = 10'd96;
localparam [9:0] ROM_STAT_H  = 10'd16;
wire rom_stat_area = vis &&
                     (hcnt >= ROM_STAT_X0) && (hcnt < (ROM_STAT_X0 + ROM_STAT_W)) &&
                     (vcnt >= ROM_STAT_Y0) && (vcnt < (ROM_STAT_Y0 + ROM_STAT_H));
wire [9:0] rom_stat_dx = hcnt - ROM_STAT_X0;
wire [9:0] rom_stat_dy = vcnt - ROM_STAT_Y0;
wire rom_stat_b0 = rom_stat_area && (rom_stat_dx < 10'd16);
wire rom_stat_b1 = rom_stat_area && (rom_stat_dx >= 10'd20) && (rom_stat_dx < 10'd36);
wire rom_stat_b2 = rom_stat_area && (rom_stat_dx >= 10'd40) && (rom_stat_dx < 10'd56);
wire rom_stat_b3 = rom_stat_area && (rom_stat_dx >= 10'd60) && (rom_stat_dx < 10'd76);
wire rom_stat_b4 = rom_stat_area && (rom_stat_dx >= 10'd80) && (rom_stat_dx < 10'd96);
wire rom_stat_on = rom_stat_b0 || rom_stat_b1 || rom_stat_b2 || rom_stat_b3 || rom_stat_b4;
wire rom_stat_border = (rom_stat_b0 && ((rom_stat_dx == 10'd0)  || (rom_stat_dx == 10'd15) || (rom_stat_dy == 10'd0) || (rom_stat_dy == 10'd15))) ||
                       (rom_stat_b1 && ((rom_stat_dx == 10'd20) || (rom_stat_dx == 10'd35) || (rom_stat_dy == 10'd0) || (rom_stat_dy == 10'd15))) ||
                       (rom_stat_b2 && ((rom_stat_dx == 10'd40) || (rom_stat_dx == 10'd55) || (rom_stat_dy == 10'd0) || (rom_stat_dy == 10'd15))) ||
                       (rom_stat_b3 && ((rom_stat_dx == 10'd60) || (rom_stat_dx == 10'd75) || (rom_stat_dy == 10'd0) || (rom_stat_dy == 10'd15))) ||
                       (rom_stat_b4 && ((rom_stat_dx == 10'd80) || (rom_stat_dx == 10'd95) || (rom_stat_dy == 10'd0) || (rom_stat_dy == 10'd15)));

localparam [9:0] CPU_IND_Y0 = 10'd16;
localparam [9:0] CPU_IND_H = 10'd10;  // border + 8px + border

// Two tape rows: CAS1 (external cassette) on top, CAS0 (microcassette)
// below.  Each row has a status strip and, when its deck is mounted, a
// counter box.  The row being drawn selects which deck's signals are used.
localparam [9:0] TAPE_ROW0_Y0 = CPU_IND_Y0;                       // CAS1
localparam [9:0] TAPE_ROW1_Y0 = CPU_IND_Y0 + CPU_IND_H + 10'd4;   // CAS0
wire tape_in_row0 = (vcnt >= TAPE_ROW0_Y0) && (vcnt < (TAPE_ROW0_Y0 + CPU_IND_H));
wire tape_in_row1 = (vcnt >= TAPE_ROW1_Y0) && (vcnt < (TAPE_ROW1_Y0 + CPU_IND_H));
wire tape_in_rows = tape_in_row0 || tape_in_row1;
wire d_cas0 = tape_in_row1;
wire [9:0] tape_row_dy = vcnt - (d_cas0 ? TAPE_ROW1_Y0 : TAPE_ROW0_Y0);

wire        d_tape_mounted     = d_cas0 ? cas0_mounted     : tape_mounted;
wire  [3:0] d_tape_state       = d_cas0 ? cas0_state       : tape_state;
wire [15:0] d_tape_counter_bcd = d_cas0 ? cas0_counter_bcd : tape_counter_bcd;
wire [15:0] d_tape_total_bcd   = d_cas0 ? cas0_total_bcd   : tape_total_bcd;
wire        d_tape_recording   = d_cas0 ? cas0_recording   : tape_recording;
wire        d_tape_motor       = d_cas0 ? cas0_motor       : tape_motor;
wire        d_tape_level       = d_cas0 ? cas0_level       : tape_level;
wire        d_tape_sd_rd       = d_cas0 ? cas0_sd_rd       : tape_sd_rd;
wire        d_tape_blk_dbg     = d_cas0 ? cas0_blk_dbg     : tape_blk_dbg;

// TAPCNT: the ROM keeps the microcassette counter at master RAM $0203/$0204
// (high byte first).  Mirror it by watching master CPU writes there, and
// convert it to sign + 5 decimal digits with a free-running double-dabble.
reg  [15:0] tapcnt = 16'd0;
always @(posedge clk_sys) begin
    if (!cpu0_rw) begin
        if (cpu0_addr == 16'h0203) tapcnt[15:8] <= cpu0_dout;
        if (cpu0_addr == 16'h0204) tapcnt[7:0]  <= cpu0_dout;
    end
end
reg  [15:0] tapcnt_bin = 16'd0;
reg  [19:0] tapcnt_acc = 20'd0;
reg  [4:0]  tapcnt_step = 5'd0;
reg         tapcnt_neg_w = 1'b0;
reg         tapcnt_neg = 1'b0;
reg  [19:0] tapcnt_bcd = 20'd0;
always @(posedge clk_sys) begin : tapcnt_dd
    reg [19:0] t;
    if (tapcnt_step == 5'd0) begin
        tapcnt_neg_w <= tapcnt[15];
        tapcnt_bin   <= tapcnt[15] ? (16'd0 - tapcnt) : tapcnt;
        tapcnt_acc   <= 20'd0;
        tapcnt_step  <= 5'd1;
    end else if (tapcnt_step <= 5'd16) begin
        t = tapcnt_acc;
        if (t[3:0]   >= 4'd5) t[3:0]   = t[3:0]   + 4'd3;
        if (t[7:4]   >= 4'd5) t[7:4]   = t[7:4]   + 4'd3;
        if (t[11:8]  >= 4'd5) t[11:8]  = t[11:8]  + 4'd3;
        if (t[15:12] >= 4'd5) t[15:12] = t[15:12] + 4'd3;
        if (t[19:16] >= 4'd5) t[19:16] = t[19:16] + 4'd3;
        tapcnt_acc  <= {t[18:0], tapcnt_bin[15]};
        tapcnt_bin  <= {tapcnt_bin[14:0], 1'b0};
        tapcnt_step <= tapcnt_step + 5'd1;
    end else begin
        tapcnt_bcd  <= tapcnt_acc;
        tapcnt_neg  <= tapcnt_neg_w;
        tapcnt_step <= 5'd0;
    end
end

// Tape status strip: [state][motor][level][sd req][block toggle]
localparam [9:0] TAPE_IND_X0 = 10'd16;
localparam [9:0] TAPE_IND_W  = 10'd52;   // border + 5 x (8px + 2px gap)
wire tape_ind_area = vis && tape_in_rows &&
                     (hcnt >= TAPE_IND_X0) && (hcnt < (TAPE_IND_X0 + TAPE_IND_W));
wire [9:0] tape_ind_dx = hcnt - TAPE_IND_X0;
wire [9:0] tape_ind_dy = tape_row_dy;
wire tape_ind_border = tape_ind_area &&
                       ((tape_ind_dx == 10'd0) || (tape_ind_dx == (TAPE_IND_W - 10'd1)) ||
                        (tape_ind_dy == 10'd0) || (tape_ind_dy == (CPU_IND_H - 10'd1)));
wire [9:0] tape_ind_rel = tape_ind_dx - 10'd1;
wire [2:0] tape_ind_slot = (tape_ind_rel < 10'd10) ? 3'd0 :
                           (tape_ind_rel < 10'd20) ? 3'd1 :
                           (tape_ind_rel < 10'd30) ? 3'd2 :
                           (tape_ind_rel < 10'd40) ? 3'd3 :
                           (tape_ind_rel < 10'd50) ? 3'd4 : 3'd7;
wire tape_ind_light = tape_ind_area && !tape_ind_border &&
                      (tape_ind_dy >= 10'd1) && (tape_ind_dy <= 10'd8) &&
                      (((tape_ind_rel < 10'd50) ? (tape_ind_rel - {7'd0, tape_ind_slot} * 10'd10) : 10'd9) < 10'd8);
// Counter box right of the strip, 5x7 glyphs in 6px cells, 1px border:
//   CAS1: "C1 MM:SS/MM:SS"            played time / WAV length
//   CAS0: "C0 MM:SS T-00000 SMBCXX"   played time, TAPCNT, and debug:
//         drive state, M(ounted), bit count, command count, last command
localparam [9:0] TAPE_CNT_X0 = TAPE_IND_X0 + TAPE_IND_W + 10'd4;
localparam [9:0] TAPE_CNT_W1 = 10'd87;   // 14 chars: border + pad + 14 x 6px + border
localparam [9:0] TAPE_CNT_W0 = 10'd99;   // 16 chars
wire [9:0] tape_cnt_w = d_cas0 ? TAPE_CNT_W0 : TAPE_CNT_W1;
wire tape_cnt_area = vis && tape_in_rows && d_tape_mounted &&
                     (hcnt >= TAPE_CNT_X0) && (hcnt < (TAPE_CNT_X0 + tape_cnt_w));
wire [9:0] tape_cnt_dx = hcnt - TAPE_CNT_X0;
wire [9:0] tape_cnt_dy = tape_row_dy;
wire tape_cnt_border = tape_cnt_area &&
                       ((tape_cnt_dx == 10'd0) || (tape_cnt_dx == (tape_cnt_w - 10'd1)) ||
                        (tape_cnt_dy == 10'd0) || (tape_cnt_dy == (CPU_IND_H - 10'd1)));
wire [9:0] tape_cnt_rel = tape_cnt_dx - 10'd2;   // 1px border + 1px pad
// Character slot (6 px cells) and pixel within the cell, stepped along with
// hcnt instead of dividing by 6 in the pixel path (timing).
reg  [4:0] tape_cnt_slot_r = 5'd31;
reg  [2:0] tape_cnt_px = 3'd0;
always @(posedge clk_sys) begin
    if (ce_pix_div2) begin
        // values for the hcnt that becomes current at this edge
        if (hcnt == TAPE_CNT_X0 + 10'd1) begin          // next hcnt = first cell pixel
            tape_cnt_slot_r <= 5'd0;
            tape_cnt_px     <= 3'd0;
        end else if (tape_cnt_px == 3'd5) begin
            tape_cnt_px     <= 3'd0;
            if (tape_cnt_slot_r != 5'd31) tape_cnt_slot_r <= tape_cnt_slot_r + 5'd1;
        end else begin
            tape_cnt_px <= tape_cnt_px + 3'd1;
        end
    end
end
wire [4:0] tape_cnt_slot = (tape_cnt_rel < (tape_cnt_w - 10'd3)) ? tape_cnt_slot_r : 5'd31;
reg  [7:0] tape_cnt_ch;  // slot 31 = padding
always @(*) begin
    tape_cnt_ch = " ";
    case (tape_cnt_slot)
        5'd0:  tape_cnt_ch = "C";
        5'd1:  tape_cnt_ch = d_cas0 ? "0" : "1";
        5'd3:  tape_cnt_ch = 8'h30 + {4'd0, d_tape_counter_bcd[15:12]};
        5'd4:  tape_cnt_ch = 8'h30 + {4'd0, d_tape_counter_bcd[11:8]};
        5'd5:  tape_cnt_ch = ":";
        5'd6:  tape_cnt_ch = 8'h30 + {4'd0, d_tape_counter_bcd[7:4]};
        5'd7:  tape_cnt_ch = 8'h30 + {4'd0, d_tape_counter_bcd[3:0]};
        5'd8:  tape_cnt_ch = d_cas0 ? " " : "/";
        5'd9:  tape_cnt_ch = d_cas0 ? "T" : 8'h30 + {4'd0, d_tape_total_bcd[15:12]};
        5'd10: tape_cnt_ch = d_cas0 ? (tapcnt_neg ? "-" : " ") : 8'h30 + {4'd0, d_tape_total_bcd[11:8]};
        5'd11: tape_cnt_ch = d_cas0 ? 8'h30 + {4'd0, tapcnt_bcd[19:16]} : ":";
        5'd12: tape_cnt_ch = d_cas0 ? 8'h30 + {4'd0, tapcnt_bcd[15:12]} : 8'h30 + {4'd0, d_tape_total_bcd[7:4]};
        5'd13: tape_cnt_ch = d_cas0 ? 8'h30 + {4'd0, tapcnt_bcd[11:8]}  : 8'h30 + {4'd0, d_tape_total_bcd[3:0]};
        5'd14: tape_cnt_ch = 8'h30 + {4'd0, tapcnt_bcd[7:4]};
        5'd15: tape_cnt_ch = 8'h30 + {4'd0, tapcnt_bcd[3:0]};
        default: tape_cnt_ch = " ";
    endcase
end
wire [4:0] tape_cnt_row = glyph5x7_row(tape_cnt_ch, tape_cnt_dy[2:0] - 3'd1);
wire tape_cnt_fg = tape_cnt_area && !tape_cnt_border && (tape_cnt_slot != 5'd31) &&
                   (tape_cnt_dy >= 10'd1) && (tape_cnt_dy <= 10'd7) &&
                   (tape_cnt_px < 3'd5) && tape_cnt_row[3'd4 - tape_cnt_px];

reg [23:0] tape_ind_rgb;
always @(*) begin
    tape_ind_rgb = 24'h080C16;
    if (tape_ind_border) tape_ind_rgb = 24'h90B0D0;
    else if (tape_ind_light) begin
        case (tape_ind_slot)
            3'd0: case (d_tape_state)
                      4'd0: tape_ind_rgb = 24'h404040;  // no tape
                      4'd1, 4'd2: tape_ind_rgb = 24'hE0E020; // reading header
                      4'd3: tape_ind_rgb = 24'h20E040;  // playing
                      4'd4: tape_ind_rgb = 24'h4080FF;  // end of tape
                      4'd5: tape_ind_rgb = 24'hE02020;  // header error
                      default: tape_ind_rgb = 24'hFF9020; // restarting
                  endcase
            3'd1: tape_ind_rgb = d_tape_recording ? 24'hE02020 :          // red: recording
                                 d_tape_motor     ? 24'h20E040 : 24'h202020;
            3'd2: tape_ind_rgb = d_tape_level ? 24'hF0F0F0 : 24'h000000;
            3'd3: tape_ind_rgb = d_tape_sd_rd ? 24'hE0E020 : 24'h202020;
            3'd4: tape_ind_rgb = d_tape_blk_dbg ? 24'h20E0E0 : 24'h202020;
            default: ;
        endcase
    end
end

HX20_top_mister core (
    .tape_mounted(tape_mounted),
    .tape_inserted(tape_inserted),
    .tape_level(tape_level),
    .tape_rate(tape_rate),
    .tape_step(tape_step),
    .tape_motor(tape_motor),
    .tape_out(tape_out),
    .tape_out_en(tape_out_en),
    .cas0_active(cas0_mounted),
    .cas0_p20(~cas0_level),      // read data is inverted relative to OLVL
    .cas0_p40(cas0_p40),
    .cas0_p46(cas0_p46),
    .cas0_mi1(cas0_mi1),
    .slave_cycles(slave_cycles),
    .slave_p4(slave_p4),
    .slave_p21(slave_p21),
    .clk(clk_sys),
    .reset(core_reset),
    .cpu_reset_req(cpu_reset_req),
    // Boot from synthesis init ROMs is now authoritative; keep runtime
    // loader hold-state from stalling CPUs if an autoload session mis-decoded.
    .boot_hold((ROM_RUNTIME_LOADER_EN && rom_boot_hold_active) || bk_hold),
    .host_key_matrix(core_key_matrix),
    .host_keyboard_enable(1'b1),
    .host_rtc(hps_rtc),
    .exp_ram(~status[2]),        // on by default
    .bk_addr(bk_addr),
    .bk_we(bk_we),
    .bk_wdata(bk_wdata),
    .bk_rdata(bk_rdata),
    .ioctl_download(ROM_RUNTIME_LOADER_EN ? ioctl_download : 1'b0),
    .ioctl_index(ioctl_index),
    .ioctl_wr(ROM_RUNTIME_LOADER_EN ? ioctl_wr : 1'b0),
    .ioctl_addr(ioctl_addr),
    .ioctl_dout(ioctl_dout),
    .lcd_pix_x(lcd_x),
    .lcd_pix_y(lcd_y),
    .lcd_pix_on(lcd_px_on),
    .ser_txd(ser_txd),
    .ser_rxd(ser_rxd),
    .ser_ce_16x(ser_ce_16x),
    .cpu0_addr(cpu0_addr),
    .cpu0_dout(cpu0_dout),
    .cpu0_rw(cpu0_rw),
    .ksc_out(ksc_out),
    .piezo_out(piezo_out)
);

// External display on the high-speed serial connector. Its characters are
// the HX-20's own: the module keeps a copy of ROM $F800-$FFFF (slot 0,
// $E000-$FFFF) as MiSTer loads it.
wire       ser_txd, ser_ce_16x;
wire       disp_txd, fd_txd;
wire       ser_rxd = disp_txd & fd_txd;    // both share the HX-20's input
wire       ext_area, ext_on, ext_col;
wire [2:0] ext_code;
wire [1:0] ext_gap0, ext_gap1;
hx20_display display
(
    .clk(clk_sys),
    .reset(core_reset),
    .ce_16x(ser_ce_16x),
    .enable(ext_disp),
    .wide(ext_disp_wide),
    .rxd(ser_txd),
    .txd(disp_txd),
    .rom_wr(ioctl_wr && (ioctl_index[2:0] == 3'd0) && (ioctl_addr[12:11] == 2'b11)),
    .rom_addr(ioctl_addr[10:0]),
    .rom_data(ioctl_dout),
    .rom_ready(rom_loaded_ok[0]),
    .ce_pix(ce_pix_div2),
    .hcnt(hcnt),
    .vcnt(vcnt),
    .vid_area(ext_area),
    .vid_on(ext_on),
    .vid_col(ext_col),
    .vid_code(ext_code),
    .vid_gap0(ext_gap0),
    .vid_gap1(ext_gap1)
);

// TF-20 floppy unit, on the same connector. It has its own power switch (the
// OSD option) and keeps running when the HX-20 is reset. Without its boot
// ROM it stays off.
wire       fd_rom_wr = hps_ioctl_wr && (hps_ioctl_index[7:0] == 8'hC0) && (hps_ioctl_addr[26:11] == 16'd0);
reg        fd_rom_ok = 1'b0;
always @(posedge clk_sys) if (fd_rom_wr && (&hps_ioctl_addr[10:0])) fd_rom_ok <= 1'b1;
assign     fd_on = status[7] && fd_rom_ok;
tf20 #(.CLK_KHZ(50_000)) floppy
(
    .clk(clk_sys),
    .reset(RESET || !fd_on),
    .ce_16x(ser_ce_16x),
    .rxd(ser_txd),
    .txd(fd_txd),
    .rom_wr(fd_rom_wr),
    .rom_addr(hps_ioctl_addr[10:0]),
    .rom_data(hps_ioctl_dout),
    .img_mounted(img_mounted_v[4:3]),
    .img_readonly(img_readonly),
    .img_size(img_size),
    .sd_lba(fd_sd_lba),
    .sd_blk_cnt(fd_sd_blk_cnt),
    .sd_rd(fd_sd_rd),
    .sd_wr(fd_sd_wr),
    .sd_ack(sd_ack_v[4:3]),
    .sd_buff_addr(sd_buff_addr),
    .sd_buff_dout(sd_buff_dout),
    .sd_buff_din(fd_sd_buff_din),
    .sd_buff_wr(sd_buff_wr),
    .busy(fd_busy)
);

reg [7:0] vga_r;
reg [7:0] vga_g;
reg [7:0] vga_b;

// The two LCDs never overlap and share their colours. ce_pix_div2 is 0 in the
// first clock of a step, its left half.
wire        lcd_ext = ext_disp && ext_area;
wire [23:0] lcd_rgb;
hx20_lcd_colour lcd_colour
(
    .on(lcd_ext ? ext_on : lcd_px_on_q),
    .gap(ce_pix_div2 ? (lcd_ext ? ext_gap1 : lcd_gap1) : (lcd_ext ? ext_gap0 : lcd_gap0)),
    .rgb(lcd_rgb)
);

// Sample CPU PC into the video clock domain to avoid long half-cycle paths
// from the CPU's negedge register bank into the scaler pipeline.


always @(*) begin
    if (!vis) begin
        vga_r = 8'h00;
        vga_g = 8'h00;
        vga_b = 8'h00;
    end else if (rom_stat_on) begin
        if (rom_stat_border) begin
            vga_r = 8'hF0;
            vga_g = 8'hF0;
            vga_b = 8'hF0;
        end else if (rom_stat_b0) begin
            if (rom_loaded_ok[0]) begin vga_r = 8'hFF; vga_g = 8'h70; vga_b = 8'h50; end
            else begin vga_r = 8'h30; vga_g = 8'h10; vga_b = 8'h10; end
        end else if (rom_stat_b1) begin
            if (rom_loaded_ok[1]) begin vga_r = 8'hFF; vga_g = 8'hB0; vga_b = 8'h40; end
            else begin vga_r = 8'h30; vga_g = 8'h20; vga_b = 8'h10; end
        end else if (rom_stat_b2) begin
            if (rom_loaded_ok[2]) begin vga_r = 8'hE0; vga_g = 8'hE0; vga_b = 8'h50; end
            else begin vga_r = 8'h28; vga_g = 8'h28; vga_b = 8'h10; end
        end else if (rom_stat_b3) begin
            if (rom_loaded_ok[3]) begin vga_r = 8'h60; vga_g = 8'hD0; vga_b = 8'hFF; end
            else begin vga_r = 8'h10; vga_g = 8'h20; vga_b = 8'h30; end
        end else begin
            if (rom_loaded_ok[4]) begin vga_r = 8'hC0; vga_g = 8'h90; vga_b = 8'hFF; end
            else begin vga_r = 8'h20; vga_g = 8'h18; vga_b = 8'h30; end
        end
    end else if (tape_cnt_area) begin
        if (tape_cnt_border) begin
            vga_r = 8'h90; vga_g = 8'hB0; vga_b = 8'hD0;
        end else if (tape_cnt_fg) begin
            vga_r = 8'hF8; vga_g = 8'hF8; vga_b = 8'hE8;
        end else begin
            vga_r = 8'h08; vga_g = 8'h0C; vga_b = 8'h16;
        end
    end else if (tape_ind_area) begin
        vga_r = tape_ind_rgb[23:16];
        vga_g = tape_ind_rgb[15:8];
        vga_b = tape_ind_rgb[7:0];
    end else if (ext_disp && ext_area) begin
        // The look of the LCD; in colour graphics the colours of the MC6847.
        if (!ext_col) {vga_r, vga_g, vga_b} = lcd_rgb;
        else case (ext_code)
            3'd0: {vga_r, vga_g, vga_b} = 24'h07FF00;   // set 0: green
            3'd1: {vga_r, vga_g, vga_b} = 24'hFFFF00;   //        yellow
            3'd2: {vga_r, vga_g, vga_b} = 24'h3B08FF;   //        blue
            3'd3: {vga_r, vga_g, vga_b} = 24'hCC003B;   //        red
            3'd4: {vga_r, vga_g, vga_b} = 24'hFFFFFF;   // set 1: white
            3'd5: {vga_r, vga_g, vga_b} = 24'h07E399;   //        cyan
            3'd6: {vga_r, vga_g, vga_b} = 24'hFF1CFF;   //        magenta
            3'd7: {vga_r, vga_g, vga_b} = 24'hFF8100;   //        orange
        endcase
    end else if (lcd_area_q) begin
        {vga_r, vga_g, vga_b} = lcd_rgb;
    end else begin
        vga_r = 8'h00;
        vga_g = 8'h06;
        vga_b = 8'h0C;
    end
end

// One register stage for colour and syncs alike.
reg [7:0] vga_r_q, vga_g_q, vga_b_q;
reg       vga_hs_q, vga_vs_q, vga_de_q;
always @(posedge clk_sys) begin
    vga_r_q  <= vga_r;
    vga_g_q  <= vga_g;
    vga_b_q  <= vga_b;
    vga_hs_q <= vga_hs_c;
    vga_vs_q <= vga_vs_c;
    vga_de_q <= vga_de_c;
end
assign VGA_R  = vga_r_q;
assign VGA_G  = vga_g_q;
assign VGA_B  = vga_b_q;
assign VGA_HS = vga_hs_q;
assign VGA_VS = vga_vs_q;
assign VGA_DE = vga_de_q;

// The deck picture is 16:9; the scaler's window must match it, as it
// cannot shrink a framebuffer to fit a 4:3 window.
assign VIDEO_ARX = FB_EN ? 13'd16 : status[1] ? 13'd0 : 13'd4;
assign VIDEO_ARY = FB_EN ? 13'd9  : status[1] ? 13'd0 : 13'd3;

assign VGA_F1 = 1'b0;
assign VGA_SL = 2'b00;
assign VGA_SCALER = 1'b0;
assign VGA_DISABLE = 1'b0;
assign HDMI_FREEZE = 1'b0;
assign HDMI_BLACKOUT = 1'b0;
assign HDMI_BOB_DEINT = 1'b0;

assign LED_USER  = fd_busy;       // writing to a floppy image
assign LED_POWER = 2'b00;
assign LED_DISK  = 2'b00;
assign BUTTONS   = 2'b00;

localparam [15:0] PIEZO_AUDIO_LEVEL = 16'h1800;
localparam [18:0] PIEZO_SILENCE_MAX = 19'd100000;
reg        piezo_meta = 1'b0;
reg        piezo_sync = 1'b0;
reg [18:0] piezo_silence_ctr = PIEZO_SILENCE_MAX;
reg [15:0] piezo_audio_sample = 16'd0;

always @(posedge clk_sys or posedge RESET) begin
    if (RESET) begin
        piezo_meta <= 1'b0;
        piezo_sync <= 1'b0;
        piezo_silence_ctr <= PIEZO_SILENCE_MAX;
        piezo_audio_sample <= 16'd0;
    end else begin
        piezo_meta <= piezo_out;
        piezo_sync <= piezo_meta;
        if (piezo_sync) begin
            piezo_silence_ctr <= 19'd0;
            piezo_audio_sample <= PIEZO_AUDIO_LEVEL;
        end else if (piezo_silence_ctr < PIEZO_SILENCE_MAX) begin
            piezo_silence_ctr <= piezo_silence_ctr + 19'd1;
            piezo_audio_sample <= ~PIEZO_AUDIO_LEVEL + 16'd1;
        end else begin
            piezo_audio_sample <= 16'd0;
        end
    end
end

assign AUDIO_L   = piezo_audio_sample;
assign AUDIO_R   = piezo_audio_sample;
assign AUDIO_S   = 1'b1;
assign AUDIO_MIX = 2'b00;

assign ADC_BUS = 4'bZZZZ;

assign SD_SCK  = 1'b0;
assign SD_MOSI = 1'b0;
assign SD_CS   = 1'b1;

// Deck view (HDMI): boot2.rom in DDR3 as the framebuffer, with the LCD
// painted into it. Dots are sampled from the video scan on the middle
// line of each dot row, one step before each dot ends: the LCD pixel path
// lags the counters by two steps.
wire [9:0] deck_lx = hcnt - LCD_X0;
wire [9:0] deck_ly = vcnt - LCD_Y0;
wire       deck_ready;

hx20_deck deck
(
    .clk(clk_sys),
    .reset(1'b0),
    .dl(deck_dl),
    .dl_wr(hps_ioctl_wr),
    .dl_addr(hps_ioctl_addr),
    .dl_data(hps_ioctl_dout),
    .dl_wait(deck_dl_wait),
    .cap(ce_pix_div2 && lcd_area && !ext_disp && (deck_lx[1:0] == 2'd3) && (deck_ly[1:0] == 2'd2)),
    .cap_bit(lcd_px_on_q),
    .cap_x(deck_lx[8:2]),
    .cap_y(deck_ly[6:2]),
    .ready(deck_ready),
    .DDRAM_BURSTCNT(DDRAM_BURSTCNT),
    .DDRAM_ADDR(DDRAM_ADDR),
    .DDRAM_BUSY(DDRAM_BUSY),
    .DDRAM_DOUT(DDRAM_DOUT),
    .DDRAM_DOUT_READY(DDRAM_DOUT_READY),
    .DDRAM_RD(DDRAM_RD),
    .DDRAM_DIN(DDRAM_DIN),
    .DDRAM_BE(DDRAM_BE),
    .DDRAM_WE(DDRAM_WE)
);
assign DDRAM_CLK = clk_sys;

assign SDRAM_CLK  = 1'b0;
assign SDRAM_CKE  = 1'b0;
assign SDRAM_A    = 13'd0;
assign SDRAM_BA   = 2'b00;
assign SDRAM_DQ   = 16'hZZZZ;
assign SDRAM_DQML = 1'b1;
assign SDRAM_DQMH = 1'b1;
assign SDRAM_nCS  = 1'b1;
assign SDRAM_nCAS = 1'b1;
assign SDRAM_nRAS = 1'b1;
assign SDRAM_nWE  = 1'b1;

`ifdef MISTER_DUAL_SDRAM
assign SDRAM2_CLK  = 1'b0;
assign SDRAM2_A    = 13'd0;
assign SDRAM2_BA   = 2'b00;
assign SDRAM2_DQ   = 16'hZZZZ;
assign SDRAM2_nCS  = 1'b1;
assign SDRAM2_nCAS = 1'b1;
assign SDRAM2_nRAS = 1'b1;
assign SDRAM2_nWE  = 1'b1;
`endif

assign UART_RTS = 1'b0;
assign UART_TXD = 1'b0;
assign UART_DTR = 1'b0;

assign USER_OUT = 7'h7F;

`ifdef MISTER_FB
// The scaler cannot shrink a framebuffer (it turns downscaling off in
// framebuffer mode), so the 1920x1080 deck needs an HDMI mode at least
// that big; otherwise HDMI shows the plain screen.
wire   deck_fits      = (HDMI_WIDTH >= 12'd1920) && (HDMI_HEIGHT >= 12'd1080);
// The deck photo has no room for the external display: that shows the
// plain screen.
assign FB_EN          = deck_ready && deck_fits && !status[3] && !ext_disp;
assign FB_FORMAT      = 5'b00100;          // 16 bpp RGB565
assign FB_WIDTH       = 12'd1920;
assign FB_HEIGHT      = 12'd1080;
assign FB_BASE        = 32'h3000_0000;
assign FB_STRIDE      = 14'd3840;
assign FB_FORCE_BLANK = 1'b0;
`ifdef MISTER_FB_PALETTE
assign FB_PAL_CLK  = 1'b0;
assign FB_PAL_ADDR = 8'd0;
assign FB_PAL_DOUT = 24'd0;
assign FB_PAL_WR   = 1'b0;
`endif
`endif

endmodule
