// GENERATED - do not edit. Regenerate with tools/gen_t80_verilog.sh.
//
// Verilog netlist of T80pa (rtl/cpu/*.vhd, generics Mode=0, R800_MULU=0),
// made with GHDL --synth for the Verilator simulation, so that the
// simulation runs the same CPU as the FPGA build. The T80 copyright notice:
//
// ****
// T80(c) core. Attempt to finish all undocumented features and provide
//              accurate timings.
// Version 350.
// Copyright (c) 2018 Sorgelig
//  Test passed: ZEXDOC, ZEXALL, Z80Full(*), Z80memptr
//  (*) Currently only SCF and CCF instructions aren't passed X/Y flags check as
//      correct implementation is still unclear.
//
// ****
// T80(b) core. In an effort to merge and maintain bug fixes ....
//
// Ver 303 add undocumented DDCB and FDCB opcodes by TobiFlex 20.04.2010
// Ver 301 parity flag is just parity for 8080, also overflow for Z80, by Sean Riddle
// Ver 300 started tidyup.
//
// MikeJ March 2005
// Latest version from www.fpgaarcade.com (original www.opencores.org)
//
// ****
// Z80 compatible microprocessor core
//
// Version : 0247
// Copyright (c) 2001-2002 Daniel Wallner (jesus@opencores.org)
// All rights reserved
//
// Redistribution and use in source and synthezised forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// Redistributions of source code must retain the above copyright notice,
// this list of conditions and the following disclaimer.
//
// Redistributions in synthesized form must reproduce the above copyright
// notice, this list of conditions and the following disclaimer in the
// documentation and/or other materials provided with the distribution.
//
// Neither the name of the author nor the names of other contributors may
// be used to endorse or promote products derived from this software without
// specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
// PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE AUTHOR OR CONTRIBUTORS BE
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
// INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
// CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
// ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
// POSSIBILITY OF SUCH DAMAGE.
//
// Please report bugs to the author, but before you do so, please
// make sure that this is not a derivative work and that
// you have the latest version of this file.
//

module t80_reg_Brtl
  (input  clk,
   input  cen,
   input  weh,
   input  wel,
   input  [2:0] addra,
   input  [2:0] addrb,
   input  [2:0] addrc,
   input  [7:0] dih,
   input  [7:0] dil,
   output [7:0] doah,
   output [7:0] doal,
   output [7:0] dobh,
   output [7:0] dobl,
   output [7:0] doch,
   output [7:0] docl,
   output [127:0] dor,
   input  dirset,
   input  [127:0] dir);
  wire [63:0] regsh;
  wire [63:0] regsl;
  wire [7:0] n7673;
  wire [7:0] n7674;
  wire [7:0] n7675;
  wire [7:0] n7676;
  wire [7:0] n7677;
  wire [7:0] n7678;
  wire [7:0] n7679;
  wire [7:0] n7680;
  wire [7:0] n7681;
  wire [7:0] n7682;
  wire [7:0] n7683;
  wire [7:0] n7684;
  wire [7:0] n7685;
  wire [7:0] n7686;
  wire [7:0] n7687;
  wire [7:0] n7688;
  wire [2:0] n7691;
  wire [63:0] n7694;
  wire [2:0] n7697;
  wire [63:0] n7700;
  wire n7701;
  wire n7702;
  wire [63:0] n7703;
  wire [63:0] n7704;
  wire [63:0] n7705;
  wire [63:0] n7706;
  wire [2:0] n7712;
  wire [2:0] n7717;
  wire [2:0] n7722;
  wire [2:0] n7727;
  wire [2:0] n7732;
  wire [2:0] n7737;
  wire [7:0] n7740;
  wire [7:0] n7741;
  wire [15:0] n7742;
  wire [7:0] n7743;
  wire [23:0] n7744;
  wire [7:0] n7745;
  wire [31:0] n7746;
  wire [7:0] n7747;
  wire [39:0] n7748;
  wire [7:0] n7749;
  wire [47:0] n7750;
  wire [7:0] n7751;
  wire [55:0] n7752;
  wire [7:0] n7753;
  wire [63:0] n7754;
  wire [7:0] n7755;
  wire [71:0] n7756;
  wire [7:0] n7757;
  wire [79:0] n7758;
  wire [7:0] n7759;
  wire [87:0] n7760;
  wire [7:0] n7761;
  wire [95:0] n7762;
  wire [7:0] n7763;
  wire [103:0] n7764;
  wire [7:0] n7765;
  wire [111:0] n7766;
  wire [7:0] n7767;
  wire [119:0] n7768;
  wire [7:0] n7769;
  wire [127:0] n7770;
  reg [63:0] n7771;
  reg [63:0] n7772;
  wire n7773;
  wire n7774;
  wire n7775;
  wire n7776;
  wire n7777;
  wire n7778;
  wire n7779;
  wire n7780;
  wire n7781;
  wire n7782;
  wire n7783;
  wire n7784;
  wire n7785;
  wire n7786;
  wire n7787;
  wire n7788;
  wire n7789;
  wire n7790;
  wire [7:0] n7791;
  wire [7:0] n7792;
  wire [7:0] n7793;
  wire [7:0] n7794;
  wire [7:0] n7795;
  wire [7:0] n7796;
  wire [7:0] n7797;
  wire [7:0] n7798;
  wire [7:0] n7799;
  wire [7:0] n7800;
  wire [7:0] n7801;
  wire [7:0] n7802;
  wire [7:0] n7803;
  wire [7:0] n7804;
  wire [7:0] n7805;
  wire [7:0] n7806;
  wire [63:0] n7807;
  wire n7808;
  wire n7809;
  wire n7810;
  wire n7811;
  wire n7812;
  wire n7813;
  wire n7814;
  wire n7815;
  wire n7816;
  wire n7817;
  wire n7818;
  wire n7819;
  wire n7820;
  wire n7821;
  wire n7822;
  wire n7823;
  wire n7824;
  wire n7825;
  wire [7:0] n7826;
  wire [7:0] n7827;
  wire [7:0] n7828;
  wire [7:0] n7829;
  wire [7:0] n7830;
  wire [7:0] n7831;
  wire [7:0] n7832;
  wire [7:0] n7833;
  wire [7:0] n7834;
  wire [7:0] n7835;
  wire [7:0] n7836;
  wire [7:0] n7837;
  wire [7:0] n7838;
  wire [7:0] n7839;
  wire [7:0] n7840;
  wire [7:0] n7841;
  wire [63:0] n7842;
  wire [7:0] n7843;
  wire [7:0] n7844;
  wire [7:0] n7845;
  wire [7:0] n7846;
  wire [7:0] n7847;
  wire [7:0] n7848;
  assign doah = n7843; //(module output)
  assign doal = n7844; //(module output)
  assign dobh = n7845; //(module output)
  assign dobl = n7846; //(module output)
  assign doch = n7847; //(module output)
  assign docl = n7848; //(module output)
  assign dor = n7770; //(module output)
  /*# t80_reg.vhd:101:13 */
  assign regsh = n7771; // (signal)
  /*# t80_reg.vhd:102:13 */
  assign regsl = n7772; // (signal)
  /*# t80_reg.vhd:110:48 */
  assign n7673 = dir[7:0]; // extract
  /*# t80_reg.vhd:111:48 */
  assign n7674 = dir[15:8]; // extract
  /*# t80_reg.vhd:113:48 */
  assign n7675 = dir[23:16]; // extract
  /*# t80_reg.vhd:114:48 */
  assign n7676 = dir[31:24]; // extract
  /*# t80_reg.vhd:116:48 */
  assign n7677 = dir[39:32]; // extract
  /*# t80_reg.vhd:117:48 */
  assign n7678 = dir[47:40]; // extract
  /*# t80_reg.vhd:119:48 */
  assign n7679 = dir[55:48]; // extract
  /*# t80_reg.vhd:120:48 */
  assign n7680 = dir[63:56]; // extract
  /*# t80_reg.vhd:122:48 */
  assign n7681 = dir[71:64]; // extract
  /*# t80_reg.vhd:123:48 */
  assign n7682 = dir[79:72]; // extract
  /*# t80_reg.vhd:125:48 */
  assign n7683 = dir[87:80]; // extract
  /*# t80_reg.vhd:126:48 */
  assign n7684 = dir[95:88]; // extract
  /*# t80_reg.vhd:128:48 */
  assign n7685 = dir[103:96]; // extract
  /*# t80_reg.vhd:129:48 */
  assign n7686 = dir[111:104]; // extract
  /*# t80_reg.vhd:131:48 */
  assign n7687 = dir[119:112]; // extract
  /*# t80_reg.vhd:132:48 */
  assign n7688 = dir[127:120]; // extract
  /*# t80_reg.vhd:135:27 */
  assign n7691 = 3'b111 - addra;
  /*# t80_reg.vhd:133:25 */
  assign n7694 = n7701 ? n7807 : regsh;
  /*# t80_reg.vhd:138:27 */
  assign n7697 = 3'b111 - addra;
  /*# t80_reg.vhd:133:25 */
  assign n7700 = n7702 ? n7842 : regsl;
  /*# t80_reg.vhd:133:25 */
  assign n7701 = weh & cen;
  /*# t80_reg.vhd:133:25 */
  assign n7702 = wel & cen;
  /*# t80_reg.vhd:109:25 */
  assign n7703 = {n7674, n7676, n7678, n7680, n7682, n7684, n7686, n7688};
  /*# t80_reg.vhd:109:25 */
  assign n7704 = dirset ? n7703 : n7694;
  /*# t80_reg.vhd:109:25 */
  assign n7705 = {n7673, n7675, n7677, n7679, n7681, n7683, n7685, n7687};
  /*# t80_reg.vhd:109:25 */
  assign n7706 = dirset ? n7705 : n7700;
  /*# t80_reg.vhd:144:19 */
  assign n7712 = 3'b111 - addra;
  /*# t80_reg.vhd:145:19 */
  assign n7717 = 3'b111 - addra;
  /*# t80_reg.vhd:146:19 */
  assign n7722 = 3'b111 - addrb;
  /*# t80_reg.vhd:147:19 */
  assign n7727 = 3'b111 - addrb;
  /*# t80_reg.vhd:148:19 */
  assign n7732 = 3'b111 - addrc;
  /*# t80_reg.vhd:149:19 */
  assign n7737 = 3'b111 - addrc;
  /*# t80_reg.vhd:150:22 */
  assign n7740 = regsh[7:0]; // extract
  /*# t80_reg.vhd:150:33 */
  assign n7741 = regsl[7:0]; // extract
  /*# t80_reg.vhd:150:26 */
  assign n7742 = {n7740, n7741};
  /*# t80_reg.vhd:150:44 */
  assign n7743 = regsh[15:8]; // extract
  /*# t80_reg.vhd:150:37 */
  assign n7744 = {n7742, n7743};
  /*# t80_reg.vhd:150:55 */
  assign n7745 = regsl[15:8]; // extract
  /*# t80_reg.vhd:150:48 */
  assign n7746 = {n7744, n7745};
  /*# t80_reg.vhd:150:66 */
  assign n7747 = regsh[23:16]; // extract
  /*# t80_reg.vhd:150:59 */
  assign n7748 = {n7746, n7747};
  /*# t80_reg.vhd:150:77 */
  assign n7749 = regsl[23:16]; // extract
  /*# t80_reg.vhd:150:70 */
  assign n7750 = {n7748, n7749};
  /*# t80_reg.vhd:150:88 */
  assign n7751 = regsh[31:24]; // extract
  /*# t80_reg.vhd:150:81 */
  assign n7752 = {n7750, n7751};
  /*# t80_reg.vhd:150:99 */
  assign n7753 = regsl[31:24]; // extract
  /*# t80_reg.vhd:150:92 */
  assign n7754 = {n7752, n7753};
  /*# t80_reg.vhd:150:110 */
  assign n7755 = regsh[39:32]; // extract
  /*# t80_reg.vhd:150:103 */
  assign n7756 = {n7754, n7755};
  /*# t80_reg.vhd:150:121 */
  assign n7757 = regsl[39:32]; // extract
  /*# t80_reg.vhd:150:114 */
  assign n7758 = {n7756, n7757};
  /*# t80_reg.vhd:150:132 */
  assign n7759 = regsh[47:40]; // extract
  /*# t80_reg.vhd:150:125 */
  assign n7760 = {n7758, n7759};
  /*# t80_reg.vhd:150:143 */
  assign n7761 = regsl[47:40]; // extract
  /*# t80_reg.vhd:150:136 */
  assign n7762 = {n7760, n7761};
  /*# t80_reg.vhd:150:154 */
  assign n7763 = regsh[55:48]; // extract
  /*# t80_reg.vhd:150:147 */
  assign n7764 = {n7762, n7763};
  /*# t80_reg.vhd:150:165 */
  assign n7765 = regsl[55:48]; // extract
  /*# t80_reg.vhd:150:158 */
  assign n7766 = {n7764, n7765};
  /*# t80_reg.vhd:150:176 */
  assign n7767 = regsh[63:56]; // extract
  /*# t80_reg.vhd:150:169 */
  assign n7768 = {n7766, n7767};
  /*# t80_reg.vhd:150:187 */
  assign n7769 = regsl[63:56]; // extract
  /*# t80_reg.vhd:150:180 */
  assign n7770 = {n7768, n7769};
  /*# t80_reg.vhd:108:17 */
  always @(posedge clk)
    n7771 <= n7704;
  /*# t80_reg.vhd:108:17 */
  always @(posedge clk)
    n7772 <= n7706;
  /*# t80_reg.vhd:135:21 */
  assign n7773 = n7691[2]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7774 = ~n7773;
  /*# t80_reg.vhd:135:21 */
  assign n7775 = n7691[1]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7776 = ~n7775;
  /*# t80_reg.vhd:135:21 */
  assign n7777 = n7774 & n7776;
  /*# t80_reg.vhd:135:21 */
  assign n7778 = n7774 & n7775;
  /*# t80_reg.vhd:135:21 */
  assign n7779 = n7773 & n7776;
  /*# t80_reg.vhd:135:21 */
  assign n7780 = n7773 & n7775;
  /*# t80_reg.vhd:135:21 */
  assign n7781 = n7691[0]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7782 = ~n7781;
  /*# t80_reg.vhd:135:21 */
  assign n7783 = n7777 & n7782;
  /*# t80_reg.vhd:135:21 */
  assign n7784 = n7777 & n7781;
  /*# t80_reg.vhd:135:21 */
  assign n7785 = n7778 & n7782;
  /*# t80_reg.vhd:135:21 */
  assign n7786 = n7778 & n7781;
  /*# t80_reg.vhd:135:21 */
  assign n7787 = n7779 & n7782;
  /*# t80_reg.vhd:135:21 */
  assign n7788 = n7779 & n7781;
  /*# t80_reg.vhd:135:21 */
  assign n7789 = n7780 & n7782;
  /*# t80_reg.vhd:135:21 */
  assign n7790 = n7780 & n7781;
  /*# t80_reg.vhd:135:21 */
  assign n7791 = regsh[7:0]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7792 = n7783 ? dih : n7791;
  /*# t80_reg.vhd:135:21 */
  assign n7793 = regsh[15:8]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7794 = n7784 ? dih : n7793;
  /*# t80_reg.vhd:135:21 */
  assign n7795 = regsh[23:16]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7796 = n7785 ? dih : n7795;
  /*# t80_reg.vhd:135:21 */
  assign n7797 = regsh[31:24]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7798 = n7786 ? dih : n7797;
  /*# t80_reg.vhd:135:21 */
  assign n7799 = regsh[39:32]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7800 = n7787 ? dih : n7799;
  /*# t80_reg.vhd:135:21 */
  assign n7801 = regsh[47:40]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7802 = n7788 ? dih : n7801;
  /*# t80_reg.vhd:135:21 */
  assign n7803 = regsh[55:48]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7804 = n7789 ? dih : n7803;
  /*# t80_reg.vhd:135:21 */
  assign n7805 = regsh[63:56]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7806 = n7790 ? dih : n7805;
  /*# t80_reg.vhd:135:21 */
  assign n7807 = {n7806, n7804, n7802, n7800, n7798, n7796, n7794, n7792};
  /*# t80_reg.vhd:138:21 */
  assign n7808 = n7697[2]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7809 = ~n7808;
  /*# t80_reg.vhd:138:21 */
  assign n7810 = n7697[1]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7811 = ~n7810;
  /*# t80_reg.vhd:138:21 */
  assign n7812 = n7809 & n7811;
  /*# t80_reg.vhd:138:21 */
  assign n7813 = n7809 & n7810;
  /*# t80_reg.vhd:138:21 */
  assign n7814 = n7808 & n7811;
  /*# t80_reg.vhd:138:21 */
  assign n7815 = n7808 & n7810;
  /*# t80_reg.vhd:138:21 */
  assign n7816 = n7697[0]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7817 = ~n7816;
  /*# t80_reg.vhd:138:21 */
  assign n7818 = n7812 & n7817;
  /*# t80_reg.vhd:138:21 */
  assign n7819 = n7812 & n7816;
  /*# t80_reg.vhd:138:21 */
  assign n7820 = n7813 & n7817;
  /*# t80_reg.vhd:138:21 */
  assign n7821 = n7813 & n7816;
  /*# t80_reg.vhd:138:21 */
  assign n7822 = n7814 & n7817;
  /*# t80_reg.vhd:138:21 */
  assign n7823 = n7814 & n7816;
  /*# t80_reg.vhd:138:21 */
  assign n7824 = n7815 & n7817;
  /*# t80_reg.vhd:138:21 */
  assign n7825 = n7815 & n7816;
  /*# t80_reg.vhd:138:21 */
  assign n7826 = regsl[7:0]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7827 = n7818 ? dil : n7826;
  /*# t80_reg.vhd:138:21 */
  assign n7828 = regsl[15:8]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7829 = n7819 ? dil : n7828;
  /*# t80_reg.vhd:138:21 */
  assign n7830 = regsl[23:16]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7831 = n7820 ? dil : n7830;
  /*# t80_reg.vhd:138:21 */
  assign n7832 = regsl[31:24]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7833 = n7821 ? dil : n7832;
  /*# t80_reg.vhd:138:21 */
  assign n7834 = regsl[39:32]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7835 = n7822 ? dil : n7834;
  /*# t80_reg.vhd:138:21 */
  assign n7836 = regsl[47:40]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7837 = n7823 ? dil : n7836;
  /*# t80_reg.vhd:138:21 */
  assign n7838 = regsl[55:48]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7839 = n7824 ? dil : n7838;
  /*# t80_reg.vhd:138:21 */
  assign n7840 = regsl[63:56]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7841 = n7825 ? dil : n7840;
  /*# t80_reg.vhd:138:21 */
  assign n7842 = {n7841, n7839, n7837, n7835, n7833, n7831, n7829, n7827};
  /*# t80_reg.vhd:144:19 */
  assign n7843 = regsh[n7712 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:145:19 */
  assign n7844 = regsl[n7717 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:146:19 */
  assign n7845 = regsh[n7722 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:147:19 */
  assign n7846 = regsl[n7727 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:148:19 */
  assign n7847 = regsh[n7732 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:149:19 */
  assign n7848 = regsl[n7737 * 8 +: 8]; //(Bmux)
endmodule

module t80_alu_Brtl_0_0_1_2_3_4_5_6_7
  (input  arith16,
   input  z16,
   input  [15:0] wz,
   input  [1:0] xy_state,
   input  [3:0] alu_op,
   input  [5:0] ir,
   input  [1:0] iset,
   input  [7:0] busa,
   input  [7:0] busb,
   input  [7:0] f_in,
   output [7:0] q,
   output [7:0] f_out);
  wire usecarry;
  wire carry7_v;
  wire overflow_v;
  wire halfcarry_v;
  wire carry_v;
  wire [7:0] q_v;
  wire [7:0] bitmask;
  wire [2:0] n7079;
  wire n7082;
  wire n7085;
  wire n7088;
  wire n7091;
  wire n7094;
  wire n7097;
  wire n7100;
  wire [6:0] n7102;
  reg [7:0] n7103;
  wire n7104;
  wire n7105;
  wire n7106;
  wire n7107;
  wire [3:0] n7109;
  wire [3:0] n7110;
  wire n7111;
  wire n7112;
  wire n7113;
  wire n7114;
  wire n7115;
  wire [3:0] n7120;
  wire [3:0] n7121;
  wire [4:0] n7124;
  wire [5:0] n7125;
  wire [4:0] n7127;
  wire [5:0] n7129;
  wire [5:0] n7130;
  wire n7132;
  wire [3:0] n7133;
  wire [2:0] n7135;
  wire [2:0] n7136;
  wire n7137;
  wire [2:0] n7142;
  wire [2:0] n7143;
  wire [3:0] n7146;
  wire [4:0] n7147;
  wire [3:0] n7149;
  wire [4:0] n7151;
  wire [4:0] n7152;
  wire n7154;
  wire [2:0] n7155;
  wire n7157;
  wire n7158;
  wire n7159;
  wire n7164;
  wire n7165;
  wire [1:0] n7168;
  wire [2:0] n7169;
  wire [1:0] n7171;
  wire [2:0] n7173;
  wire [2:0] n7174;
  wire n7176;
  wire n7177;
  wire n7180;
  wire [2:0] n7188;
  wire n7190;
  wire n7192;
  wire n7193;
  wire n7195;
  wire n7196;
  wire n7198;
  wire n7200;
  wire n7201;
  wire n7203;
  wire n7204;
  wire [7:0] n7205;
  wire n7208;
  wire [7:0] n7209;
  wire n7212;
  wire [7:0] n7213;
  wire [3:0] n7215;
  reg n7216;
  reg n7217;
  wire n7218;
  reg n7219;
  reg n7220;
  reg [7:0] n7221;
  wire [2:0] n7222;
  wire n7224;
  wire n7225;
  wire n7226;
  wire n7227;
  wire n7228;
  wire n7229;
  wire n7230;
  wire n7232;
  wire n7234;
  wire n7235;
  wire n7237;
  wire n7238;
  wire [2:0] n7239;
  wire n7241;
  wire n7243;
  wire n7244;
  wire n7246;
  wire n7247;
  wire n7249;
  wire n7250;
  wire n7252;
  wire n7253;
  wire n7254;
  wire n7255;
  wire n7256;
  wire n7257;
  wire n7258;
  wire n7259;
  wire n7260;
  wire n7261;
  wire n7262;
  wire n7263;
  wire n7264;
  wire n7265;
  wire n7266;
  wire n7267;
  wire n7268;
  wire n7269;
  reg n7270;
  wire n7271;
  wire n7272;
  wire n7273;
  wire [1:0] n7274;
  wire n7275;
  wire [1:0] n7276;
  wire [1:0] n7277;
  wire n7279;
  wire n7281;
  wire n7282;
  wire n7284;
  wire n7285;
  wire n7287;
  wire n7288;
  wire n7290;
  wire n7291;
  wire n7293;
  wire n7294;
  wire n7296;
  wire n7297;
  wire n7299;
  wire n7300;
  wire n7301;
  wire n7304;
  wire n7305;
  wire [8:0] n7306;
  wire [3:0] n7307;
  wire [30:0] n7308;
  wire n7310;
  wire n7311;
  wire n7312;
  wire [8:0] n7313;
  wire [3:0] n7314;
  wire [30:0] n7315;
  wire n7317;
  wire n7320;
  wire [8:0] n7321;
  wire [8:0] n7323;
  wire n7324;
  wire [8:0] n7325;
  wire [8:0] n7326;
  wire [4:0] n7327;
  wire [30:0] n7328;
  wire n7330;
  wire n7331;
  wire n7332;
  wire [8:0] n7334;
  wire [8:0] n7335;
  wire [8:0] n7336;
  wire [3:0] n7337;
  wire [30:0] n7338;
  wire n7340;
  wire n7341;
  wire n7342;
  wire [8:0] n7343;
  wire [3:0] n7344;
  wire [30:0] n7345;
  wire n7347;
  wire n7349;
  wire [8:0] n7350;
  wire [7:0] n7351;
  wire [7:0] n7353;
  wire n7354;
  wire [7:0] n7355;
  wire [30:0] n7356;
  wire n7358;
  wire n7359;
  wire n7360;
  wire [8:0] n7361;
  wire [8:0] n7363;
  wire [8:0] n7364;
  wire [8:0] n7365;
  wire n7366;
  wire [8:0] n7367;
  wire n7368;
  wire n7369;
  wire n7370;
  wire n7371;
  wire n7372;
  wire [7:0] n7373;
  wire [7:0] n7374;
  wire n7376;
  wire n7379;
  wire n7380;
  wire n7381;
  wire n7382;
  wire n7383;
  wire n7384;
  wire n7385;
  wire n7386;
  wire n7387;
  wire n7388;
  wire n7389;
  wire n7390;
  wire n7391;
  wire n7392;
  wire n7393;
  wire n7394;
  wire n7395;
  wire n7396;
  wire n7398;
  wire [3:0] n7399;
  wire n7400;
  wire [3:0] n7401;
  wire [3:0] n7402;
  wire [3:0] n7403;
  wire [7:0] n7406;
  wire n7407;
  wire [7:0] n7408;
  wire n7409;
  wire [7:0] n7411;
  wire n7412;
  wire n7415;
  wire [7:0] n7416;
  wire n7417;
  wire [7:0] n7418;
  wire n7419;
  wire [7:0] n7420;
  wire n7421;
  wire n7422;
  wire [7:0] n7423;
  wire n7424;
  wire n7425;
  wire [7:0] n7426;
  wire n7427;
  wire n7428;
  wire [7:0] n7429;
  wire n7430;
  wire n7431;
  wire [7:0] n7432;
  wire n7433;
  wire n7434;
  wire [7:0] n7435;
  wire n7436;
  wire n7437;
  wire [7:0] n7438;
  wire n7439;
  wire n7440;
  wire n7441;
  wire n7443;
  wire n7445;
  wire n7446;
  wire [7:0] n7447;
  wire n7448;
  wire n7450;
  wire n7455;
  wire n7456;
  wire [2:0] n7459;
  wire n7461;
  wire n7463;
  wire n7464;
  wire n7465;
  wire n7466;
  wire n7467;
  wire n7468;
  wire n7469;
  wire n7470;
  wire n7472;
  wire [7:0] n7473;
  wire n7475;
  wire [7:0] n7476;
  wire [7:0] n7477;
  wire n7479;
  wire [2:0] n7480;
  wire [6:0] n7481;
  wire n7482;
  wire n7483;
  wire n7485;
  wire [6:0] n7486;
  wire n7487;
  wire n7488;
  wire n7490;
  wire [6:0] n7491;
  wire n7492;
  wire n7493;
  wire n7495;
  wire [6:0] n7496;
  wire n7497;
  wire n7498;
  wire n7500;
  wire [6:0] n7501;
  wire n7503;
  wire n7505;
  wire [6:0] n7506;
  wire n7508;
  wire n7510;
  wire [6:0] n7511;
  wire n7512;
  wire n7513;
  wire n7515;
  wire [6:0] n7516;
  wire n7518;
  wire [6:0] n7519;
  reg n7520;
  wire n7521;
  wire n7522;
  wire n7523;
  wire n7524;
  reg n7525;
  wire [5:0] n7526;
  wire [5:0] n7527;
  wire [5:0] n7528;
  wire [5:0] n7529;
  wire [5:0] n7530;
  wire [5:0] n7531;
  wire [5:0] n7532;
  wire [5:0] n7533;
  reg [5:0] n7534;
  wire n7535;
  wire n7536;
  wire n7537;
  wire n7538;
  reg n7539;
  wire [7:0] n7542;
  wire n7543;
  wire [7:0] n7544;
  wire n7545;
  wire [7:0] n7546;
  wire n7547;
  wire [7:0] n7549;
  wire n7550;
  wire n7553;
  wire [7:0] n7554;
  wire n7555;
  wire [7:0] n7556;
  wire n7557;
  wire n7558;
  wire [7:0] n7559;
  wire n7560;
  wire n7561;
  wire [7:0] n7562;
  wire n7563;
  wire n7564;
  wire [7:0] n7565;
  wire n7566;
  wire n7567;
  wire [7:0] n7568;
  wire n7569;
  wire n7570;
  wire [7:0] n7571;
  wire n7572;
  wire n7573;
  wire [7:0] n7574;
  wire n7575;
  wire n7576;
  wire n7577;
  wire n7579;
  wire n7580;
  wire n7581;
  wire n7582;
  wire [1:0] n7583;
  wire n7584;
  wire [1:0] n7585;
  wire [1:0] n7586;
  wire n7588;
  wire [6:0] n7589;
  wire n7590;
  reg n7591;
  wire n7592;
  reg n7593;
  wire n7594;
  reg n7595;
  wire n7596;
  reg n7597;
  wire n7598;
  reg n7599;
  wire n7600;
  reg n7601;
  wire n7602;
  wire n7603;
  wire n7604;
  reg n7605;
  wire n7606;
  wire n7607;
  wire n7608;
  reg n7609;
  wire n7617;
  wire n7618;
  wire n7619;
  wire n7620;
  wire n7621;
  wire n7622;
  reg n7624;
  wire [2:0] n7625;
  wire [2:0] n7626;
  wire [2:0] n7627;
  wire [2:0] n7628;
  wire [2:0] n7629;
  wire [2:0] n7630;
  wire [2:0] n7631;
  reg [2:0] n7633;
  wire [2:0] n7634;
  wire [2:0] n7635;
  wire [2:0] n7636;
  wire [2:0] n7637;
  wire [2:0] n7638;
  wire [2:0] n7639;
  wire [2:0] n7640;
  reg [2:0] n7642;
  wire n7643;
  wire n7644;
  wire n7645;
  wire n7646;
  wire n7647;
  wire n7648;
  reg n7650;
  wire [7:0] n7658;
  wire [7:0] n7661;
  wire [7:0] n7662;
  assign q = n7658; //(module output)
  assign f_out = n7662; //(module output)
  /*# t80_alu.vhd:124:13 */
  assign usecarry = n7107; // (signal)
  /*# t80_alu.vhd:125:13 */
  assign carry7_v = n7154; // (signal)
  /*# t80_alu.vhd:126:13 */
  assign overflow_v = n7180; // (signal)
  /*# t80_alu.vhd:127:13 */
  assign halfcarry_v = n7132; // (signal)
  /*# t80_alu.vhd:128:13 */
  assign carry_v = n7176; // (signal)
  /*# t80_alu.vhd:129:13 */
  assign q_v = n7661; // (signal)
  /*# t80_alu.vhd:131:13 */
  assign bitmask = n7103; // (signal)
  /*# t80_alu.vhd:135:12 */
  assign n7079 = ir[5:3]; // extract
  /*# t80_alu.vhd:135:54 */
  assign n7082 = n7079 == 3'b000;
  /*# t80_alu.vhd:136:48 */
  assign n7085 = n7079 == 3'b001;
  /*# t80_alu.vhd:137:48 */
  assign n7088 = n7079 == 3'b010;
  /*# t80_alu.vhd:138:48 */
  assign n7091 = n7079 == 3'b011;
  /*# t80_alu.vhd:139:48 */
  assign n7094 = n7079 == 3'b100;
  /*# t80_alu.vhd:140:48 */
  assign n7097 = n7079 == 3'b101;
  /*# t80_alu.vhd:141:48 */
  assign n7100 = n7079 == 3'b110;
  /*# t80_alu.vhd:135:5 */
  assign n7102 = {n7100, n7097, n7094, n7091, n7088, n7085, n7082};
  /*# t80_alu.vhd:135:5 */
  always @*
    case (n7102)
      7'b1000000: n7103 = 8'b01000000;
      7'b0100000: n7103 = 8'b00100000;
      7'b0010000: n7103 = 8'b00010000;
      7'b0001000: n7103 = 8'b00001000;
      7'b0000100: n7103 = 8'b00000100;
      7'b0000010: n7103 = 8'b00000010;
      7'b0000001: n7103 = 8'b00000001;
      default: n7103 = 8'b10000000;
    endcase
  /*# t80_alu.vhd:144:27 */
  assign n7104 = alu_op[2]; // extract
  /*# t80_alu.vhd:144:17 */
  assign n7105 = ~n7104;
  /*# t80_alu.vhd:144:41 */
  assign n7106 = alu_op[0]; // extract
  /*# t80_alu.vhd:144:31 */
  assign n7107 = n7105 & n7106;
  /*# t80_alu.vhd:145:16 */
  assign n7109 = busa[3:0]; // extract
  /*# t80_alu.vhd:145:34 */
  assign n7110 = busb[3:0]; // extract
  /*# t80_alu.vhd:145:54 */
  assign n7111 = alu_op[1]; // extract
  /*# t80_alu.vhd:145:65 */
  assign n7112 = alu_op[1]; // extract
  /*# t80_alu.vhd:145:91 */
  assign n7113 = f_in[0]; // extract
  /*# t80_alu.vhd:145:83 */
  assign n7114 = usecarry & n7113;
  /*# t80_alu.vhd:145:69 */
  assign n7115 = n7112 ^ n7114;
  /*# t80_alu.vhd:114:20 */
  assign n7120 = ~n7110;
  /*# t80_alu.vhd:113:9 */
  assign n7121 = n7111 ? n7120 : n7110;
  /*# t80_alu.vhd:118:31 */
  assign n7124 = {1'b0, n7109};
  /*# t80_alu.vhd:118:35 */
  assign n7125 = {n7124, n7115};
  /*# t80_alu.vhd:118:62 */
  assign n7127 = {1'b0, n7121};
  /*# t80_alu.vhd:118:68 */
  assign n7129 = {n7127, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7130 = n7125 + n7129;
  /*# t80_alu.vhd:119:23 */
  assign n7132 = n7130[5]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7133 = n7130[4:1]; // extract
  /*# t80_alu.vhd:146:16 */
  assign n7135 = busa[6:4]; // extract
  /*# t80_alu.vhd:146:34 */
  assign n7136 = busb[6:4]; // extract
  /*# t80_alu.vhd:146:54 */
  assign n7137 = alu_op[1]; // extract
  /*# t80_alu.vhd:114:20 */
  assign n7142 = ~n7136;
  /*# t80_alu.vhd:113:9 */
  assign n7143 = n7137 ? n7142 : n7136;
  /*# t80_alu.vhd:118:31 */
  assign n7146 = {1'b0, n7135};
  /*# t80_alu.vhd:118:35 */
  assign n7147 = {n7146, halfcarry_v};
  /*# t80_alu.vhd:118:62 */
  assign n7149 = {1'b0, n7143};
  /*# t80_alu.vhd:118:68 */
  assign n7151 = {n7149, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7152 = n7147 + n7151;
  /*# t80_alu.vhd:119:23 */
  assign n7154 = n7152[4]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7155 = n7152[3:1]; // extract
  /*# t80_alu.vhd:147:16 */
  assign n7157 = busa[7]; // extract
  /*# t80_alu.vhd:147:34 */
  assign n7158 = busb[7]; // extract
  /*# t80_alu.vhd:147:54 */
  assign n7159 = alu_op[1]; // extract
  /*# t80_alu.vhd:114:20 */
  assign n7164 = ~n7158;
  /*# t80_alu.vhd:113:9 */
  assign n7165 = n7159 ? n7164 : n7158;
  /*# t80_alu.vhd:118:31 */
  assign n7168 = {1'b0, n7157};
  /*# t80_alu.vhd:118:35 */
  assign n7169 = {n7168, carry7_v};
  /*# t80_alu.vhd:118:62 */
  assign n7171 = {1'b0, n7165};
  /*# t80_alu.vhd:118:68 */
  assign n7173 = {n7171, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7174 = n7169 + n7173;
  /*# t80_alu.vhd:119:23 */
  assign n7176 = n7174[2]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7177 = n7174[1]; // extract
  /*# t80_alu.vhd:155:47 */
  assign n7180 = carry_v ^ carry7_v;
  /*# t80_alu.vhd:170:24 */
  assign n7188 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:171:13 */
  assign n7190 = n7188 == 3'b000;
  /*# t80_alu.vhd:171:24 */
  assign n7192 = n7188 == 3'b001;
  /*# t80_alu.vhd:171:24 */
  assign n7193 = n7190 | n7192;
  /*# t80_alu.vhd:179:34 */
  assign n7195 = ~carry_v;
  /*# t80_alu.vhd:180:34 */
  assign n7196 = ~halfcarry_v;
  /*# t80_alu.vhd:176:13 */
  assign n7198 = n7188 == 3'b010;
  /*# t80_alu.vhd:176:24 */
  assign n7200 = n7188 == 3'b011;
  /*# t80_alu.vhd:176:24 */
  assign n7201 = n7198 | n7200;
  /*# t80_alu.vhd:176:32 */
  assign n7203 = n7188 == 3'b111;
  /*# t80_alu.vhd:176:32 */
  assign n7204 = n7201 | n7203;
  /*# t80_alu.vhd:183:41 */
  assign n7205 = busa & busb;
  /*# t80_alu.vhd:182:13 */
  assign n7208 = n7188 == 3'b100;
  /*# t80_alu.vhd:186:41 */
  assign n7209 = busa ^ busb;
  /*# t80_alu.vhd:185:13 */
  assign n7212 = n7188 == 3'b101;
  /*# t80_alu.vhd:189:41 */
  assign n7213 = busa | busb;
  /*# t80_alu.vhd:170:13 */
  assign n7215 = {n7212, n7208, n7204, n7193};
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7215)
      4'b1000: n7216 = 1'b0;
      4'b0100: n7216 = 1'b0;
      4'b0010: n7216 = n7195;
      4'b0001: n7216 = carry_v;
      default: n7216 = 1'b0;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7215)
      4'b1000: n7217 = 1'b0;
      4'b0100: n7217 = 1'b0;
      4'b0010: n7217 = 1'b1;
      4'b0001: n7217 = 1'b0;
      default: n7217 = 1'b0;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7218 = f_in[2]; // extract
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7215)
      4'b1000: n7219 = n7218;
      4'b0100: n7219 = n7218;
      4'b0010: n7219 = overflow_v;
      4'b0001: n7219 = overflow_v;
      default: n7219 = n7218;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7215)
      4'b1000: n7220 = 1'b0;
      4'b0100: n7220 = 1'b1;
      4'b0010: n7220 = n7196;
      4'b0001: n7220 = halfcarry_v;
      default: n7220 = 1'b0;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7215)
      4'b1000: n7221 = n7209;
      4'b0100: n7221 = n7205;
      4'b0010: n7221 = q_v;
      4'b0001: n7221 = q_v;
      default: n7221 = n7213;
    endcase
  /*# t80_alu.vhd:192:22 */
  assign n7222 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:192:35 */
  assign n7224 = n7222 == 3'b111;
  /*# t80_alu.vhd:193:42 */
  assign n7225 = busb[3]; // extract
  /*# t80_alu.vhd:194:42 */
  assign n7226 = busb[5]; // extract
  /*# t80_alu.vhd:196:37 */
  assign n7227 = n7221[3]; // extract
  /*# t80_alu.vhd:197:37 */
  assign n7228 = n7221[5]; // extract
  /*# t80_alu.vhd:192:13 */
  assign n7229 = n7224 ? n7225 : n7227;
  /*# t80_alu.vhd:192:13 */
  assign n7230 = n7224 ? n7226 : n7228;
  /*# t80_alu.vhd:199:32 */
  assign n7232 = n7221 == 8'b00000000;
  /*# t80_alu.vhd:202:42 */
  assign n7234 = f_in[6]; // extract
  /*# t80_alu.vhd:201:17 */
  assign n7235 = z16 ? n7234 : 1'b1;
  /*# t80_alu.vhd:199:13 */
  assign n7237 = n7232 ? n7235 : 1'b0;
  /*# t80_alu.vhd:207:33 */
  assign n7238 = n7221[7]; // extract
  /*# t80_alu.vhd:208:24 */
  assign n7239 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:209:13 */
  assign n7241 = n7239 == 3'b000;
  /*# t80_alu.vhd:209:24 */
  assign n7243 = n7239 == 3'b001;
  /*# t80_alu.vhd:209:24 */
  assign n7244 = n7241 | n7243;
  /*# t80_alu.vhd:209:32 */
  assign n7246 = n7239 == 3'b010;
  /*# t80_alu.vhd:209:32 */
  assign n7247 = n7244 | n7246;
  /*# t80_alu.vhd:209:40 */
  assign n7249 = n7239 == 3'b011;
  /*# t80_alu.vhd:209:40 */
  assign n7250 = n7247 | n7249;
  /*# t80_alu.vhd:209:48 */
  assign n7252 = n7239 == 3'b111;
  /*# t80_alu.vhd:209:48 */
  assign n7253 = n7250 | n7252;
  /*# t80_alu.vhd:211:42 */
  assign n7254 = n7221[0]; // extract
  /*# t80_alu.vhd:211:53 */
  assign n7255 = n7221[1]; // extract
  /*# t80_alu.vhd:211:46 */
  assign n7256 = n7254 ^ n7255;
  /*# t80_alu.vhd:211:64 */
  assign n7257 = n7221[2]; // extract
  /*# t80_alu.vhd:211:57 */
  assign n7258 = n7256 ^ n7257;
  /*# t80_alu.vhd:211:75 */
  assign n7259 = n7221[3]; // extract
  /*# t80_alu.vhd:211:68 */
  assign n7260 = n7258 ^ n7259;
  /*# t80_alu.vhd:212:24 */
  assign n7261 = n7221[4]; // extract
  /*# t80_alu.vhd:211:79 */
  assign n7262 = n7260 ^ n7261;
  /*# t80_alu.vhd:212:35 */
  assign n7263 = n7221[5]; // extract
  /*# t80_alu.vhd:212:28 */
  assign n7264 = n7262 ^ n7263;
  /*# t80_alu.vhd:212:46 */
  assign n7265 = n7221[6]; // extract
  /*# t80_alu.vhd:212:39 */
  assign n7266 = n7264 ^ n7265;
  /*# t80_alu.vhd:212:57 */
  assign n7267 = n7221[7]; // extract
  /*# t80_alu.vhd:212:50 */
  assign n7268 = n7266 ^ n7267;
  /*# t80_alu.vhd:211:34 */
  assign n7269 = ~n7268;
  /*# t80_alu.vhd:208:13 */
  always @*
    case (n7253)
      1'b1: n7270 = n7219;
      default: n7270 = n7269;
    endcase
  /*# t80_alu.vhd:215:38 */
  assign n7271 = f_in[7]; // extract
  /*# t80_alu.vhd:216:38 */
  assign n7272 = f_in[6]; // extract
  /*# t80_alu.vhd:217:38 */
  assign n7273 = f_in[2]; // extract
  /*# t80_alu.vhd:214:13 */
  assign n7274 = {n7271, n7272};
  /*# t80_alu.vhd:214:13 */
  assign n7275 = arith16 ? n7273 : n7270;
  /*# t80_alu.vhd:98:9 */
  assign n7276 = {n7238, n7237};
  /*# t80_alu.vhd:214:13 */
  assign n7277 = arith16 ? n7274 : n7276;
  /*# t80_alu.vhd:167:9 */
  assign n7279 = alu_op == 4'b0000;
  /*# t80_alu.vhd:167:21 */
  assign n7281 = alu_op == 4'b0001;
  /*# t80_alu.vhd:167:21 */
  assign n7282 = n7279 | n7281;
  /*# t80_alu.vhd:167:30 */
  assign n7284 = alu_op == 4'b0010;
  /*# t80_alu.vhd:167:30 */
  assign n7285 = n7282 | n7284;
  /*# t80_alu.vhd:167:40 */
  assign n7287 = alu_op == 4'b0011;
  /*# t80_alu.vhd:167:40 */
  assign n7288 = n7285 | n7287;
  /*# t80_alu.vhd:167:49 */
  assign n7290 = alu_op == 4'b0100;
  /*# t80_alu.vhd:167:49 */
  assign n7291 = n7288 | n7290;
  /*# t80_alu.vhd:167:58 */
  assign n7293 = alu_op == 4'b0101;
  /*# t80_alu.vhd:167:58 */
  assign n7294 = n7291 | n7293;
  /*# t80_alu.vhd:167:67 */
  assign n7296 = alu_op == 4'b0110;
  /*# t80_alu.vhd:167:67 */
  assign n7297 = n7294 | n7296;
  /*# t80_alu.vhd:167:76 */
  assign n7299 = alu_op == 4'b0111;
  /*# t80_alu.vhd:167:76 */
  assign n7300 = n7297 | n7299;
  /*# t80_alu.vhd:221:34 */
  assign n7301 = f_in[4]; // extract
  /*# t80_alu.vhd:225:20 */
  assign n7304 = f_in[1]; // extract
  /*# t80_alu.vhd:225:29 */
  assign n7305 = ~n7304;
  /*# t80_alu.vhd:161:18 */
  assign n7306 = {1'b0, busa};
  /*# t80_alu.vhd:228:25 */
  assign n7307 = n7306[3:0]; // extract
  /*# t80_alu.vhd:228:38 */
  assign n7308 = {27'b0, n7307};  // uext
  /*# t80_alu.vhd:228:38 */
  assign n7310 = $unsigned(n7308) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:228:49 */
  assign n7311 = f_in[4]; // extract
  /*# t80_alu.vhd:228:42 */
  assign n7312 = n7310 | n7311;
  /*# t80_alu.vhd:161:18 */
  assign n7313 = {1'b0, busa};
  /*# t80_alu.vhd:229:30 */
  assign n7314 = n7313[3:0]; // extract
  /*# t80_alu.vhd:229:43 */
  assign n7315 = {27'b0, n7314};  // uext
  /*# t80_alu.vhd:229:43 */
  assign n7317 = $unsigned(n7315) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:229:21 */
  assign n7320 = n7317 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:161:18 */
  assign n7321 = {1'b0, busa};
  /*# t80_alu.vhd:234:36 */
  assign n7323 = n7321 + 9'b000000110;
  /*# t80_alu.vhd:228:17 */
  assign n7324 = n7312 ? n7320 : n7301;
  /*# t80_alu.vhd:161:18 */
  assign n7325 = {1'b0, busa};
  /*# t80_alu.vhd:228:17 */
  assign n7326 = n7312 ? n7323 : n7325;
  /*# t80_alu.vhd:237:25 */
  assign n7327 = n7326[8:4]; // extract
  /*# t80_alu.vhd:237:38 */
  assign n7328 = {26'b0, n7327};  // uext
  /*# t80_alu.vhd:237:38 */
  assign n7330 = $unsigned(n7328) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:237:49 */
  assign n7331 = f_in[0]; // extract
  /*# t80_alu.vhd:237:42 */
  assign n7332 = n7330 | n7331;
  /*# t80_alu.vhd:238:36 */
  assign n7334 = n7326 + 9'b001100000;
  /*# t80_alu.vhd:237:17 */
  assign n7335 = n7332 ? n7334 : n7326;
  /*# t80_alu.vhd:161:18 */
  assign n7336 = {1'b0, busa};
  /*# t80_alu.vhd:242:25 */
  assign n7337 = n7336[3:0]; // extract
  /*# t80_alu.vhd:242:38 */
  assign n7338 = {27'b0, n7337};  // uext
  /*# t80_alu.vhd:242:38 */
  assign n7340 = $unsigned(n7338) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:242:49 */
  assign n7341 = f_in[4]; // extract
  /*# t80_alu.vhd:242:42 */
  assign n7342 = n7340 | n7341;
  /*# t80_alu.vhd:161:18 */
  assign n7343 = {1'b0, busa};
  /*# t80_alu.vhd:243:29 */
  assign n7344 = n7343[3:0]; // extract
  /*# t80_alu.vhd:243:42 */
  assign n7345 = {27'b0, n7344};  // uext
  /*# t80_alu.vhd:243:42 */
  assign n7347 = $unsigned(n7345) > $unsigned(31'b0000000000000000000000000000101);
  /*# t80_alu.vhd:242:17 */
  assign n7349 = n7354 ? 1'b0 : n7301;
  /*# t80_alu.vhd:161:18 */
  assign n7350 = {1'b0, busa};
  /*# t80_alu.vhd:246:47 */
  assign n7351 = n7350[7:0]; // extract
  /*# t80_alu.vhd:246:60 */
  assign n7353 = n7351 - 8'b00000110;
  /*# t80_alu.vhd:242:17 */
  assign n7354 = n7347 & n7342;
  /*# t80_alu.vhd:242:17 */
  assign n7355 = n7342 ? n7353 : busa;
  /*# t80_alu.vhd:248:35 */
  assign n7356 = {23'b0, busa};  // uext
  /*# t80_alu.vhd:248:35 */
  assign n7358 = $unsigned(n7356) > $unsigned(31'b0000000000000000000000010011001);
  /*# t80_alu.vhd:248:48 */
  assign n7359 = f_in[0]; // extract
  /*# t80_alu.vhd:248:41 */
  assign n7360 = n7358 | n7359;
  /*# t80_alu.vhd:161:18 */
  assign n7361 = {1'b0, n7355};
  /*# t80_alu.vhd:249:36 */
  assign n7363 = n7361 - 9'b101100000;
  /*# t80_alu.vhd:161:18 */
  assign n7364 = {1'b0, n7355};
  /*# t80_alu.vhd:248:17 */
  assign n7365 = n7360 ? n7363 : n7364;
  /*# t80_alu.vhd:225:13 */
  assign n7366 = n7305 ? n7324 : n7349;
  /*# t80_alu.vhd:225:13 */
  assign n7367 = n7305 ? n7335 : n7365;
  /*# t80_alu.vhd:252:35 */
  assign n7368 = n7367[3]; // extract
  /*# t80_alu.vhd:253:35 */
  assign n7369 = n7367[5]; // extract
  /*# t80_alu.vhd:254:34 */
  assign n7370 = f_in[0]; // extract
  /*# t80_alu.vhd:254:51 */
  assign n7371 = n7367[8]; // extract
  /*# t80_alu.vhd:254:43 */
  assign n7372 = n7370 | n7371;
  /*# t80_alu.vhd:255:42 */
  assign n7373 = n7367[7:0]; // extract
  /*# t80_alu.vhd:256:21 */
  assign n7374 = n7367[7:0]; // extract
  /*# t80_alu.vhd:256:34 */
  assign n7376 = n7374 == 8'b00000000;
  /*# t80_alu.vhd:256:13 */
  assign n7379 = n7376 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:261:35 */
  assign n7380 = n7367[7]; // extract
  /*# t80_alu.vhd:262:40 */
  assign n7381 = n7367[0]; // extract
  /*# t80_alu.vhd:262:53 */
  assign n7382 = n7367[1]; // extract
  /*# t80_alu.vhd:262:44 */
  assign n7383 = n7381 ^ n7382;
  /*# t80_alu.vhd:262:66 */
  assign n7384 = n7367[2]; // extract
  /*# t80_alu.vhd:262:57 */
  assign n7385 = n7383 ^ n7384;
  /*# t80_alu.vhd:262:79 */
  assign n7386 = n7367[3]; // extract
  /*# t80_alu.vhd:262:70 */
  assign n7387 = n7385 ^ n7386;
  /*# t80_alu.vhd:263:22 */
  assign n7388 = n7367[4]; // extract
  /*# t80_alu.vhd:262:83 */
  assign n7389 = n7387 ^ n7388;
  /*# t80_alu.vhd:263:35 */
  assign n7390 = n7367[5]; // extract
  /*# t80_alu.vhd:263:26 */
  assign n7391 = n7389 ^ n7390;
  /*# t80_alu.vhd:263:48 */
  assign n7392 = n7367[6]; // extract
  /*# t80_alu.vhd:263:39 */
  assign n7393 = n7391 ^ n7392;
  /*# t80_alu.vhd:263:61 */
  assign n7394 = n7367[7]; // extract
  /*# t80_alu.vhd:263:52 */
  assign n7395 = n7393 ^ n7394;
  /*# t80_alu.vhd:262:30 */
  assign n7396 = ~n7395;
  /*# t80_alu.vhd:219:9 */
  assign n7398 = alu_op == 4'b1100;
  /*# t80_alu.vhd:266:36 */
  assign n7399 = busa[7:4]; // extract
  /*# t80_alu.vhd:267:22 */
  assign n7400 = alu_op[0]; // extract
  /*# t80_alu.vhd:268:40 */
  assign n7401 = busb[7:4]; // extract
  /*# t80_alu.vhd:270:40 */
  assign n7402 = busb[3:0]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7403 = n7400 ? n7401 : n7402;
  /*# t80_alu.vhd:160:18 */
  assign n7406 = {n7399, n7403};
  /*# t80_alu.vhd:274:33 */
  assign n7407 = n7406[3]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7408 = {n7399, n7403};
  /*# t80_alu.vhd:275:33 */
  assign n7409 = n7408[5]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7411 = {n7399, n7403};
  /*# t80_alu.vhd:276:32 */
  assign n7412 = n7411 == 8'b00000000;
  /*# t80_alu.vhd:276:13 */
  assign n7415 = n7412 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:160:18 */
  assign n7416 = {n7399, n7403};
  /*# t80_alu.vhd:281:33 */
  assign n7417 = n7416[7]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7418 = {n7399, n7403};
  /*# t80_alu.vhd:282:38 */
  assign n7419 = n7418[0]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7420 = {n7399, n7403};
  /*# t80_alu.vhd:282:49 */
  assign n7421 = n7420[1]; // extract
  /*# t80_alu.vhd:282:42 */
  assign n7422 = n7419 ^ n7421;
  /*# t80_alu.vhd:160:18 */
  assign n7423 = {n7399, n7403};
  /*# t80_alu.vhd:282:60 */
  assign n7424 = n7423[2]; // extract
  /*# t80_alu.vhd:282:53 */
  assign n7425 = n7422 ^ n7424;
  /*# t80_alu.vhd:160:18 */
  assign n7426 = {n7399, n7403};
  /*# t80_alu.vhd:282:71 */
  assign n7427 = n7426[3]; // extract
  /*# t80_alu.vhd:282:64 */
  assign n7428 = n7425 ^ n7427;
  /*# t80_alu.vhd:160:18 */
  assign n7429 = {n7399, n7403};
  /*# t80_alu.vhd:283:20 */
  assign n7430 = n7429[4]; // extract
  /*# t80_alu.vhd:282:75 */
  assign n7431 = n7428 ^ n7430;
  /*# t80_alu.vhd:160:18 */
  assign n7432 = {n7399, n7403};
  /*# t80_alu.vhd:283:31 */
  assign n7433 = n7432[5]; // extract
  /*# t80_alu.vhd:283:24 */
  assign n7434 = n7431 ^ n7433;
  /*# t80_alu.vhd:160:18 */
  assign n7435 = {n7399, n7403};
  /*# t80_alu.vhd:283:42 */
  assign n7436 = n7435[6]; // extract
  /*# t80_alu.vhd:283:35 */
  assign n7437 = n7434 ^ n7436;
  /*# t80_alu.vhd:160:18 */
  assign n7438 = {n7399, n7403};
  /*# t80_alu.vhd:283:53 */
  assign n7439 = n7438[7]; // extract
  /*# t80_alu.vhd:283:46 */
  assign n7440 = n7437 ^ n7439;
  /*# t80_alu.vhd:282:30 */
  assign n7441 = ~n7440;
  /*# t80_alu.vhd:264:9 */
  assign n7443 = alu_op == 4'b1101;
  /*# t80_alu.vhd:264:21 */
  assign n7445 = alu_op == 4'b1110;
  /*# t80_alu.vhd:264:21 */
  assign n7446 = n7443 | n7445;
  /*# t80_alu.vhd:286:37 */
  assign n7447 = busb & bitmask;
  /*# t80_alu.vhd:287:33 */
  assign n7448 = n7447[7]; // extract
  /*# t80_alu.vhd:288:32 */
  assign n7450 = n7447 == 8'b00000000;
  /*# t80_alu.vhd:288:13 */
  assign n7455 = n7450 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:288:13 */
  assign n7456 = n7450 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:297:30 */
  assign n7459 = ir[2:0]; // extract
  /*# t80_alu.vhd:297:43 */
  assign n7461 = n7459 == 3'b110;
  /*# t80_alu.vhd:297:63 */
  assign n7463 = xy_state != 2'b00;
  /*# t80_alu.vhd:297:51 */
  assign n7464 = n7461 | n7463;
  /*# t80_alu.vhd:298:52 */
  assign n7465 = wz[11]; // extract
  /*# t80_alu.vhd:299:52 */
  assign n7466 = wz[13]; // extract
  /*# t80_alu.vhd:301:38 */
  assign n7467 = busb[3]; // extract
  /*# t80_alu.vhd:302:38 */
  assign n7468 = busb[5]; // extract
  /*# t80_alu.vhd:297:25 */
  assign n7469 = n7464 ? n7465 : n7467;
  /*# t80_alu.vhd:297:25 */
  assign n7470 = n7464 ? n7466 : n7468;
  /*# t80_alu.vhd:284:9 */
  assign n7472 = alu_op == 4'b1001;
  /*# t80_alu.vhd:306:37 */
  assign n7473 = busb | bitmask;
  /*# t80_alu.vhd:304:9 */
  assign n7475 = alu_op == 4'b1010;
  /*# t80_alu.vhd:309:41 */
  assign n7476 = ~bitmask;
  /*# t80_alu.vhd:309:37 */
  assign n7477 = busb & n7476;
  /*# t80_alu.vhd:307:9 */
  assign n7479 = alu_op == 4'b1011;
  /*# t80_alu.vhd:312:20 */
  assign n7480 = ir[5:3]; // extract
  /*# t80_alu.vhd:314:40 */
  assign n7481 = busa[6:0]; // extract
  /*# t80_alu.vhd:315:31 */
  assign n7482 = busa[7]; // extract
  /*# t80_alu.vhd:316:38 */
  assign n7483 = busa[7]; // extract
  /*# t80_alu.vhd:313:13 */
  assign n7485 = n7480 == 3'b000;
  /*# t80_alu.vhd:318:40 */
  assign n7486 = busa[6:0]; // extract
  /*# t80_alu.vhd:319:31 */
  assign n7487 = f_in[0]; // extract
  /*# t80_alu.vhd:320:38 */
  assign n7488 = busa[7]; // extract
  /*# t80_alu.vhd:317:13 */
  assign n7490 = n7480 == 3'b010;
  /*# t80_alu.vhd:322:40 */
  assign n7491 = busa[7:1]; // extract
  /*# t80_alu.vhd:323:31 */
  assign n7492 = busa[0]; // extract
  /*# t80_alu.vhd:324:38 */
  assign n7493 = busa[0]; // extract
  /*# t80_alu.vhd:321:13 */
  assign n7495 = n7480 == 3'b001;
  /*# t80_alu.vhd:326:40 */
  assign n7496 = busa[7:1]; // extract
  /*# t80_alu.vhd:327:31 */
  assign n7497 = f_in[0]; // extract
  /*# t80_alu.vhd:328:38 */
  assign n7498 = busa[0]; // extract
  /*# t80_alu.vhd:325:13 */
  assign n7500 = n7480 == 3'b011;
  /*# t80_alu.vhd:330:40 */
  assign n7501 = busa[6:0]; // extract
  /*# t80_alu.vhd:332:38 */
  assign n7503 = busa[7]; // extract
  /*# t80_alu.vhd:329:13 */
  assign n7505 = n7480 == 3'b100;
  /*# t80_alu.vhd:339:44 */
  assign n7506 = busa[6:0]; // extract
  /*# t80_alu.vhd:341:42 */
  assign n7508 = busa[7]; // extract
  /*# t80_alu.vhd:333:13 */
  assign n7510 = n7480 == 3'b110;
  /*# t80_alu.vhd:344:40 */
  assign n7511 = busa[7:1]; // extract
  /*# t80_alu.vhd:345:31 */
  assign n7512 = busa[7]; // extract
  /*# t80_alu.vhd:346:38 */
  assign n7513 = busa[0]; // extract
  /*# t80_alu.vhd:343:13 */
  assign n7515 = n7480 == 3'b101;
  /*# t80_alu.vhd:348:40 */
  assign n7516 = busa[7:1]; // extract
  /*# t80_alu.vhd:350:38 */
  assign n7518 = busa[0]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7519 = {n7515, n7510, n7505, n7500, n7495, n7490, n7485};
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7519)
      7'b1000000: n7520 = n7513;
      7'b0100000: n7520 = n7508;
      7'b0010000: n7520 = n7503;
      7'b0001000: n7520 = n7498;
      7'b0000100: n7520 = n7493;
      7'b0000010: n7520 = n7488;
      7'b0000001: n7520 = n7483;
      default: n7520 = n7518;
    endcase
  /*# t80_alu.vhd:322:40 */
  assign n7521 = n7491[0]; // extract
  /*# t80_alu.vhd:326:40 */
  assign n7522 = n7496[0]; // extract
  /*# t80_alu.vhd:344:40 */
  assign n7523 = n7511[0]; // extract
  /*# t80_alu.vhd:348:40 */
  assign n7524 = n7516[0]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7519)
      7'b1000000: n7525 = n7523;
      7'b0100000: n7525 = 1'b1;
      7'b0010000: n7525 = 1'b0;
      7'b0001000: n7525 = n7522;
      7'b0000100: n7525 = n7521;
      7'b0000010: n7525 = n7487;
      7'b0000001: n7525 = n7482;
      default: n7525 = n7524;
    endcase
  /*# t80_alu.vhd:314:40 */
  assign n7526 = n7481[5:0]; // extract
  /*# t80_alu.vhd:318:40 */
  assign n7527 = n7486[5:0]; // extract
  /*# t80_alu.vhd:322:40 */
  assign n7528 = n7491[6:1]; // extract
  /*# t80_alu.vhd:326:40 */
  assign n7529 = n7496[6:1]; // extract
  /*# t80_alu.vhd:330:40 */
  assign n7530 = n7501[5:0]; // extract
  /*# t80_alu.vhd:339:44 */
  assign n7531 = n7506[5:0]; // extract
  /*# t80_alu.vhd:344:40 */
  assign n7532 = n7511[6:1]; // extract
  /*# t80_alu.vhd:348:40 */
  assign n7533 = n7516[6:1]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7519)
      7'b1000000: n7534 = n7532;
      7'b0100000: n7534 = n7531;
      7'b0010000: n7534 = n7530;
      7'b0001000: n7534 = n7529;
      7'b0000100: n7534 = n7528;
      7'b0000010: n7534 = n7527;
      7'b0000001: n7534 = n7526;
      default: n7534 = n7533;
    endcase
  /*# t80_alu.vhd:314:40 */
  assign n7535 = n7481[6]; // extract
  /*# t80_alu.vhd:318:40 */
  assign n7536 = n7486[6]; // extract
  /*# t80_alu.vhd:330:40 */
  assign n7537 = n7501[6]; // extract
  /*# t80_alu.vhd:339:44 */
  assign n7538 = n7506[6]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7519)
      7'b1000000: n7539 = n7512;
      7'b0100000: n7539 = n7538;
      7'b0010000: n7539 = n7537;
      7'b0001000: n7539 = n7497;
      7'b0000100: n7539 = n7492;
      7'b0000010: n7539 = n7536;
      7'b0000001: n7539 = n7535;
      default: n7539 = 1'b0;
    endcase
  /*# t80_alu.vhd:160:18 */
  assign n7542 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:354:33 */
  assign n7543 = n7542[3]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7544 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:355:33 */
  assign n7545 = n7544[5]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7546 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:356:33 */
  assign n7547 = n7546[7]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7549 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:357:32 */
  assign n7550 = n7549 == 8'b00000000;
  /*# t80_alu.vhd:357:13 */
  assign n7553 = n7550 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:160:18 */
  assign n7554 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:362:38 */
  assign n7555 = n7554[0]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7556 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:362:49 */
  assign n7557 = n7556[1]; // extract
  /*# t80_alu.vhd:362:42 */
  assign n7558 = n7555 ^ n7557;
  /*# t80_alu.vhd:160:18 */
  assign n7559 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:362:60 */
  assign n7560 = n7559[2]; // extract
  /*# t80_alu.vhd:362:53 */
  assign n7561 = n7558 ^ n7560;
  /*# t80_alu.vhd:160:18 */
  assign n7562 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:362:71 */
  assign n7563 = n7562[3]; // extract
  /*# t80_alu.vhd:362:64 */
  assign n7564 = n7561 ^ n7563;
  /*# t80_alu.vhd:160:18 */
  assign n7565 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:363:20 */
  assign n7566 = n7565[4]; // extract
  /*# t80_alu.vhd:362:75 */
  assign n7567 = n7564 ^ n7566;
  /*# t80_alu.vhd:160:18 */
  assign n7568 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:363:31 */
  assign n7569 = n7568[5]; // extract
  /*# t80_alu.vhd:363:24 */
  assign n7570 = n7567 ^ n7569;
  /*# t80_alu.vhd:160:18 */
  assign n7571 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:363:42 */
  assign n7572 = n7571[6]; // extract
  /*# t80_alu.vhd:363:35 */
  assign n7573 = n7570 ^ n7572;
  /*# t80_alu.vhd:160:18 */
  assign n7574 = {n7539, n7534, n7525};
  /*# t80_alu.vhd:363:53 */
  assign n7575 = n7574[7]; // extract
  /*# t80_alu.vhd:363:46 */
  assign n7576 = n7573 ^ n7575;
  /*# t80_alu.vhd:362:30 */
  assign n7577 = ~n7576;
  /*# t80_alu.vhd:364:21 */
  assign n7579 = iset == 2'b00;
  /*# t80_alu.vhd:365:38 */
  assign n7580 = f_in[2]; // extract
  /*# t80_alu.vhd:366:38 */
  assign n7581 = f_in[7]; // extract
  /*# t80_alu.vhd:367:38 */
  assign n7582 = f_in[6]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7583 = {n7581, n7582};
  /*# t80_alu.vhd:364:13 */
  assign n7584 = n7579 ? n7580 : n7577;
  /*# t80_alu.vhd:98:9 */
  assign n7585 = {n7547, n7553};
  /*# t80_alu.vhd:364:13 */
  assign n7586 = n7579 ? n7583 : n7585;
  /*# t80_alu.vhd:310:9 */
  assign n7588 = alu_op == 4'b1000;
  /*# t80_alu.vhd:166:9 */
  assign n7589 = {n7588, n7479, n7475, n7472, n7446, n7398, n7300};
  /*# t80_alu.vhd:98:9 */
  assign n7590 = f_in[0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7591 = n7520;
      7'b0100000: n7591 = n7590;
      7'b0010000: n7591 = n7590;
      7'b0001000: n7591 = n7590;
      7'b0000100: n7591 = n7590;
      7'b0000010: n7591 = n7372;
      7'b0000001: n7591 = n7216;
      default: n7591 = n7590;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7592 = f_in[1]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7593 = 1'b0;
      7'b0100000: n7593 = n7592;
      7'b0010000: n7593 = n7592;
      7'b0001000: n7593 = 1'b0;
      7'b0000100: n7593 = 1'b0;
      7'b0000010: n7593 = n7592;
      7'b0000001: n7593 = n7217;
      default: n7593 = n7592;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7594 = f_in[2]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7595 = n7584;
      7'b0100000: n7595 = n7594;
      7'b0010000: n7595 = n7594;
      7'b0001000: n7595 = n7455;
      7'b0000100: n7595 = n7441;
      7'b0000010: n7595 = n7396;
      7'b0000001: n7595 = n7275;
      default: n7595 = n7594;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7596 = f_in[3]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7597 = n7543;
      7'b0100000: n7597 = n7596;
      7'b0010000: n7597 = n7596;
      7'b0001000: n7597 = n7469;
      7'b0000100: n7597 = n7407;
      7'b0000010: n7597 = n7368;
      7'b0000001: n7597 = n7229;
      default: n7597 = n7596;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7598 = f_in[4]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7599 = 1'b0;
      7'b0100000: n7599 = n7598;
      7'b0010000: n7599 = n7598;
      7'b0001000: n7599 = 1'b1;
      7'b0000100: n7599 = 1'b0;
      7'b0000010: n7599 = n7366;
      7'b0000001: n7599 = n7220;
      default: n7599 = n7598;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7600 = f_in[5]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7601 = n7545;
      7'b0100000: n7601 = n7600;
      7'b0010000: n7601 = n7600;
      7'b0001000: n7601 = n7470;
      7'b0000100: n7601 = n7409;
      7'b0000010: n7601 = n7369;
      7'b0000001: n7601 = n7230;
      default: n7601 = n7600;
    endcase
  /*# t80_alu.vhd:214:13 */
  assign n7602 = n7277[0]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7603 = n7586[0]; // extract
  /*# t80_alu.vhd:98:9 */
  assign n7604 = f_in[6]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7605 = n7603;
      7'b0100000: n7605 = n7604;
      7'b0010000: n7605 = n7604;
      7'b0001000: n7605 = n7456;
      7'b0000100: n7605 = n7415;
      7'b0000010: n7605 = n7379;
      7'b0000001: n7605 = n7602;
      default: n7605 = n7604;
    endcase
  /*# t80_alu.vhd:214:13 */
  assign n7606 = n7277[1]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7607 = n7586[1]; // extract
  /*# t80_alu.vhd:98:9 */
  assign n7608 = f_in[7]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7609 = n7607;
      7'b0100000: n7609 = n7608;
      7'b0010000: n7609 = n7608;
      7'b0001000: n7609 = n7448;
      7'b0000100: n7609 = n7417;
      7'b0000010: n7609 = n7380;
      7'b0000001: n7609 = n7606;
      default: n7609 = n7608;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7617 = n7221[0]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7618 = n7373[0]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7619 = n7403[0]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7620 = n7447[0]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7621 = n7473[0]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7622 = n7477[0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7624 = n7525;
      7'b0100000: n7624 = n7622;
      7'b0010000: n7624 = n7621;
      7'b0001000: n7624 = n7620;
      7'b0000100: n7624 = n7619;
      7'b0000010: n7624 = n7618;
      7'b0000001: n7624 = n7617;
      default: n7624 = 1'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7625 = n7221[3:1]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7626 = n7373[3:1]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7627 = n7403[3:1]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7628 = n7447[3:1]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7629 = n7473[3:1]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7630 = n7477[3:1]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7631 = n7534[2:0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7633 = n7631;
      7'b0100000: n7633 = n7630;
      7'b0010000: n7633 = n7629;
      7'b0001000: n7633 = n7628;
      7'b0000100: n7633 = n7627;
      7'b0000010: n7633 = n7626;
      7'b0000001: n7633 = n7625;
      default: n7633 = 3'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7634 = n7221[6:4]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7635 = n7373[6:4]; // extract
  /*# t80_alu.vhd:266:36 */
  assign n7636 = n7399[2:0]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7637 = n7447[6:4]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7638 = n7473[6:4]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7639 = n7477[6:4]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7640 = n7534[5:3]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7642 = n7640;
      7'b0100000: n7642 = n7639;
      7'b0010000: n7642 = n7638;
      7'b0001000: n7642 = n7637;
      7'b0000100: n7642 = n7636;
      7'b0000010: n7642 = n7635;
      7'b0000001: n7642 = n7634;
      default: n7642 = 3'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7643 = n7221[7]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7644 = n7373[7]; // extract
  /*# t80_alu.vhd:266:36 */
  assign n7645 = n7399[3]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7646 = n7447[7]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7647 = n7473[7]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7648 = n7477[7]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7589)
      7'b1000000: n7650 = n7539;
      7'b0100000: n7650 = n7648;
      7'b0010000: n7650 = n7647;
      7'b0001000: n7650 = n7646;
      7'b0000100: n7650 = n7645;
      7'b0000010: n7650 = n7644;
      7'b0000001: n7650 = n7643;
      default: n7650 = 1'bX;
    endcase
  /*# t80_alu.vhd:160:18 */
  assign n7658 = {n7650, n7642, n7633, n7624};
  /*# t80_alu.vhd:129:13 */
  assign n7661 = {n7177, n7155, n7133};
  /*# t80_alu.vhd:98:9 */
  assign n7662 = {n7609, n7605, n7601, n7599, n7597, n7595, n7593, n7591};
endmodule

module t80_mcode_Brtl_0_0_0_1_2_3_4_5_6_7
  (input  [7:0] ir,
   input  [1:0] iset,
   input  [2:0] mcycle,
   input  [7:0] f,
   input  nmicycle,
   input  intcycle,
   input  [1:0] xy_state,
   output [2:0] mcycles,
   output [2:0] tstates,
   output [1:0] prefix,
   output inc_pc,
   output inc_wz,
   output [3:0] incdec_16,
   output read_to_reg,
   output read_to_acc,
   output [3:0] set_busa_to,
   output [3:0] set_busb_to,
   output [3:0] alu_op,
   output save_alu,
   output preservec,
   output arith16,
   output [2:0] set_addr_to,
   output iorq,
   output jump,
   output jumpe,
   output jumpxy,
   output call,
   output rstp,
   output ldz,
   output ldw,
   output ldsphl,
   output [2:0] special_ld,
   output exchangedh,
   output exchangerp,
   output exchangeaf,
   output exchangers,
   output i_djnz,
   output i_cpl,
   output i_ccf,
   output i_scf,
   output i_retn,
   output i_bt,
   output i_bc,
   output i_btr,
   output i_rld,
   output i_rrd,
   output i_inrc,
   output i_mulub,
   output i_mulu,
   output [1:0] setwz,
   output setdi,
   output setei,
   output [1:0] imode,
   output halt,
   output noread,
   output write,
   output xybit_undoc,
   input  r800_mode);
  wire [2:0] n2041;
  wire [2:0] n2042;
  wire [1:0] n2043;
  wire n2045;
  wire [2:0] n2048;
  wire [2:0] n2049;
  wire [3:0] n2051;
  wire n2053;
  wire n2055;
  wire n2056;
  wire n2058;
  wire n2059;
  wire n2061;
  wire n2062;
  wire n2064;
  wire n2065;
  wire n2067;
  wire n2068;
  wire n2070;
  wire n2071;
  wire n2073;
  wire n2074;
  wire n2076;
  wire n2077;
  wire n2079;
  wire n2080;
  wire n2082;
  wire n2083;
  wire n2085;
  wire n2086;
  wire n2088;
  wire n2089;
  wire n2091;
  wire n2092;
  wire n2094;
  wire n2095;
  wire n2097;
  wire n2098;
  wire n2100;
  wire n2101;
  wire n2103;
  wire n2104;
  wire n2106;
  wire n2107;
  wire n2109;
  wire n2110;
  wire n2112;
  wire n2113;
  wire n2115;
  wire n2116;
  wire n2118;
  wire n2119;
  wire n2121;
  wire n2122;
  wire n2124;
  wire n2125;
  wire n2127;
  wire n2128;
  wire n2130;
  wire n2131;
  wire n2133;
  wire n2134;
  wire n2136;
  wire n2137;
  wire n2139;
  wire n2140;
  wire n2142;
  wire n2143;
  wire n2145;
  wire n2146;
  wire n2148;
  wire n2149;
  wire n2151;
  wire n2152;
  wire n2154;
  wire n2155;
  wire n2157;
  wire n2158;
  wire n2160;
  wire n2161;
  wire n2163;
  wire n2164;
  wire n2166;
  wire n2167;
  wire n2169;
  wire n2170;
  wire n2172;
  wire n2173;
  wire n2175;
  wire n2176;
  wire n2178;
  wire n2179;
  wire n2181;
  wire n2182;
  wire n2184;
  wire n2185;
  wire n2187;
  wire n2188;
  wire n2190;
  wire n2191;
  wire n2193;
  wire n2194;
  wire n2196;
  wire n2197;
  wire [30:0] n2198;
  wire n2200;
  reg n2203;
  reg n2206;
  reg [2:0] n2208;
  wire n2210;
  wire n2212;
  wire n2213;
  wire n2215;
  wire n2216;
  wire n2218;
  wire n2219;
  wire n2221;
  wire n2222;
  wire n2224;
  wire n2225;
  wire n2227;
  wire n2228;
  wire [30:0] n2229;
  wire n2231;
  wire n2233;
  wire [1:0] n2234;
  reg n2237;
  reg [2:0] n2239;
  reg [2:0] n2242;
  wire n2244;
  wire n2246;
  wire n2247;
  wire n2249;
  wire n2250;
  wire n2252;
  wire n2253;
  wire n2255;
  wire n2256;
  wire n2258;
  wire n2259;
  wire n2261;
  wire n2262;
  wire [30:0] n2263;
  wire n2266;
  wire n2268;
  wire [1:0] n2269;
  reg [2:0] n2271;
  reg n2273;
  reg [2:0] n2276;
  reg n2279;
  wire n2281;
  wire n2283;
  wire n2284;
  wire n2286;
  wire n2287;
  wire n2289;
  wire n2290;
  wire n2292;
  wire n2293;
  wire n2295;
  wire n2296;
  wire n2298;
  wire n2299;
  wire [30:0] n2300;
  wire n2303;
  wire n2305;
  wire [1:0] n2306;
  reg n2309;
  reg [2:0] n2311;
  reg n2313;
  reg [2:0] n2316;
  reg n2319;
  wire n2321;
  wire [30:0] n2322;
  wire n2324;
  wire n2326;
  wire [1:0] n2327;
  reg n2330;
  reg [2:0] n2333;
  reg [1:0] n2336;
  wire n2338;
  wire [30:0] n2339;
  wire n2341;
  wire n2343;
  wire [1:0] n2344;
  reg n2347;
  reg [2:0] n2350;
  reg [1:0] n2353;
  wire n2355;
  wire [30:0] n2356;
  wire n2358;
  wire n2360;
  wire n2362;
  wire [2:0] n2363;
  reg n2367;
  reg n2370;
  reg [2:0] n2373;
  reg n2376;
  reg [1:0] n2379;
  wire n2381;
  wire [30:0] n2382;
  wire n2384;
  wire n2386;
  wire [1:0] n2387;
  reg [3:0] n2390;
  reg [2:0] n2393;
  reg [1:0] n2396;
  reg n2399;
  wire n2401;
  wire [30:0] n2402;
  wire n2404;
  wire n2406;
  wire [1:0] n2407;
  reg [3:0] n2410;
  reg [2:0] n2413;
  reg [1:0] n2416;
  reg n2419;
  wire n2421;
  wire [30:0] n2422;
  wire n2424;
  wire n2426;
  wire n2428;
  wire [2:0] n2429;
  reg n2433;
  reg [3:0] n2436;
  reg [2:0] n2439;
  reg n2442;
  reg [1:0] n2445;
  reg n2448;
  wire n2450;
  wire [30:0] n2451;
  wire n2453;
  wire [2:0] n2455;
  wire [2:0] n2457;
  wire n2460;
  wire n2462;
  wire n2464;
  wire [2:0] n2466;
  wire [2:0] n2468;
  wire n2471;
  wire n2473;
  wire [1:0] n2474;
  reg n2478;
  reg n2482;
  reg [2:0] n2484;
  reg n2486;
  wire n2488;
  wire n2490;
  wire n2491;
  wire n2493;
  wire n2494;
  wire n2496;
  wire n2497;
  wire [30:0] n2498;
  wire n2500;
  wire n2502;
  wire n2505;
  wire n2508;
  wire [3:0] n2509;
  reg n2513;
  reg n2516;
  reg n2520;
  reg [2:0] n2522;
  reg [2:0] n2526;
  reg n2529;
  reg n2532;
  wire n2534;
  wire [30:0] n2535;
  wire n2537;
  wire n2539;
  wire n2541;
  wire n2543;
  wire [3:0] n2544;
  reg n2548;
  reg n2551;
  reg [3:0] n2555;
  reg [2:0] n2559;
  reg n2562;
  reg n2565;
  reg n2569;
  wire n2571;
  wire n2573;
  wire [30:0] n2574;
  wire n2576;
  wire [3:0] n2579;
  wire [3:0] n2581;
  wire n2583;
  wire n2585;
  wire [3:0] n2588;
  wire [3:0] n2590;
  wire n2592;
  wire n2594;
  wire [2:0] n2595;
  reg [2:0] n2597;
  reg [3:0] n2601;
  reg [3:0] n2603;
  reg [2:0] n2607;
  reg n2611;
  wire n2613;
  wire n2615;
  wire n2616;
  wire n2618;
  wire n2619;
  wire n2621;
  wire n2622;
  wire [30:0] n2623;
  wire n2625;
  wire n2627;
  wire [2:0] n2629;
  wire [2:0] n2631;
  wire n2634;
  wire n2636;
  wire n2638;
  wire [2:0] n2640;
  wire [2:0] n2642;
  wire n2645;
  wire n2647;
  wire [2:0] n2648;
  reg [3:0] n2652;
  reg n2656;
  reg [2:0] n2658;
  reg n2660;
  reg [2:0] n2664;
  wire n2666;
  wire n2668;
  wire n2669;
  wire n2671;
  wire n2672;
  wire n2674;
  wire n2675;
  wire n2677;
  wire n2679;
  wire n2681;
  wire [30:0] n2682;
  wire n2684;
  wire n2686;
  wire n2688;
  wire n2690;
  wire n2692;
  wire [4:0] n2693;
  reg [2:0] n2696;
  reg [3:0] n2700;
  reg n2704;
  reg [3:0] n2708;
  reg [3:0] n2712;
  reg [2:0] n2718;
  reg n2721;
  reg n2724;
  reg n2728;
  wire n2730;
  wire n2733;
  wire n2735;
  wire n2736;
  wire n2738;
  wire n2739;
  wire n2741;
  wire n2742;
  wire n2744;
  wire n2745;
  wire n2747;
  wire n2748;
  wire n2750;
  wire n2751;
  wire n2753;
  wire n2754;
  wire n2756;
  wire n2757;
  wire n2759;
  wire n2760;
  wire n2762;
  wire n2763;
  wire n2765;
  wire n2766;
  wire n2768;
  wire n2769;
  wire n2771;
  wire n2772;
  wire n2774;
  wire n2775;
  wire n2777;
  wire n2778;
  wire n2780;
  wire n2781;
  wire n2783;
  wire n2784;
  wire n2786;
  wire n2787;
  wire n2789;
  wire n2790;
  wire n2792;
  wire n2793;
  wire n2795;
  wire n2796;
  wire n2798;
  wire n2799;
  wire n2801;
  wire n2802;
  wire n2804;
  wire n2805;
  wire n2807;
  wire n2808;
  wire n2810;
  wire n2811;
  wire n2813;
  wire n2814;
  wire n2816;
  wire n2817;
  wire n2819;
  wire n2820;
  wire n2822;
  wire n2823;
  wire n2825;
  wire n2826;
  wire n2828;
  wire n2829;
  wire n2831;
  wire n2832;
  wire n2834;
  wire n2835;
  wire n2837;
  wire n2838;
  wire n2840;
  wire n2841;
  wire n2843;
  wire n2844;
  wire n2846;
  wire n2847;
  wire n2849;
  wire n2850;
  wire n2852;
  wire n2853;
  wire n2855;
  wire n2856;
  wire n2858;
  wire n2859;
  wire n2861;
  wire n2862;
  wire n2864;
  wire n2865;
  wire n2867;
  wire n2868;
  wire n2870;
  wire n2871;
  wire n2873;
  wire n2874;
  wire n2876;
  wire n2877;
  wire n2879;
  wire n2880;
  wire n2882;
  wire n2883;
  wire n2885;
  wire n2886;
  wire n2888;
  wire n2889;
  wire n2891;
  wire n2892;
  wire n2894;
  wire n2895;
  wire n2897;
  wire n2898;
  wire [30:0] n2899;
  wire n2901;
  wire n2904;
  wire [1:0] n2905;
  reg n2908;
  reg [2:0] n2910;
  reg [2:0] n2912;
  reg n2915;
  reg [2:0] n2918;
  wire n2920;
  wire n2922;
  wire n2923;
  wire n2925;
  wire n2926;
  wire n2928;
  wire n2929;
  wire n2931;
  wire n2932;
  wire n2934;
  wire n2935;
  wire n2937;
  wire n2938;
  wire n2940;
  wire n2941;
  wire n2943;
  wire n2947;
  wire n2950;
  wire [2:0] n2952;
  wire [2:0] n2954;
  wire n2957;
  wire n2959;
  wire n2961;
  wire n2962;
  wire n2964;
  wire n2965;
  wire n2967;
  wire n2968;
  wire n2970;
  wire n2971;
  wire n2973;
  wire n2974;
  wire n2976;
  wire n2977;
  wire n2979;
  wire n2980;
  wire n2982;
  wire n2984;
  wire n2985;
  wire n2987;
  wire n2988;
  wire n2990;
  wire n2991;
  wire n2993;
  wire n2994;
  wire n2996;
  wire n2997;
  wire n2999;
  wire n3000;
  wire [30:0] n3001;
  wire n3003;
  wire n3005;
  wire n3007;
  wire [2:0] n3008;
  reg [2:0] n3010;
  reg n3013;
  reg [2:0] n3015;
  reg [3:0] n3018;
  reg [3:0] n3020;
  reg n3023;
  reg n3026;
  reg [2:0] n3030;
  reg n3033;
  wire n3035;
  wire n3037;
  wire n3039;
  wire n3040;
  wire n3042;
  wire n3043;
  wire n3045;
  wire n3046;
  wire n3048;
  wire n3049;
  wire n3051;
  wire n3052;
  wire n3054;
  wire n3055;
  wire [30:0] n3056;
  wire n3058;
  wire n3060;
  wire n3062;
  wire [2:0] n3063;
  reg [2:0] n3065;
  reg n3068;
  reg [2:0] n3070;
  reg [3:0] n3073;
  reg [3:0] n3075;
  reg n3078;
  reg n3081;
  reg [2:0] n3085;
  reg n3088;
  wire n3090;
  wire n3093;
  wire n3095;
  wire n3097;
  wire n3099;
  wire [30:0] n3100;
  wire n3102;
  wire n3104;
  wire n3106;
  wire [2:0] n3107;
  reg [2:0] n3109;
  reg [3:0] n3113;
  reg [3:0] n3117;
  reg [2:0] n3121;
  reg n3125;
  wire [30:0] n3126;
  wire n3128;
  wire n3130;
  wire n3132;
  wire n3134;
  wire n3136;
  wire [4:0] n3137;
  reg [2:0] n3139;
  reg n3142;
  reg [3:0] n3146;
  reg [3:0] n3150;
  reg [2:0] n3154;
  reg n3157;
  reg n3161;
  reg n3165;
  wire [2:0] n3168;
  wire [2:0] n3169;
  wire n3171;
  wire [3:0] n3173;
  wire [3:0] n3175;
  wire [2:0] n3177;
  wire n3179;
  wire n3181;
  wire n3183;
  wire [2:0] n3185;
  wire [2:0] n3186;
  wire n3188;
  wire [3:0] n3189;
  wire [3:0] n3190;
  wire [2:0] n3191;
  wire n3193;
  wire n3195;
  wire n3196;
  wire n3198;
  wire n3200;
  wire n3202;
  wire n3204;
  wire [30:0] n3205;
  wire [1:0] n3207;
  wire [30:0] n3208;
  wire [1:0] n3209;
  wire n3212;
  wire n3214;
  wire n3215;
  wire n3217;
  wire n3218;
  reg n3220;
  reg [1:0] n3222;
  reg n3225;
  wire n3227;
  wire [1:0] n3229;
  wire [30:0] n3230;
  wire [1:0] n3231;
  wire n3233;
  wire n3235;
  wire n3236;
  wire n3238;
  wire n3239;
  reg n3242;
  reg [1:0] n3244;
  reg n3247;
  wire n3249;
  wire [1:0] n3250;
  reg [2:0] n3252;
  reg n3256;
  reg [2:0] n3258;
  reg n3260;
  reg [1:0] n3262;
  reg n3264;
  reg [3:0] n3267;
  reg n3271;
  reg n3275;
  reg [1:0] n3278;
  reg n3282;
  wire n3284;
  wire n3286;
  wire n3287;
  wire n3289;
  wire n3290;
  wire n3292;
  wire n3293;
  wire n3296;
  wire n3298;
  wire n3299;
  wire n3301;
  wire n3302;
  wire n3304;
  wire n3305;
  wire n3308;
  wire n3310;
  wire n3311;
  wire n3313;
  wire n3314;
  wire n3316;
  wire n3317;
  wire n3320;
  wire n3322;
  wire n3323;
  wire n3325;
  wire n3326;
  wire n3328;
  wire n3329;
  wire [30:0] n3330;
  wire n3332;
  wire n3334;
  wire [1:0] n3335;
  reg n3339;
  reg n3342;
  reg n3345;
  reg n3348;
  wire n3350;
  wire [30:0] n3352;
  wire n3354;
  wire [2:0] n3356;
  wire n3361;
  wire n3362;
  wire n3364;
  wire n3365;
  wire n3367;
  wire n3368;
  wire n3369;
  wire n3371;
  wire n3372;
  wire n3374;
  wire n3375;
  wire n3376;
  wire n3378;
  wire n3379;
  wire n3381;
  wire n3382;
  wire n3383;
  wire n3385;
  wire n3386;
  wire n3388;
  wire [7:0] n3389;
  reg n3391;
  wire n3394;
  wire n3396;
  wire [1:0] n3397;
  reg n3401;
  reg n3403;
  reg n3406;
  reg n3409;
  wire n3411;
  wire n3413;
  wire n3414;
  wire n3416;
  wire n3417;
  wire n3419;
  wire n3420;
  wire n3422;
  wire n3423;
  wire n3425;
  wire n3426;
  wire n3428;
  wire n3429;
  wire n3431;
  wire n3432;
  wire [30:0] n3433;
  wire n3435;
  wire n3437;
  wire [1:0] n3438;
  reg [2:0] n3440;
  reg n3443;
  reg n3446;
  reg n3449;
  wire n3451;
  wire [30:0] n3452;
  wire n3453;
  wire n3454;
  wire [2:0] n3457;
  wire n3459;
  wire n3461;
  wire [1:0] n3462;
  reg [2:0] n3464;
  reg [2:0] n3467;
  reg n3470;
  reg n3473;
  reg n3476;
  wire n3478;
  wire [30:0] n3479;
  wire n3480;
  wire [2:0] n3483;
  wire n3485;
  wire n3487;
  wire [1:0] n3488;
  reg [2:0] n3490;
  reg [2:0] n3493;
  reg n3496;
  reg n3499;
  reg n3502;
  wire n3504;
  wire [30:0] n3505;
  wire n3506;
  wire n3507;
  wire [2:0] n3510;
  wire n3512;
  wire n3514;
  wire [1:0] n3515;
  reg [2:0] n3517;
  reg [2:0] n3520;
  reg n3523;
  reg n3526;
  reg n3529;
  wire n3531;
  wire [30:0] n3532;
  wire n3533;
  wire [2:0] n3536;
  wire n3538;
  wire n3540;
  wire [1:0] n3541;
  reg [2:0] n3543;
  reg [2:0] n3546;
  reg n3549;
  reg n3552;
  reg n3555;
  wire n3557;
  wire n3559;
  wire [30:0] n3560;
  wire n3563;
  wire n3565;
  wire n3567;
  wire [2:0] n3568;
  reg [2:0] n3571;
  reg n3574;
  reg n3577;
  reg [2:0] n3579;
  reg [3:0] n3582;
  reg [3:0] n3584;
  reg n3587;
  reg n3590;
  reg n3594;
  reg n3597;
  wire n3599;
  wire [30:0] n3600;
  wire n3602;
  wire n3604;
  wire n3606;
  wire n3608;
  wire [3:0] n3609;
  reg [2:0] n3611;
  reg n3615;
  reg [3:0] n3619;
  reg [3:0] n3623;
  reg [2:0] n3627;
  reg n3630;
  reg n3633;
  reg n3636;
  reg n3640;
  wire n3642;
  wire [30:0] n3645;
  wire n3647;
  wire [2:0] n3649;
  wire n3654;
  wire n3655;
  wire n3657;
  wire n3658;
  wire n3660;
  wire n3661;
  wire n3662;
  wire n3664;
  wire n3665;
  wire n3667;
  wire n3668;
  wire n3669;
  wire n3671;
  wire n3672;
  wire n3674;
  wire n3675;
  wire n3676;
  wire n3678;
  wire n3679;
  wire n3681;
  wire [7:0] n3682;
  reg n3684;
  wire [2:0] n3687;
  wire [2:0] n3689;
  wire [3:0] n3692;
  wire [3:0] n3695;
  wire [2:0] n3698;
  wire n3700;
  wire n3702;
  wire n3704;
  wire [3:0] n3705;
  reg [2:0] n3707;
  reg [2:0] n3709;
  reg n3713;
  reg [3:0] n3716;
  reg [3:0] n3719;
  reg [2:0] n3722;
  reg n3725;
  reg n3728;
  reg n3731;
  reg n3735;
  wire n3737;
  wire n3739;
  wire n3740;
  wire n3742;
  wire n3743;
  wire n3745;
  wire n3746;
  wire n3748;
  wire n3749;
  wire n3751;
  wire n3752;
  wire n3754;
  wire n3755;
  wire n3757;
  wire n3758;
  wire [30:0] n3759;
  wire n3761;
  wire n3763;
  wire n3765;
  wire [2:0] n3766;
  reg [3:0] n3770;
  reg [2:0] n3774;
  reg n3777;
  reg n3780;
  wire n3782;
  wire [30:0] n3784;
  wire [2:0] n3786;
  wire n3791;
  wire n3792;
  wire n3794;
  wire n3795;
  wire n3797;
  wire n3798;
  wire n3799;
  wire n3801;
  wire n3802;
  wire n3804;
  wire n3805;
  wire n3806;
  wire n3808;
  wire n3809;
  wire n3811;
  wire n3812;
  wire n3813;
  wire n3815;
  wire n3816;
  wire n3818;
  wire [7:0] n3819;
  reg n3821;
  wire [2:0] n3824;
  wire [2:0] n3827;
  wire n3829;
  wire n3831;
  wire n3833;
  wire [2:0] n3834;
  reg [2:0] n3836;
  reg [2:0] n3839;
  reg [3:0] n3843;
  reg [2:0] n3846;
  reg n3849;
  reg n3852;
  wire n3854;
  wire n3856;
  wire n3857;
  wire n3859;
  wire n3860;
  wire n3862;
  wire n3863;
  wire n3865;
  wire n3866;
  wire n3868;
  wire n3869;
  wire n3871;
  wire n3872;
  wire n3874;
  wire n3875;
  wire [30:0] n3876;
  wire n3878;
  wire n3880;
  wire n3882;
  wire [2:0] n3883;
  reg [2:0] n3885;
  reg [3:0] n3889;
  reg [3:0] n3893;
  reg [2:0] n3897;
  reg n3900;
  reg n3904;
  wire n3906;
  wire n3908;
  wire n3909;
  wire n3911;
  wire n3912;
  wire n3914;
  wire n3915;
  wire n3917;
  wire n3918;
  wire n3920;
  wire n3921;
  wire n3923;
  wire n3924;
  wire n3926;
  wire n3927;
  wire [30:0] n3928;
  wire n3930;
  wire n3932;
  wire [1:0] n3933;
  reg n3936;
  reg n3939;
  reg [2:0] n3942;
  reg n3945;
  wire n3947;
  wire [30:0] n3948;
  wire n3950;
  wire n3952;
  wire [1:0] n3953;
  reg n3956;
  reg [3:0] n3959;
  reg [2:0] n3962;
  reg n3965;
  reg n3968;
  wire n3970;
  wire n3972;
  wire n3974;
  wire n3976;
  wire n3978;
  wire n3979;
  wire [58:0] n3980;
  reg [2:0] n4013;
  reg [2:0] n4018;
  reg [1:0] n4024;
  reg n4027;
  reg n4030;
  wire [1:0] n4031;
  wire [1:0] n4032;
  wire [1:0] n4033;
  wire [1:0] n4034;
  wire [1:0] n4035;
  wire [1:0] n4036;
  wire [1:0] n4037;
  wire [1:0] n4038;
  wire [1:0] n4039;
  reg [1:0] n4042;
  wire [1:0] n4043;
  wire [1:0] n4044;
  wire [1:0] n4045;
  wire [1:0] n4046;
  wire [1:0] n4047;
  wire [1:0] n4048;
  wire [1:0] n4049;
  wire [1:0] n4050;
  wire [1:0] n4051;
  reg [1:0] n4054;
  reg n4063;
  reg n4066;
  wire [2:0] n4067;
  reg [2:0] n4070;
  wire n4071;
  reg n4074;
  wire n4075;
  wire n4076;
  wire n4077;
  wire n4078;
  wire n4079;
  wire n4080;
  wire n4081;
  wire n4082;
  wire n4083;
  wire n4084;
  wire n4085;
  wire n4086;
  wire n4088;
  wire n4090;
  wire n4091;
  wire n4092;
  wire n4093;
  wire n4094;
  wire n4095;
  wire n4096;
  reg n4099;
  wire [1:0] n4100;
  wire [1:0] n4101;
  wire [1:0] n4102;
  wire [1:0] n4103;
  wire [1:0] n4104;
  wire [1:0] n4105;
  wire [1:0] n4106;
  wire [1:0] n4107;
  wire [1:0] n4108;
  wire [1:0] n4109;
  wire [1:0] n4110;
  wire [1:0] n4111;
  wire [1:0] n4113;
  wire [1:0] n4115;
  wire [1:0] n4116;
  wire [1:0] n4117;
  wire [1:0] n4118;
  wire [1:0] n4119;
  wire [1:0] n4120;
  wire [1:0] n4121;
  reg [1:0] n4124;
  wire n4125;
  wire n4126;
  wire n4127;
  wire n4128;
  wire n4129;
  wire n4130;
  wire n4132;
  wire n4134;
  wire n4135;
  wire n4136;
  wire n4137;
  wire n4138;
  wire n4139;
  wire n4140;
  reg n4143;
  reg [3:0] n4149;
  reg n4157;
  reg n4162;
  reg n4165;
  reg [2:0] n4168;
  reg n4171;
  reg n4174;
  reg n4177;
  reg n4181;
  reg n4184;
  reg n4187;
  reg n4190;
  reg n4193;
  reg n4197;
  reg n4201;
  reg n4205;
  reg n4209;
  reg n4213;
  reg n4216;
  reg n4220;
  reg n4224;
  reg n4228;
  reg [1:0] n4231;
  reg n4235;
  reg n4239;
  reg n4243;
  reg n4246;
  reg n4249;
  wire n4251;
  wire [2:0] n4252;
  wire [2:0] n4253;
  wire n4255;
  wire n4257;
  wire n4260;
  wire [3:0] n4262;
  wire n4265;
  wire [30:0] n4266;
  wire n4268;
  wire n4270;
  wire n4271;
  wire n4273;
  wire n4275;
  wire [2:0] n4276;
  reg [2:0] n4278;
  reg n4281;
  reg [3:0] n4283;
  reg n4286;
  reg [2:0] n4290;
  reg n4293;
  wire [2:0] n4296;
  wire [2:0] n4297;
  wire n4298;
  wire [3:0] n4299;
  wire n4300;
  wire [2:0] n4302;
  wire n4304;
  wire n4307;
  wire n4309;
  wire n4311;
  wire n4312;
  wire n4314;
  wire n4315;
  wire n4317;
  wire n4318;
  wire n4320;
  wire n4321;
  wire n4323;
  wire n4324;
  wire n4326;
  wire n4327;
  wire n4329;
  wire n4330;
  wire n4332;
  wire n4333;
  wire n4335;
  wire n4336;
  wire n4338;
  wire n4339;
  wire n4341;
  wire n4342;
  wire n4344;
  wire n4345;
  wire n4347;
  wire n4348;
  wire n4350;
  wire n4351;
  wire n4353;
  wire n4354;
  wire n4356;
  wire n4357;
  wire n4359;
  wire n4360;
  wire n4362;
  wire n4363;
  wire n4365;
  wire n4366;
  wire n4368;
  wire n4369;
  wire n4371;
  wire n4372;
  wire n4374;
  wire n4375;
  wire n4377;
  wire n4378;
  wire n4380;
  wire n4381;
  wire n4383;
  wire n4384;
  wire n4386;
  wire n4387;
  wire n4389;
  wire n4390;
  wire n4392;
  wire n4393;
  wire n4395;
  wire n4396;
  wire n4398;
  wire n4399;
  wire n4401;
  wire n4402;
  wire n4404;
  wire n4405;
  wire n4407;
  wire n4408;
  wire n4410;
  wire n4411;
  wire n4413;
  wire n4414;
  wire n4416;
  wire n4417;
  wire n4419;
  wire n4420;
  wire n4422;
  wire n4423;
  wire n4425;
  wire n4426;
  wire n4428;
  wire n4429;
  wire n4431;
  wire n4432;
  wire n4434;
  wire n4435;
  wire n4437;
  wire n4438;
  wire n4440;
  wire n4441;
  wire n4443;
  wire n4444;
  wire n4446;
  wire n4447;
  wire n4449;
  wire n4450;
  wire n4452;
  wire n4453;
  wire n4455;
  wire n4456;
  wire n4458;
  wire n4459;
  wire n4461;
  wire n4462;
  wire n4464;
  wire n4465;
  wire n4467;
  wire n4468;
  wire n4470;
  wire n4471;
  wire n4473;
  wire n4474;
  wire [30:0] n4475;
  wire n4477;
  wire n4479;
  wire n4480;
  wire n4482;
  wire n4484;
  wire [2:0] n4485;
  reg [2:0] n4487;
  reg n4490;
  reg [3:0] n4492;
  reg n4495;
  reg [2:0] n4499;
  reg n4502;
  wire n4504;
  wire n4506;
  wire n4507;
  wire n4509;
  wire n4510;
  wire n4512;
  wire n4513;
  wire n4515;
  wire n4516;
  wire n4518;
  wire n4519;
  wire n4521;
  wire n4522;
  wire n4524;
  wire n4525;
  wire n4527;
  wire n4529;
  wire [2:0] n4530;
  wire [2:0] n4531;
  wire [3:0] n4533;
  wire [30:0] n4534;
  wire n4536;
  wire n4538;
  wire n4539;
  wire n4541;
  wire [1:0] n4542;
  reg [2:0] n4544;
  reg [3:0] n4546;
  reg [2:0] n4549;
  wire [2:0] n4552;
  wire [2:0] n4553;
  wire n4554;
  wire [3:0] n4555;
  wire [2:0] n4557;
  wire n4560;
  wire n4562;
  wire n4564;
  wire n4565;
  wire n4567;
  wire n4568;
  wire n4570;
  wire n4571;
  wire n4573;
  wire n4574;
  wire n4576;
  wire n4577;
  wire n4579;
  wire n4580;
  wire n4582;
  wire n4583;
  wire n4585;
  wire n4586;
  wire n4588;
  wire n4589;
  wire n4591;
  wire n4592;
  wire n4594;
  wire n4595;
  wire n4597;
  wire n4598;
  wire n4600;
  wire n4601;
  wire n4603;
  wire n4604;
  wire n4606;
  wire n4607;
  wire n4609;
  wire n4610;
  wire n4612;
  wire n4613;
  wire n4615;
  wire n4616;
  wire n4618;
  wire n4619;
  wire n4621;
  wire n4622;
  wire n4624;
  wire n4625;
  wire n4627;
  wire n4628;
  wire n4630;
  wire n4631;
  wire n4633;
  wire n4634;
  wire n4636;
  wire n4637;
  wire n4639;
  wire n4640;
  wire n4642;
  wire n4643;
  wire n4645;
  wire n4646;
  wire n4648;
  wire n4649;
  wire n4651;
  wire n4652;
  wire n4654;
  wire n4655;
  wire n4657;
  wire n4658;
  wire n4660;
  wire n4661;
  wire n4663;
  wire n4664;
  wire n4666;
  wire n4667;
  wire n4669;
  wire n4670;
  wire n4672;
  wire n4673;
  wire n4675;
  wire n4676;
  wire n4678;
  wire n4679;
  wire n4681;
  wire n4682;
  wire n4684;
  wire n4685;
  wire n4687;
  wire n4688;
  wire n4690;
  wire n4691;
  wire n4693;
  wire n4694;
  wire n4696;
  wire n4697;
  wire n4699;
  wire n4700;
  wire n4702;
  wire n4703;
  wire n4705;
  wire n4706;
  wire n4708;
  wire n4709;
  wire n4711;
  wire n4712;
  wire n4714;
  wire n4715;
  wire n4717;
  wire n4718;
  wire n4720;
  wire n4721;
  wire n4723;
  wire n4724;
  wire n4726;
  wire n4727;
  wire [30:0] n4728;
  wire n4730;
  wire n4732;
  wire n4733;
  wire n4735;
  wire [1:0] n4736;
  reg [2:0] n4738;
  reg [3:0] n4740;
  reg [2:0] n4743;
  wire n4745;
  wire n4747;
  wire n4748;
  wire n4750;
  wire n4751;
  wire n4753;
  wire n4754;
  wire n4756;
  wire n4757;
  wire n4759;
  wire n4760;
  wire n4762;
  wire n4763;
  wire n4765;
  wire n4766;
  wire n4768;
  wire n4770;
  wire n4773;
  wire [3:0] n4775;
  wire n4778;
  wire [30:0] n4779;
  wire n4781;
  wire n4783;
  wire n4784;
  wire n4786;
  wire n4788;
  wire [2:0] n4789;
  reg [2:0] n4791;
  reg n4794;
  reg [3:0] n4796;
  reg n4799;
  reg [2:0] n4803;
  reg n4806;
  wire [2:0] n4809;
  wire [2:0] n4810;
  wire n4811;
  wire [3:0] n4812;
  wire n4813;
  wire [2:0] n4815;
  wire n4817;
  wire n4820;
  wire n4822;
  wire n4824;
  wire n4825;
  wire n4827;
  wire n4828;
  wire n4830;
  wire n4831;
  wire n4833;
  wire n4834;
  wire n4836;
  wire n4837;
  wire n4839;
  wire n4840;
  wire n4842;
  wire n4843;
  wire n4845;
  wire n4846;
  wire n4848;
  wire n4849;
  wire n4851;
  wire n4852;
  wire n4854;
  wire n4855;
  wire n4857;
  wire n4858;
  wire n4860;
  wire n4861;
  wire n4863;
  wire n4864;
  wire n4866;
  wire n4867;
  wire n4869;
  wire n4870;
  wire n4872;
  wire n4873;
  wire n4875;
  wire n4876;
  wire n4878;
  wire n4879;
  wire n4881;
  wire n4882;
  wire n4884;
  wire n4885;
  wire n4887;
  wire n4888;
  wire n4890;
  wire n4891;
  wire n4893;
  wire n4894;
  wire n4896;
  wire n4897;
  wire n4899;
  wire n4900;
  wire n4902;
  wire n4903;
  wire n4905;
  wire n4906;
  wire n4908;
  wire n4909;
  wire n4911;
  wire n4912;
  wire n4914;
  wire n4915;
  wire n4917;
  wire n4918;
  wire n4920;
  wire n4921;
  wire n4923;
  wire n4924;
  wire n4926;
  wire n4927;
  wire n4929;
  wire n4930;
  wire n4932;
  wire n4933;
  wire n4935;
  wire n4936;
  wire n4938;
  wire n4939;
  wire n4941;
  wire n4942;
  wire n4944;
  wire n4945;
  wire n4947;
  wire n4948;
  wire n4950;
  wire n4951;
  wire n4953;
  wire n4954;
  wire n4956;
  wire n4957;
  wire n4959;
  wire n4960;
  wire n4962;
  wire n4963;
  wire n4965;
  wire n4966;
  wire n4968;
  wire n4969;
  wire n4971;
  wire n4972;
  wire n4974;
  wire n4975;
  wire n4977;
  wire n4978;
  wire n4980;
  wire n4981;
  wire n4983;
  wire n4984;
  wire n4986;
  wire n4987;
  wire [30:0] n4988;
  wire n4990;
  wire n4992;
  wire n4993;
  wire n4995;
  wire n4997;
  wire [2:0] n4998;
  reg [2:0] n5000;
  reg n5003;
  reg [3:0] n5005;
  reg n5008;
  reg [2:0] n5012;
  reg n5015;
  wire n5017;
  wire n5019;
  wire n5020;
  wire n5022;
  wire n5023;
  wire n5025;
  wire n5026;
  wire n5028;
  wire n5029;
  wire n5031;
  wire n5032;
  wire n5034;
  wire n5035;
  wire n5037;
  wire n5038;
  wire n5040;
  wire n5042;
  wire n5045;
  wire [3:0] n5047;
  wire n5050;
  wire [30:0] n5051;
  wire n5053;
  wire n5055;
  wire n5056;
  wire n5058;
  wire n5060;
  wire [2:0] n5061;
  reg [2:0] n5063;
  reg n5066;
  reg [3:0] n5068;
  reg n5071;
  reg [2:0] n5075;
  reg n5078;
  wire [2:0] n5081;
  wire [2:0] n5082;
  wire n5083;
  wire [3:0] n5084;
  wire n5085;
  wire [2:0] n5087;
  wire n5089;
  wire n5092;
  wire n5094;
  wire n5096;
  wire n5097;
  wire n5099;
  wire n5100;
  wire n5102;
  wire n5103;
  wire n5105;
  wire n5106;
  wire n5108;
  wire n5109;
  wire n5111;
  wire n5112;
  wire n5114;
  wire n5115;
  wire n5117;
  wire n5118;
  wire n5120;
  wire n5121;
  wire n5123;
  wire n5124;
  wire n5126;
  wire n5127;
  wire n5129;
  wire n5130;
  wire n5132;
  wire n5133;
  wire n5135;
  wire n5136;
  wire n5138;
  wire n5139;
  wire n5141;
  wire n5142;
  wire n5144;
  wire n5145;
  wire n5147;
  wire n5148;
  wire n5150;
  wire n5151;
  wire n5153;
  wire n5154;
  wire n5156;
  wire n5157;
  wire n5159;
  wire n5160;
  wire n5162;
  wire n5163;
  wire n5165;
  wire n5166;
  wire n5168;
  wire n5169;
  wire n5171;
  wire n5172;
  wire n5174;
  wire n5175;
  wire n5177;
  wire n5178;
  wire n5180;
  wire n5181;
  wire n5183;
  wire n5184;
  wire n5186;
  wire n5187;
  wire n5189;
  wire n5190;
  wire n5192;
  wire n5193;
  wire n5195;
  wire n5196;
  wire n5198;
  wire n5199;
  wire n5201;
  wire n5202;
  wire n5204;
  wire n5205;
  wire n5207;
  wire n5208;
  wire n5210;
  wire n5211;
  wire n5213;
  wire n5214;
  wire n5216;
  wire n5217;
  wire n5219;
  wire n5220;
  wire n5222;
  wire n5223;
  wire n5225;
  wire n5226;
  wire n5228;
  wire n5229;
  wire n5231;
  wire n5232;
  wire n5234;
  wire n5235;
  wire n5237;
  wire n5238;
  wire n5240;
  wire n5241;
  wire n5243;
  wire n5244;
  wire n5246;
  wire n5247;
  wire n5249;
  wire n5250;
  wire n5252;
  wire n5253;
  wire n5255;
  wire n5256;
  wire n5258;
  wire n5259;
  wire [30:0] n5260;
  wire n5262;
  wire n5264;
  wire n5265;
  wire n5267;
  wire n5269;
  wire [2:0] n5270;
  reg [2:0] n5272;
  reg n5275;
  reg [3:0] n5277;
  reg n5280;
  reg [2:0] n5284;
  reg n5287;
  wire n5289;
  wire n5291;
  wire n5292;
  wire n5294;
  wire n5295;
  wire n5297;
  wire n5298;
  wire n5300;
  wire n5301;
  wire n5303;
  wire n5304;
  wire n5306;
  wire n5307;
  wire n5309;
  wire n5310;
  wire [7:0] n5311;
  reg [2:0] n5317;
  reg [2:0] n5319;
  reg n5322;
  reg [2:0] n5324;
  reg [3:0] n5326;
  reg n5329;
  reg [2:0] n5331;
  reg n5334;
  reg n5337;
  wire n5339;
  wire n5341;
  wire n5343;
  wire n5344;
  wire n5346;
  wire n5347;
  wire n5349;
  wire n5350;
  wire n5352;
  wire n5353;
  wire n5355;
  wire n5356;
  wire n5358;
  wire n5359;
  wire n5361;
  wire n5362;
  wire n5364;
  wire n5365;
  wire n5367;
  wire n5368;
  wire n5370;
  wire n5371;
  wire n5373;
  wire n5374;
  wire n5376;
  wire n5377;
  wire n5379;
  wire n5380;
  wire n5382;
  wire n5383;
  wire n5385;
  wire n5386;
  wire n5388;
  wire n5389;
  wire n5391;
  wire n5392;
  wire n5394;
  wire n5395;
  wire n5397;
  wire n5398;
  wire n5400;
  wire n5401;
  wire n5403;
  wire n5404;
  wire n5406;
  wire n5407;
  wire n5409;
  wire n5410;
  wire n5412;
  wire n5413;
  wire n5415;
  wire n5416;
  wire n5418;
  wire n5419;
  wire n5421;
  wire n5422;
  wire n5424;
  wire n5425;
  wire n5427;
  wire n5428;
  wire n5430;
  wire n5431;
  wire n5433;
  wire n5434;
  wire n5436;
  wire n5437;
  wire n5439;
  wire n5440;
  wire n5442;
  wire n5443;
  wire n5445;
  wire n5446;
  wire n5448;
  wire n5449;
  wire n5451;
  wire n5452;
  wire n5454;
  wire n5455;
  wire n5457;
  wire n5458;
  wire n5460;
  wire n5461;
  wire n5463;
  wire n5464;
  wire n5466;
  wire n5467;
  wire n5469;
  wire n5470;
  wire n5472;
  wire n5473;
  wire n5475;
  wire n5476;
  wire n5478;
  wire n5479;
  wire n5481;
  wire n5482;
  wire n5484;
  wire n5485;
  wire n5487;
  wire n5488;
  wire n5490;
  wire n5491;
  wire n5493;
  wire n5494;
  wire n5496;
  wire n5497;
  wire n5499;
  wire n5500;
  wire n5502;
  wire n5503;
  wire n5505;
  wire n5506;
  wire n5508;
  wire n5509;
  wire n5511;
  wire n5512;
  wire n5514;
  wire n5515;
  wire n5517;
  wire n5518;
  wire n5520;
  wire n5521;
  wire n5523;
  wire n5524;
  wire n5526;
  wire n5527;
  wire n5529;
  wire n5530;
  wire n5532;
  wire n5533;
  wire n5535;
  wire n5536;
  wire n5538;
  wire n5539;
  wire n5541;
  wire n5542;
  wire n5544;
  wire n5545;
  wire n5547;
  wire n5548;
  wire n5550;
  wire n5551;
  wire n5553;
  wire n5554;
  wire n5556;
  wire n5557;
  wire n5559;
  wire n5560;
  wire n5562;
  wire n5563;
  wire n5565;
  wire n5566;
  wire n5568;
  wire n5569;
  wire n5571;
  wire n5572;
  wire n5574;
  wire n5575;
  wire n5577;
  wire n5578;
  wire n5580;
  wire n5581;
  wire n5583;
  wire n5584;
  wire n5586;
  wire n5587;
  wire n5589;
  wire n5590;
  wire n5592;
  wire n5593;
  wire n5595;
  wire n5596;
  wire n5598;
  wire n5599;
  wire n5601;
  wire n5602;
  wire n5604;
  wire n5605;
  wire n5607;
  wire n5608;
  wire n5610;
  wire n5611;
  wire n5613;
  wire n5614;
  wire n5616;
  wire n5617;
  wire n5619;
  wire n5620;
  wire n5622;
  wire n5623;
  wire n5625;
  wire n5626;
  wire n5628;
  wire n5629;
  wire n5631;
  wire n5632;
  wire n5634;
  wire n5635;
  wire n5637;
  wire n5638;
  wire n5640;
  wire n5641;
  wire n5643;
  wire n5644;
  wire n5646;
  wire n5647;
  wire n5649;
  wire n5650;
  wire n5652;
  wire n5653;
  wire n5655;
  wire n5656;
  wire n5658;
  wire n5659;
  wire n5661;
  wire n5662;
  wire n5664;
  wire n5665;
  wire n5667;
  wire n5668;
  wire n5670;
  wire n5671;
  wire n5673;
  wire n5674;
  wire n5676;
  wire n5677;
  wire n5679;
  wire n5680;
  wire n5682;
  wire n5683;
  wire n5685;
  wire n5686;
  wire n5688;
  wire n5689;
  wire n5691;
  wire n5692;
  wire n5694;
  wire n5695;
  wire n5697;
  wire n5698;
  wire n5700;
  wire n5701;
  wire n5703;
  wire n5704;
  wire n5706;
  wire n5707;
  wire n5709;
  wire n5710;
  wire n5712;
  wire n5713;
  wire n5715;
  wire n5716;
  wire n5718;
  wire n5719;
  wire n5721;
  wire n5722;
  wire n5724;
  wire n5725;
  wire n5727;
  wire n5728;
  wire n5730;
  wire n5731;
  wire n5733;
  wire n5734;
  wire n5736;
  wire n5737;
  wire n5739;
  wire n5740;
  wire n5742;
  wire n5743;
  wire n5745;
  wire n5746;
  wire n5748;
  wire n5749;
  wire n5751;
  wire n5752;
  wire n5754;
  wire n5755;
  wire n5757;
  wire n5758;
  wire n5760;
  wire n5761;
  wire n5763;
  wire n5764;
  wire n5766;
  wire n5767;
  wire n5769;
  wire n5770;
  wire n5772;
  wire n5773;
  wire n5775;
  wire n5776;
  wire n5778;
  wire n5779;
  wire n5781;
  wire n5782;
  wire n5784;
  wire n5785;
  wire n5787;
  wire n5788;
  wire n5790;
  wire n5791;
  wire n5793;
  wire n5794;
  wire n5796;
  wire n5797;
  wire n5799;
  wire n5800;
  wire n5802;
  wire n5803;
  wire n5805;
  wire n5806;
  wire n5808;
  wire n5809;
  wire n5811;
  wire n5812;
  wire n5814;
  wire n5815;
  wire n5817;
  wire n5818;
  wire n5820;
  wire n5821;
  wire n5823;
  wire n5824;
  wire n5826;
  wire n5827;
  wire n5829;
  wire n5830;
  wire n5832;
  wire n5833;
  wire n5835;
  wire n5836;
  wire n5838;
  wire n5839;
  wire n5841;
  wire n5842;
  wire n5844;
  wire n5845;
  wire n5847;
  wire n5848;
  wire n5850;
  wire n5852;
  wire n5853;
  wire n5855;
  wire n5857;
  wire n5859;
  wire n5861;
  wire [30:0] n5862;
  wire n5864;
  wire n5866;
  wire [1:0] n5867;
  wire n5869;
  wire [1:0] n5870;
  wire [2:0] n5872;
  wire [2:0] n5874;
  wire n5877;
  wire n5879;
  wire [1:0] n5880;
  wire n5882;
  wire [1:0] n5883;
  wire [2:0] n5885;
  wire [2:0] n5887;
  wire n5890;
  wire n5892;
  wire [3:0] n5893;
  reg n5897;
  reg n5900;
  reg n5904;
  reg [2:0] n5906;
  reg n5908;
  reg [2:0] n5912;
  reg n5915;
  reg n5918;
  wire n5920;
  wire n5922;
  wire n5923;
  wire n5925;
  wire n5926;
  wire n5928;
  wire n5929;
  wire [30:0] n5930;
  wire n5932;
  wire [1:0] n5933;
  wire n5935;
  wire [1:0] n5936;
  wire [3:0] n5939;
  wire [3:0] n5941;
  wire n5943;
  wire [1:0] n5944;
  wire n5946;
  wire [1:0] n5947;
  wire [3:0] n5950;
  wire [3:0] n5952;
  wire n5954;
  wire n5956;
  wire [3:0] n5957;
  reg n5961;
  reg n5964;
  reg [3:0] n5966;
  reg [2:0] n5970;
  reg n5973;
  reg n5976;
  reg n5980;
  wire n5982;
  wire n5984;
  wire n5985;
  wire n5987;
  wire n5988;
  wire n5990;
  wire n5991;
  wire [30:0] n5992;
  wire n5994;
  wire n5996;
  wire n5997;
  wire [3:0] n6000;
  wire n6002;
  wire n6003;
  wire n6004;
  wire [3:0] n6007;
  wire n6009;
  wire n6011;
  wire [3:0] n6012;
  reg [2:0] n6015;
  reg [3:0] n6018;
  reg [2:0] n6020;
  reg [3:0] n6023;
  reg [3:0] n6025;
  reg [2:0] n6029;
  reg n6032;
  reg n6035;
  reg n6038;
  wire n6040;
  wire n6042;
  wire n6043;
  wire n6045;
  wire n6046;
  wire n6048;
  wire n6049;
  wire [30:0] n6050;
  wire n6052;
  wire n6054;
  wire n6055;
  wire [3:0] n6058;
  wire n6060;
  wire n6062;
  wire n6064;
  wire [3:0] n6065;
  reg [2:0] n6068;
  reg [3:0] n6071;
  reg [2:0] n6073;
  reg [3:0] n6076;
  reg [3:0] n6078;
  reg n6081;
  reg n6084;
  reg [2:0] n6087;
  reg n6090;
  reg n6094;
  wire n6096;
  wire n6098;
  wire n6099;
  wire n6101;
  wire n6102;
  wire n6104;
  wire n6105;
  wire n6107;
  wire n6109;
  wire n6110;
  wire n6112;
  wire n6113;
  wire n6115;
  wire n6116;
  wire n6118;
  wire n6119;
  wire n6121;
  wire n6122;
  wire n6124;
  wire n6125;
  wire n6127;
  wire n6128;
  wire n6130;
  wire n6132;
  wire n6133;
  wire n6135;
  wire n6136;
  wire n6138;
  wire n6139;
  wire n6141;
  wire n6143;
  wire n6144;
  wire n6146;
  wire n6148;
  wire n6149;
  wire [30:0] n6150;
  wire [1:0] n6152;
  wire [30:0] n6153;
  wire [1:0] n6154;
  wire n6157;
  wire n6159;
  wire n6160;
  wire n6162;
  wire n6163;
  reg n6165;
  reg [1:0] n6167;
  reg n6170;
  wire n6172;
  wire [1:0] n6174;
  wire [30:0] n6175;
  wire [1:0] n6176;
  wire n6179;
  wire n6181;
  wire n6182;
  wire n6184;
  wire n6185;
  reg n6187;
  reg [1:0] n6189;
  reg n6192;
  wire n6194;
  wire [1:0] n6195;
  reg [2:0] n6197;
  reg n6201;
  reg [2:0] n6203;
  reg n6205;
  reg [1:0] n6207;
  reg n6209;
  reg [3:0] n6212;
  reg n6216;
  reg [1:0] n6219;
  reg n6223;
  wire n6225;
  wire n6227;
  wire n6228;
  wire n6230;
  wire n6231;
  wire n6233;
  wire n6234;
  wire [30:0] n6235;
  wire [1:0] n6237;
  wire [30:0] n6238;
  wire [1:0] n6239;
  wire n6242;
  wire n6244;
  wire n6245;
  wire n6247;
  wire n6248;
  reg n6250;
  reg [1:0] n6252;
  reg n6255;
  wire n6257;
  wire [1:0] n6259;
  wire [30:0] n6260;
  wire [1:0] n6261;
  wire n6263;
  wire n6265;
  wire n6266;
  wire n6268;
  wire n6269;
  reg n6272;
  reg [1:0] n6274;
  reg n6277;
  wire n6279;
  wire [1:0] n6280;
  reg [2:0] n6282;
  reg n6286;
  reg [2:0] n6288;
  reg n6290;
  reg [1:0] n6292;
  reg n6294;
  reg [3:0] n6297;
  reg n6301;
  reg [1:0] n6304;
  reg n6308;
  wire n6310;
  wire n6312;
  wire n6313;
  wire n6315;
  wire n6316;
  wire n6318;
  wire n6319;
  wire [30:0] n6320;
  wire n6322;
  wire n6326;
  wire n6328;
  wire n6330;
  wire [3:0] n6331;
  reg [2:0] n6333;
  reg n6336;
  reg [2:0] n6338;
  reg [2:0] n6340;
  reg [3:0] n6342;
  reg n6345;
  reg [2:0] n6349;
  reg n6352;
  reg [1:0] n6355;
  reg n6358;
  reg n6361;
  wire n6363;
  wire [30:0] n6364;
  wire n6366;
  wire n6370;
  wire n6372;
  wire n6374;
  wire [3:0] n6375;
  reg [2:0] n6377;
  reg n6380;
  reg [2:0] n6382;
  reg [2:0] n6384;
  reg [3:0] n6386;
  reg n6389;
  reg [2:0] n6393;
  reg n6396;
  reg [1:0] n6399;
  reg n6402;
  reg n6405;
  wire n6407;
  wire [30:0] n6408;
  wire n6410;
  wire n6412;
  wire n6414;
  wire [2:0] n6415;
  reg [3:0] n6419;
  reg [2:0] n6423;
  reg n6426;
  reg n6429;
  reg n6432;
  reg n6435;
  wire n6437;
  wire n6439;
  wire n6440;
  wire n6442;
  wire n6443;
  wire n6445;
  wire n6446;
  wire n6448;
  wire n6449;
  wire n6451;
  wire n6452;
  wire n6454;
  wire n6455;
  wire n6457;
  wire n6458;
  wire [30:0] n6459;
  wire n6461;
  wire [2:0] n6462;
  wire n6464;
  wire [2:0] n6465;
  wire n6468;
  wire [2:0] n6470;
  wire n6472;
  wire [1:0] n6473;
  reg n6475;
  reg [2:0] n6477;
  reg [2:0] n6480;
  reg n6483;
  reg n6486;
  reg [1:0] n6489;
  wire n6491;
  wire n6493;
  wire n6494;
  wire n6496;
  wire n6497;
  wire n6499;
  wire n6500;
  wire n6502;
  wire n6503;
  wire n6505;
  wire n6506;
  wire n6508;
  wire n6509;
  wire n6511;
  wire n6512;
  wire [30:0] n6513;
  wire [2:0] n6514;
  wire [2:0] n6515;
  wire n6517;
  wire n6520;
  wire n6522;
  wire n6524;
  wire [1:0] n6525;
  reg [2:0] n6527;
  reg n6529;
  reg [2:0] n6532;
  reg n6535;
  reg [1:0] n6538;
  reg n6541;
  wire n6543;
  wire n6545;
  wire n6546;
  wire n6548;
  wire n6549;
  wire n6551;
  wire n6552;
  wire n6554;
  wire n6555;
  wire n6557;
  wire n6558;
  wire n6560;
  wire n6561;
  wire n6563;
  wire n6564;
  wire [30:0] n6565;
  wire n6566;
  wire n6568;
  wire n6570;
  wire n6571;
  wire n6572;
  wire [3:0] n6575;
  wire n6577;
  wire n6579;
  wire [3:0] n6580;
  reg [2:0] n6583;
  wire [2:0] n6584;
  reg [2:0] n6586;
  wire n6587;
  reg n6589;
  reg n6592;
  reg [3:0] n6595;
  reg [3:0] n6599;
  reg [3:0] n6601;
  reg n6604;
  reg [2:0] n6608;
  reg n6611;
  reg n6614;
  reg [1:0] n6617;
  reg n6620;
  reg n6623;
  wire n6625;
  wire n6627;
  wire n6628;
  wire n6630;
  wire n6631;
  wire n6633;
  wire n6634;
  wire [30:0] n6635;
  wire n6637;
  wire n6638;
  wire n6640;
  wire n6641;
  wire n6642;
  wire [3:0] n6645;
  wire n6647;
  wire n6649;
  wire [3:0] n6650;
  reg [2:0] n6653;
  wire [2:0] n6654;
  reg [2:0] n6656;
  wire n6657;
  reg n6659;
  reg n6662;
  reg [3:0] n6665;
  reg [3:0] n6669;
  reg [3:0] n6671;
  reg n6674;
  reg [2:0] n6678;
  reg n6681;
  reg n6684;
  reg [1:0] n6687;
  reg n6690;
  reg n6693;
  wire n6695;
  wire n6697;
  wire n6698;
  wire n6700;
  wire n6701;
  wire n6703;
  wire n6704;
  wire n6706;
  wire n6708;
  wire n6709;
  wire n6711;
  wire n6712;
  wire n6714;
  wire n6715;
  wire n6717;
  wire n6719;
  wire n6720;
  wire [24:0] n6721;
  reg [2:0] n6737;
  reg [2:0] n6743;
  reg n6746;
  reg n6749;
  wire [2:0] n6750;
  wire [2:0] n6751;
  wire [2:0] n6752;
  reg [2:0] n6755;
  wire n6756;
  wire n6757;
  wire n6758;
  reg n6761;
  reg n6764;
  reg n6768;
  wire [2:0] n6770;
  wire [2:0] n6771;
  reg [2:0] n6774;
  wire n6776;
  wire n6777;
  reg n6780;
  wire n6781;
  wire n6782;
  wire n6783;
  wire n6785;
  wire n6786;
  wire n6787;
  wire n6788;
  wire n6789;
  reg n6792;
  wire [1:0] n6793;
  wire [1:0] n6794;
  wire [1:0] n6795;
  wire [1:0] n6797;
  wire [1:0] n6798;
  wire [1:0] n6799;
  wire [1:0] n6800;
  wire [1:0] n6801;
  reg [1:0] n6804;
  wire n6805;
  wire n6806;
  wire n6807;
  wire n6809;
  wire n6810;
  reg n6813;
  reg [3:0] n6816;
  reg n6820;
  reg n6823;
  reg [2:0] n6826;
  reg n6829;
  reg n6832;
  reg n6835;
  reg n6838;
  reg [2:0] n6845;
  reg n6848;
  reg n6851;
  reg n6854;
  reg n6857;
  reg n6860;
  reg n6863;
  reg n6866;
  reg [1:0] n6869;
  reg [1:0] n6875;
  reg n6878;
  reg n6881;
  wire [1:0] n6882;
  reg [2:0] n6883;
  reg [2:0] n6885;
  reg [1:0] n6887;
  reg n6890;
  reg n6893;
  wire [1:0] n6895;
  reg [1:0] n6897;
  wire n6898;
  wire n6899;
  reg n6901;
  wire n6902;
  reg n6904;
  reg n6908;
  reg n6911;
  reg [2:0] n6913;
  reg n6915;
  wire n6918;
  reg n6919;
  wire [1:0] n6920;
  reg [1:0] n6921;
  reg n6923;
  reg [3:0] n6927;
  reg n6928;
  reg n6931;
  reg n6934;
  reg [2:0] n6936;
  reg n6939;
  reg n6942;
  reg n6945;
  reg n6948;
  reg n6951;
  reg n6954;
  reg n6957;
  reg n6960;
  reg n6963;
  reg [2:0] n6966;
  reg n6969;
  reg n6972;
  reg n6975;
  reg n6978;
  reg n6981;
  reg n6984;
  reg n6987;
  reg n6990;
  reg n6993;
  reg n6996;
  reg n6999;
  reg n7002;
  reg n7005;
  reg n7008;
  reg n7011;
  reg [1:0] n7014;
  reg n7017;
  reg n7020;
  reg [1:0] n7023;
  reg n7026;
  reg n7029;
  reg n7031;
  reg n7034;
  wire n7037;
  wire n7039;
  wire n7041;
  wire n7042;
  wire [2:0] n7044;
  wire n7046;
  wire n7047;
  wire n7049;
  wire n7051;
  wire [2:0] n7053;
  wire n7056;
  wire n7058;
  wire n7059;
  wire n7061;
  wire n7063;
  wire [2:0] n7065;
  wire n7066;
  wire [3:0] n7067;
  wire [3:0] n7068;
  wire [3:0] n7069;
  wire n7070;
  wire n7071;
  localparam n7073 = 1'b0;
  localparam n7074 = 1'b0;
  wire [3:0] n7075;
  wire [3:0] n7076;
  assign mcycles = n6883; //(module output)
  assign tstates = n7065; //(module output)
  assign prefix = n6887; //(module output)
  assign inc_pc = n7061; //(module output)
  assign inc_wz = n6893; //(module output)
  assign incdec_16 = n7075; //(module output)
  assign read_to_reg = n6908; //(module output)
  assign read_to_acc = n6911; //(module output)
  assign set_busa_to = n7076; //(module output)
  assign set_busb_to = n7069; //(module output)
  assign alu_op = n6927; //(module output)
  assign save_alu = n6928; //(module output)
  assign preservec = n6931; //(module output)
  assign arith16 = n6934; //(module output)
  assign set_addr_to = n7053; //(module output)
  assign iorq = n6939; //(module output)
  assign jump = n6942; //(module output)
  assign jumpe = n6945; //(module output)
  assign jumpxy = n6948; //(module output)
  assign call = n6951; //(module output)
  assign rstp = n6954; //(module output)
  assign ldz = n6957; //(module output)
  assign ldw = n6960; //(module output)
  assign ldsphl = n6963; //(module output)
  assign special_ld = n6966; //(module output)
  assign exchangedh = n6969; //(module output)
  assign exchangerp = n6972; //(module output)
  assign exchangeaf = n6975; //(module output)
  assign exchangers = n6978; //(module output)
  assign i_djnz = n6981; //(module output)
  assign i_cpl = n6984; //(module output)
  assign i_ccf = n6987; //(module output)
  assign i_scf = n6990; //(module output)
  assign i_retn = n6993; //(module output)
  assign i_bt = n6996; //(module output)
  assign i_bc = n6999; //(module output)
  assign i_btr = n7002; //(module output)
  assign i_rld = n7005; //(module output)
  assign i_rrd = n7008; //(module output)
  assign i_inrc = n7011; //(module output)
  assign i_mulub = n7073; //(module output)
  assign i_mulu = n7074; //(module output)
  assign setwz = n7014; //(module output)
  assign setdi = n7017; //(module output)
  assign setei = n7020; //(module output)
  assign imode = n7023; //(module output)
  assign halt = n7026; //(module output)
  assign noread = n7071; //(module output)
  assign write = n7031; //(module output)
  assign xybit_undoc = n7034; //(module output)
  /*# t80_mcode.vhd:202:26 */
  assign n2041 = ir[5:3]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n2042 = ir[2:0]; // extract
  /*# t80_mcode.vhd:204:28 */
  assign n2043 = ir[5:4]; // extract
  /*# t80_mcode.vhd:208:27 */
  assign n2045 = mcycle == 3'b001;
  /*# t80_mcode.vhd:208:17 */
  assign n2048 = n2045 ? 3'b100 : 3'b011;
  /*# t80_mcode.vhd:221:35 */
  assign n2049 = ir[5:3]; // extract
  /*# t80_mcode.vhd:221:31 */
  assign n2051 = {1'b0, n2049};
  /*# t80_mcode.vhd:273:17 */
  assign n2053 = ir == 8'b01000000;
  /*# t80_mcode.vhd:273:32 */
  assign n2055 = ir == 8'b01000001;
  /*# t80_mcode.vhd:273:32 */
  assign n2056 = n2053 | n2055;
  /*# t80_mcode.vhd:273:43 */
  assign n2058 = ir == 8'b01000010;
  /*# t80_mcode.vhd:273:43 */
  assign n2059 = n2056 | n2058;
  /*# t80_mcode.vhd:273:54 */
  assign n2061 = ir == 8'b01000011;
  /*# t80_mcode.vhd:273:54 */
  assign n2062 = n2059 | n2061;
  /*# t80_mcode.vhd:273:65 */
  assign n2064 = ir == 8'b01000100;
  /*# t80_mcode.vhd:273:65 */
  assign n2065 = n2062 | n2064;
  /*# t80_mcode.vhd:273:76 */
  assign n2067 = ir == 8'b01000101;
  /*# t80_mcode.vhd:273:76 */
  assign n2068 = n2065 | n2067;
  /*# t80_mcode.vhd:273:87 */
  assign n2070 = ir == 8'b01000111;
  /*# t80_mcode.vhd:273:87 */
  assign n2071 = n2068 | n2070;
  /*# t80_mcode.vhd:274:25 */
  assign n2073 = ir == 8'b01001000;
  /*# t80_mcode.vhd:274:25 */
  assign n2074 = n2071 | n2073;
  /*# t80_mcode.vhd:274:36 */
  assign n2076 = ir == 8'b01001001;
  /*# t80_mcode.vhd:274:36 */
  assign n2077 = n2074 | n2076;
  /*# t80_mcode.vhd:274:47 */
  assign n2079 = ir == 8'b01001010;
  /*# t80_mcode.vhd:274:47 */
  assign n2080 = n2077 | n2079;
  /*# t80_mcode.vhd:274:58 */
  assign n2082 = ir == 8'b01001011;
  /*# t80_mcode.vhd:274:58 */
  assign n2083 = n2080 | n2082;
  /*# t80_mcode.vhd:274:69 */
  assign n2085 = ir == 8'b01001100;
  /*# t80_mcode.vhd:274:69 */
  assign n2086 = n2083 | n2085;
  /*# t80_mcode.vhd:274:80 */
  assign n2088 = ir == 8'b01001101;
  /*# t80_mcode.vhd:274:80 */
  assign n2089 = n2086 | n2088;
  /*# t80_mcode.vhd:274:91 */
  assign n2091 = ir == 8'b01001111;
  /*# t80_mcode.vhd:274:91 */
  assign n2092 = n2089 | n2091;
  /*# t80_mcode.vhd:275:25 */
  assign n2094 = ir == 8'b01010000;
  /*# t80_mcode.vhd:275:25 */
  assign n2095 = n2092 | n2094;
  /*# t80_mcode.vhd:275:36 */
  assign n2097 = ir == 8'b01010001;
  /*# t80_mcode.vhd:275:36 */
  assign n2098 = n2095 | n2097;
  /*# t80_mcode.vhd:275:47 */
  assign n2100 = ir == 8'b01010010;
  /*# t80_mcode.vhd:275:47 */
  assign n2101 = n2098 | n2100;
  /*# t80_mcode.vhd:275:58 */
  assign n2103 = ir == 8'b01010011;
  /*# t80_mcode.vhd:275:58 */
  assign n2104 = n2101 | n2103;
  /*# t80_mcode.vhd:275:69 */
  assign n2106 = ir == 8'b01010100;
  /*# t80_mcode.vhd:275:69 */
  assign n2107 = n2104 | n2106;
  /*# t80_mcode.vhd:275:80 */
  assign n2109 = ir == 8'b01010101;
  /*# t80_mcode.vhd:275:80 */
  assign n2110 = n2107 | n2109;
  /*# t80_mcode.vhd:275:91 */
  assign n2112 = ir == 8'b01010111;
  /*# t80_mcode.vhd:275:91 */
  assign n2113 = n2110 | n2112;
  /*# t80_mcode.vhd:276:25 */
  assign n2115 = ir == 8'b01011000;
  /*# t80_mcode.vhd:276:25 */
  assign n2116 = n2113 | n2115;
  /*# t80_mcode.vhd:276:36 */
  assign n2118 = ir == 8'b01011001;
  /*# t80_mcode.vhd:276:36 */
  assign n2119 = n2116 | n2118;
  /*# t80_mcode.vhd:276:47 */
  assign n2121 = ir == 8'b01011010;
  /*# t80_mcode.vhd:276:47 */
  assign n2122 = n2119 | n2121;
  /*# t80_mcode.vhd:276:58 */
  assign n2124 = ir == 8'b01011011;
  /*# t80_mcode.vhd:276:58 */
  assign n2125 = n2122 | n2124;
  /*# t80_mcode.vhd:276:69 */
  assign n2127 = ir == 8'b01011100;
  /*# t80_mcode.vhd:276:69 */
  assign n2128 = n2125 | n2127;
  /*# t80_mcode.vhd:276:80 */
  assign n2130 = ir == 8'b01011101;
  /*# t80_mcode.vhd:276:80 */
  assign n2131 = n2128 | n2130;
  /*# t80_mcode.vhd:276:91 */
  assign n2133 = ir == 8'b01011111;
  /*# t80_mcode.vhd:276:91 */
  assign n2134 = n2131 | n2133;
  /*# t80_mcode.vhd:277:25 */
  assign n2136 = ir == 8'b01100000;
  /*# t80_mcode.vhd:277:25 */
  assign n2137 = n2134 | n2136;
  /*# t80_mcode.vhd:277:36 */
  assign n2139 = ir == 8'b01100001;
  /*# t80_mcode.vhd:277:36 */
  assign n2140 = n2137 | n2139;
  /*# t80_mcode.vhd:277:47 */
  assign n2142 = ir == 8'b01100010;
  /*# t80_mcode.vhd:277:47 */
  assign n2143 = n2140 | n2142;
  /*# t80_mcode.vhd:277:58 */
  assign n2145 = ir == 8'b01100011;
  /*# t80_mcode.vhd:277:58 */
  assign n2146 = n2143 | n2145;
  /*# t80_mcode.vhd:277:69 */
  assign n2148 = ir == 8'b01100100;
  /*# t80_mcode.vhd:277:69 */
  assign n2149 = n2146 | n2148;
  /*# t80_mcode.vhd:277:80 */
  assign n2151 = ir == 8'b01100101;
  /*# t80_mcode.vhd:277:80 */
  assign n2152 = n2149 | n2151;
  /*# t80_mcode.vhd:277:91 */
  assign n2154 = ir == 8'b01100111;
  /*# t80_mcode.vhd:277:91 */
  assign n2155 = n2152 | n2154;
  /*# t80_mcode.vhd:278:25 */
  assign n2157 = ir == 8'b01101000;
  /*# t80_mcode.vhd:278:25 */
  assign n2158 = n2155 | n2157;
  /*# t80_mcode.vhd:278:36 */
  assign n2160 = ir == 8'b01101001;
  /*# t80_mcode.vhd:278:36 */
  assign n2161 = n2158 | n2160;
  /*# t80_mcode.vhd:278:47 */
  assign n2163 = ir == 8'b01101010;
  /*# t80_mcode.vhd:278:47 */
  assign n2164 = n2161 | n2163;
  /*# t80_mcode.vhd:278:58 */
  assign n2166 = ir == 8'b01101011;
  /*# t80_mcode.vhd:278:58 */
  assign n2167 = n2164 | n2166;
  /*# t80_mcode.vhd:278:69 */
  assign n2169 = ir == 8'b01101100;
  /*# t80_mcode.vhd:278:69 */
  assign n2170 = n2167 | n2169;
  /*# t80_mcode.vhd:278:80 */
  assign n2172 = ir == 8'b01101101;
  /*# t80_mcode.vhd:278:80 */
  assign n2173 = n2170 | n2172;
  /*# t80_mcode.vhd:278:91 */
  assign n2175 = ir == 8'b01101111;
  /*# t80_mcode.vhd:278:91 */
  assign n2176 = n2173 | n2175;
  /*# t80_mcode.vhd:279:25 */
  assign n2178 = ir == 8'b01111000;
  /*# t80_mcode.vhd:279:25 */
  assign n2179 = n2176 | n2178;
  /*# t80_mcode.vhd:279:36 */
  assign n2181 = ir == 8'b01111001;
  /*# t80_mcode.vhd:279:36 */
  assign n2182 = n2179 | n2181;
  /*# t80_mcode.vhd:279:47 */
  assign n2184 = ir == 8'b01111010;
  /*# t80_mcode.vhd:279:47 */
  assign n2185 = n2182 | n2184;
  /*# t80_mcode.vhd:279:58 */
  assign n2187 = ir == 8'b01111011;
  /*# t80_mcode.vhd:279:58 */
  assign n2188 = n2185 | n2187;
  /*# t80_mcode.vhd:279:69 */
  assign n2190 = ir == 8'b01111100;
  /*# t80_mcode.vhd:279:69 */
  assign n2191 = n2188 | n2190;
  /*# t80_mcode.vhd:279:80 */
  assign n2193 = ir == 8'b01111101;
  /*# t80_mcode.vhd:279:80 */
  assign n2194 = n2191 | n2193;
  /*# t80_mcode.vhd:279:91 */
  assign n2196 = ir == 8'b01111111;
  /*# t80_mcode.vhd:279:91 */
  assign n2197 = n2194 | n2196;
  /*# t80_mcode.vhd:288:30 */
  assign n2198 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:289:25 */
  assign n2200 = n2198 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2200)
      1'b1: n2203 = 1'b1;
      default: n2203 = 1'b0;
    endcase
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2200)
      1'b1: n2206 = 1'b1;
      default: n2206 = 1'b0;
    endcase
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2200)
      1'b1: n2208 = n2041;
      default: n2208 = 3'b000;
    endcase
  /*# t80_mcode.vhd:285:17 */
  assign n2210 = ir == 8'b00000110;
  /*# t80_mcode.vhd:285:32 */
  assign n2212 = ir == 8'b00001110;
  /*# t80_mcode.vhd:285:32 */
  assign n2213 = n2210 | n2212;
  /*# t80_mcode.vhd:285:43 */
  assign n2215 = ir == 8'b00010110;
  /*# t80_mcode.vhd:285:43 */
  assign n2216 = n2213 | n2215;
  /*# t80_mcode.vhd:285:54 */
  assign n2218 = ir == 8'b00011110;
  /*# t80_mcode.vhd:285:54 */
  assign n2219 = n2216 | n2218;
  /*# t80_mcode.vhd:285:65 */
  assign n2221 = ir == 8'b00100110;
  /*# t80_mcode.vhd:285:65 */
  assign n2222 = n2219 | n2221;
  /*# t80_mcode.vhd:285:76 */
  assign n2224 = ir == 8'b00101110;
  /*# t80_mcode.vhd:285:76 */
  assign n2225 = n2222 | n2224;
  /*# t80_mcode.vhd:285:87 */
  assign n2227 = ir == 8'b00111110;
  /*# t80_mcode.vhd:285:87 */
  assign n2228 = n2225 | n2227;
  /*# t80_mcode.vhd:298:30 */
  assign n2229 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:299:25 */
  assign n2231 = n2229 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:301:25 */
  assign n2233 = n2229 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:298:25 */
  assign n2234 = {n2233, n2231};
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2234)
      2'b10: n2237 = 1'b1;
      2'b01: n2237 = 1'b0;
      default: n2237 = 1'b0;
    endcase
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2234)
      2'b10: n2239 = n2041;
      2'b01: n2239 = 3'b000;
      default: n2239 = 3'b000;
    endcase
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2234)
      2'b10: n2242 = 3'b111;
      2'b01: n2242 = 3'b010;
      default: n2242 = 3'b111;
    endcase
  /*# t80_mcode.vhd:295:17 */
  assign n2244 = ir == 8'b01000110;
  /*# t80_mcode.vhd:295:32 */
  assign n2246 = ir == 8'b01001110;
  /*# t80_mcode.vhd:295:32 */
  assign n2247 = n2244 | n2246;
  /*# t80_mcode.vhd:295:43 */
  assign n2249 = ir == 8'b01010110;
  /*# t80_mcode.vhd:295:43 */
  assign n2250 = n2247 | n2249;
  /*# t80_mcode.vhd:295:54 */
  assign n2252 = ir == 8'b01011110;
  /*# t80_mcode.vhd:295:54 */
  assign n2253 = n2250 | n2252;
  /*# t80_mcode.vhd:295:65 */
  assign n2255 = ir == 8'b01100110;
  /*# t80_mcode.vhd:295:65 */
  assign n2256 = n2253 | n2255;
  /*# t80_mcode.vhd:295:76 */
  assign n2258 = ir == 8'b01101110;
  /*# t80_mcode.vhd:295:76 */
  assign n2259 = n2256 | n2258;
  /*# t80_mcode.vhd:295:87 */
  assign n2261 = ir == 8'b01111110;
  /*# t80_mcode.vhd:295:87 */
  assign n2262 = n2259 | n2261;
  /*# t80_mcode.vhd:309:30 */
  assign n2263 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:310:25 */
  assign n2266 = n2263 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:314:25 */
  assign n2268 = n2263 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:309:25 */
  assign n2269 = {n2268, n2266};
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2269)
      2'b10: n2271 = 3'b000;
      2'b01: n2271 = n2042;
      default: n2271 = 3'b000;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2269)
      2'b10: n2273 = 1'b0;
      2'b01: n2273 = 1'b0;
      default: n2273 = 1'b0;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2269)
      2'b10: n2276 = 3'b111;
      2'b01: n2276 = 3'b010;
      default: n2276 = 3'b111;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2269)
      2'b10: n2279 = 1'b1;
      2'b01: n2279 = 1'b0;
      default: n2279 = 1'b0;
    endcase
  /*# t80_mcode.vhd:306:17 */
  assign n2281 = ir == 8'b01110000;
  /*# t80_mcode.vhd:306:32 */
  assign n2283 = ir == 8'b01110001;
  /*# t80_mcode.vhd:306:32 */
  assign n2284 = n2281 | n2283;
  /*# t80_mcode.vhd:306:43 */
  assign n2286 = ir == 8'b01110010;
  /*# t80_mcode.vhd:306:43 */
  assign n2287 = n2284 | n2286;
  /*# t80_mcode.vhd:306:54 */
  assign n2289 = ir == 8'b01110011;
  /*# t80_mcode.vhd:306:54 */
  assign n2290 = n2287 | n2289;
  /*# t80_mcode.vhd:306:65 */
  assign n2292 = ir == 8'b01110100;
  /*# t80_mcode.vhd:306:65 */
  assign n2293 = n2290 | n2292;
  /*# t80_mcode.vhd:306:76 */
  assign n2295 = ir == 8'b01110101;
  /*# t80_mcode.vhd:306:76 */
  assign n2296 = n2293 | n2295;
  /*# t80_mcode.vhd:306:87 */
  assign n2298 = ir == 8'b01110111;
  /*# t80_mcode.vhd:306:87 */
  assign n2299 = n2296 | n2298;
  /*# t80_mcode.vhd:321:30 */
  assign n2300 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:322:25 */
  assign n2303 = n2300 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:327:25 */
  assign n2305 = n2300 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:321:25 */
  assign n2306 = {n2305, n2303};
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2306)
      2'b10: n2309 = 1'b0;
      2'b01: n2309 = 1'b1;
      default: n2309 = 1'b0;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2306)
      2'b10: n2311 = 3'b000;
      2'b01: n2311 = n2042;
      default: n2311 = 3'b000;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2306)
      2'b10: n2313 = 1'b0;
      2'b01: n2313 = 1'b0;
      default: n2313 = 1'b0;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2306)
      2'b10: n2316 = 3'b111;
      2'b01: n2316 = 3'b010;
      default: n2316 = 3'b111;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2306)
      2'b10: n2319 = 1'b1;
      2'b01: n2319 = 1'b0;
      default: n2319 = 1'b0;
    endcase
  /*# t80_mcode.vhd:318:17 */
  assign n2321 = ir == 8'b00110110;
  /*# t80_mcode.vhd:334:30 */
  assign n2322 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:335:25 */
  assign n2324 = n2322 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:338:25 */
  assign n2326 = n2322 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:334:25 */
  assign n2327 = {n2326, n2324};
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2327)
      2'b10: n2330 = 1'b1;
      2'b01: n2330 = 1'b0;
      default: n2330 = 1'b0;
    endcase
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2327)
      2'b10: n2333 = 3'b111;
      2'b01: n2333 = 3'b000;
      default: n2333 = 3'b111;
    endcase
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2327)
      2'b10: n2336 = 2'b00;
      2'b01: n2336 = 2'b01;
      default: n2336 = 2'b00;
    endcase
  /*# t80_mcode.vhd:331:17 */
  assign n2338 = ir == 8'b00001010;
  /*# t80_mcode.vhd:345:30 */
  assign n2339 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:346:25 */
  assign n2341 = n2339 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:349:25 */
  assign n2343 = n2339 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:345:25 */
  assign n2344 = {n2343, n2341};
  /*# t80_mcode.vhd:345:25 */
  always @*
    case (n2344)
      2'b10: n2347 = 1'b1;
      2'b01: n2347 = 1'b0;
      default: n2347 = 1'b0;
    endcase
  /*# t80_mcode.vhd:345:25 */
  always @*
    case (n2344)
      2'b10: n2350 = 3'b111;
      2'b01: n2350 = 3'b001;
      default: n2350 = 3'b111;
    endcase
  /*# t80_mcode.vhd:345:25 */
  always @*
    case (n2344)
      2'b10: n2353 = 2'b00;
      2'b01: n2353 = 2'b01;
      default: n2353 = 2'b00;
    endcase
  /*# t80_mcode.vhd:342:17 */
  assign n2355 = ir == 8'b00011010;
  /*# t80_mcode.vhd:368:38 */
  assign n2356 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:369:33 */
  assign n2358 = n2356 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:372:33 */
  assign n2360 = n2356 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:376:33 */
  assign n2362 = n2356 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:368:33 */
  assign n2363 = {n2362, n2360, n2358};
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2363)
      3'b100: n2367 = 1'b0;
      3'b010: n2367 = 1'b1;
      3'b001: n2367 = 1'b1;
      default: n2367 = 1'b0;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2363)
      3'b100: n2370 = 1'b1;
      3'b010: n2370 = 1'b0;
      3'b001: n2370 = 1'b0;
      default: n2370 = 1'b0;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2363)
      3'b100: n2373 = 3'b111;
      3'b010: n2373 = 3'b110;
      3'b001: n2373 = 3'b111;
      default: n2373 = 3'b111;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2363)
      3'b100: n2376 = 1'b0;
      3'b010: n2376 = 1'b0;
      3'b001: n2376 = 1'b1;
      default: n2376 = 1'b0;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2363)
      3'b100: n2379 = 2'b00;
      3'b010: n2379 = 2'b01;
      3'b001: n2379 = 2'b00;
      default: n2379 = 2'b00;
    endcase
  /*# t80_mcode.vhd:353:17 */
  assign n2381 = ir == 8'b00111010;
  /*# t80_mcode.vhd:384:30 */
  assign n2382 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:385:25 */
  assign n2384 = n2382 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:389:25 */
  assign n2386 = n2382 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:384:25 */
  assign n2387 = {n2386, n2384};
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2387)
      2'b10: n2390 = 4'b0000;
      2'b01: n2390 = 4'b0111;
      default: n2390 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2387)
      2'b10: n2393 = 3'b111;
      2'b01: n2393 = 3'b000;
      default: n2393 = 3'b111;
    endcase
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2387)
      2'b10: n2396 = 2'b00;
      2'b01: n2396 = 2'b10;
      default: n2396 = 2'b00;
    endcase
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2387)
      2'b10: n2399 = 1'b1;
      2'b01: n2399 = 1'b0;
      default: n2399 = 1'b0;
    endcase
  /*# t80_mcode.vhd:381:17 */
  assign n2401 = ir == 8'b00000010;
  /*# t80_mcode.vhd:396:30 */
  assign n2402 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:397:25 */
  assign n2404 = n2402 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:401:25 */
  assign n2406 = n2402 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:396:25 */
  assign n2407 = {n2406, n2404};
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2407)
      2'b10: n2410 = 4'b0000;
      2'b01: n2410 = 4'b0111;
      default: n2410 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2407)
      2'b10: n2413 = 3'b111;
      2'b01: n2413 = 3'b001;
      default: n2413 = 3'b111;
    endcase
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2407)
      2'b10: n2416 = 2'b00;
      2'b01: n2416 = 2'b10;
      default: n2416 = 2'b00;
    endcase
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2407)
      2'b10: n2419 = 1'b1;
      2'b01: n2419 = 1'b0;
      default: n2419 = 1'b0;
    endcase
  /*# t80_mcode.vhd:393:17 */
  assign n2421 = ir == 8'b00010010;
  /*# t80_mcode.vhd:421:38 */
  assign n2422 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:422:33 */
  assign n2424 = n2422 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:425:33 */
  assign n2426 = n2422 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:430:33 */
  assign n2428 = n2422 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:421:33 */
  assign n2429 = {n2428, n2426, n2424};
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2429)
      3'b100: n2433 = 1'b0;
      3'b010: n2433 = 1'b1;
      3'b001: n2433 = 1'b1;
      default: n2433 = 1'b0;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2429)
      3'b100: n2436 = 4'b0000;
      3'b010: n2436 = 4'b0111;
      3'b001: n2436 = 4'b0000;
      default: n2436 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2429)
      3'b100: n2439 = 3'b111;
      3'b010: n2439 = 3'b110;
      3'b001: n2439 = 3'b111;
      default: n2439 = 3'b111;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2429)
      3'b100: n2442 = 1'b0;
      3'b010: n2442 = 1'b0;
      3'b001: n2442 = 1'b1;
      default: n2442 = 1'b0;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2429)
      3'b100: n2445 = 2'b00;
      3'b010: n2445 = 2'b10;
      3'b001: n2445 = 2'b00;
      default: n2445 = 2'b00;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2429)
      3'b100: n2448 = 1'b1;
      3'b010: n2448 = 1'b0;
      3'b001: n2448 = 1'b0;
      default: n2448 = 1'b0;
    endcase
  /*# t80_mcode.vhd:405:17 */
  assign n2450 = ir == 8'b00110010;
  /*# t80_mcode.vhd:440:30 */
  assign n2451 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:444:42 */
  assign n2453 = n2043 == 2'b11;
  /*# t80_mcode.vhd:444:33 */
  assign n2455 = {n2043, 1'b1};
  /*# t80_mcode.vhd:444:33 */
  assign n2457 = n2453 ? 3'b000 : n2455;
  /*# t80_mcode.vhd:444:33 */
  assign n2460 = n2453 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:441:25 */
  assign n2462 = n2451 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:453:42 */
  assign n2464 = n2043 == 2'b11;
  /*# t80_mcode.vhd:453:33 */
  assign n2466 = {n2043, 1'b0};
  /*# t80_mcode.vhd:453:33 */
  assign n2468 = n2464 ? 3'b001 : n2466;
  /*# t80_mcode.vhd:453:33 */
  assign n2471 = n2464 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:450:25 */
  assign n2473 = n2451 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:440:25 */
  assign n2474 = {n2473, n2462};
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2474)
      2'b10: n2478 = 1'b1;
      2'b01: n2478 = 1'b1;
      default: n2478 = 1'b0;
    endcase
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2474)
      2'b10: n2482 = 1'b1;
      2'b01: n2482 = 1'b1;
      default: n2482 = 1'b0;
    endcase
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2474)
      2'b10: n2484 = n2468;
      2'b01: n2484 = n2457;
      default: n2484 = 3'b000;
    endcase
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2474)
      2'b10: n2486 = n2471;
      2'b01: n2486 = n2460;
      default: n2486 = 1'b0;
    endcase
  /*# t80_mcode.vhd:437:17 */
  assign n2488 = ir == 8'b00000001;
  /*# t80_mcode.vhd:437:32 */
  assign n2490 = ir == 8'b00010001;
  /*# t80_mcode.vhd:437:32 */
  assign n2491 = n2488 | n2490;
  /*# t80_mcode.vhd:437:43 */
  assign n2493 = ir == 8'b00100001;
  /*# t80_mcode.vhd:437:43 */
  assign n2494 = n2491 | n2493;
  /*# t80_mcode.vhd:437:54 */
  assign n2496 = ir == 8'b00110001;
  /*# t80_mcode.vhd:437:54 */
  assign n2497 = n2494 | n2496;
  /*# t80_mcode.vhd:476:38 */
  assign n2498 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:477:33 */
  assign n2500 = n2498 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:480:33 */
  assign n2502 = n2498 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:484:33 */
  assign n2505 = n2498 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:489:33 */
  assign n2508 = n2498 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:476:33 */
  assign n2509 = {n2508, n2505, n2502, n2500};
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2509)
      4'b1000: n2513 = 1'b0;
      4'b0100: n2513 = 1'b0;
      4'b0010: n2513 = 1'b1;
      4'b0001: n2513 = 1'b1;
      default: n2513 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2509)
      4'b1000: n2516 = 1'b0;
      4'b0100: n2516 = 1'b1;
      4'b0010: n2516 = 1'b0;
      4'b0001: n2516 = 1'b0;
      default: n2516 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2509)
      4'b1000: n2520 = 1'b1;
      4'b0100: n2520 = 1'b1;
      4'b0010: n2520 = 1'b0;
      4'b0001: n2520 = 1'b0;
      default: n2520 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2509)
      4'b1000: n2522 = 3'b100;
      4'b0100: n2522 = 3'b101;
      4'b0010: n2522 = 3'b000;
      4'b0001: n2522 = 3'b000;
      default: n2522 = 3'b000;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2509)
      4'b1000: n2526 = 3'b111;
      4'b0100: n2526 = 3'b110;
      4'b0010: n2526 = 3'b110;
      4'b0001: n2526 = 3'b111;
      default: n2526 = 3'b111;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2509)
      4'b1000: n2529 = 1'b0;
      4'b0100: n2529 = 1'b0;
      4'b0010: n2529 = 1'b0;
      4'b0001: n2529 = 1'b1;
      default: n2529 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2509)
      4'b1000: n2532 = 1'b0;
      4'b0100: n2532 = 1'b0;
      4'b0010: n2532 = 1'b1;
      4'b0001: n2532 = 1'b0;
      default: n2532 = 1'b0;
    endcase
  /*# t80_mcode.vhd:461:17 */
  assign n2534 = ir == 8'b00101010;
  /*# t80_mcode.vhd:511:38 */
  assign n2535 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:512:33 */
  assign n2537 = n2535 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:515:33 */
  assign n2539 = n2535 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:520:33 */
  assign n2541 = n2535 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:525:33 */
  assign n2543 = n2535 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:511:33 */
  assign n2544 = {n2543, n2541, n2539, n2537};
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2544)
      4'b1000: n2548 = 1'b0;
      4'b0100: n2548 = 1'b0;
      4'b0010: n2548 = 1'b1;
      4'b0001: n2548 = 1'b1;
      default: n2548 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2544)
      4'b1000: n2551 = 1'b0;
      4'b0100: n2551 = 1'b1;
      4'b0010: n2551 = 1'b0;
      4'b0001: n2551 = 1'b0;
      default: n2551 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2544)
      4'b1000: n2555 = 4'b0000;
      4'b0100: n2555 = 4'b0100;
      4'b0010: n2555 = 4'b0101;
      4'b0001: n2555 = 4'b0000;
      default: n2555 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2544)
      4'b1000: n2559 = 3'b111;
      4'b0100: n2559 = 3'b110;
      4'b0010: n2559 = 3'b110;
      4'b0001: n2559 = 3'b111;
      default: n2559 = 3'b111;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2544)
      4'b1000: n2562 = 1'b0;
      4'b0100: n2562 = 1'b0;
      4'b0010: n2562 = 1'b0;
      4'b0001: n2562 = 1'b1;
      default: n2562 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2544)
      4'b1000: n2565 = 1'b0;
      4'b0100: n2565 = 1'b0;
      4'b0010: n2565 = 1'b1;
      4'b0001: n2565 = 1'b0;
      default: n2565 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2544)
      4'b1000: n2569 = 1'b1;
      4'b0100: n2569 = 1'b1;
      4'b0010: n2569 = 1'b0;
      4'b0001: n2569 = 1'b0;
      default: n2569 = 1'b0;
    endcase
  /*# t80_mcode.vhd:495:17 */
  assign n2571 = ir == 8'b00100010;
  /*# t80_mcode.vhd:530:17 */
  assign n2573 = ir == 8'b11111001;
  /*# t80_mcode.vhd:537:30 */
  assign n2574 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:542:42 */
  assign n2576 = n2043 == 2'b11;
  /*# t80_mcode.vhd:542:33 */
  assign n2579 = {1'b0, n2043, 1'b0};
  /*# t80_mcode.vhd:542:33 */
  assign n2581 = n2576 ? 4'b0111 : n2579;
  /*# t80_mcode.vhd:538:25 */
  assign n2583 = n2574 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:552:42 */
  assign n2585 = n2043 == 2'b11;
  /*# t80_mcode.vhd:552:33 */
  assign n2588 = {1'b0, n2043, 1'b1};
  /*# t80_mcode.vhd:552:33 */
  assign n2590 = n2585 ? 4'b1011 : n2588;
  /*# t80_mcode.vhd:549:25 */
  assign n2592 = n2574 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:560:25 */
  assign n2594 = n2574 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:537:25 */
  assign n2595 = {n2594, n2592, n2583};
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2595)
      3'b100: n2597 = n2048;
      3'b010: n2597 = n2048;
      3'b001: n2597 = 3'b101;
      default: n2597 = n2048;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2595)
      3'b100: n2601 = 4'b0000;
      3'b010: n2601 = 4'b1111;
      3'b001: n2601 = 4'b1111;
      default: n2601 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2595)
      3'b100: n2603 = 4'b0000;
      3'b010: n2603 = n2590;
      3'b001: n2603 = n2581;
      default: n2603 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2595)
      3'b100: n2607 = 3'b111;
      3'b010: n2607 = 3'b101;
      3'b001: n2607 = 3'b101;
      default: n2607 = 3'b111;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2595)
      3'b100: n2611 = 1'b1;
      3'b010: n2611 = 1'b1;
      3'b001: n2611 = 1'b0;
      default: n2611 = 1'b0;
    endcase
  /*# t80_mcode.vhd:534:17 */
  assign n2613 = ir == 8'b11000101;
  /*# t80_mcode.vhd:534:32 */
  assign n2615 = ir == 8'b11010101;
  /*# t80_mcode.vhd:534:32 */
  assign n2616 = n2613 | n2615;
  /*# t80_mcode.vhd:534:43 */
  assign n2618 = ir == 8'b11100101;
  /*# t80_mcode.vhd:534:43 */
  assign n2619 = n2616 | n2618;
  /*# t80_mcode.vhd:534:54 */
  assign n2621 = ir == 8'b11110101;
  /*# t80_mcode.vhd:534:54 */
  assign n2622 = n2619 | n2621;
  /*# t80_mcode.vhd:567:30 */
  assign n2623 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:568:25 */
  assign n2625 = n2623 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:574:42 */
  assign n2627 = n2043 == 2'b11;
  /*# t80_mcode.vhd:574:33 */
  assign n2629 = {n2043, 1'b1};
  /*# t80_mcode.vhd:574:33 */
  assign n2631 = n2627 ? 3'b011 : n2629;
  /*# t80_mcode.vhd:574:33 */
  assign n2634 = n2627 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:570:25 */
  assign n2636 = n2623 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:583:42 */
  assign n2638 = n2043 == 2'b11;
  /*# t80_mcode.vhd:583:33 */
  assign n2640 = {n2043, 1'b0};
  /*# t80_mcode.vhd:583:33 */
  assign n2642 = n2638 ? 3'b111 : n2640;
  /*# t80_mcode.vhd:583:33 */
  assign n2645 = n2638 ? 1'b0 : 1'b0;
  /*# t80_mcode.vhd:580:25 */
  assign n2647 = n2623 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:567:25 */
  assign n2648 = {n2647, n2636, n2625};
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2648)
      3'b100: n2652 = 4'b0111;
      3'b010: n2652 = 4'b0111;
      3'b001: n2652 = 4'b0000;
      default: n2652 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2648)
      3'b100: n2656 = 1'b1;
      3'b010: n2656 = 1'b1;
      3'b001: n2656 = 1'b0;
      default: n2656 = 1'b0;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2648)
      3'b100: n2658 = n2642;
      3'b010: n2658 = n2631;
      3'b001: n2658 = 3'b000;
      default: n2658 = 3'b000;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2648)
      3'b100: n2660 = n2645;
      3'b010: n2660 = n2634;
      3'b001: n2660 = 1'b0;
      default: n2660 = 1'b0;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2648)
      3'b100: n2664 = 3'b111;
      3'b010: n2664 = 3'b101;
      3'b001: n2664 = 3'b101;
      default: n2664 = 3'b111;
    endcase
  /*# t80_mcode.vhd:564:17 */
  assign n2666 = ir == 8'b11000001;
  /*# t80_mcode.vhd:564:32 */
  assign n2668 = ir == 8'b11010001;
  /*# t80_mcode.vhd:564:32 */
  assign n2669 = n2666 | n2668;
  /*# t80_mcode.vhd:564:43 */
  assign n2671 = ir == 8'b11100001;
  /*# t80_mcode.vhd:564:43 */
  assign n2672 = n2669 | n2671;
  /*# t80_mcode.vhd:564:54 */
  assign n2674 = ir == 8'b11110001;
  /*# t80_mcode.vhd:564:54 */
  assign n2675 = n2672 | n2674;
  /*# t80_mcode.vhd:593:17 */
  assign n2677 = ir == 8'b11101011;
  /*# t80_mcode.vhd:598:17 */
  assign n2679 = ir == 8'b00001000;
  /*# t80_mcode.vhd:624:17 */
  assign n2681 = ir == 8'b11011001;
  /*# t80_mcode.vhd:650:38 */
  assign n2682 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:651:33 */
  assign n2684 = n2682 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:653:33 */
  assign n2686 = n2682 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:659:33 */
  assign n2688 = n2682 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:664:33 */
  assign n2690 = n2682 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:670:33 */
  assign n2692 = n2682 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:650:33 */
  assign n2693 = {n2692, n2690, n2688, n2686, n2684};
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2693)
      5'b10000: n2696 = 3'b101;
      5'b01000: n2696 = n2048;
      5'b00100: n2696 = 3'b100;
      5'b00010: n2696 = n2048;
      5'b00001: n2696 = n2048;
      default: n2696 = n2048;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2693)
      5'b10000: n2700 = 4'b1111;
      5'b01000: n2700 = 4'b0000;
      5'b00100: n2700 = 4'b0111;
      5'b00010: n2700 = 4'b0000;
      5'b00001: n2700 = 4'b0000;
      default: n2700 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2693)
      5'b10000: n2704 = 1'b0;
      5'b01000: n2704 = 1'b1;
      5'b00100: n2704 = 1'b0;
      5'b00010: n2704 = 1'b1;
      5'b00001: n2704 = 1'b0;
      default: n2704 = 1'b0;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2693)
      5'b10000: n2708 = 4'b0000;
      5'b01000: n2708 = 4'b0100;
      5'b00100: n2708 = 4'b0000;
      5'b00010: n2708 = 4'b0101;
      5'b00001: n2708 = 4'b0000;
      default: n2708 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2693)
      5'b10000: n2712 = 4'b0000;
      5'b01000: n2712 = 4'b0100;
      5'b00100: n2712 = 4'b0000;
      5'b00010: n2712 = 4'b0101;
      5'b00001: n2712 = 4'b0000;
      default: n2712 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2693)
      5'b10000: n2718 = 3'b111;
      5'b01000: n2718 = 3'b101;
      5'b00100: n2718 = 3'b101;
      5'b00010: n2718 = 3'b101;
      5'b00001: n2718 = 3'b101;
      default: n2718 = 3'b111;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2693)
      5'b10000: n2721 = 1'b0;
      5'b01000: n2721 = 1'b0;
      5'b00100: n2721 = 1'b0;
      5'b00010: n2721 = 1'b1;
      5'b00001: n2721 = 1'b0;
      default: n2721 = 1'b0;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2693)
      5'b10000: n2724 = 1'b0;
      5'b01000: n2724 = 1'b1;
      5'b00100: n2724 = 1'b0;
      5'b00010: n2724 = 1'b0;
      5'b00001: n2724 = 1'b0;
      default: n2724 = 1'b0;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2693)
      5'b10000: n2728 = 1'b1;
      5'b01000: n2728 = 1'b0;
      5'b00100: n2728 = 1'b1;
      5'b00010: n2728 = 1'b0;
      5'b00001: n2728 = 1'b0;
      default: n2728 = 1'b0;
    endcase
  /*# t80_mcode.vhd:646:17 */
  assign n2730 = ir == 8'b11100011;
  /*# t80_mcode.vhd:679:17 */
  assign n2733 = ir == 8'b10000000;
  /*# t80_mcode.vhd:679:32 */
  assign n2735 = ir == 8'b10000001;
  /*# t80_mcode.vhd:679:32 */
  assign n2736 = n2733 | n2735;
  /*# t80_mcode.vhd:679:43 */
  assign n2738 = ir == 8'b10000010;
  /*# t80_mcode.vhd:679:43 */
  assign n2739 = n2736 | n2738;
  /*# t80_mcode.vhd:679:54 */
  assign n2741 = ir == 8'b10000011;
  /*# t80_mcode.vhd:679:54 */
  assign n2742 = n2739 | n2741;
  /*# t80_mcode.vhd:679:65 */
  assign n2744 = ir == 8'b10000100;
  /*# t80_mcode.vhd:679:65 */
  assign n2745 = n2742 | n2744;
  /*# t80_mcode.vhd:679:76 */
  assign n2747 = ir == 8'b10000101;
  /*# t80_mcode.vhd:679:76 */
  assign n2748 = n2745 | n2747;
  /*# t80_mcode.vhd:679:87 */
  assign n2750 = ir == 8'b10000111;
  /*# t80_mcode.vhd:679:87 */
  assign n2751 = n2748 | n2750;
  /*# t80_mcode.vhd:680:25 */
  assign n2753 = ir == 8'b10001000;
  /*# t80_mcode.vhd:680:25 */
  assign n2754 = n2751 | n2753;
  /*# t80_mcode.vhd:680:36 */
  assign n2756 = ir == 8'b10001001;
  /*# t80_mcode.vhd:680:36 */
  assign n2757 = n2754 | n2756;
  /*# t80_mcode.vhd:680:47 */
  assign n2759 = ir == 8'b10001010;
  /*# t80_mcode.vhd:680:47 */
  assign n2760 = n2757 | n2759;
  /*# t80_mcode.vhd:680:58 */
  assign n2762 = ir == 8'b10001011;
  /*# t80_mcode.vhd:680:58 */
  assign n2763 = n2760 | n2762;
  /*# t80_mcode.vhd:680:69 */
  assign n2765 = ir == 8'b10001100;
  /*# t80_mcode.vhd:680:69 */
  assign n2766 = n2763 | n2765;
  /*# t80_mcode.vhd:680:80 */
  assign n2768 = ir == 8'b10001101;
  /*# t80_mcode.vhd:680:80 */
  assign n2769 = n2766 | n2768;
  /*# t80_mcode.vhd:680:91 */
  assign n2771 = ir == 8'b10001111;
  /*# t80_mcode.vhd:680:91 */
  assign n2772 = n2769 | n2771;
  /*# t80_mcode.vhd:681:25 */
  assign n2774 = ir == 8'b10010000;
  /*# t80_mcode.vhd:681:25 */
  assign n2775 = n2772 | n2774;
  /*# t80_mcode.vhd:681:36 */
  assign n2777 = ir == 8'b10010001;
  /*# t80_mcode.vhd:681:36 */
  assign n2778 = n2775 | n2777;
  /*# t80_mcode.vhd:681:47 */
  assign n2780 = ir == 8'b10010010;
  /*# t80_mcode.vhd:681:47 */
  assign n2781 = n2778 | n2780;
  /*# t80_mcode.vhd:681:58 */
  assign n2783 = ir == 8'b10010011;
  /*# t80_mcode.vhd:681:58 */
  assign n2784 = n2781 | n2783;
  /*# t80_mcode.vhd:681:69 */
  assign n2786 = ir == 8'b10010100;
  /*# t80_mcode.vhd:681:69 */
  assign n2787 = n2784 | n2786;
  /*# t80_mcode.vhd:681:80 */
  assign n2789 = ir == 8'b10010101;
  /*# t80_mcode.vhd:681:80 */
  assign n2790 = n2787 | n2789;
  /*# t80_mcode.vhd:681:91 */
  assign n2792 = ir == 8'b10010111;
  /*# t80_mcode.vhd:681:91 */
  assign n2793 = n2790 | n2792;
  /*# t80_mcode.vhd:682:25 */
  assign n2795 = ir == 8'b10011000;
  /*# t80_mcode.vhd:682:25 */
  assign n2796 = n2793 | n2795;
  /*# t80_mcode.vhd:682:36 */
  assign n2798 = ir == 8'b10011001;
  /*# t80_mcode.vhd:682:36 */
  assign n2799 = n2796 | n2798;
  /*# t80_mcode.vhd:682:47 */
  assign n2801 = ir == 8'b10011010;
  /*# t80_mcode.vhd:682:47 */
  assign n2802 = n2799 | n2801;
  /*# t80_mcode.vhd:682:58 */
  assign n2804 = ir == 8'b10011011;
  /*# t80_mcode.vhd:682:58 */
  assign n2805 = n2802 | n2804;
  /*# t80_mcode.vhd:682:69 */
  assign n2807 = ir == 8'b10011100;
  /*# t80_mcode.vhd:682:69 */
  assign n2808 = n2805 | n2807;
  /*# t80_mcode.vhd:682:80 */
  assign n2810 = ir == 8'b10011101;
  /*# t80_mcode.vhd:682:80 */
  assign n2811 = n2808 | n2810;
  /*# t80_mcode.vhd:682:91 */
  assign n2813 = ir == 8'b10011111;
  /*# t80_mcode.vhd:682:91 */
  assign n2814 = n2811 | n2813;
  /*# t80_mcode.vhd:683:25 */
  assign n2816 = ir == 8'b10100000;
  /*# t80_mcode.vhd:683:25 */
  assign n2817 = n2814 | n2816;
  /*# t80_mcode.vhd:683:36 */
  assign n2819 = ir == 8'b10100001;
  /*# t80_mcode.vhd:683:36 */
  assign n2820 = n2817 | n2819;
  /*# t80_mcode.vhd:683:47 */
  assign n2822 = ir == 8'b10100010;
  /*# t80_mcode.vhd:683:47 */
  assign n2823 = n2820 | n2822;
  /*# t80_mcode.vhd:683:58 */
  assign n2825 = ir == 8'b10100011;
  /*# t80_mcode.vhd:683:58 */
  assign n2826 = n2823 | n2825;
  /*# t80_mcode.vhd:683:69 */
  assign n2828 = ir == 8'b10100100;
  /*# t80_mcode.vhd:683:69 */
  assign n2829 = n2826 | n2828;
  /*# t80_mcode.vhd:683:80 */
  assign n2831 = ir == 8'b10100101;
  /*# t80_mcode.vhd:683:80 */
  assign n2832 = n2829 | n2831;
  /*# t80_mcode.vhd:683:91 */
  assign n2834 = ir == 8'b10100111;
  /*# t80_mcode.vhd:683:91 */
  assign n2835 = n2832 | n2834;
  /*# t80_mcode.vhd:684:25 */
  assign n2837 = ir == 8'b10101000;
  /*# t80_mcode.vhd:684:25 */
  assign n2838 = n2835 | n2837;
  /*# t80_mcode.vhd:684:36 */
  assign n2840 = ir == 8'b10101001;
  /*# t80_mcode.vhd:684:36 */
  assign n2841 = n2838 | n2840;
  /*# t80_mcode.vhd:684:47 */
  assign n2843 = ir == 8'b10101010;
  /*# t80_mcode.vhd:684:47 */
  assign n2844 = n2841 | n2843;
  /*# t80_mcode.vhd:684:58 */
  assign n2846 = ir == 8'b10101011;
  /*# t80_mcode.vhd:684:58 */
  assign n2847 = n2844 | n2846;
  /*# t80_mcode.vhd:684:69 */
  assign n2849 = ir == 8'b10101100;
  /*# t80_mcode.vhd:684:69 */
  assign n2850 = n2847 | n2849;
  /*# t80_mcode.vhd:684:80 */
  assign n2852 = ir == 8'b10101101;
  /*# t80_mcode.vhd:684:80 */
  assign n2853 = n2850 | n2852;
  /*# t80_mcode.vhd:684:91 */
  assign n2855 = ir == 8'b10101111;
  /*# t80_mcode.vhd:684:91 */
  assign n2856 = n2853 | n2855;
  /*# t80_mcode.vhd:685:25 */
  assign n2858 = ir == 8'b10110000;
  /*# t80_mcode.vhd:685:25 */
  assign n2859 = n2856 | n2858;
  /*# t80_mcode.vhd:685:36 */
  assign n2861 = ir == 8'b10110001;
  /*# t80_mcode.vhd:685:36 */
  assign n2862 = n2859 | n2861;
  /*# t80_mcode.vhd:685:47 */
  assign n2864 = ir == 8'b10110010;
  /*# t80_mcode.vhd:685:47 */
  assign n2865 = n2862 | n2864;
  /*# t80_mcode.vhd:685:58 */
  assign n2867 = ir == 8'b10110011;
  /*# t80_mcode.vhd:685:58 */
  assign n2868 = n2865 | n2867;
  /*# t80_mcode.vhd:685:69 */
  assign n2870 = ir == 8'b10110100;
  /*# t80_mcode.vhd:685:69 */
  assign n2871 = n2868 | n2870;
  /*# t80_mcode.vhd:685:80 */
  assign n2873 = ir == 8'b10110101;
  /*# t80_mcode.vhd:685:80 */
  assign n2874 = n2871 | n2873;
  /*# t80_mcode.vhd:685:91 */
  assign n2876 = ir == 8'b10110111;
  /*# t80_mcode.vhd:685:91 */
  assign n2877 = n2874 | n2876;
  /*# t80_mcode.vhd:686:25 */
  assign n2879 = ir == 8'b10111000;
  /*# t80_mcode.vhd:686:25 */
  assign n2880 = n2877 | n2879;
  /*# t80_mcode.vhd:686:36 */
  assign n2882 = ir == 8'b10111001;
  /*# t80_mcode.vhd:686:36 */
  assign n2883 = n2880 | n2882;
  /*# t80_mcode.vhd:686:47 */
  assign n2885 = ir == 8'b10111010;
  /*# t80_mcode.vhd:686:47 */
  assign n2886 = n2883 | n2885;
  /*# t80_mcode.vhd:686:58 */
  assign n2888 = ir == 8'b10111011;
  /*# t80_mcode.vhd:686:58 */
  assign n2889 = n2886 | n2888;
  /*# t80_mcode.vhd:686:69 */
  assign n2891 = ir == 8'b10111100;
  /*# t80_mcode.vhd:686:69 */
  assign n2892 = n2889 | n2891;
  /*# t80_mcode.vhd:686:80 */
  assign n2894 = ir == 8'b10111101;
  /*# t80_mcode.vhd:686:80 */
  assign n2895 = n2892 | n2894;
  /*# t80_mcode.vhd:686:91 */
  assign n2897 = ir == 8'b10111111;
  /*# t80_mcode.vhd:686:91 */
  assign n2898 = n2895 | n2897;
  /*# t80_mcode.vhd:709:30 */
  assign n2899 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:710:25 */
  assign n2901 = n2899 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:712:25 */
  assign n2904 = n2899 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:709:25 */
  assign n2905 = {n2904, n2901};
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2905)
      2'b10: n2908 = 1'b1;
      2'b01: n2908 = 1'b0;
      default: n2908 = 1'b0;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2905)
      2'b10: n2910 = 3'b111;
      2'b01: n2910 = 3'b000;
      default: n2910 = 3'b000;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2905)
      2'b10: n2912 = n2042;
      2'b01: n2912 = 3'b000;
      default: n2912 = 3'b000;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2905)
      2'b10: n2915 = 1'b1;
      2'b01: n2915 = 1'b0;
      default: n2915 = 1'b0;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2905)
      2'b10: n2918 = 3'b111;
      2'b01: n2918 = 3'b010;
      default: n2918 = 3'b111;
    endcase
  /*# t80_mcode.vhd:699:17 */
  assign n2920 = ir == 8'b10000110;
  /*# t80_mcode.vhd:699:32 */
  assign n2922 = ir == 8'b10001110;
  /*# t80_mcode.vhd:699:32 */
  assign n2923 = n2920 | n2922;
  /*# t80_mcode.vhd:699:43 */
  assign n2925 = ir == 8'b10010110;
  /*# t80_mcode.vhd:699:43 */
  assign n2926 = n2923 | n2925;
  /*# t80_mcode.vhd:699:54 */
  assign n2928 = ir == 8'b10011110;
  /*# t80_mcode.vhd:699:54 */
  assign n2929 = n2926 | n2928;
  /*# t80_mcode.vhd:699:65 */
  assign n2931 = ir == 8'b10100110;
  /*# t80_mcode.vhd:699:65 */
  assign n2932 = n2929 | n2931;
  /*# t80_mcode.vhd:699:76 */
  assign n2934 = ir == 8'b10101110;
  /*# t80_mcode.vhd:699:76 */
  assign n2935 = n2932 | n2934;
  /*# t80_mcode.vhd:699:87 */
  assign n2937 = ir == 8'b10110110;
  /*# t80_mcode.vhd:699:87 */
  assign n2938 = n2935 | n2937;
  /*# t80_mcode.vhd:699:98 */
  assign n2940 = ir == 8'b10111110;
  /*# t80_mcode.vhd:699:98 */
  assign n2941 = n2938 | n2940;
  /*# t80_mcode.vhd:729:35 */
  assign n2943 = mcycle == 3'b010;
  /*# t80_mcode.vhd:729:25 */
  assign n2947 = n2943 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:729:25 */
  assign n2950 = n2943 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:729:25 */
  assign n2952 = n2943 ? 3'b111 : 3'b000;
  /*# t80_mcode.vhd:729:25 */
  assign n2954 = n2943 ? n2042 : 3'b000;
  /*# t80_mcode.vhd:729:25 */
  assign n2957 = n2943 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:719:17 */
  assign n2959 = ir == 8'b11000110;
  /*# t80_mcode.vhd:719:32 */
  assign n2961 = ir == 8'b11001110;
  /*# t80_mcode.vhd:719:32 */
  assign n2962 = n2959 | n2961;
  /*# t80_mcode.vhd:719:43 */
  assign n2964 = ir == 8'b11010110;
  /*# t80_mcode.vhd:719:43 */
  assign n2965 = n2962 | n2964;
  /*# t80_mcode.vhd:719:54 */
  assign n2967 = ir == 8'b11011110;
  /*# t80_mcode.vhd:719:54 */
  assign n2968 = n2965 | n2967;
  /*# t80_mcode.vhd:719:65 */
  assign n2970 = ir == 8'b11100110;
  /*# t80_mcode.vhd:719:65 */
  assign n2971 = n2968 | n2970;
  /*# t80_mcode.vhd:719:76 */
  assign n2973 = ir == 8'b11101110;
  /*# t80_mcode.vhd:719:76 */
  assign n2974 = n2971 | n2973;
  /*# t80_mcode.vhd:719:87 */
  assign n2976 = ir == 8'b11110110;
  /*# t80_mcode.vhd:719:87 */
  assign n2977 = n2974 | n2976;
  /*# t80_mcode.vhd:719:98 */
  assign n2979 = ir == 8'b11111110;
  /*# t80_mcode.vhd:719:98 */
  assign n2980 = n2977 | n2979;
  /*# t80_mcode.vhd:736:17 */
  assign n2982 = ir == 8'b00000100;
  /*# t80_mcode.vhd:736:32 */
  assign n2984 = ir == 8'b00001100;
  /*# t80_mcode.vhd:736:32 */
  assign n2985 = n2982 | n2984;
  /*# t80_mcode.vhd:736:43 */
  assign n2987 = ir == 8'b00010100;
  /*# t80_mcode.vhd:736:43 */
  assign n2988 = n2985 | n2987;
  /*# t80_mcode.vhd:736:54 */
  assign n2990 = ir == 8'b00011100;
  /*# t80_mcode.vhd:736:54 */
  assign n2991 = n2988 | n2990;
  /*# t80_mcode.vhd:736:65 */
  assign n2993 = ir == 8'b00100100;
  /*# t80_mcode.vhd:736:65 */
  assign n2994 = n2991 | n2993;
  /*# t80_mcode.vhd:736:76 */
  assign n2996 = ir == 8'b00101100;
  /*# t80_mcode.vhd:736:76 */
  assign n2997 = n2994 | n2996;
  /*# t80_mcode.vhd:736:87 */
  assign n2999 = ir == 8'b00111100;
  /*# t80_mcode.vhd:736:87 */
  assign n3000 = n2997 | n2999;
  /*# t80_mcode.vhd:747:30 */
  assign n3001 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:748:25 */
  assign n3003 = n3001 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:750:25 */
  assign n3005 = n3001 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:759:25 */
  assign n3007 = n3001 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:747:25 */
  assign n3008 = {n3007, n3005, n3003};
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3008)
      3'b100: n3010 = n2048;
      3'b010: n3010 = 3'b100;
      3'b001: n3010 = n2048;
      default: n3010 = n2048;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3008)
      3'b100: n3013 = 1'b0;
      3'b010: n3013 = 1'b1;
      3'b001: n3013 = 1'b0;
      default: n3013 = 1'b0;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3008)
      3'b100: n3015 = 3'b000;
      3'b010: n3015 = n2041;
      3'b001: n3015 = 3'b000;
      default: n3015 = 3'b000;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3008)
      3'b100: n3018 = 4'b0000;
      3'b010: n3018 = 4'b1010;
      3'b001: n3018 = 4'b0000;
      default: n3018 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3008)
      3'b100: n3020 = n2051;
      3'b010: n3020 = 4'b0000;
      3'b001: n3020 = n2051;
      default: n3020 = n2051;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3008)
      3'b100: n3023 = 1'b0;
      3'b010: n3023 = 1'b1;
      3'b001: n3023 = 1'b0;
      default: n3023 = 1'b0;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3008)
      3'b100: n3026 = 1'b0;
      3'b010: n3026 = 1'b1;
      3'b001: n3026 = 1'b0;
      default: n3026 = 1'b0;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3008)
      3'b100: n3030 = 3'b111;
      3'b010: n3030 = 3'b010;
      3'b001: n3030 = 3'b010;
      default: n3030 = 3'b111;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3008)
      3'b100: n3033 = 1'b1;
      3'b010: n3033 = 1'b0;
      3'b001: n3033 = 1'b0;
      default: n3033 = 1'b0;
    endcase
  /*# t80_mcode.vhd:744:17 */
  assign n3035 = ir == 8'b00110100;
  /*# t80_mcode.vhd:763:17 */
  assign n3037 = ir == 8'b00000101;
  /*# t80_mcode.vhd:763:32 */
  assign n3039 = ir == 8'b00001101;
  /*# t80_mcode.vhd:763:32 */
  assign n3040 = n3037 | n3039;
  /*# t80_mcode.vhd:763:43 */
  assign n3042 = ir == 8'b00010101;
  /*# t80_mcode.vhd:763:43 */
  assign n3043 = n3040 | n3042;
  /*# t80_mcode.vhd:763:54 */
  assign n3045 = ir == 8'b00011101;
  /*# t80_mcode.vhd:763:54 */
  assign n3046 = n3043 | n3045;
  /*# t80_mcode.vhd:763:65 */
  assign n3048 = ir == 8'b00100101;
  /*# t80_mcode.vhd:763:65 */
  assign n3049 = n3046 | n3048;
  /*# t80_mcode.vhd:763:76 */
  assign n3051 = ir == 8'b00101101;
  /*# t80_mcode.vhd:763:76 */
  assign n3052 = n3049 | n3051;
  /*# t80_mcode.vhd:763:87 */
  assign n3054 = ir == 8'b00111101;
  /*# t80_mcode.vhd:763:87 */
  assign n3055 = n3052 | n3054;
  /*# t80_mcode.vhd:774:30 */
  assign n3056 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:775:25 */
  assign n3058 = n3056 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:777:25 */
  assign n3060 = n3056 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:786:25 */
  assign n3062 = n3056 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:774:25 */
  assign n3063 = {n3062, n3060, n3058};
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3063)
      3'b100: n3065 = n2048;
      3'b010: n3065 = 3'b100;
      3'b001: n3065 = n2048;
      default: n3065 = n2048;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3063)
      3'b100: n3068 = 1'b0;
      3'b010: n3068 = 1'b1;
      3'b001: n3068 = 1'b0;
      default: n3068 = 1'b0;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3063)
      3'b100: n3070 = 3'b000;
      3'b010: n3070 = n2041;
      3'b001: n3070 = 3'b000;
      default: n3070 = 3'b000;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3063)
      3'b100: n3073 = 4'b0000;
      3'b010: n3073 = 4'b1010;
      3'b001: n3073 = 4'b0000;
      default: n3073 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3063)
      3'b100: n3075 = n2051;
      3'b010: n3075 = 4'b0010;
      3'b001: n3075 = n2051;
      default: n3075 = n2051;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3063)
      3'b100: n3078 = 1'b0;
      3'b010: n3078 = 1'b1;
      3'b001: n3078 = 1'b0;
      default: n3078 = 1'b0;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3063)
      3'b100: n3081 = 1'b0;
      3'b010: n3081 = 1'b1;
      3'b001: n3081 = 1'b0;
      default: n3081 = 1'b0;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3063)
      3'b100: n3085 = 3'b111;
      3'b010: n3085 = 3'b010;
      3'b001: n3085 = 3'b010;
      default: n3085 = 3'b111;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3063)
      3'b100: n3088 = 1'b1;
      3'b010: n3088 = 1'b0;
      3'b001: n3088 = 1'b0;
      default: n3088 = 1'b0;
    endcase
  /*# t80_mcode.vhd:771:17 */
  assign n3090 = ir == 8'b00110101;
  /*# t80_mcode.vhd:792:17 */
  assign n3093 = ir == 8'b00100111;
  /*# t80_mcode.vhd:798:17 */
  assign n3095 = ir == 8'b00101111;
  /*# t80_mcode.vhd:801:17 */
  assign n3097 = ir == 8'b00111111;
  /*# t80_mcode.vhd:804:17 */
  assign n3099 = ir == 8'b00110111;
  /*# t80_mcode.vhd:811:38 */
  assign n3100 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:812:33 */
  assign n3102 = n3100 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:817:33 */
  assign n3104 = n3100 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:822:33 */
  assign n3106 = n3100 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:811:33 */
  assign n3107 = {n3106, n3104, n3102};
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3107)
      3'b100: n3109 = n2048;
      3'b010: n3109 = n2048;
      3'b001: n3109 = 3'b101;
      default: n3109 = n2048;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3107)
      3'b100: n3113 = 4'b0000;
      3'b010: n3113 = 4'b1111;
      3'b001: n3113 = 4'b1111;
      default: n3113 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3107)
      3'b100: n3117 = 4'b0000;
      3'b010: n3117 = 4'b1100;
      3'b001: n3117 = 4'b1101;
      default: n3117 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3107)
      3'b100: n3121 = 3'b111;
      3'b010: n3121 = 3'b101;
      3'b001: n3121 = 3'b101;
      default: n3121 = 3'b111;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3107)
      3'b100: n3125 = 1'b1;
      3'b010: n3125 = 1'b1;
      3'b001: n3125 = 1'b0;
      default: n3125 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:38 */
  assign n3126 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:830:33 */
  assign n3128 = n3126 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:836:33 */
  assign n3130 = n3126 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:842:33 */
  assign n3132 = n3126 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:845:33 */
  assign n3134 = n3126 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:848:33 */
  assign n3136 = n3126 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:829:33 */
  assign n3137 = {n3136, n3134, n3132, n3130, n3128};
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3137)
      5'b10000: n3139 = n2048;
      5'b01000: n3139 = n2048;
      5'b00100: n3139 = n2048;
      5'b00010: n3139 = n2048;
      5'b00001: n3139 = 3'b101;
      default: n3139 = n2048;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3137)
      5'b10000: n3142 = 1'b0;
      5'b01000: n3142 = 1'b1;
      5'b00100: n3142 = 1'b0;
      5'b00010: n3142 = 1'b0;
      5'b00001: n3142 = 1'b0;
      default: n3142 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3137)
      5'b10000: n3146 = 4'b0000;
      5'b01000: n3146 = 4'b0000;
      5'b00100: n3146 = 4'b0000;
      5'b00010: n3146 = 4'b1111;
      5'b00001: n3146 = 4'b1111;
      default: n3146 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3137)
      5'b10000: n3150 = 4'b0000;
      5'b01000: n3150 = 4'b0000;
      5'b00100: n3150 = 4'b0000;
      5'b00010: n3150 = 4'b1100;
      5'b00001: n3150 = 4'b1101;
      default: n3150 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3137)
      5'b10000: n3154 = 3'b111;
      5'b01000: n3154 = 3'b111;
      5'b00100: n3154 = 3'b111;
      5'b00010: n3154 = 3'b101;
      5'b00001: n3154 = 3'b101;
      default: n3154 = 3'b111;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3137)
      5'b10000: n3157 = 1'b1;
      5'b01000: n3157 = 1'b0;
      5'b00100: n3157 = 1'b0;
      5'b00010: n3157 = 1'b0;
      5'b00001: n3157 = 1'b0;
      default: n3157 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3137)
      5'b10000: n3161 = 1'b0;
      5'b01000: n3161 = 1'b1;
      5'b00100: n3161 = 1'b0;
      5'b00010: n3161 = 1'b0;
      5'b00001: n3161 = 1'b1;
      default: n3161 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3137)
      5'b10000: n3165 = 1'b0;
      5'b01000: n3165 = 1'b0;
      5'b00100: n3165 = 1'b1;
      5'b00010: n3165 = 1'b1;
      5'b00001: n3165 = 1'b0;
      default: n3165 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:25 */
  assign n3168 = intcycle ? 3'b101 : 3'b001;
  /*# t80_mcode.vhd:826:25 */
  assign n3169 = intcycle ? n3139 : n2048;
  /*# t80_mcode.vhd:826:25 */
  assign n3171 = intcycle ? n3142 : 1'b0;
  /*# t80_mcode.vhd:826:25 */
  assign n3173 = intcycle ? n3146 : 4'b0000;
  /*# t80_mcode.vhd:826:25 */
  assign n3175 = intcycle ? n3150 : 4'b0000;
  /*# t80_mcode.vhd:826:25 */
  assign n3177 = intcycle ? n3154 : 3'b111;
  /*# t80_mcode.vhd:826:25 */
  assign n3179 = intcycle ? n3157 : 1'b0;
  /*# t80_mcode.vhd:826:25 */
  assign n3181 = intcycle ? n3161 : 1'b0;
  /*# t80_mcode.vhd:826:25 */
  assign n3183 = intcycle ? n3165 : 1'b0;
  /*# t80_mcode.vhd:808:25 */
  assign n3185 = nmicycle ? 3'b011 : n3168;
  /*# t80_mcode.vhd:808:25 */
  assign n3186 = nmicycle ? n3109 : n3169;
  /*# t80_mcode.vhd:808:25 */
  assign n3188 = nmicycle ? 1'b0 : n3171;
  /*# t80_mcode.vhd:808:25 */
  assign n3189 = nmicycle ? n3113 : n3173;
  /*# t80_mcode.vhd:808:25 */
  assign n3190 = nmicycle ? n3117 : n3175;
  /*# t80_mcode.vhd:808:25 */
  assign n3191 = nmicycle ? n3121 : n3177;
  /*# t80_mcode.vhd:808:25 */
  assign n3193 = nmicycle ? 1'b0 : n3179;
  /*# t80_mcode.vhd:808:25 */
  assign n3195 = nmicycle ? 1'b0 : n3181;
  /*# t80_mcode.vhd:808:25 */
  assign n3196 = nmicycle ? n3125 : n3183;
  /*# t80_mcode.vhd:807:17 */
  assign n3198 = ir == 8'b00000000;
  /*# t80_mcode.vhd:855:17 */
  assign n3200 = ir == 8'b01110110;
  /*# t80_mcode.vhd:858:17 */
  assign n3202 = ir == 8'b11110011;
  /*# t80_mcode.vhd:861:17 */
  assign n3204 = ir == 8'b11111011;
  /*# t80_mcode.vhd:869:30 */
  assign n3205 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:876:60 */
  assign n3207 = ir[5:4]; // extract
  /*# t80_mcode.vhd:876:38 */
  assign n3208 = {29'b0, n3207};  // uext
  /*# t80_mcode.vhd:878:70 */
  assign n3209 = ir[5:4]; // extract
  /*# t80_mcode.vhd:877:33 */
  assign n3212 = n3208 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:877:39 */
  assign n3214 = n3208 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:877:39 */
  assign n3215 = n3212 | n3214;
  /*# t80_mcode.vhd:877:41 */
  assign n3217 = n3208 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:877:41 */
  assign n3218 = n3215 | n3217;
  /*# t80_mcode.vhd:876:33 */
  always @*
    case (n3218)
      1'b1: n3220 = 1'b1;
      default: n3220 = 1'b0;
    endcase
  /*# t80_mcode.vhd:876:33 */
  always @*
    case (n3218)
      1'b1: n3222 = n3209;
      default: n3222 = 2'b00;
    endcase
  /*# t80_mcode.vhd:876:33 */
  always @*
    case (n3218)
      1'b1: n3225 = 1'b0;
      default: n3225 = 1'b1;
    endcase
  /*# t80_mcode.vhd:870:25 */
  assign n3227 = n3205 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:892:60 */
  assign n3229 = ir[5:4]; // extract
  /*# t80_mcode.vhd:892:38 */
  assign n3230 = {29'b0, n3229};  // uext
  /*# t80_mcode.vhd:894:70 */
  assign n3231 = ir[5:4]; // extract
  /*# t80_mcode.vhd:893:33 */
  assign n3233 = n3230 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:893:39 */
  assign n3235 = n3230 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:893:39 */
  assign n3236 = n3233 | n3235;
  /*# t80_mcode.vhd:893:41 */
  assign n3238 = n3230 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:893:41 */
  assign n3239 = n3236 | n3238;
  /*# t80_mcode.vhd:892:33 */
  always @*
    case (n3239)
      1'b1: n3242 = 1'b0;
      default: n3242 = 1'b1;
    endcase
  /*# t80_mcode.vhd:892:33 */
  always @*
    case (n3239)
      1'b1: n3244 = n3231;
      default: n3244 = 2'b00;
    endcase
  /*# t80_mcode.vhd:892:33 */
  always @*
    case (n3239)
      1'b1: n3247 = 1'b0;
      default: n3247 = 1'b1;
    endcase
  /*# t80_mcode.vhd:886:25 */
  assign n3249 = n3205 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:869:25 */
  assign n3250 = {n3249, n3227};
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3252 = n2048;
      2'b01: n3252 = 3'b100;
      default: n3252 = n2048;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3256 = 1'b1;
      2'b01: n3256 = 1'b1;
      default: n3256 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3258 = 3'b100;
      2'b01: n3258 = 3'b101;
      default: n3258 = 3'b000;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3260 = n3242;
      2'b01: n3260 = n3220;
      default: n3260 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3262 = n3244;
      2'b01: n3262 = n3222;
      default: n3262 = 2'b00;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3264 = n3247;
      2'b01: n3264 = n3225;
      default: n3264 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3267 = 4'b0001;
      2'b01: n3267 = 4'b0000;
      default: n3267 = n2051;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3271 = 1'b1;
      2'b01: n3271 = 1'b1;
      default: n3271 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3275 = 1'b1;
      2'b01: n3275 = 1'b1;
      default: n3275 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3278 = 2'b00;
      2'b01: n3278 = 2'b11;
      default: n3278 = 2'b00;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3250)
      2'b10: n3282 = 1'b1;
      2'b01: n3282 = 1'b1;
      default: n3282 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:17 */
  assign n3284 = ir == 8'b00001001;
  /*# t80_mcode.vhd:866:32 */
  assign n3286 = ir == 8'b00011001;
  /*# t80_mcode.vhd:866:32 */
  assign n3287 = n3284 | n3286;
  /*# t80_mcode.vhd:866:43 */
  assign n3289 = ir == 8'b00101001;
  /*# t80_mcode.vhd:866:43 */
  assign n3290 = n3287 | n3289;
  /*# t80_mcode.vhd:866:54 */
  assign n3292 = ir == 8'b00111001;
  /*# t80_mcode.vhd:866:54 */
  assign n3293 = n3290 | n3292;
  /*# t80_mcode.vhd:901:17 */
  assign n3296 = ir == 8'b00000011;
  /*# t80_mcode.vhd:901:32 */
  assign n3298 = ir == 8'b00010011;
  /*# t80_mcode.vhd:901:32 */
  assign n3299 = n3296 | n3298;
  /*# t80_mcode.vhd:901:43 */
  assign n3301 = ir == 8'b00100011;
  /*# t80_mcode.vhd:901:43 */
  assign n3302 = n3299 | n3301;
  /*# t80_mcode.vhd:901:54 */
  assign n3304 = ir == 8'b00110011;
  /*# t80_mcode.vhd:901:54 */
  assign n3305 = n3302 | n3304;
  /*# t80_mcode.vhd:906:17 */
  assign n3308 = ir == 8'b00001011;
  /*# t80_mcode.vhd:906:32 */
  assign n3310 = ir == 8'b00011011;
  /*# t80_mcode.vhd:906:32 */
  assign n3311 = n3308 | n3310;
  /*# t80_mcode.vhd:906:43 */
  assign n3313 = ir == 8'b00101011;
  /*# t80_mcode.vhd:906:43 */
  assign n3314 = n3311 | n3313;
  /*# t80_mcode.vhd:906:54 */
  assign n3316 = ir == 8'b00111011;
  /*# t80_mcode.vhd:906:54 */
  assign n3317 = n3314 | n3316;
  /*# t80_mcode.vhd:913:17 */
  assign n3320 = ir == 8'b00000111;
  /*# t80_mcode.vhd:915:25 */
  assign n3322 = ir == 8'b00010111;
  /*# t80_mcode.vhd:915:25 */
  assign n3323 = n3320 | n3322;
  /*# t80_mcode.vhd:917:25 */
  assign n3325 = ir == 8'b00001111;
  /*# t80_mcode.vhd:917:25 */
  assign n3326 = n3323 | n3325;
  /*# t80_mcode.vhd:919:25 */
  assign n3328 = ir == 8'b00011111;
  /*# t80_mcode.vhd:919:25 */
  assign n3329 = n3326 | n3328;
  /*# t80_mcode.vhd:930:30 */
  assign n3330 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:931:25 */
  assign n3332 = n3330 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:934:25 */
  assign n3334 = n3330 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:930:25 */
  assign n3335 = {n3334, n3332};
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3335)
      2'b10: n3339 = 1'b1;
      2'b01: n3339 = 1'b1;
      default: n3339 = 1'b0;
    endcase
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3335)
      2'b10: n3342 = 1'b1;
      2'b01: n3342 = 1'b0;
      default: n3342 = 1'b0;
    endcase
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3335)
      2'b10: n3345 = 1'b0;
      2'b01: n3345 = 1'b1;
      default: n3345 = 1'b0;
    endcase
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3335)
      2'b10: n3348 = 1'b1;
      2'b01: n3348 = 1'b0;
      default: n3348 = 1'b0;
    endcase
  /*# t80_mcode.vhd:927:17 */
  assign n3350 = ir == 8'b11000011;
  /*# t80_mcode.vhd:999:38 */
  assign n3352 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1000:33 */
  assign n3354 = n3352 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1006:73 */
  assign n3356 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3361 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3362 = ~n3361;
  /*# t80_mcode.vhd:182:25 */
  assign n3364 = n3356 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3365 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3367 = n3356 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3368 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3369 = ~n3368;
  /*# t80_mcode.vhd:184:25 */
  assign n3371 = n3356 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3372 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3374 = n3356 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3375 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3376 = ~n3375;
  /*# t80_mcode.vhd:186:25 */
  assign n3378 = n3356 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3379 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3381 = n3356 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3382 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3383 = ~n3382;
  /*# t80_mcode.vhd:188:25 */
  assign n3385 = n3356 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3386 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3388 = n3356 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3389 = {n3388, n3385, n3381, n3378, n3374, n3371, n3367, n3364};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3389)
      8'b10000000: n3391 = n3386;
      8'b01000000: n3391 = n3383;
      8'b00100000: n3391 = n3379;
      8'b00010000: n3391 = n3376;
      8'b00001000: n3391 = n3372;
      8'b00000100: n3391 = n3369;
      8'b00000010: n3391 = n3365;
      8'b00000001: n3391 = n3362;
      default: n3391 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1006:41 */
  assign n3394 = n3391 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1003:33 */
  assign n3396 = n3352 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:999:33 */
  assign n3397 = {n3396, n3354};
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3397)
      2'b10: n3401 = 1'b1;
      2'b01: n3401 = 1'b1;
      default: n3401 = 1'b0;
    endcase
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3397)
      2'b10: n3403 = n3394;
      2'b01: n3403 = 1'b0;
      default: n3403 = 1'b0;
    endcase
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3397)
      2'b10: n3406 = 1'b0;
      2'b01: n3406 = 1'b1;
      default: n3406 = 1'b0;
    endcase
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3397)
      2'b10: n3409 = 1'b1;
      2'b01: n3409 = 1'b0;
      default: n3409 = 1'b0;
    endcase
  /*# t80_mcode.vhd:940:17 */
  assign n3411 = ir == 8'b11000010;
  /*# t80_mcode.vhd:940:32 */
  assign n3413 = ir == 8'b11001010;
  /*# t80_mcode.vhd:940:32 */
  assign n3414 = n3411 | n3413;
  /*# t80_mcode.vhd:940:43 */
  assign n3416 = ir == 8'b11010010;
  /*# t80_mcode.vhd:940:43 */
  assign n3417 = n3414 | n3416;
  /*# t80_mcode.vhd:940:54 */
  assign n3419 = ir == 8'b11011010;
  /*# t80_mcode.vhd:940:54 */
  assign n3420 = n3417 | n3419;
  /*# t80_mcode.vhd:940:65 */
  assign n3422 = ir == 8'b11100010;
  /*# t80_mcode.vhd:940:65 */
  assign n3423 = n3420 | n3422;
  /*# t80_mcode.vhd:940:76 */
  assign n3425 = ir == 8'b11101010;
  /*# t80_mcode.vhd:940:76 */
  assign n3426 = n3423 | n3425;
  /*# t80_mcode.vhd:940:87 */
  assign n3428 = ir == 8'b11110010;
  /*# t80_mcode.vhd:940:87 */
  assign n3429 = n3426 | n3428;
  /*# t80_mcode.vhd:940:98 */
  assign n3431 = ir == 8'b11111010;
  /*# t80_mcode.vhd:940:98 */
  assign n3432 = n3429 | n3431;
  /*# t80_mcode.vhd:1016:38 */
  assign n3433 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1017:33 */
  assign n3435 = n3433 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1019:33 */
  assign n3437 = n3433 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1016:33 */
  assign n3438 = {n3437, n3435};
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3438)
      2'b10: n3440 = 3'b101;
      2'b01: n3440 = n2048;
      default: n3440 = n2048;
    endcase
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3438)
      2'b10: n3443 = 1'b0;
      2'b01: n3443 = 1'b1;
      default: n3443 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3438)
      2'b10: n3446 = 1'b1;
      2'b01: n3446 = 1'b0;
      default: n3446 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3438)
      2'b10: n3449 = 1'b1;
      2'b01: n3449 = 1'b0;
      default: n3449 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1012:17 */
  assign n3451 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1030:38 */
  assign n3452 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1033:45 */
  assign n3453 = f[0]; // extract
  /*# t80_mcode.vhd:1033:54 */
  assign n3454 = ~n3453;
  /*# t80_mcode.vhd:1033:41 */
  assign n3457 = n3454 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1031:33 */
  assign n3459 = n3452 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1036:33 */
  assign n3461 = n3452 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1030:33 */
  assign n3462 = {n3461, n3459};
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3462)
      2'b10: n3464 = 3'b011;
      2'b01: n3464 = n3457;
      default: n3464 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3462)
      2'b10: n3467 = 3'b101;
      2'b01: n3467 = n2048;
      default: n3467 = n2048;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3462)
      2'b10: n3470 = 1'b0;
      2'b01: n3470 = 1'b1;
      default: n3470 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3462)
      2'b10: n3473 = 1'b1;
      2'b01: n3473 = 1'b0;
      default: n3473 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3462)
      2'b10: n3476 = 1'b1;
      2'b01: n3476 = 1'b0;
      default: n3476 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1026:17 */
  assign n3478 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1047:38 */
  assign n3479 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1050:45 */
  assign n3480 = f[0]; // extract
  /*# t80_mcode.vhd:1050:41 */
  assign n3483 = n3480 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1048:33 */
  assign n3485 = n3479 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1053:33 */
  assign n3487 = n3479 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1047:33 */
  assign n3488 = {n3487, n3485};
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3488)
      2'b10: n3490 = 3'b011;
      2'b01: n3490 = n3483;
      default: n3490 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3488)
      2'b10: n3493 = 3'b101;
      2'b01: n3493 = n2048;
      default: n3493 = n2048;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3488)
      2'b10: n3496 = 1'b0;
      2'b01: n3496 = 1'b1;
      default: n3496 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3488)
      2'b10: n3499 = 1'b1;
      2'b01: n3499 = 1'b0;
      default: n3499 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3488)
      2'b10: n3502 = 1'b1;
      2'b01: n3502 = 1'b0;
      default: n3502 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1043:17 */
  assign n3504 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1064:38 */
  assign n3505 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1067:45 */
  assign n3506 = f[6]; // extract
  /*# t80_mcode.vhd:1067:54 */
  assign n3507 = ~n3506;
  /*# t80_mcode.vhd:1067:41 */
  assign n3510 = n3507 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1065:33 */
  assign n3512 = n3505 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1070:33 */
  assign n3514 = n3505 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1064:33 */
  assign n3515 = {n3514, n3512};
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3515)
      2'b10: n3517 = 3'b011;
      2'b01: n3517 = n3510;
      default: n3517 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3515)
      2'b10: n3520 = 3'b101;
      2'b01: n3520 = n2048;
      default: n3520 = n2048;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3515)
      2'b10: n3523 = 1'b0;
      2'b01: n3523 = 1'b1;
      default: n3523 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3515)
      2'b10: n3526 = 1'b1;
      2'b01: n3526 = 1'b0;
      default: n3526 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3515)
      2'b10: n3529 = 1'b1;
      2'b01: n3529 = 1'b0;
      default: n3529 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1060:17 */
  assign n3531 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1081:38 */
  assign n3532 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1084:45 */
  assign n3533 = f[6]; // extract
  /*# t80_mcode.vhd:1084:41 */
  assign n3536 = n3533 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1082:33 */
  assign n3538 = n3532 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1087:33 */
  assign n3540 = n3532 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1081:33 */
  assign n3541 = {n3540, n3538};
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3541)
      2'b10: n3543 = 3'b011;
      2'b01: n3543 = n3536;
      default: n3543 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3541)
      2'b10: n3546 = 3'b101;
      2'b01: n3546 = n2048;
      default: n3546 = n2048;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3541)
      2'b10: n3549 = 1'b0;
      2'b01: n3549 = 1'b1;
      default: n3549 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3541)
      2'b10: n3552 = 1'b1;
      2'b01: n3552 = 1'b0;
      default: n3552 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3541)
      2'b10: n3555 = 1'b1;
      2'b01: n3555 = 1'b0;
      default: n3555 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1077:17 */
  assign n3557 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1094:17 */
  assign n3559 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1103:38 */
  assign n3560 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1104:33 */
  assign n3563 = n3560 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1112:33 */
  assign n3565 = n3560 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1115:33 */
  assign n3567 = n3560 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1103:33 */
  assign n3568 = {n3567, n3565, n3563};
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3568)
      3'b100: n3571 = 3'b101;
      3'b010: n3571 = n2048;
      3'b001: n3571 = 3'b101;
      default: n3571 = n2048;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3568)
      3'b100: n3574 = 1'b0;
      3'b010: n3574 = 1'b1;
      3'b001: n3574 = 1'b0;
      default: n3574 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3568)
      3'b100: n3577 = 1'b0;
      3'b010: n3577 = 1'b0;
      3'b001: n3577 = 1'b1;
      default: n3577 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3568)
      3'b100: n3579 = 3'b000;
      3'b010: n3579 = 3'b000;
      3'b001: n3579 = 3'b000;
      default: n3579 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3568)
      3'b100: n3582 = 4'b0000;
      3'b010: n3582 = 4'b0000;
      3'b001: n3582 = 4'b1010;
      default: n3582 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3568)
      3'b100: n3584 = n2051;
      3'b010: n3584 = n2051;
      3'b001: n3584 = 4'b0010;
      default: n3584 = n2051;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3568)
      3'b100: n3587 = 1'b0;
      3'b010: n3587 = 1'b0;
      3'b001: n3587 = 1'b1;
      default: n3587 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3568)
      3'b100: n3590 = 1'b1;
      3'b010: n3590 = 1'b0;
      3'b001: n3590 = 1'b0;
      default: n3590 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3568)
      3'b100: n3594 = 1'b0;
      3'b010: n3594 = 1'b1;
      3'b001: n3594 = 1'b1;
      default: n3594 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3568)
      3'b100: n3597 = 1'b1;
      3'b010: n3597 = 1'b0;
      3'b001: n3597 = 1'b0;
      default: n3597 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1097:17 */
  assign n3599 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1127:30 */
  assign n3600 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1128:25 */
  assign n3602 = n3600 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1131:25 */
  assign n3604 = n3600 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1138:25 */
  assign n3606 = n3600 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1143:25 */
  assign n3608 = n3600 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1127:25 */
  assign n3609 = {n3608, n3606, n3604, n3602};
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3609)
      4'b1000: n3611 = n2048;
      4'b0100: n3611 = n2048;
      4'b0010: n3611 = 3'b100;
      4'b0001: n3611 = n2048;
      default: n3611 = n2048;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3609)
      4'b1000: n3615 = 1'b0;
      4'b0100: n3615 = 1'b0;
      4'b0010: n3615 = 1'b1;
      4'b0001: n3615 = 1'b1;
      default: n3615 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3609)
      4'b1000: n3619 = 4'b0000;
      4'b0100: n3619 = 4'b1111;
      4'b0010: n3619 = 4'b1111;
      4'b0001: n3619 = 4'b0000;
      default: n3619 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3609)
      4'b1000: n3623 = 4'b0000;
      4'b0100: n3623 = 4'b1100;
      4'b0010: n3623 = 4'b1101;
      4'b0001: n3623 = 4'b0000;
      default: n3623 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3609)
      4'b1000: n3627 = 3'b111;
      4'b0100: n3627 = 3'b101;
      4'b0010: n3627 = 3'b101;
      4'b0001: n3627 = 3'b111;
      default: n3627 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3609)
      4'b1000: n3630 = 1'b1;
      4'b0100: n3630 = 1'b0;
      4'b0010: n3630 = 1'b0;
      4'b0001: n3630 = 1'b0;
      default: n3630 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3609)
      4'b1000: n3633 = 1'b0;
      4'b0100: n3633 = 1'b0;
      4'b0010: n3633 = 1'b0;
      4'b0001: n3633 = 1'b1;
      default: n3633 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3609)
      4'b1000: n3636 = 1'b0;
      4'b0100: n3636 = 1'b0;
      4'b0010: n3636 = 1'b1;
      4'b0001: n3636 = 1'b0;
      default: n3636 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3609)
      4'b1000: n3640 = 1'b1;
      4'b0100: n3640 = 1'b1;
      4'b0010: n3640 = 1'b0;
      4'b0001: n3640 = 1'b0;
      default: n3640 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:17 */
  assign n3642 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1152:38 */
  assign n3645 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1153:33 */
  assign n3647 = n3645 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1159:73 */
  assign n3649 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3654 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3655 = ~n3654;
  /*# t80_mcode.vhd:182:25 */
  assign n3657 = n3649 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3658 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3660 = n3649 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3661 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3662 = ~n3661;
  /*# t80_mcode.vhd:184:25 */
  assign n3664 = n3649 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3665 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3667 = n3649 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3668 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3669 = ~n3668;
  /*# t80_mcode.vhd:186:25 */
  assign n3671 = n3649 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3672 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3674 = n3649 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3675 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3676 = ~n3675;
  /*# t80_mcode.vhd:188:25 */
  assign n3678 = n3649 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3679 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3681 = n3649 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3682 = {n3681, n3678, n3674, n3671, n3667, n3664, n3660, n3657};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3682)
      8'b10000000: n3684 = n3679;
      8'b01000000: n3684 = n3676;
      8'b00100000: n3684 = n3672;
      8'b00010000: n3684 = n3669;
      8'b00001000: n3684 = n3665;
      8'b00000100: n3684 = n3662;
      8'b00000010: n3684 = n3658;
      8'b00000001: n3684 = n3655;
      default: n3684 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1159:41 */
  assign n3687 = n3684 ? 3'b101 : 3'b011;
  /*# t80_mcode.vhd:1159:41 */
  assign n3689 = n3684 ? 3'b100 : n2048;
  /*# t80_mcode.vhd:1159:41 */
  assign n3692 = n3684 ? 4'b1111 : 4'b0000;
  /*# t80_mcode.vhd:1159:41 */
  assign n3695 = n3684 ? 4'b1101 : 4'b0000;
  /*# t80_mcode.vhd:1159:41 */
  assign n3698 = n3684 ? 3'b101 : 3'b111;
  /*# t80_mcode.vhd:1156:33 */
  assign n3700 = n3645 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1167:33 */
  assign n3702 = n3645 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1172:33 */
  assign n3704 = n3645 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1152:33 */
  assign n3705 = {n3704, n3702, n3700, n3647};
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3705)
      4'b1000: n3707 = 3'b101;
      4'b0100: n3707 = 3'b101;
      4'b0010: n3707 = n3687;
      4'b0001: n3707 = 3'b101;
      default: n3707 = 3'b101;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3705)
      4'b1000: n3709 = n2048;
      4'b0100: n3709 = n2048;
      4'b0010: n3709 = n3689;
      4'b0001: n3709 = n2048;
      default: n3709 = n2048;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3705)
      4'b1000: n3713 = 1'b0;
      4'b0100: n3713 = 1'b0;
      4'b0010: n3713 = 1'b1;
      4'b0001: n3713 = 1'b1;
      default: n3713 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3705)
      4'b1000: n3716 = 4'b0000;
      4'b0100: n3716 = 4'b1111;
      4'b0010: n3716 = n3692;
      4'b0001: n3716 = 4'b0000;
      default: n3716 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3705)
      4'b1000: n3719 = 4'b0000;
      4'b0100: n3719 = 4'b1100;
      4'b0010: n3719 = n3695;
      4'b0001: n3719 = 4'b0000;
      default: n3719 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3705)
      4'b1000: n3722 = 3'b111;
      4'b0100: n3722 = 3'b101;
      4'b0010: n3722 = n3698;
      4'b0001: n3722 = 3'b111;
      default: n3722 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3705)
      4'b1000: n3725 = 1'b1;
      4'b0100: n3725 = 1'b0;
      4'b0010: n3725 = 1'b0;
      4'b0001: n3725 = 1'b0;
      default: n3725 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3705)
      4'b1000: n3728 = 1'b0;
      4'b0100: n3728 = 1'b0;
      4'b0010: n3728 = 1'b0;
      4'b0001: n3728 = 1'b1;
      default: n3728 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3705)
      4'b1000: n3731 = 1'b0;
      4'b0100: n3731 = 1'b0;
      4'b0010: n3731 = 1'b1;
      4'b0001: n3731 = 1'b0;
      default: n3731 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3705)
      4'b1000: n3735 = 1'b1;
      4'b0100: n3735 = 1'b1;
      4'b0010: n3735 = 1'b0;
      4'b0001: n3735 = 1'b0;
      default: n3735 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1148:17 */
  assign n3737 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1148:32 */
  assign n3739 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1148:32 */
  assign n3740 = n3737 | n3739;
  /*# t80_mcode.vhd:1148:43 */
  assign n3742 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1148:43 */
  assign n3743 = n3740 | n3742;
  /*# t80_mcode.vhd:1148:54 */
  assign n3745 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1148:54 */
  assign n3746 = n3743 | n3745;
  /*# t80_mcode.vhd:1148:65 */
  assign n3748 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1148:65 */
  assign n3749 = n3746 | n3748;
  /*# t80_mcode.vhd:1148:76 */
  assign n3751 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1148:76 */
  assign n3752 = n3749 | n3751;
  /*# t80_mcode.vhd:1148:87 */
  assign n3754 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1148:87 */
  assign n3755 = n3752 | n3754;
  /*# t80_mcode.vhd:1148:98 */
  assign n3757 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1148:98 */
  assign n3758 = n3755 | n3757;
  /*# t80_mcode.vhd:1181:30 */
  assign n3759 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1182:25 */
  assign n3761 = n3759 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1185:25 */
  assign n3763 = n3759 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1189:25 */
  assign n3765 = n3759 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1181:25 */
  assign n3766 = {n3765, n3763, n3761};
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3766)
      3'b100: n3770 = 4'b0111;
      3'b010: n3770 = 4'b0111;
      3'b001: n3770 = 4'b0000;
      default: n3770 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3766)
      3'b100: n3774 = 3'b111;
      3'b010: n3774 = 3'b101;
      3'b001: n3774 = 3'b101;
      default: n3774 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3766)
      3'b100: n3777 = 1'b1;
      3'b010: n3777 = 1'b0;
      3'b001: n3777 = 1'b0;
      default: n3777 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3766)
      3'b100: n3780 = 1'b0;
      3'b010: n3780 = 1'b1;
      3'b001: n3780 = 1'b0;
      default: n3780 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1178:17 */
  assign n3782 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1265:38 */
  assign n3784 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1267:73 */
  assign n3786 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3791 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3792 = ~n3791;
  /*# t80_mcode.vhd:182:25 */
  assign n3794 = n3786 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3795 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3797 = n3786 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3798 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3799 = ~n3798;
  /*# t80_mcode.vhd:184:25 */
  assign n3801 = n3786 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3802 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3804 = n3786 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3805 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3806 = ~n3805;
  /*# t80_mcode.vhd:186:25 */
  assign n3808 = n3786 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3809 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3811 = n3786 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3812 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3813 = ~n3812;
  /*# t80_mcode.vhd:188:25 */
  assign n3815 = n3786 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3816 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3818 = n3786 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3819 = {n3818, n3815, n3811, n3808, n3804, n3801, n3797, n3794};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3819)
      8'b10000000: n3821 = n3816;
      8'b01000000: n3821 = n3813;
      8'b00100000: n3821 = n3809;
      8'b00010000: n3821 = n3806;
      8'b00001000: n3821 = n3802;
      8'b00000100: n3821 = n3799;
      8'b00000010: n3821 = n3795;
      8'b00000001: n3821 = n3792;
      default: n3821 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1267:41 */
  assign n3824 = n3821 ? 3'b011 : 3'b001;
  /*# t80_mcode.vhd:1267:41 */
  assign n3827 = n3821 ? 3'b101 : 3'b111;
  /*# t80_mcode.vhd:1266:33 */
  assign n3829 = n3784 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1273:33 */
  assign n3831 = n3784 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1277:33 */
  assign n3833 = n3784 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1265:33 */
  assign n3834 = {n3833, n3831, n3829};
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3834)
      3'b100: n3836 = 3'b011;
      3'b010: n3836 = 3'b011;
      3'b001: n3836 = n3824;
      default: n3836 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3834)
      3'b100: n3839 = n2048;
      3'b010: n3839 = n2048;
      3'b001: n3839 = 3'b101;
      default: n3839 = n2048;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3834)
      3'b100: n3843 = 4'b0111;
      3'b010: n3843 = 4'b0111;
      3'b001: n3843 = 4'b0000;
      default: n3843 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3834)
      3'b100: n3846 = 3'b111;
      3'b010: n3846 = 3'b101;
      3'b001: n3846 = n3827;
      default: n3846 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3834)
      3'b100: n3849 = 1'b1;
      3'b010: n3849 = 1'b0;
      3'b001: n3849 = 1'b0;
      default: n3849 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3834)
      3'b100: n3852 = 1'b0;
      3'b010: n3852 = 1'b1;
      3'b001: n3852 = 1'b0;
      default: n3852 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1194:17 */
  assign n3854 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1194:32 */
  assign n3856 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1194:32 */
  assign n3857 = n3854 | n3856;
  /*# t80_mcode.vhd:1194:43 */
  assign n3859 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1194:43 */
  assign n3860 = n3857 | n3859;
  /*# t80_mcode.vhd:1194:54 */
  assign n3862 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1194:54 */
  assign n3863 = n3860 | n3862;
  /*# t80_mcode.vhd:1194:65 */
  assign n3865 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1194:65 */
  assign n3866 = n3863 | n3865;
  /*# t80_mcode.vhd:1194:76 */
  assign n3868 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1194:76 */
  assign n3869 = n3866 | n3868;
  /*# t80_mcode.vhd:1194:87 */
  assign n3871 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1194:87 */
  assign n3872 = n3869 | n3871;
  /*# t80_mcode.vhd:1194:98 */
  assign n3874 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1194:98 */
  assign n3875 = n3872 | n3874;
  /*# t80_mcode.vhd:1286:30 */
  assign n3876 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1287:25 */
  assign n3878 = n3876 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1292:25 */
  assign n3880 = n3876 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1297:25 */
  assign n3882 = n3876 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1286:25 */
  assign n3883 = {n3882, n3880, n3878};
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3883)
      3'b100: n3885 = n2048;
      3'b010: n3885 = n2048;
      3'b001: n3885 = 3'b101;
      default: n3885 = n2048;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3883)
      3'b100: n3889 = 4'b0000;
      3'b010: n3889 = 4'b1111;
      3'b001: n3889 = 4'b1111;
      default: n3889 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3883)
      3'b100: n3893 = 4'b0000;
      3'b010: n3893 = 4'b1100;
      3'b001: n3893 = 4'b1101;
      default: n3893 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3883)
      3'b100: n3897 = 3'b111;
      3'b010: n3897 = 3'b101;
      3'b001: n3897 = 3'b101;
      default: n3897 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3883)
      3'b100: n3900 = 1'b1;
      3'b010: n3900 = 1'b0;
      3'b001: n3900 = 1'b0;
      default: n3900 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3883)
      3'b100: n3904 = 1'b1;
      3'b010: n3904 = 1'b1;
      3'b001: n3904 = 1'b0;
      default: n3904 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1283:17 */
  assign n3906 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1283:32 */
  assign n3908 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1283:32 */
  assign n3909 = n3906 | n3908;
  /*# t80_mcode.vhd:1283:43 */
  assign n3911 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1283:43 */
  assign n3912 = n3909 | n3911;
  /*# t80_mcode.vhd:1283:54 */
  assign n3914 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1283:54 */
  assign n3915 = n3912 | n3914;
  /*# t80_mcode.vhd:1283:65 */
  assign n3917 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1283:65 */
  assign n3918 = n3915 | n3917;
  /*# t80_mcode.vhd:1283:76 */
  assign n3920 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1283:76 */
  assign n3921 = n3918 | n3920;
  /*# t80_mcode.vhd:1283:87 */
  assign n3923 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1283:87 */
  assign n3924 = n3921 | n3923;
  /*# t80_mcode.vhd:1283:98 */
  assign n3926 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1283:98 */
  assign n3927 = n3924 | n3926;
  /*# t80_mcode.vhd:1308:38 */
  assign n3928 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1309:33 */
  assign n3930 = n3928 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1312:33 */
  assign n3932 = n3928 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1308:33 */
  assign n3933 = {n3932, n3930};
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3933)
      2'b10: n3936 = 1'b0;
      2'b01: n3936 = 1'b1;
      default: n3936 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3933)
      2'b10: n3939 = 1'b1;
      2'b01: n3939 = 1'b0;
      default: n3939 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3933)
      2'b10: n3942 = 3'b111;
      2'b01: n3942 = 3'b100;
      default: n3942 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3933)
      2'b10: n3945 = 1'b1;
      2'b01: n3945 = 1'b0;
      default: n3945 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1304:17 */
  assign n3947 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1322:38 */
  assign n3948 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1323:33 */
  assign n3950 = n3948 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1327:33 */
  assign n3952 = n3948 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1322:33 */
  assign n3953 = {n3952, n3950};
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3953)
      2'b10: n3956 = 1'b0;
      2'b01: n3956 = 1'b1;
      default: n3956 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3953)
      2'b10: n3959 = 4'b0000;
      2'b01: n3959 = 4'b0111;
      default: n3959 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3953)
      2'b10: n3962 = 3'b111;
      2'b01: n3962 = 3'b100;
      default: n3962 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3953)
      2'b10: n3965 = 1'b1;
      2'b01: n3965 = 1'b0;
      default: n3965 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3953)
      2'b10: n3968 = 1'b1;
      2'b01: n3968 = 1'b0;
      default: n3968 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1318:17 */
  assign n3970 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1340:17 */
  assign n3972 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1345:17 */
  assign n3974 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1350:17 */
  assign n3976 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1350:32 */
  assign n3978 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1350:32 */
  assign n3979 = n3976 | n3978;
  /*# t80_mcode.vhd:271:17 */
  assign n3980 = {n3979, n3974, n3972, n3970, n3947, n3927, n3875, n3782, n3758, n3642, n3599, n3559, n3557, n3531, n3504, n3478, n3451, n3432, n3350, n3329, n3317, n3305, n3293, n3204, n3202, n3200, n3198, n3099, n3097, n3095, n3093, n3090, n3055, n3035, n3000, n2980, n2941, n2898, n2730, n2681, n2679, n2677, n2675, n2622, n2573, n2571, n2534, n2497, n2450, n2421, n2401, n2381, n2355, n2338, n2321, n2299, n2262, n2228, n2197};
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4013 = 3'b001;
      59'b01000000000000000000000000000000000000000000000000000000000: n4013 = 3'b001;
      59'b00100000000000000000000000000000000000000000000000000000000: n4013 = 3'b001;
      59'b00010000000000000000000000000000000000000000000000000000000: n4013 = 3'b011;
      59'b00001000000000000000000000000000000000000000000000000000000: n4013 = 3'b011;
      59'b00000100000000000000000000000000000000000000000000000000000: n4013 = 3'b011;
      59'b00000010000000000000000000000000000000000000000000000000000: n4013 = n3836;
      59'b00000001000000000000000000000000000000000000000000000000000: n4013 = 3'b011;
      59'b00000000100000000000000000000000000000000000000000000000000: n4013 = n3707;
      59'b00000000010000000000000000000000000000000000000000000000000: n4013 = 3'b101;
      59'b00000000001000000000000000000000000000000000000000000000000: n4013 = 3'b011;
      59'b00000000000100000000000000000000000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000010000000000000000000000000000000000000000000000: n4013 = n3543;
      59'b00000000000001000000000000000000000000000000000000000000000: n4013 = n3517;
      59'b00000000000000100000000000000000000000000000000000000000000: n4013 = n3490;
      59'b00000000000000010000000000000000000000000000000000000000000: n4013 = n3464;
      59'b00000000000000001000000000000000000000000000000000000000000: n4013 = 3'b011;
      59'b00000000000000000100000000000000000000000000000000000000000: n4013 = 3'b011;
      59'b00000000000000000010000000000000000000000000000000000000000: n4013 = 3'b011;
      59'b00000000000000000001000000000000000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000100000000000000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000010000000000000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000001000000000000000000000000000000000000: n4013 = 3'b011;
      59'b00000000000000000000000100000000000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000010000000000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000001000000000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000100000000000000000000000000000000: n4013 = n3185;
      59'b00000000000000000000000000010000000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000001000000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000000100000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000000010000000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000000001000000000000000000000000000: n4013 = 3'b011;
      59'b00000000000000000000000000000000100000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000000000010000000000000000000000000: n4013 = 3'b011;
      59'b00000000000000000000000000000000001000000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000000000000100000000000000000000000: n4013 = 3'b010;
      59'b00000000000000000000000000000000000010000000000000000000000: n4013 = 3'b010;
      59'b00000000000000000000000000000000000001000000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000000000000000100000000000000000000: n4013 = 3'b101;
      59'b00000000000000000000000000000000000000010000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000000000000000001000000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000000000000000000100000000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000000000000000000010000000000000000: n4013 = 3'b011;
      59'b00000000000000000000000000000000000000000001000000000000000: n4013 = 3'b011;
      59'b00000000000000000000000000000000000000000000100000000000000: n4013 = 3'b001;
      59'b00000000000000000000000000000000000000000000010000000000000: n4013 = 3'b101;
      59'b00000000000000000000000000000000000000000000001000000000000: n4013 = 3'b101;
      59'b00000000000000000000000000000000000000000000000100000000000: n4013 = 3'b011;
      59'b00000000000000000000000000000000000000000000000010000000000: n4013 = 3'b100;
      59'b00000000000000000000000000000000000000000000000001000000000: n4013 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000100000000: n4013 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000010000000: n4013 = 3'b100;
      59'b00000000000000000000000000000000000000000000000000001000000: n4013 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000100000: n4013 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000010000: n4013 = 3'b011;
      59'b00000000000000000000000000000000000000000000000000000001000: n4013 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000100: n4013 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000010: n4013 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000001: n4013 = 3'b001;
      default: n4013 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4018 = n2048;
      59'b01000000000000000000000000000000000000000000000000000000000: n4018 = n2048;
      59'b00100000000000000000000000000000000000000000000000000000000: n4018 = n2048;
      59'b00010000000000000000000000000000000000000000000000000000000: n4018 = n2048;
      59'b00001000000000000000000000000000000000000000000000000000000: n4018 = n2048;
      59'b00000100000000000000000000000000000000000000000000000000000: n4018 = n3885;
      59'b00000010000000000000000000000000000000000000000000000000000: n4018 = n3839;
      59'b00000001000000000000000000000000000000000000000000000000000: n4018 = n2048;
      59'b00000000100000000000000000000000000000000000000000000000000: n4018 = n3709;
      59'b00000000010000000000000000000000000000000000000000000000000: n4018 = n3611;
      59'b00000000001000000000000000000000000000000000000000000000000: n4018 = n3571;
      59'b00000000000100000000000000000000000000000000000000000000000: n4018 = n2048;
      59'b00000000000010000000000000000000000000000000000000000000000: n4018 = n3546;
      59'b00000000000001000000000000000000000000000000000000000000000: n4018 = n3520;
      59'b00000000000000100000000000000000000000000000000000000000000: n4018 = n3493;
      59'b00000000000000010000000000000000000000000000000000000000000: n4018 = n3467;
      59'b00000000000000001000000000000000000000000000000000000000000: n4018 = n3440;
      59'b00000000000000000100000000000000000000000000000000000000000: n4018 = n2048;
      59'b00000000000000000010000000000000000000000000000000000000000: n4018 = n2048;
      59'b00000000000000000001000000000000000000000000000000000000000: n4018 = n2048;
      59'b00000000000000000000100000000000000000000000000000000000000: n4018 = 3'b110;
      59'b00000000000000000000010000000000000000000000000000000000000: n4018 = 3'b110;
      59'b00000000000000000000001000000000000000000000000000000000000: n4018 = n3252;
      59'b00000000000000000000000100000000000000000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000010000000000000000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000001000000000000000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000100000000000000000000000000000000: n4018 = n3186;
      59'b00000000000000000000000000010000000000000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000001000000000000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000100000000000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000010000000000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000001000000000000000000000000000: n4018 = n3065;
      59'b00000000000000000000000000000000100000000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000010000000000000000000000000: n4018 = n3010;
      59'b00000000000000000000000000000000001000000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000100000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000010000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000001000000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000100000000000000000000: n4018 = n2696;
      59'b00000000000000000000000000000000000000010000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000001000000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000100000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000010000000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000001000000000000000: n4018 = n2597;
      59'b00000000000000000000000000000000000000000000100000000000000: n4018 = 3'b110;
      59'b00000000000000000000000000000000000000000000010000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000001000000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000100000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000010000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000001000000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000000100000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000000010000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000000001000000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000000000100000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000000000010000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000000000001000: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000000000000100: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000000000000010: n4018 = n2048;
      59'b00000000000000000000000000000000000000000000000000000000001: n4018 = n2048;
      default: n4018 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4024 = 2'b11;
      59'b01000000000000000000000000000000000000000000000000000000000: n4024 = 2'b10;
      59'b00100000000000000000000000000000000000000000000000000000000: n4024 = 2'b01;
      59'b00010000000000000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4024 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4024 = 2'b00;
      default: n4024 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4027 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4027 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4027 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4027 = n3956;
      59'b00001000000000000000000000000000000000000000000000000000000: n4027 = n3936;
      59'b00000100000000000000000000000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4027 = n3713;
      59'b00000000010000000000000000000000000000000000000000000000000: n4027 = n3615;
      59'b00000000001000000000000000000000000000000000000000000000000: n4027 = n3574;
      59'b00000000000100000000000000000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4027 = n3549;
      59'b00000000000001000000000000000000000000000000000000000000000: n4027 = n3523;
      59'b00000000000000100000000000000000000000000000000000000000000: n4027 = n3496;
      59'b00000000000000010000000000000000000000000000000000000000000: n4027 = n3470;
      59'b00000000000000001000000000000000000000000000000000000000000: n4027 = n3443;
      59'b00000000000000000100000000000000000000000000000000000000000: n4027 = n3401;
      59'b00000000000000000010000000000000000000000000000000000000000: n4027 = n3339;
      59'b00000000000000000001000000000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4027 = n3188;
      59'b00000000000000000000000000010000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4027 = n2947;
      59'b00000000000000000000000000000000000010000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4027 = n2548;
      59'b00000000000000000000000000000000000000000000001000000000000: n4027 = n2513;
      59'b00000000000000000000000000000000000000000000000100000000000: n4027 = n2478;
      59'b00000000000000000000000000000000000000000000000010000000000: n4027 = n2433;
      59'b00000000000000000000000000000000000000000000000001000000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4027 = n2367;
      59'b00000000000000000000000000000000000000000000000000001000000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4027 = n2309;
      59'b00000000000000000000000000000000000000000000000000000001000: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4027 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4027 = n2203;
      59'b00000000000000000000000000000000000000000000000000000000001: n4027 = 1'b0;
      default: n4027 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4030 = n2551;
      59'b00000000000000000000000000000000000000000000001000000000000: n4030 = n2516;
      59'b00000000000000000000000000000000000000000000000100000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4030 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4030 = 1'b0;
      default: n4030 = 1'bX;
    endcase
  /*# t80_mcode.vhd:537:25 */
  assign n4031 = n2601[1:0]; // extract
  /*# t80_mcode.vhd:567:25 */
  assign n4032 = n2652[1:0]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4033 = n2700[1:0]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4034 = n3189[1:0]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4035 = n3619[1:0]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4036 = n3716[1:0]; // extract
  /*# t80_mcode.vhd:1181:25 */
  assign n4037 = n3770[1:0]; // extract
  /*# t80_mcode.vhd:1265:33 */
  assign n4038 = n3843[1:0]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4039 = n3889[1:0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4042 = n4039;
      59'b00000010000000000000000000000000000000000000000000000000000: n4042 = n4038;
      59'b00000001000000000000000000000000000000000000000000000000000: n4042 = n4037;
      59'b00000000100000000000000000000000000000000000000000000000000: n4042 = n4036;
      59'b00000000010000000000000000000000000000000000000000000000000: n4042 = n4035;
      59'b00000000001000000000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4042 = n2043;
      59'b00000000000000000000010000000000000000000000000000000000000: n4042 = n2043;
      59'b00000000000000000000001000000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4042 = n4034;
      59'b00000000000000000000000000010000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4042 = n4033;
      59'b00000000000000000000000000000000000000010000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4042 = n4032;
      59'b00000000000000000000000000000000000000000001000000000000000: n4042 = n4031;
      59'b00000000000000000000000000000000000000000000100000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4042 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4042 = 2'b00;
      default: n4042 = 2'bX;
    endcase
  /*# t80_mcode.vhd:537:25 */
  assign n4043 = n2601[3:2]; // extract
  /*# t80_mcode.vhd:567:25 */
  assign n4044 = n2652[3:2]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4045 = n2700[3:2]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4046 = n3189[3:2]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4047 = n3619[3:2]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4048 = n3716[3:2]; // extract
  /*# t80_mcode.vhd:1181:25 */
  assign n4049 = n3770[3:2]; // extract
  /*# t80_mcode.vhd:1265:33 */
  assign n4050 = n3843[3:2]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4051 = n3889[3:2]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4054 = n4051;
      59'b00000010000000000000000000000000000000000000000000000000000: n4054 = n4050;
      59'b00000001000000000000000000000000000000000000000000000000000: n4054 = n4049;
      59'b00000000100000000000000000000000000000000000000000000000000: n4054 = n4048;
      59'b00000000010000000000000000000000000000000000000000000000000: n4054 = n4047;
      59'b00000000001000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4054 = 2'b11;
      59'b00000000000000000000010000000000000000000000000000000000000: n4054 = 2'b01;
      59'b00000000000000000000001000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4054 = n4046;
      59'b00000000000000000000000000010000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4054 = n4045;
      59'b00000000000000000000000000000000000000010000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4054 = n4044;
      59'b00000000000000000000000000000000000000000001000000000000000: n4054 = n4043;
      59'b00000000000000000000000000000000000000000000100000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4054 = 2'b00;
      default: n4054 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4063 = n3577;
      59'b00000000000100000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4063 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4063 = n3256;
      59'b00000000000000000000000100000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4063 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n4063 = n3068;
      59'b00000000000000000000000000000000100000000000000000000000000: n4063 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4063 = n3013;
      59'b00000000000000000000000000000000001000000000000000000000000: n4063 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4063 = n2950;
      59'b00000000000000000000000000000000000010000000000000000000000: n4063 = n2908;
      59'b00000000000000000000000000000000000001000000000000000000000: n4063 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n4063 = n2704;
      59'b00000000000000000000000000000000000000010000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4063 = n2656;
      59'b00000000000000000000000000000000000000000001000000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4063 = n2520;
      59'b00000000000000000000000000000000000000000000000100000000000: n4063 = n2482;
      59'b00000000000000000000000000000000000000000000000010000000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4063 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4063 = n2237;
      59'b00000000000000000000000000000000000000000000000000000000010: n4063 = n2206;
      59'b00000000000000000000000000000000000000000000000000000000001: n4063 = 1'b1;
      default: n4063 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4066 = n3939;
      59'b00000100000000000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4066 = n2370;
      59'b00000000000000000000000000000000000000000000000000001000000: n4066 = n2347;
      59'b00000000000000000000000000000000000000000000000000000100000: n4066 = n2330;
      59'b00000000000000000000000000000000000000000000000000000010000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4066 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4066 = 1'b0;
      default: n4066 = 1'bX;
    endcase
  /*# t80_mcode.vhd:650:33 */
  assign n4067 = n2708[2:0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b01000000000000000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00100000000000000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00010000000000000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00001000000000000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000100000000000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000010000000000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000001000000000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000100000000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000010000000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000001000000000000000000000000000000000000000000000000: n4070 = n3579;
      59'b00000000000100000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000010000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000001000000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000100000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000010000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000001000000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000100000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000010000000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000001000000000000000000000000000000000000000: n4070 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000010000000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000001000000000000000000000000000000000000: n4070 = n3258;
      59'b00000000000000000000000100000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000010000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000001000000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000100000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000010000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000001000000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000000100000000000000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000000010000000000000000000000000000: n4070 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n4070 = n3070;
      59'b00000000000000000000000000000000100000000000000000000000000: n4070 = n2041;
      59'b00000000000000000000000000000000010000000000000000000000000: n4070 = n3015;
      59'b00000000000000000000000000000000001000000000000000000000000: n4070 = n2041;
      59'b00000000000000000000000000000000000100000000000000000000000: n4070 = n2952;
      59'b00000000000000000000000000000000000010000000000000000000000: n4070 = n2910;
      59'b00000000000000000000000000000000000001000000000000000000000: n4070 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n4070 = n4067;
      59'b00000000000000000000000000000000000000010000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000001000000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000100000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000010000000000000000: n4070 = n2658;
      59'b00000000000000000000000000000000000000000001000000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000100000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000010000000000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000001000000000000: n4070 = n2522;
      59'b00000000000000000000000000000000000000000000000100000000000: n4070 = n2484;
      59'b00000000000000000000000000000000000000000000000010000000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000000001000000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000100000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000010000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000001000000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000100000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000010000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000001000: n4070 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000000100: n4070 = n2239;
      59'b00000000000000000000000000000000000000000000000000000000010: n4070 = n2208;
      59'b00000000000000000000000000000000000000000000000000000000001: n4070 = n2041;
      default: n4070 = 3'bX;
    endcase
  /*# t80_mcode.vhd:650:33 */
  assign n4071 = n2708[3]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4074 = n4071;
      59'b00000000000000000000000000000000000000010000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4074 = n2660;
      59'b00000000000000000000000000000000000000000001000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4074 = n2486;
      59'b00000000000000000000000000000000000000000000000010000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4074 = 1'b0;
      default: n4074 = 1'bX;
    endcase
  /*# t80_mcode.vhd:203:26 */
  assign n4075 = n2042[0]; // extract
  /*# t80_mcode.vhd:309:25 */
  assign n4076 = n2271[0]; // extract
  /*# t80_mcode.vhd:321:25 */
  assign n4077 = n2311[0]; // extract
  /*# t80_mcode.vhd:384:25 */
  assign n4078 = n2390[0]; // extract
  /*# t80_mcode.vhd:396:25 */
  assign n4079 = n2410[0]; // extract
  /*# t80_mcode.vhd:421:33 */
  assign n4080 = n2436[0]; // extract
  /*# t80_mcode.vhd:511:33 */
  assign n4081 = n2555[0]; // extract
  /*# t80_mcode.vhd:537:25 */
  assign n4082 = n2603[0]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4083 = n2712[0]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n4084 = n2042[0]; // extract
  /*# t80_mcode.vhd:709:25 */
  assign n4085 = n2912[0]; // extract
  /*# t80_mcode.vhd:729:25 */
  assign n4086 = n2954[0]; // extract
  /*# t80_mcode.vhd:747:25 */
  assign n4088 = n3018[0]; // extract
  /*# t80_mcode.vhd:774:25 */
  assign n4090 = n3073[0]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4091 = n3190[0]; // extract
  /*# t80_mcode.vhd:1103:33 */
  assign n4092 = n3582[0]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4093 = n3623[0]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4094 = n3719[0]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4095 = n3893[0]; // extract
  /*# t80_mcode.vhd:1322:33 */
  assign n4096 = n3959[0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4099 = n4096;
      59'b00001000000000000000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4099 = n4095;
      59'b00000010000000000000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4099 = n4094;
      59'b00000000010000000000000000000000000000000000000000000000000: n4099 = n4093;
      59'b00000000001000000000000000000000000000000000000000000000000: n4099 = n4092;
      59'b00000000000100000000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4099 = n3260;
      59'b00000000000000000000000100000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4099 = n4091;
      59'b00000000000000000000000000010000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4099 = n4090;
      59'b00000000000000000000000000000000100000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4099 = n4088;
      59'b00000000000000000000000000000000001000000000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4099 = n4086;
      59'b00000000000000000000000000000000000010000000000000000000000: n4099 = n4085;
      59'b00000000000000000000000000000000000001000000000000000000000: n4099 = n4084;
      59'b00000000000000000000000000000000000000100000000000000000000: n4099 = n4083;
      59'b00000000000000000000000000000000000000010000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4099 = n4082;
      59'b00000000000000000000000000000000000000000000100000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4099 = n4081;
      59'b00000000000000000000000000000000000000000000001000000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4099 = n4080;
      59'b00000000000000000000000000000000000000000000000001000000000: n4099 = n4079;
      59'b00000000000000000000000000000000000000000000000000100000000: n4099 = n4078;
      59'b00000000000000000000000000000000000000000000000000010000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4099 = n4077;
      59'b00000000000000000000000000000000000000000000000000000001000: n4099 = n4076;
      59'b00000000000000000000000000000000000000000000000000000000100: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4099 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4099 = n4075;
      default: n4099 = 1'bX;
    endcase
  /*# t80_mcode.vhd:203:26 */
  assign n4100 = n2042[2:1]; // extract
  /*# t80_mcode.vhd:309:25 */
  assign n4101 = n2271[2:1]; // extract
  /*# t80_mcode.vhd:321:25 */
  assign n4102 = n2311[2:1]; // extract
  /*# t80_mcode.vhd:384:25 */
  assign n4103 = n2390[2:1]; // extract
  /*# t80_mcode.vhd:396:25 */
  assign n4104 = n2410[2:1]; // extract
  /*# t80_mcode.vhd:421:33 */
  assign n4105 = n2436[2:1]; // extract
  /*# t80_mcode.vhd:511:33 */
  assign n4106 = n2555[2:1]; // extract
  /*# t80_mcode.vhd:537:25 */
  assign n4107 = n2603[2:1]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4108 = n2712[2:1]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n4109 = n2042[2:1]; // extract
  /*# t80_mcode.vhd:709:25 */
  assign n4110 = n2912[2:1]; // extract
  /*# t80_mcode.vhd:729:25 */
  assign n4111 = n2954[2:1]; // extract
  /*# t80_mcode.vhd:747:25 */
  assign n4113 = n3018[2:1]; // extract
  /*# t80_mcode.vhd:774:25 */
  assign n4115 = n3073[2:1]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4116 = n3190[2:1]; // extract
  /*# t80_mcode.vhd:1103:33 */
  assign n4117 = n3582[2:1]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4118 = n3623[2:1]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4119 = n3719[2:1]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4120 = n3893[2:1]; // extract
  /*# t80_mcode.vhd:1322:33 */
  assign n4121 = n3959[2:1]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4124 = n4121;
      59'b00001000000000000000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4124 = n4120;
      59'b00000010000000000000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4124 = n4119;
      59'b00000000010000000000000000000000000000000000000000000000000: n4124 = n4118;
      59'b00000000001000000000000000000000000000000000000000000000000: n4124 = n4117;
      59'b00000000000100000000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4124 = n3262;
      59'b00000000000000000000000100000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4124 = n4116;
      59'b00000000000000000000000000010000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4124 = n4115;
      59'b00000000000000000000000000000000100000000000000000000000000: n4124 = 2'b01;
      59'b00000000000000000000000000000000010000000000000000000000000: n4124 = n4113;
      59'b00000000000000000000000000000000001000000000000000000000000: n4124 = 2'b01;
      59'b00000000000000000000000000000000000100000000000000000000000: n4124 = n4111;
      59'b00000000000000000000000000000000000010000000000000000000000: n4124 = n4110;
      59'b00000000000000000000000000000000000001000000000000000000000: n4124 = n4109;
      59'b00000000000000000000000000000000000000100000000000000000000: n4124 = n4108;
      59'b00000000000000000000000000000000000000010000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4124 = n4107;
      59'b00000000000000000000000000000000000000000000100000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4124 = n4106;
      59'b00000000000000000000000000000000000000000000001000000000000: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4124 = n4105;
      59'b00000000000000000000000000000000000000000000000001000000000: n4124 = n4104;
      59'b00000000000000000000000000000000000000000000000000100000000: n4124 = n4103;
      59'b00000000000000000000000000000000000000000000000000010000000: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4124 = n4102;
      59'b00000000000000000000000000000000000000000000000000000001000: n4124 = n4101;
      59'b00000000000000000000000000000000000000000000000000000000100: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4124 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4124 = n4100;
      default: n4124 = 2'bX;
    endcase
  /*# t80_mcode.vhd:384:25 */
  assign n4125 = n2390[3]; // extract
  /*# t80_mcode.vhd:396:25 */
  assign n4126 = n2410[3]; // extract
  /*# t80_mcode.vhd:421:33 */
  assign n4127 = n2436[3]; // extract
  /*# t80_mcode.vhd:511:33 */
  assign n4128 = n2555[3]; // extract
  /*# t80_mcode.vhd:537:25 */
  assign n4129 = n2603[3]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4130 = n2712[3]; // extract
  /*# t80_mcode.vhd:747:25 */
  assign n4132 = n3018[3]; // extract
  /*# t80_mcode.vhd:774:25 */
  assign n4134 = n3073[3]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4135 = n3190[3]; // extract
  /*# t80_mcode.vhd:1103:33 */
  assign n4136 = n3582[3]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4137 = n3623[3]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4138 = n3719[3]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4139 = n3893[3]; // extract
  /*# t80_mcode.vhd:1322:33 */
  assign n4140 = n3959[3]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4143 = n4140;
      59'b00001000000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4143 = n4139;
      59'b00000010000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4143 = n4138;
      59'b00000000010000000000000000000000000000000000000000000000000: n4143 = n4137;
      59'b00000000001000000000000000000000000000000000000000000000000: n4143 = n4136;
      59'b00000000000100000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4143 = n3264;
      59'b00000000000000000000000100000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4143 = n4135;
      59'b00000000000000000000000000010000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4143 = n4134;
      59'b00000000000000000000000000000000100000000000000000000000000: n4143 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4143 = n4132;
      59'b00000000000000000000000000000000001000000000000000000000000: n4143 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4143 = n4130;
      59'b00000000000000000000000000000000000000010000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4143 = n4129;
      59'b00000000000000000000000000000000000000000000100000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4143 = n4128;
      59'b00000000000000000000000000000000000000000000001000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4143 = n4127;
      59'b00000000000000000000000000000000000000000000000001000000000: n4143 = n4126;
      59'b00000000000000000000000000000000000000000000000000100000000: n4143 = n4125;
      59'b00000000000000000000000000000000000000000000000000010000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4143 = n2313;
      59'b00000000000000000000000000000000000000000000000000000001000: n4143 = n2273;
      59'b00000000000000000000000000000000000000000000000000000000100: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4143 = 1'b0;
      default: n4143 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b01000000000000000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00100000000000000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00010000000000000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00001000000000000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000100000000000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000010000000000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000001000000000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000100000000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000010000000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000001000000000000000000000000000000000000000000000000: n4149 = n3584;
      59'b00000000000100000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000010000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000001000000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000100000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000010000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000001000000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000100000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000010000000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000001000000000000000000000000000000000000000: n4149 = 4'b1000;
      59'b00000000000000000000100000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000000010000000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000000001000000000000000000000000000000000000: n4149 = n3267;
      59'b00000000000000000000000100000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000000000010000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000000000001000000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000100000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000010000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000001000000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000100000000000000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000010000000000000000000000000000: n4149 = 4'b1100;
      59'b00000000000000000000000000000001000000000000000000000000000: n4149 = n3075;
      59'b00000000000000000000000000000000100000000000000000000000000: n4149 = 4'b0010;
      59'b00000000000000000000000000000000010000000000000000000000000: n4149 = n3020;
      59'b00000000000000000000000000000000001000000000000000000000000: n4149 = 4'b0000;
      59'b00000000000000000000000000000000000100000000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000010000000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000001000000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000100000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000010000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000001000000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000100000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000010000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000001000000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000100000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000010000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000001000000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000100000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000010000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000001000000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000000100000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000000010000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000000001000000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000000000100000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000000000010000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000000000001000: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000000000000100: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000000000000010: n4149 = n2051;
      59'b00000000000000000000000000000000000000000000000000000000001: n4149 = n2051;
      default: n4149 = 4'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4157 = n3587;
      59'b00000000000100000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4157 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4157 = n3271;
      59'b00000000000000000000000100000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4157 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n4157 = n3078;
      59'b00000000000000000000000000000000100000000000000000000000000: n4157 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4157 = n3023;
      59'b00000000000000000000000000000000001000000000000000000000000: n4157 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4157 = n2957;
      59'b00000000000000000000000000000000000010000000000000000000000: n4157 = n2915;
      59'b00000000000000000000000000000000000001000000000000000000000: n4157 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4157 = 1'b0;
      default: n4157 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4162 = n3081;
      59'b00000000000000000000000000000000100000000000000000000000000: n4162 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4162 = n3026;
      59'b00000000000000000000000000000000001000000000000000000000000: n4162 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4162 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4162 = 1'b0;
      default: n4162 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4165 = n3275;
      59'b00000000000000000000000100000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4165 = 1'b0;
      default: n4165 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b01000000000000000000000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00100000000000000000000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00010000000000000000000000000000000000000000000000000000000: n4168 = n3962;
      59'b00001000000000000000000000000000000000000000000000000000000: n4168 = n3942;
      59'b00000100000000000000000000000000000000000000000000000000000: n4168 = n3897;
      59'b00000010000000000000000000000000000000000000000000000000000: n4168 = n3846;
      59'b00000001000000000000000000000000000000000000000000000000000: n4168 = n3774;
      59'b00000000100000000000000000000000000000000000000000000000000: n4168 = n3722;
      59'b00000000010000000000000000000000000000000000000000000000000: n4168 = n3627;
      59'b00000000001000000000000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000100000000000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000010000000000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000001000000000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000100000000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000010000000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000001000000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000100000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000010000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000001000000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000010000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000001000000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000100000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000010000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000001000000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000100000000000000000000000000000000: n4168 = n3191;
      59'b00000000000000000000000000010000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000001000000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000100000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000010000000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n4168 = n3085;
      59'b00000000000000000000000000000000100000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000000010000000000000000000000000: n4168 = n3030;
      59'b00000000000000000000000000000000001000000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000000000100000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000000000010000000000000000000000: n4168 = n2918;
      59'b00000000000000000000000000000000000001000000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n4168 = n2718;
      59'b00000000000000000000000000000000000000010000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000000000000001000000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000000000000000100000000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000000000000000010000000000000000: n4168 = n2664;
      59'b00000000000000000000000000000000000000000001000000000000000: n4168 = n2607;
      59'b00000000000000000000000000000000000000000000100000000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000000000000000000010000000000000: n4168 = n2559;
      59'b00000000000000000000000000000000000000000000001000000000000: n4168 = n2526;
      59'b00000000000000000000000000000000000000000000000100000000000: n4168 = 3'b111;
      59'b00000000000000000000000000000000000000000000000010000000000: n4168 = n2439;
      59'b00000000000000000000000000000000000000000000000001000000000: n4168 = n2413;
      59'b00000000000000000000000000000000000000000000000000100000000: n4168 = n2393;
      59'b00000000000000000000000000000000000000000000000000010000000: n4168 = n2373;
      59'b00000000000000000000000000000000000000000000000000001000000: n4168 = n2350;
      59'b00000000000000000000000000000000000000000000000000000100000: n4168 = n2333;
      59'b00000000000000000000000000000000000000000000000000000010000: n4168 = n2316;
      59'b00000000000000000000000000000000000000000000000000000001000: n4168 = n2276;
      59'b00000000000000000000000000000000000000000000000000000000100: n4168 = n2242;
      59'b00000000000000000000000000000000000000000000000000000000010: n4168 = 3'b111;
      59'b00000000000000000000000000000000000000000000000000000000001: n4168 = 3'b111;
      default: n4168 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4171 = n3965;
      59'b00001000000000000000000000000000000000000000000000000000000: n4171 = n3945;
      59'b00000100000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4171 = 1'b0;
      default: n4171 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4174 = n3849;
      59'b00000001000000000000000000000000000000000000000000000000000: n4174 = n3777;
      59'b00000000100000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4174 = n3403;
      59'b00000000000000000010000000000000000000000000000000000000000: n4174 = n3342;
      59'b00000000000000000001000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4174 = n3193;
      59'b00000000000000000000000000010000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4174 = 1'b0;
      default: n4174 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4177 = n3590;
      59'b00000000000100000000000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4177 = n3552;
      59'b00000000000001000000000000000000000000000000000000000000000: n4177 = n3526;
      59'b00000000000000100000000000000000000000000000000000000000000: n4177 = n3499;
      59'b00000000000000010000000000000000000000000000000000000000000: n4177 = n3473;
      59'b00000000000000001000000000000000000000000000000000000000000: n4177 = n3446;
      59'b00000000000000000100000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4177 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4177 = 1'b0;
      default: n4177 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4181 = 1'b1;
      59'b00000000000010000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4181 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4181 = 1'b0;
      default: n4181 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4184 = n3725;
      59'b00000000010000000000000000000000000000000000000000000000000: n4184 = n3630;
      59'b00000000001000000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4184 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4184 = 1'b0;
      default: n4184 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4187 = n3900;
      59'b00000010000000000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4187 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4187 = 1'b0;
      default: n4187 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4190 = n3852;
      59'b00000001000000000000000000000000000000000000000000000000000: n4190 = n3780;
      59'b00000000100000000000000000000000000000000000000000000000000: n4190 = n3728;
      59'b00000000010000000000000000000000000000000000000000000000000: n4190 = n3633;
      59'b00000000001000000000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4190 = n3406;
      59'b00000000000000000010000000000000000000000000000000000000000: n4190 = n3345;
      59'b00000000000000000001000000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4190 = n3195;
      59'b00000000000000000000000000010000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4190 = n2721;
      59'b00000000000000000000000000000000000000010000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4190 = n2562;
      59'b00000000000000000000000000000000000000000000001000000000000: n4190 = n2529;
      59'b00000000000000000000000000000000000000000000000100000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4190 = n2442;
      59'b00000000000000000000000000000000000000000000000001000000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4190 = n2376;
      59'b00000000000000000000000000000000000000000000000000001000000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4190 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4190 = 1'b0;
      default: n4190 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4193 = n3731;
      59'b00000000010000000000000000000000000000000000000000000000000: n4193 = n3636;
      59'b00000000001000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4193 = n3409;
      59'b00000000000000000010000000000000000000000000000000000000000: n4193 = n3348;
      59'b00000000000000000001000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4193 = n2724;
      59'b00000000000000000000000000000000000000010000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4193 = n2565;
      59'b00000000000000000000000000000000000000000000001000000000000: n4193 = n2532;
      59'b00000000000000000000000000000000000000000000000100000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4193 = 1'b0;
      default: n4193 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4197 = 1'b1;
      59'b00000000000000000000000000000000000000000000010000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4197 = 1'b0;
      default: n4197 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4201 = 1'b1;
      59'b00000000000000000000000000000000000000000010000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4201 = 1'b0;
      default: n4201 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4205 = 1'b1;
      default: n4205 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4209 = 1'b1;
      59'b00000000000000000000000000000000000000000100000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4209 = 1'b0;
      default: n4209 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4213 = 1'b1;
      59'b00000000000000000000000000000000000000001000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4213 = 1'b0;
      default: n4213 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4216 = n3594;
      59'b00000000000100000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4216 = 1'b0;
      default: n4216 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4220 = 1'b1;
      59'b00000000000000000000000000000010000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4220 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4220 = 1'b0;
      default: n4220 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4224 = 1'b1;
      59'b00000000000000000000000000000100000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4224 = 1'b0;
      default: n4224 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4228 = 1'b1;
      59'b00000000000000000000000000001000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4228 = 1'b0;
      default: n4228 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4231 = n3278;
      59'b00000000000000000000000100000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4231 = n2445;
      59'b00000000000000000000000000000000000000000000000001000000000: n4231 = n2416;
      59'b00000000000000000000000000000000000000000000000000100000000: n4231 = n2396;
      59'b00000000000000000000000000000000000000000000000000010000000: n4231 = n2379;
      59'b00000000000000000000000000000000000000000000000000001000000: n4231 = n2353;
      59'b00000000000000000000000000000000000000000000000000000100000: n4231 = n2336;
      59'b00000000000000000000000000000000000000000000000000000010000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4231 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4231 = 2'b00;
      default: n4231 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4235 = 1'b1;
      59'b00000000000000000000000001000000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4235 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4235 = 1'b0;
      default: n4235 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4239 = 1'b1;
      59'b00000000000000000000000010000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4239 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4239 = 1'b0;
      default: n4239 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4243 = 1'b1;
      59'b00000000000000000000000000100000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4243 = 1'b0;
      default: n4243 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4246 = n3597;
      59'b00000000000100000000000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4246 = n3555;
      59'b00000000000001000000000000000000000000000000000000000000000: n4246 = n3529;
      59'b00000000000000100000000000000000000000000000000000000000000: n4246 = n3502;
      59'b00000000000000010000000000000000000000000000000000000000000: n4246 = n3476;
      59'b00000000000000001000000000000000000000000000000000000000000: n4246 = n3449;
      59'b00000000000000000100000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4246 = n3282;
      59'b00000000000000000000000100000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4246 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4246 = 1'b0;
      default: n4246 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3980)
      59'b10000000000000000000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4249 = n3968;
      59'b00001000000000000000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4249 = n3904;
      59'b00000010000000000000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4249 = n3735;
      59'b00000000010000000000000000000000000000000000000000000000000: n4249 = n3640;
      59'b00000000001000000000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4249 = n3196;
      59'b00000000000000000000000000010000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4249 = n3088;
      59'b00000000000000000000000000000000100000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4249 = n3033;
      59'b00000000000000000000000000000000001000000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4249 = n2728;
      59'b00000000000000000000000000000000000000010000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4249 = n2611;
      59'b00000000000000000000000000000000000000000000100000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4249 = n2569;
      59'b00000000000000000000000000000000000000000000001000000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4249 = n2448;
      59'b00000000000000000000000000000000000000000000000001000000000: n4249 = n2419;
      59'b00000000000000000000000000000000000000000000000000100000000: n4249 = n2399;
      59'b00000000000000000000000000000000000000000000000000010000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4249 = n2319;
      59'b00000000000000000000000000000000000000000000000000000001000: n4249 = n2279;
      59'b00000000000000000000000000000000000000000000000000000000100: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4249 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4249 = 1'b0;
      default: n4249 = 1'bX;
    endcase
  /*# t80_mcode.vhd:263:17 */
  assign n4251 = iset == 2'b00;
  /*# t80_mcode.vhd:1365:42 */
  assign n4252 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1366:42 */
  assign n4253 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1385:28 */
  assign n4255 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1386:31 */
  assign n4257 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1386:21 */
  assign n4260 = n4257 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1386:21 */
  assign n4262 = n4257 ? 4'b1000 : n2051;
  /*# t80_mcode.vhd:1386:21 */
  assign n4265 = n4257 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1395:26 */
  assign n4266 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1396:21 */
  assign n4268 = n4266 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1396:28 */
  assign n4270 = n4266 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1396:28 */
  assign n4271 = n4268 | n4270;
  /*# t80_mcode.vhd:1398:21 */
  assign n4273 = n4266 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1404:21 */
  assign n4275 = n4266 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1395:21 */
  assign n4276 = {n4275, n4273, n4271};
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4276)
      3'b100: n4278 = n2048;
      3'b010: n4278 = 3'b100;
      3'b001: n4278 = n2048;
      default: n4278 = n2048;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4276)
      3'b100: n4281 = 1'b0;
      3'b010: n4281 = 1'b1;
      3'b001: n4281 = 1'b0;
      default: n4281 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4276)
      3'b100: n4283 = n2051;
      3'b010: n4283 = 4'b1000;
      3'b001: n4283 = n2051;
      default: n4283 = n2051;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4276)
      3'b100: n4286 = 1'b0;
      3'b010: n4286 = 1'b1;
      3'b001: n4286 = 1'b0;
      default: n4286 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4276)
      3'b100: n4290 = 3'b111;
      3'b010: n4290 = 3'b010;
      3'b001: n4290 = 3'b010;
      default: n4290 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4276)
      3'b100: n4293 = 1'b1;
      3'b010: n4293 = 1'b0;
      3'b001: n4293 = 1'b0;
      default: n4293 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1385:17 */
  assign n4296 = n4255 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1385:17 */
  assign n4297 = n4255 ? n2048 : n4278;
  /*# t80_mcode.vhd:1385:17 */
  assign n4298 = n4255 ? n4260 : n4281;
  /*# t80_mcode.vhd:1385:17 */
  assign n4299 = n4255 ? n4262 : n4283;
  /*# t80_mcode.vhd:1385:17 */
  assign n4300 = n4255 ? n4265 : n4286;
  /*# t80_mcode.vhd:1385:17 */
  assign n4302 = n4255 ? 3'b111 : n4290;
  /*# t80_mcode.vhd:1385:17 */
  assign n4304 = n4255 ? 1'b0 : n4293;
  /*# t80_mcode.vhd:1385:17 */
  assign n4307 = n4255 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1369:13 */
  assign n4309 = ir == 8'b00000000;
  /*# t80_mcode.vhd:1369:28 */
  assign n4311 = ir == 8'b00000001;
  /*# t80_mcode.vhd:1369:28 */
  assign n4312 = n4309 | n4311;
  /*# t80_mcode.vhd:1369:39 */
  assign n4314 = ir == 8'b00000010;
  /*# t80_mcode.vhd:1369:39 */
  assign n4315 = n4312 | n4314;
  /*# t80_mcode.vhd:1369:50 */
  assign n4317 = ir == 8'b00000011;
  /*# t80_mcode.vhd:1369:50 */
  assign n4318 = n4315 | n4317;
  /*# t80_mcode.vhd:1369:61 */
  assign n4320 = ir == 8'b00000100;
  /*# t80_mcode.vhd:1369:61 */
  assign n4321 = n4318 | n4320;
  /*# t80_mcode.vhd:1369:72 */
  assign n4323 = ir == 8'b00000101;
  /*# t80_mcode.vhd:1369:72 */
  assign n4324 = n4321 | n4323;
  /*# t80_mcode.vhd:1369:83 */
  assign n4326 = ir == 8'b00000111;
  /*# t80_mcode.vhd:1369:83 */
  assign n4327 = n4324 | n4326;
  /*# t80_mcode.vhd:1370:17 */
  assign n4329 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1370:17 */
  assign n4330 = n4327 | n4329;
  /*# t80_mcode.vhd:1370:28 */
  assign n4332 = ir == 8'b00010001;
  /*# t80_mcode.vhd:1370:28 */
  assign n4333 = n4330 | n4332;
  /*# t80_mcode.vhd:1370:39 */
  assign n4335 = ir == 8'b00010010;
  /*# t80_mcode.vhd:1370:39 */
  assign n4336 = n4333 | n4335;
  /*# t80_mcode.vhd:1370:50 */
  assign n4338 = ir == 8'b00010011;
  /*# t80_mcode.vhd:1370:50 */
  assign n4339 = n4336 | n4338;
  /*# t80_mcode.vhd:1370:61 */
  assign n4341 = ir == 8'b00010100;
  /*# t80_mcode.vhd:1370:61 */
  assign n4342 = n4339 | n4341;
  /*# t80_mcode.vhd:1370:72 */
  assign n4344 = ir == 8'b00010101;
  /*# t80_mcode.vhd:1370:72 */
  assign n4345 = n4342 | n4344;
  /*# t80_mcode.vhd:1370:83 */
  assign n4347 = ir == 8'b00010111;
  /*# t80_mcode.vhd:1370:83 */
  assign n4348 = n4345 | n4347;
  /*# t80_mcode.vhd:1371:17 */
  assign n4350 = ir == 8'b00001000;
  /*# t80_mcode.vhd:1371:17 */
  assign n4351 = n4348 | n4350;
  /*# t80_mcode.vhd:1371:28 */
  assign n4353 = ir == 8'b00001001;
  /*# t80_mcode.vhd:1371:28 */
  assign n4354 = n4351 | n4353;
  /*# t80_mcode.vhd:1371:39 */
  assign n4356 = ir == 8'b00001010;
  /*# t80_mcode.vhd:1371:39 */
  assign n4357 = n4354 | n4356;
  /*# t80_mcode.vhd:1371:50 */
  assign n4359 = ir == 8'b00001011;
  /*# t80_mcode.vhd:1371:50 */
  assign n4360 = n4357 | n4359;
  /*# t80_mcode.vhd:1371:61 */
  assign n4362 = ir == 8'b00001100;
  /*# t80_mcode.vhd:1371:61 */
  assign n4363 = n4360 | n4362;
  /*# t80_mcode.vhd:1371:72 */
  assign n4365 = ir == 8'b00001101;
  /*# t80_mcode.vhd:1371:72 */
  assign n4366 = n4363 | n4365;
  /*# t80_mcode.vhd:1371:83 */
  assign n4368 = ir == 8'b00001111;
  /*# t80_mcode.vhd:1371:83 */
  assign n4369 = n4366 | n4368;
  /*# t80_mcode.vhd:1372:17 */
  assign n4371 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1372:17 */
  assign n4372 = n4369 | n4371;
  /*# t80_mcode.vhd:1372:28 */
  assign n4374 = ir == 8'b00011001;
  /*# t80_mcode.vhd:1372:28 */
  assign n4375 = n4372 | n4374;
  /*# t80_mcode.vhd:1372:39 */
  assign n4377 = ir == 8'b00011010;
  /*# t80_mcode.vhd:1372:39 */
  assign n4378 = n4375 | n4377;
  /*# t80_mcode.vhd:1372:50 */
  assign n4380 = ir == 8'b00011011;
  /*# t80_mcode.vhd:1372:50 */
  assign n4381 = n4378 | n4380;
  /*# t80_mcode.vhd:1372:61 */
  assign n4383 = ir == 8'b00011100;
  /*# t80_mcode.vhd:1372:61 */
  assign n4384 = n4381 | n4383;
  /*# t80_mcode.vhd:1372:72 */
  assign n4386 = ir == 8'b00011101;
  /*# t80_mcode.vhd:1372:72 */
  assign n4387 = n4384 | n4386;
  /*# t80_mcode.vhd:1372:83 */
  assign n4389 = ir == 8'b00011111;
  /*# t80_mcode.vhd:1372:83 */
  assign n4390 = n4387 | n4389;
  /*# t80_mcode.vhd:1373:17 */
  assign n4392 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1373:17 */
  assign n4393 = n4390 | n4392;
  /*# t80_mcode.vhd:1373:28 */
  assign n4395 = ir == 8'b00100001;
  /*# t80_mcode.vhd:1373:28 */
  assign n4396 = n4393 | n4395;
  /*# t80_mcode.vhd:1373:39 */
  assign n4398 = ir == 8'b00100010;
  /*# t80_mcode.vhd:1373:39 */
  assign n4399 = n4396 | n4398;
  /*# t80_mcode.vhd:1373:50 */
  assign n4401 = ir == 8'b00100011;
  /*# t80_mcode.vhd:1373:50 */
  assign n4402 = n4399 | n4401;
  /*# t80_mcode.vhd:1373:61 */
  assign n4404 = ir == 8'b00100100;
  /*# t80_mcode.vhd:1373:61 */
  assign n4405 = n4402 | n4404;
  /*# t80_mcode.vhd:1373:72 */
  assign n4407 = ir == 8'b00100101;
  /*# t80_mcode.vhd:1373:72 */
  assign n4408 = n4405 | n4407;
  /*# t80_mcode.vhd:1373:83 */
  assign n4410 = ir == 8'b00100111;
  /*# t80_mcode.vhd:1373:83 */
  assign n4411 = n4408 | n4410;
  /*# t80_mcode.vhd:1374:17 */
  assign n4413 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1374:17 */
  assign n4414 = n4411 | n4413;
  /*# t80_mcode.vhd:1374:28 */
  assign n4416 = ir == 8'b00101001;
  /*# t80_mcode.vhd:1374:28 */
  assign n4417 = n4414 | n4416;
  /*# t80_mcode.vhd:1374:39 */
  assign n4419 = ir == 8'b00101010;
  /*# t80_mcode.vhd:1374:39 */
  assign n4420 = n4417 | n4419;
  /*# t80_mcode.vhd:1374:50 */
  assign n4422 = ir == 8'b00101011;
  /*# t80_mcode.vhd:1374:50 */
  assign n4423 = n4420 | n4422;
  /*# t80_mcode.vhd:1374:61 */
  assign n4425 = ir == 8'b00101100;
  /*# t80_mcode.vhd:1374:61 */
  assign n4426 = n4423 | n4425;
  /*# t80_mcode.vhd:1374:72 */
  assign n4428 = ir == 8'b00101101;
  /*# t80_mcode.vhd:1374:72 */
  assign n4429 = n4426 | n4428;
  /*# t80_mcode.vhd:1374:83 */
  assign n4431 = ir == 8'b00101111;
  /*# t80_mcode.vhd:1374:83 */
  assign n4432 = n4429 | n4431;
  /*# t80_mcode.vhd:1375:17 */
  assign n4434 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1375:17 */
  assign n4435 = n4432 | n4434;
  /*# t80_mcode.vhd:1375:28 */
  assign n4437 = ir == 8'b00110001;
  /*# t80_mcode.vhd:1375:28 */
  assign n4438 = n4435 | n4437;
  /*# t80_mcode.vhd:1375:39 */
  assign n4440 = ir == 8'b00110010;
  /*# t80_mcode.vhd:1375:39 */
  assign n4441 = n4438 | n4440;
  /*# t80_mcode.vhd:1375:50 */
  assign n4443 = ir == 8'b00110011;
  /*# t80_mcode.vhd:1375:50 */
  assign n4444 = n4441 | n4443;
  /*# t80_mcode.vhd:1375:61 */
  assign n4446 = ir == 8'b00110100;
  /*# t80_mcode.vhd:1375:61 */
  assign n4447 = n4444 | n4446;
  /*# t80_mcode.vhd:1375:72 */
  assign n4449 = ir == 8'b00110101;
  /*# t80_mcode.vhd:1375:72 */
  assign n4450 = n4447 | n4449;
  /*# t80_mcode.vhd:1375:83 */
  assign n4452 = ir == 8'b00110111;
  /*# t80_mcode.vhd:1375:83 */
  assign n4453 = n4450 | n4452;
  /*# t80_mcode.vhd:1376:17 */
  assign n4455 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1376:17 */
  assign n4456 = n4453 | n4455;
  /*# t80_mcode.vhd:1376:28 */
  assign n4458 = ir == 8'b00111001;
  /*# t80_mcode.vhd:1376:28 */
  assign n4459 = n4456 | n4458;
  /*# t80_mcode.vhd:1376:39 */
  assign n4461 = ir == 8'b00111010;
  /*# t80_mcode.vhd:1376:39 */
  assign n4462 = n4459 | n4461;
  /*# t80_mcode.vhd:1376:50 */
  assign n4464 = ir == 8'b00111011;
  /*# t80_mcode.vhd:1376:50 */
  assign n4465 = n4462 | n4464;
  /*# t80_mcode.vhd:1376:61 */
  assign n4467 = ir == 8'b00111100;
  /*# t80_mcode.vhd:1376:61 */
  assign n4468 = n4465 | n4467;
  /*# t80_mcode.vhd:1376:72 */
  assign n4470 = ir == 8'b00111101;
  /*# t80_mcode.vhd:1376:72 */
  assign n4471 = n4468 | n4470;
  /*# t80_mcode.vhd:1376:83 */
  assign n4473 = ir == 8'b00111111;
  /*# t80_mcode.vhd:1376:83 */
  assign n4474 = n4471 | n4473;
  /*# t80_mcode.vhd:1420:22 */
  assign n4475 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1421:17 */
  assign n4477 = n4475 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1421:24 */
  assign n4479 = n4475 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1421:24 */
  assign n4480 = n4477 | n4479;
  /*# t80_mcode.vhd:1423:17 */
  assign n4482 = n4475 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1429:17 */
  assign n4484 = n4475 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1420:17 */
  assign n4485 = {n4484, n4482, n4480};
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4485)
      3'b100: n4487 = n2048;
      3'b010: n4487 = 3'b100;
      3'b001: n4487 = n2048;
      default: n4487 = n2048;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4485)
      3'b100: n4490 = 1'b0;
      3'b010: n4490 = 1'b1;
      3'b001: n4490 = 1'b0;
      default: n4490 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4485)
      3'b100: n4492 = n2051;
      3'b010: n4492 = 4'b1000;
      3'b001: n4492 = n2051;
      default: n4492 = n2051;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4485)
      3'b100: n4495 = 1'b0;
      3'b010: n4495 = 1'b1;
      3'b001: n4495 = 1'b0;
      default: n4495 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4485)
      3'b100: n4499 = 3'b111;
      3'b010: n4499 = 3'b010;
      3'b001: n4499 = 3'b010;
      default: n4499 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4485)
      3'b100: n4502 = 1'b1;
      3'b010: n4502 = 1'b0;
      3'b001: n4502 = 1'b0;
      default: n4502 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1410:13 */
  assign n4504 = ir == 8'b00000110;
  /*# t80_mcode.vhd:1410:28 */
  assign n4506 = ir == 8'b00010110;
  /*# t80_mcode.vhd:1410:28 */
  assign n4507 = n4504 | n4506;
  /*# t80_mcode.vhd:1410:39 */
  assign n4509 = ir == 8'b00001110;
  /*# t80_mcode.vhd:1410:39 */
  assign n4510 = n4507 | n4509;
  /*# t80_mcode.vhd:1410:50 */
  assign n4512 = ir == 8'b00011110;
  /*# t80_mcode.vhd:1410:50 */
  assign n4513 = n4510 | n4512;
  /*# t80_mcode.vhd:1410:61 */
  assign n4515 = ir == 8'b00101110;
  /*# t80_mcode.vhd:1410:61 */
  assign n4516 = n4513 | n4515;
  /*# t80_mcode.vhd:1410:72 */
  assign n4518 = ir == 8'b00111110;
  /*# t80_mcode.vhd:1410:72 */
  assign n4519 = n4516 | n4518;
  /*# t80_mcode.vhd:1410:83 */
  assign n4521 = ir == 8'b00100110;
  /*# t80_mcode.vhd:1410:83 */
  assign n4522 = n4519 | n4521;
  /*# t80_mcode.vhd:1410:94 */
  assign n4524 = ir == 8'b00110110;
  /*# t80_mcode.vhd:1410:94 */
  assign n4525 = n4522 | n4524;
  /*# t80_mcode.vhd:1442:28 */
  assign n4527 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1443:31 */
  assign n4529 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1444:52 */
  assign n4530 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1442:17 */
  assign n4531 = n4554 ? n4530 : n4253;
  /*# t80_mcode.vhd:1443:21 */
  assign n4533 = n4529 ? 4'b1001 : n2051;
  /*# t80_mcode.vhd:1451:26 */
  assign n4534 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1452:21 */
  assign n4536 = n4534 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1452:28 */
  assign n4538 = n4534 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1452:28 */
  assign n4539 = n4536 | n4538;
  /*# t80_mcode.vhd:1454:21 */
  assign n4541 = n4534 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1451:21 */
  assign n4542 = {n4541, n4539};
  /*# t80_mcode.vhd:1451:21 */
  always @*
    case (n4542)
      2'b10: n4544 = 3'b100;
      2'b01: n4544 = n2048;
      default: n4544 = n2048;
    endcase
  /*# t80_mcode.vhd:1451:21 */
  always @*
    case (n4542)
      2'b10: n4546 = 4'b1001;
      2'b01: n4546 = n2051;
      default: n4546 = n2051;
    endcase
  /*# t80_mcode.vhd:1451:21 */
  always @*
    case (n4542)
      2'b10: n4549 = 3'b111;
      2'b01: n4549 = 3'b010;
      default: n4549 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1442:17 */
  assign n4552 = n4527 ? 3'b001 : 3'b010;
  /*# t80_mcode.vhd:1442:17 */
  assign n4553 = n4527 ? n2048 : n4544;
  /*# t80_mcode.vhd:1442:17 */
  assign n4554 = n4529 & n4527;
  /*# t80_mcode.vhd:1442:17 */
  assign n4555 = n4527 ? n4533 : n4546;
  /*# t80_mcode.vhd:1442:17 */
  assign n4557 = n4527 ? 3'b111 : n4549;
  /*# t80_mcode.vhd:1442:17 */
  assign n4560 = n4527 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1433:13 */
  assign n4562 = ir == 8'b01000000;
  /*# t80_mcode.vhd:1433:28 */
  assign n4564 = ir == 8'b01000001;
  /*# t80_mcode.vhd:1433:28 */
  assign n4565 = n4562 | n4564;
  /*# t80_mcode.vhd:1433:39 */
  assign n4567 = ir == 8'b01000010;
  /*# t80_mcode.vhd:1433:39 */
  assign n4568 = n4565 | n4567;
  /*# t80_mcode.vhd:1433:50 */
  assign n4570 = ir == 8'b01000011;
  /*# t80_mcode.vhd:1433:50 */
  assign n4571 = n4568 | n4570;
  /*# t80_mcode.vhd:1433:61 */
  assign n4573 = ir == 8'b01000100;
  /*# t80_mcode.vhd:1433:61 */
  assign n4574 = n4571 | n4573;
  /*# t80_mcode.vhd:1433:72 */
  assign n4576 = ir == 8'b01000101;
  /*# t80_mcode.vhd:1433:72 */
  assign n4577 = n4574 | n4576;
  /*# t80_mcode.vhd:1433:83 */
  assign n4579 = ir == 8'b01000111;
  /*# t80_mcode.vhd:1433:83 */
  assign n4580 = n4577 | n4579;
  /*# t80_mcode.vhd:1434:17 */
  assign n4582 = ir == 8'b01001000;
  /*# t80_mcode.vhd:1434:17 */
  assign n4583 = n4580 | n4582;
  /*# t80_mcode.vhd:1434:28 */
  assign n4585 = ir == 8'b01001001;
  /*# t80_mcode.vhd:1434:28 */
  assign n4586 = n4583 | n4585;
  /*# t80_mcode.vhd:1434:39 */
  assign n4588 = ir == 8'b01001010;
  /*# t80_mcode.vhd:1434:39 */
  assign n4589 = n4586 | n4588;
  /*# t80_mcode.vhd:1434:50 */
  assign n4591 = ir == 8'b01001011;
  /*# t80_mcode.vhd:1434:50 */
  assign n4592 = n4589 | n4591;
  /*# t80_mcode.vhd:1434:61 */
  assign n4594 = ir == 8'b01001100;
  /*# t80_mcode.vhd:1434:61 */
  assign n4595 = n4592 | n4594;
  /*# t80_mcode.vhd:1434:72 */
  assign n4597 = ir == 8'b01001101;
  /*# t80_mcode.vhd:1434:72 */
  assign n4598 = n4595 | n4597;
  /*# t80_mcode.vhd:1434:83 */
  assign n4600 = ir == 8'b01001111;
  /*# t80_mcode.vhd:1434:83 */
  assign n4601 = n4598 | n4600;
  /*# t80_mcode.vhd:1435:17 */
  assign n4603 = ir == 8'b01010000;
  /*# t80_mcode.vhd:1435:17 */
  assign n4604 = n4601 | n4603;
  /*# t80_mcode.vhd:1435:28 */
  assign n4606 = ir == 8'b01010001;
  /*# t80_mcode.vhd:1435:28 */
  assign n4607 = n4604 | n4606;
  /*# t80_mcode.vhd:1435:39 */
  assign n4609 = ir == 8'b01010010;
  /*# t80_mcode.vhd:1435:39 */
  assign n4610 = n4607 | n4609;
  /*# t80_mcode.vhd:1435:50 */
  assign n4612 = ir == 8'b01010011;
  /*# t80_mcode.vhd:1435:50 */
  assign n4613 = n4610 | n4612;
  /*# t80_mcode.vhd:1435:61 */
  assign n4615 = ir == 8'b01010100;
  /*# t80_mcode.vhd:1435:61 */
  assign n4616 = n4613 | n4615;
  /*# t80_mcode.vhd:1435:72 */
  assign n4618 = ir == 8'b01010101;
  /*# t80_mcode.vhd:1435:72 */
  assign n4619 = n4616 | n4618;
  /*# t80_mcode.vhd:1435:83 */
  assign n4621 = ir == 8'b01010111;
  /*# t80_mcode.vhd:1435:83 */
  assign n4622 = n4619 | n4621;
  /*# t80_mcode.vhd:1436:17 */
  assign n4624 = ir == 8'b01011000;
  /*# t80_mcode.vhd:1436:17 */
  assign n4625 = n4622 | n4624;
  /*# t80_mcode.vhd:1436:28 */
  assign n4627 = ir == 8'b01011001;
  /*# t80_mcode.vhd:1436:28 */
  assign n4628 = n4625 | n4627;
  /*# t80_mcode.vhd:1436:39 */
  assign n4630 = ir == 8'b01011010;
  /*# t80_mcode.vhd:1436:39 */
  assign n4631 = n4628 | n4630;
  /*# t80_mcode.vhd:1436:50 */
  assign n4633 = ir == 8'b01011011;
  /*# t80_mcode.vhd:1436:50 */
  assign n4634 = n4631 | n4633;
  /*# t80_mcode.vhd:1436:61 */
  assign n4636 = ir == 8'b01011100;
  /*# t80_mcode.vhd:1436:61 */
  assign n4637 = n4634 | n4636;
  /*# t80_mcode.vhd:1436:72 */
  assign n4639 = ir == 8'b01011101;
  /*# t80_mcode.vhd:1436:72 */
  assign n4640 = n4637 | n4639;
  /*# t80_mcode.vhd:1436:83 */
  assign n4642 = ir == 8'b01011111;
  /*# t80_mcode.vhd:1436:83 */
  assign n4643 = n4640 | n4642;
  /*# t80_mcode.vhd:1437:17 */
  assign n4645 = ir == 8'b01100000;
  /*# t80_mcode.vhd:1437:17 */
  assign n4646 = n4643 | n4645;
  /*# t80_mcode.vhd:1437:28 */
  assign n4648 = ir == 8'b01100001;
  /*# t80_mcode.vhd:1437:28 */
  assign n4649 = n4646 | n4648;
  /*# t80_mcode.vhd:1437:39 */
  assign n4651 = ir == 8'b01100010;
  /*# t80_mcode.vhd:1437:39 */
  assign n4652 = n4649 | n4651;
  /*# t80_mcode.vhd:1437:50 */
  assign n4654 = ir == 8'b01100011;
  /*# t80_mcode.vhd:1437:50 */
  assign n4655 = n4652 | n4654;
  /*# t80_mcode.vhd:1437:61 */
  assign n4657 = ir == 8'b01100100;
  /*# t80_mcode.vhd:1437:61 */
  assign n4658 = n4655 | n4657;
  /*# t80_mcode.vhd:1437:72 */
  assign n4660 = ir == 8'b01100101;
  /*# t80_mcode.vhd:1437:72 */
  assign n4661 = n4658 | n4660;
  /*# t80_mcode.vhd:1437:83 */
  assign n4663 = ir == 8'b01100111;
  /*# t80_mcode.vhd:1437:83 */
  assign n4664 = n4661 | n4663;
  /*# t80_mcode.vhd:1438:17 */
  assign n4666 = ir == 8'b01101000;
  /*# t80_mcode.vhd:1438:17 */
  assign n4667 = n4664 | n4666;
  /*# t80_mcode.vhd:1438:28 */
  assign n4669 = ir == 8'b01101001;
  /*# t80_mcode.vhd:1438:28 */
  assign n4670 = n4667 | n4669;
  /*# t80_mcode.vhd:1438:39 */
  assign n4672 = ir == 8'b01101010;
  /*# t80_mcode.vhd:1438:39 */
  assign n4673 = n4670 | n4672;
  /*# t80_mcode.vhd:1438:50 */
  assign n4675 = ir == 8'b01101011;
  /*# t80_mcode.vhd:1438:50 */
  assign n4676 = n4673 | n4675;
  /*# t80_mcode.vhd:1438:61 */
  assign n4678 = ir == 8'b01101100;
  /*# t80_mcode.vhd:1438:61 */
  assign n4679 = n4676 | n4678;
  /*# t80_mcode.vhd:1438:72 */
  assign n4681 = ir == 8'b01101101;
  /*# t80_mcode.vhd:1438:72 */
  assign n4682 = n4679 | n4681;
  /*# t80_mcode.vhd:1438:83 */
  assign n4684 = ir == 8'b01101111;
  /*# t80_mcode.vhd:1438:83 */
  assign n4685 = n4682 | n4684;
  /*# t80_mcode.vhd:1439:17 */
  assign n4687 = ir == 8'b01110000;
  /*# t80_mcode.vhd:1439:17 */
  assign n4688 = n4685 | n4687;
  /*# t80_mcode.vhd:1439:28 */
  assign n4690 = ir == 8'b01110001;
  /*# t80_mcode.vhd:1439:28 */
  assign n4691 = n4688 | n4690;
  /*# t80_mcode.vhd:1439:39 */
  assign n4693 = ir == 8'b01110010;
  /*# t80_mcode.vhd:1439:39 */
  assign n4694 = n4691 | n4693;
  /*# t80_mcode.vhd:1439:50 */
  assign n4696 = ir == 8'b01110011;
  /*# t80_mcode.vhd:1439:50 */
  assign n4697 = n4694 | n4696;
  /*# t80_mcode.vhd:1439:61 */
  assign n4699 = ir == 8'b01110100;
  /*# t80_mcode.vhd:1439:61 */
  assign n4700 = n4697 | n4699;
  /*# t80_mcode.vhd:1439:72 */
  assign n4702 = ir == 8'b01110101;
  /*# t80_mcode.vhd:1439:72 */
  assign n4703 = n4700 | n4702;
  /*# t80_mcode.vhd:1439:83 */
  assign n4705 = ir == 8'b01110111;
  /*# t80_mcode.vhd:1439:83 */
  assign n4706 = n4703 | n4705;
  /*# t80_mcode.vhd:1440:17 */
  assign n4708 = ir == 8'b01111000;
  /*# t80_mcode.vhd:1440:17 */
  assign n4709 = n4706 | n4708;
  /*# t80_mcode.vhd:1440:28 */
  assign n4711 = ir == 8'b01111001;
  /*# t80_mcode.vhd:1440:28 */
  assign n4712 = n4709 | n4711;
  /*# t80_mcode.vhd:1440:39 */
  assign n4714 = ir == 8'b01111010;
  /*# t80_mcode.vhd:1440:39 */
  assign n4715 = n4712 | n4714;
  /*# t80_mcode.vhd:1440:50 */
  assign n4717 = ir == 8'b01111011;
  /*# t80_mcode.vhd:1440:50 */
  assign n4718 = n4715 | n4717;
  /*# t80_mcode.vhd:1440:61 */
  assign n4720 = ir == 8'b01111100;
  /*# t80_mcode.vhd:1440:61 */
  assign n4721 = n4718 | n4720;
  /*# t80_mcode.vhd:1440:72 */
  assign n4723 = ir == 8'b01111101;
  /*# t80_mcode.vhd:1440:72 */
  assign n4724 = n4721 | n4723;
  /*# t80_mcode.vhd:1440:83 */
  assign n4726 = ir == 8'b01111111;
  /*# t80_mcode.vhd:1440:83 */
  assign n4727 = n4724 | n4726;
  /*# t80_mcode.vhd:1463:22 */
  assign n4728 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1464:17 */
  assign n4730 = n4728 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1464:24 */
  assign n4732 = n4728 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1464:24 */
  assign n4733 = n4730 | n4732;
  /*# t80_mcode.vhd:1466:17 */
  assign n4735 = n4728 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1463:17 */
  assign n4736 = {n4735, n4733};
  /*# t80_mcode.vhd:1463:17 */
  always @*
    case (n4736)
      2'b10: n4738 = 3'b100;
      2'b01: n4738 = n2048;
      default: n4738 = n2048;
    endcase
  /*# t80_mcode.vhd:1463:17 */
  always @*
    case (n4736)
      2'b10: n4740 = 4'b1001;
      2'b01: n4740 = n2051;
      default: n4740 = n2051;
    endcase
  /*# t80_mcode.vhd:1463:17 */
  always @*
    case (n4736)
      2'b10: n4743 = 3'b111;
      2'b01: n4743 = 3'b010;
      default: n4743 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1460:13 */
  assign n4745 = ir == 8'b01000110;
  /*# t80_mcode.vhd:1460:28 */
  assign n4747 = ir == 8'b01001110;
  /*# t80_mcode.vhd:1460:28 */
  assign n4748 = n4745 | n4747;
  /*# t80_mcode.vhd:1460:39 */
  assign n4750 = ir == 8'b01010110;
  /*# t80_mcode.vhd:1460:39 */
  assign n4751 = n4748 | n4750;
  /*# t80_mcode.vhd:1460:50 */
  assign n4753 = ir == 8'b01011110;
  /*# t80_mcode.vhd:1460:50 */
  assign n4754 = n4751 | n4753;
  /*# t80_mcode.vhd:1460:61 */
  assign n4756 = ir == 8'b01100110;
  /*# t80_mcode.vhd:1460:61 */
  assign n4757 = n4754 | n4756;
  /*# t80_mcode.vhd:1460:72 */
  assign n4759 = ir == 8'b01101110;
  /*# t80_mcode.vhd:1460:72 */
  assign n4760 = n4757 | n4759;
  /*# t80_mcode.vhd:1460:83 */
  assign n4762 = ir == 8'b01110110;
  /*# t80_mcode.vhd:1460:83 */
  assign n4763 = n4760 | n4762;
  /*# t80_mcode.vhd:1460:94 */
  assign n4765 = ir == 8'b01111110;
  /*# t80_mcode.vhd:1460:94 */
  assign n4766 = n4763 | n4765;
  /*# t80_mcode.vhd:1480:28 */
  assign n4768 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1481:31 */
  assign n4770 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1481:21 */
  assign n4773 = n4770 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1481:21 */
  assign n4775 = n4770 ? 4'b1010 : n2051;
  /*# t80_mcode.vhd:1481:21 */
  assign n4778 = n4770 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1490:26 */
  assign n4779 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1491:21 */
  assign n4781 = n4779 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1491:28 */
  assign n4783 = n4779 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1491:28 */
  assign n4784 = n4781 | n4783;
  /*# t80_mcode.vhd:1493:21 */
  assign n4786 = n4779 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1499:21 */
  assign n4788 = n4779 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1490:21 */
  assign n4789 = {n4788, n4786, n4784};
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4789)
      3'b100: n4791 = n2048;
      3'b010: n4791 = 3'b100;
      3'b001: n4791 = n2048;
      default: n4791 = n2048;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4789)
      3'b100: n4794 = 1'b0;
      3'b010: n4794 = 1'b1;
      3'b001: n4794 = 1'b0;
      default: n4794 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4789)
      3'b100: n4796 = n2051;
      3'b010: n4796 = 4'b1010;
      3'b001: n4796 = n2051;
      default: n4796 = n2051;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4789)
      3'b100: n4799 = 1'b0;
      3'b010: n4799 = 1'b1;
      3'b001: n4799 = 1'b0;
      default: n4799 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4789)
      3'b100: n4803 = 3'b111;
      3'b010: n4803 = 3'b010;
      3'b001: n4803 = 3'b010;
      default: n4803 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4789)
      3'b100: n4806 = 1'b1;
      3'b010: n4806 = 1'b0;
      3'b001: n4806 = 1'b0;
      default: n4806 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1480:17 */
  assign n4809 = n4768 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1480:17 */
  assign n4810 = n4768 ? n2048 : n4791;
  /*# t80_mcode.vhd:1480:17 */
  assign n4811 = n4768 ? n4773 : n4794;
  /*# t80_mcode.vhd:1480:17 */
  assign n4812 = n4768 ? n4775 : n4796;
  /*# t80_mcode.vhd:1480:17 */
  assign n4813 = n4768 ? n4778 : n4799;
  /*# t80_mcode.vhd:1480:17 */
  assign n4815 = n4768 ? 3'b111 : n4803;
  /*# t80_mcode.vhd:1480:17 */
  assign n4817 = n4768 ? 1'b0 : n4806;
  /*# t80_mcode.vhd:1480:17 */
  assign n4820 = n4768 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1471:13 */
  assign n4822 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1471:28 */
  assign n4824 = ir == 8'b11000001;
  /*# t80_mcode.vhd:1471:28 */
  assign n4825 = n4822 | n4824;
  /*# t80_mcode.vhd:1471:39 */
  assign n4827 = ir == 8'b11000010;
  /*# t80_mcode.vhd:1471:39 */
  assign n4828 = n4825 | n4827;
  /*# t80_mcode.vhd:1471:50 */
  assign n4830 = ir == 8'b11000011;
  /*# t80_mcode.vhd:1471:50 */
  assign n4831 = n4828 | n4830;
  /*# t80_mcode.vhd:1471:61 */
  assign n4833 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1471:61 */
  assign n4834 = n4831 | n4833;
  /*# t80_mcode.vhd:1471:72 */
  assign n4836 = ir == 8'b11000101;
  /*# t80_mcode.vhd:1471:72 */
  assign n4837 = n4834 | n4836;
  /*# t80_mcode.vhd:1471:83 */
  assign n4839 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1471:83 */
  assign n4840 = n4837 | n4839;
  /*# t80_mcode.vhd:1472:17 */
  assign n4842 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1472:17 */
  assign n4843 = n4840 | n4842;
  /*# t80_mcode.vhd:1472:28 */
  assign n4845 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1472:28 */
  assign n4846 = n4843 | n4845;
  /*# t80_mcode.vhd:1472:39 */
  assign n4848 = ir == 8'b11001010;
  /*# t80_mcode.vhd:1472:39 */
  assign n4849 = n4846 | n4848;
  /*# t80_mcode.vhd:1472:50 */
  assign n4851 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1472:50 */
  assign n4852 = n4849 | n4851;
  /*# t80_mcode.vhd:1472:61 */
  assign n4854 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1472:61 */
  assign n4855 = n4852 | n4854;
  /*# t80_mcode.vhd:1472:72 */
  assign n4857 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1472:72 */
  assign n4858 = n4855 | n4857;
  /*# t80_mcode.vhd:1472:83 */
  assign n4860 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1472:83 */
  assign n4861 = n4858 | n4860;
  /*# t80_mcode.vhd:1473:17 */
  assign n4863 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1473:17 */
  assign n4864 = n4861 | n4863;
  /*# t80_mcode.vhd:1473:28 */
  assign n4866 = ir == 8'b11010001;
  /*# t80_mcode.vhd:1473:28 */
  assign n4867 = n4864 | n4866;
  /*# t80_mcode.vhd:1473:39 */
  assign n4869 = ir == 8'b11010010;
  /*# t80_mcode.vhd:1473:39 */
  assign n4870 = n4867 | n4869;
  /*# t80_mcode.vhd:1473:50 */
  assign n4872 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1473:50 */
  assign n4873 = n4870 | n4872;
  /*# t80_mcode.vhd:1473:61 */
  assign n4875 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1473:61 */
  assign n4876 = n4873 | n4875;
  /*# t80_mcode.vhd:1473:72 */
  assign n4878 = ir == 8'b11010101;
  /*# t80_mcode.vhd:1473:72 */
  assign n4879 = n4876 | n4878;
  /*# t80_mcode.vhd:1473:83 */
  assign n4881 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1473:83 */
  assign n4882 = n4879 | n4881;
  /*# t80_mcode.vhd:1474:17 */
  assign n4884 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1474:17 */
  assign n4885 = n4882 | n4884;
  /*# t80_mcode.vhd:1474:28 */
  assign n4887 = ir == 8'b11011001;
  /*# t80_mcode.vhd:1474:28 */
  assign n4888 = n4885 | n4887;
  /*# t80_mcode.vhd:1474:39 */
  assign n4890 = ir == 8'b11011010;
  /*# t80_mcode.vhd:1474:39 */
  assign n4891 = n4888 | n4890;
  /*# t80_mcode.vhd:1474:50 */
  assign n4893 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1474:50 */
  assign n4894 = n4891 | n4893;
  /*# t80_mcode.vhd:1474:61 */
  assign n4896 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1474:61 */
  assign n4897 = n4894 | n4896;
  /*# t80_mcode.vhd:1474:72 */
  assign n4899 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1474:72 */
  assign n4900 = n4897 | n4899;
  /*# t80_mcode.vhd:1474:83 */
  assign n4902 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1474:83 */
  assign n4903 = n4900 | n4902;
  /*# t80_mcode.vhd:1475:17 */
  assign n4905 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1475:17 */
  assign n4906 = n4903 | n4905;
  /*# t80_mcode.vhd:1475:28 */
  assign n4908 = ir == 8'b11100001;
  /*# t80_mcode.vhd:1475:28 */
  assign n4909 = n4906 | n4908;
  /*# t80_mcode.vhd:1475:39 */
  assign n4911 = ir == 8'b11100010;
  /*# t80_mcode.vhd:1475:39 */
  assign n4912 = n4909 | n4911;
  /*# t80_mcode.vhd:1475:50 */
  assign n4914 = ir == 8'b11100011;
  /*# t80_mcode.vhd:1475:50 */
  assign n4915 = n4912 | n4914;
  /*# t80_mcode.vhd:1475:61 */
  assign n4917 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1475:61 */
  assign n4918 = n4915 | n4917;
  /*# t80_mcode.vhd:1475:72 */
  assign n4920 = ir == 8'b11100101;
  /*# t80_mcode.vhd:1475:72 */
  assign n4921 = n4918 | n4920;
  /*# t80_mcode.vhd:1475:83 */
  assign n4923 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1475:83 */
  assign n4924 = n4921 | n4923;
  /*# t80_mcode.vhd:1476:17 */
  assign n4926 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1476:17 */
  assign n4927 = n4924 | n4926;
  /*# t80_mcode.vhd:1476:28 */
  assign n4929 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1476:28 */
  assign n4930 = n4927 | n4929;
  /*# t80_mcode.vhd:1476:39 */
  assign n4932 = ir == 8'b11101010;
  /*# t80_mcode.vhd:1476:39 */
  assign n4933 = n4930 | n4932;
  /*# t80_mcode.vhd:1476:50 */
  assign n4935 = ir == 8'b11101011;
  /*# t80_mcode.vhd:1476:50 */
  assign n4936 = n4933 | n4935;
  /*# t80_mcode.vhd:1476:61 */
  assign n4938 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1476:61 */
  assign n4939 = n4936 | n4938;
  /*# t80_mcode.vhd:1476:72 */
  assign n4941 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1476:72 */
  assign n4942 = n4939 | n4941;
  /*# t80_mcode.vhd:1476:83 */
  assign n4944 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1476:83 */
  assign n4945 = n4942 | n4944;
  /*# t80_mcode.vhd:1477:17 */
  assign n4947 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1477:17 */
  assign n4948 = n4945 | n4947;
  /*# t80_mcode.vhd:1477:28 */
  assign n4950 = ir == 8'b11110001;
  /*# t80_mcode.vhd:1477:28 */
  assign n4951 = n4948 | n4950;
  /*# t80_mcode.vhd:1477:39 */
  assign n4953 = ir == 8'b11110010;
  /*# t80_mcode.vhd:1477:39 */
  assign n4954 = n4951 | n4953;
  /*# t80_mcode.vhd:1477:50 */
  assign n4956 = ir == 8'b11110011;
  /*# t80_mcode.vhd:1477:50 */
  assign n4957 = n4954 | n4956;
  /*# t80_mcode.vhd:1477:61 */
  assign n4959 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1477:61 */
  assign n4960 = n4957 | n4959;
  /*# t80_mcode.vhd:1477:72 */
  assign n4962 = ir == 8'b11110101;
  /*# t80_mcode.vhd:1477:72 */
  assign n4963 = n4960 | n4962;
  /*# t80_mcode.vhd:1477:83 */
  assign n4965 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1477:83 */
  assign n4966 = n4963 | n4965;
  /*# t80_mcode.vhd:1478:17 */
  assign n4968 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1478:17 */
  assign n4969 = n4966 | n4968;
  /*# t80_mcode.vhd:1478:28 */
  assign n4971 = ir == 8'b11111001;
  /*# t80_mcode.vhd:1478:28 */
  assign n4972 = n4969 | n4971;
  /*# t80_mcode.vhd:1478:39 */
  assign n4974 = ir == 8'b11111010;
  /*# t80_mcode.vhd:1478:39 */
  assign n4975 = n4972 | n4974;
  /*# t80_mcode.vhd:1478:50 */
  assign n4977 = ir == 8'b11111011;
  /*# t80_mcode.vhd:1478:50 */
  assign n4978 = n4975 | n4977;
  /*# t80_mcode.vhd:1478:61 */
  assign n4980 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1478:61 */
  assign n4981 = n4978 | n4980;
  /*# t80_mcode.vhd:1478:72 */
  assign n4983 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1478:72 */
  assign n4984 = n4981 | n4983;
  /*# t80_mcode.vhd:1478:83 */
  assign n4986 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1478:83 */
  assign n4987 = n4984 | n4986;
  /*# t80_mcode.vhd:1507:22 */
  assign n4988 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1508:17 */
  assign n4990 = n4988 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1508:24 */
  assign n4992 = n4988 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1508:24 */
  assign n4993 = n4990 | n4992;
  /*# t80_mcode.vhd:1510:17 */
  assign n4995 = n4988 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1516:17 */
  assign n4997 = n4988 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1507:17 */
  assign n4998 = {n4997, n4995, n4993};
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4998)
      3'b100: n5000 = n2048;
      3'b010: n5000 = 3'b100;
      3'b001: n5000 = n2048;
      default: n5000 = n2048;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4998)
      3'b100: n5003 = 1'b0;
      3'b010: n5003 = 1'b1;
      3'b001: n5003 = 1'b0;
      default: n5003 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4998)
      3'b100: n5005 = n2051;
      3'b010: n5005 = 4'b1010;
      3'b001: n5005 = n2051;
      default: n5005 = n2051;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4998)
      3'b100: n5008 = 1'b0;
      3'b010: n5008 = 1'b1;
      3'b001: n5008 = 1'b0;
      default: n5008 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4998)
      3'b100: n5012 = 3'b111;
      3'b010: n5012 = 3'b010;
      3'b001: n5012 = 3'b010;
      default: n5012 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4998)
      3'b100: n5015 = 1'b1;
      3'b010: n5015 = 1'b0;
      3'b001: n5015 = 1'b0;
      default: n5015 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1504:13 */
  assign n5017 = ir == 8'b11000110;
  /*# t80_mcode.vhd:1504:28 */
  assign n5019 = ir == 8'b11001110;
  /*# t80_mcode.vhd:1504:28 */
  assign n5020 = n5017 | n5019;
  /*# t80_mcode.vhd:1504:39 */
  assign n5022 = ir == 8'b11010110;
  /*# t80_mcode.vhd:1504:39 */
  assign n5023 = n5020 | n5022;
  /*# t80_mcode.vhd:1504:50 */
  assign n5025 = ir == 8'b11011110;
  /*# t80_mcode.vhd:1504:50 */
  assign n5026 = n5023 | n5025;
  /*# t80_mcode.vhd:1504:61 */
  assign n5028 = ir == 8'b11100110;
  /*# t80_mcode.vhd:1504:61 */
  assign n5029 = n5026 | n5028;
  /*# t80_mcode.vhd:1504:72 */
  assign n5031 = ir == 8'b11101110;
  /*# t80_mcode.vhd:1504:72 */
  assign n5032 = n5029 | n5031;
  /*# t80_mcode.vhd:1504:83 */
  assign n5034 = ir == 8'b11110110;
  /*# t80_mcode.vhd:1504:83 */
  assign n5035 = n5032 | n5034;
  /*# t80_mcode.vhd:1504:94 */
  assign n5037 = ir == 8'b11111110;
  /*# t80_mcode.vhd:1504:94 */
  assign n5038 = n5035 | n5037;
  /*# t80_mcode.vhd:1529:28 */
  assign n5040 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1530:31 */
  assign n5042 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1530:21 */
  assign n5045 = n5042 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1530:21 */
  assign n5047 = n5042 ? 4'b1011 : n2051;
  /*# t80_mcode.vhd:1530:21 */
  assign n5050 = n5042 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1539:26 */
  assign n5051 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1540:21 */
  assign n5053 = n5051 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1540:28 */
  assign n5055 = n5051 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1540:28 */
  assign n5056 = n5053 | n5055;
  /*# t80_mcode.vhd:1542:21 */
  assign n5058 = n5051 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1548:21 */
  assign n5060 = n5051 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1539:21 */
  assign n5061 = {n5060, n5058, n5056};
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5061)
      3'b100: n5063 = n2048;
      3'b010: n5063 = 3'b100;
      3'b001: n5063 = n2048;
      default: n5063 = n2048;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5061)
      3'b100: n5066 = 1'b0;
      3'b010: n5066 = 1'b1;
      3'b001: n5066 = 1'b0;
      default: n5066 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5061)
      3'b100: n5068 = n2051;
      3'b010: n5068 = 4'b1011;
      3'b001: n5068 = n2051;
      default: n5068 = n2051;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5061)
      3'b100: n5071 = 1'b0;
      3'b010: n5071 = 1'b1;
      3'b001: n5071 = 1'b0;
      default: n5071 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5061)
      3'b100: n5075 = 3'b111;
      3'b010: n5075 = 3'b010;
      3'b001: n5075 = 3'b010;
      default: n5075 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5061)
      3'b100: n5078 = 1'b1;
      3'b010: n5078 = 1'b0;
      3'b001: n5078 = 1'b0;
      default: n5078 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1529:17 */
  assign n5081 = n5040 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1529:17 */
  assign n5082 = n5040 ? n2048 : n5063;
  /*# t80_mcode.vhd:1529:17 */
  assign n5083 = n5040 ? n5045 : n5066;
  /*# t80_mcode.vhd:1529:17 */
  assign n5084 = n5040 ? n5047 : n5068;
  /*# t80_mcode.vhd:1529:17 */
  assign n5085 = n5040 ? n5050 : n5071;
  /*# t80_mcode.vhd:1529:17 */
  assign n5087 = n5040 ? 3'b111 : n5075;
  /*# t80_mcode.vhd:1529:17 */
  assign n5089 = n5040 ? 1'b0 : n5078;
  /*# t80_mcode.vhd:1529:17 */
  assign n5092 = n5040 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1520:13 */
  assign n5094 = ir == 8'b10000000;
  /*# t80_mcode.vhd:1520:28 */
  assign n5096 = ir == 8'b10000001;
  /*# t80_mcode.vhd:1520:28 */
  assign n5097 = n5094 | n5096;
  /*# t80_mcode.vhd:1520:39 */
  assign n5099 = ir == 8'b10000010;
  /*# t80_mcode.vhd:1520:39 */
  assign n5100 = n5097 | n5099;
  /*# t80_mcode.vhd:1520:50 */
  assign n5102 = ir == 8'b10000011;
  /*# t80_mcode.vhd:1520:50 */
  assign n5103 = n5100 | n5102;
  /*# t80_mcode.vhd:1520:61 */
  assign n5105 = ir == 8'b10000100;
  /*# t80_mcode.vhd:1520:61 */
  assign n5106 = n5103 | n5105;
  /*# t80_mcode.vhd:1520:72 */
  assign n5108 = ir == 8'b10000101;
  /*# t80_mcode.vhd:1520:72 */
  assign n5109 = n5106 | n5108;
  /*# t80_mcode.vhd:1520:83 */
  assign n5111 = ir == 8'b10000111;
  /*# t80_mcode.vhd:1520:83 */
  assign n5112 = n5109 | n5111;
  /*# t80_mcode.vhd:1521:17 */
  assign n5114 = ir == 8'b10001000;
  /*# t80_mcode.vhd:1521:17 */
  assign n5115 = n5112 | n5114;
  /*# t80_mcode.vhd:1521:28 */
  assign n5117 = ir == 8'b10001001;
  /*# t80_mcode.vhd:1521:28 */
  assign n5118 = n5115 | n5117;
  /*# t80_mcode.vhd:1521:39 */
  assign n5120 = ir == 8'b10001010;
  /*# t80_mcode.vhd:1521:39 */
  assign n5121 = n5118 | n5120;
  /*# t80_mcode.vhd:1521:50 */
  assign n5123 = ir == 8'b10001011;
  /*# t80_mcode.vhd:1521:50 */
  assign n5124 = n5121 | n5123;
  /*# t80_mcode.vhd:1521:61 */
  assign n5126 = ir == 8'b10001100;
  /*# t80_mcode.vhd:1521:61 */
  assign n5127 = n5124 | n5126;
  /*# t80_mcode.vhd:1521:72 */
  assign n5129 = ir == 8'b10001101;
  /*# t80_mcode.vhd:1521:72 */
  assign n5130 = n5127 | n5129;
  /*# t80_mcode.vhd:1521:83 */
  assign n5132 = ir == 8'b10001111;
  /*# t80_mcode.vhd:1521:83 */
  assign n5133 = n5130 | n5132;
  /*# t80_mcode.vhd:1522:17 */
  assign n5135 = ir == 8'b10010000;
  /*# t80_mcode.vhd:1522:17 */
  assign n5136 = n5133 | n5135;
  /*# t80_mcode.vhd:1522:28 */
  assign n5138 = ir == 8'b10010001;
  /*# t80_mcode.vhd:1522:28 */
  assign n5139 = n5136 | n5138;
  /*# t80_mcode.vhd:1522:39 */
  assign n5141 = ir == 8'b10010010;
  /*# t80_mcode.vhd:1522:39 */
  assign n5142 = n5139 | n5141;
  /*# t80_mcode.vhd:1522:50 */
  assign n5144 = ir == 8'b10010011;
  /*# t80_mcode.vhd:1522:50 */
  assign n5145 = n5142 | n5144;
  /*# t80_mcode.vhd:1522:61 */
  assign n5147 = ir == 8'b10010100;
  /*# t80_mcode.vhd:1522:61 */
  assign n5148 = n5145 | n5147;
  /*# t80_mcode.vhd:1522:72 */
  assign n5150 = ir == 8'b10010101;
  /*# t80_mcode.vhd:1522:72 */
  assign n5151 = n5148 | n5150;
  /*# t80_mcode.vhd:1522:83 */
  assign n5153 = ir == 8'b10010111;
  /*# t80_mcode.vhd:1522:83 */
  assign n5154 = n5151 | n5153;
  /*# t80_mcode.vhd:1523:17 */
  assign n5156 = ir == 8'b10011000;
  /*# t80_mcode.vhd:1523:17 */
  assign n5157 = n5154 | n5156;
  /*# t80_mcode.vhd:1523:28 */
  assign n5159 = ir == 8'b10011001;
  /*# t80_mcode.vhd:1523:28 */
  assign n5160 = n5157 | n5159;
  /*# t80_mcode.vhd:1523:39 */
  assign n5162 = ir == 8'b10011010;
  /*# t80_mcode.vhd:1523:39 */
  assign n5163 = n5160 | n5162;
  /*# t80_mcode.vhd:1523:50 */
  assign n5165 = ir == 8'b10011011;
  /*# t80_mcode.vhd:1523:50 */
  assign n5166 = n5163 | n5165;
  /*# t80_mcode.vhd:1523:61 */
  assign n5168 = ir == 8'b10011100;
  /*# t80_mcode.vhd:1523:61 */
  assign n5169 = n5166 | n5168;
  /*# t80_mcode.vhd:1523:72 */
  assign n5171 = ir == 8'b10011101;
  /*# t80_mcode.vhd:1523:72 */
  assign n5172 = n5169 | n5171;
  /*# t80_mcode.vhd:1523:83 */
  assign n5174 = ir == 8'b10011111;
  /*# t80_mcode.vhd:1523:83 */
  assign n5175 = n5172 | n5174;
  /*# t80_mcode.vhd:1524:17 */
  assign n5177 = ir == 8'b10100000;
  /*# t80_mcode.vhd:1524:17 */
  assign n5178 = n5175 | n5177;
  /*# t80_mcode.vhd:1524:28 */
  assign n5180 = ir == 8'b10100001;
  /*# t80_mcode.vhd:1524:28 */
  assign n5181 = n5178 | n5180;
  /*# t80_mcode.vhd:1524:39 */
  assign n5183 = ir == 8'b10100010;
  /*# t80_mcode.vhd:1524:39 */
  assign n5184 = n5181 | n5183;
  /*# t80_mcode.vhd:1524:50 */
  assign n5186 = ir == 8'b10100011;
  /*# t80_mcode.vhd:1524:50 */
  assign n5187 = n5184 | n5186;
  /*# t80_mcode.vhd:1524:61 */
  assign n5189 = ir == 8'b10100100;
  /*# t80_mcode.vhd:1524:61 */
  assign n5190 = n5187 | n5189;
  /*# t80_mcode.vhd:1524:72 */
  assign n5192 = ir == 8'b10100101;
  /*# t80_mcode.vhd:1524:72 */
  assign n5193 = n5190 | n5192;
  /*# t80_mcode.vhd:1524:83 */
  assign n5195 = ir == 8'b10100111;
  /*# t80_mcode.vhd:1524:83 */
  assign n5196 = n5193 | n5195;
  /*# t80_mcode.vhd:1525:17 */
  assign n5198 = ir == 8'b10101000;
  /*# t80_mcode.vhd:1525:17 */
  assign n5199 = n5196 | n5198;
  /*# t80_mcode.vhd:1525:28 */
  assign n5201 = ir == 8'b10101001;
  /*# t80_mcode.vhd:1525:28 */
  assign n5202 = n5199 | n5201;
  /*# t80_mcode.vhd:1525:39 */
  assign n5204 = ir == 8'b10101010;
  /*# t80_mcode.vhd:1525:39 */
  assign n5205 = n5202 | n5204;
  /*# t80_mcode.vhd:1525:50 */
  assign n5207 = ir == 8'b10101011;
  /*# t80_mcode.vhd:1525:50 */
  assign n5208 = n5205 | n5207;
  /*# t80_mcode.vhd:1525:61 */
  assign n5210 = ir == 8'b10101100;
  /*# t80_mcode.vhd:1525:61 */
  assign n5211 = n5208 | n5210;
  /*# t80_mcode.vhd:1525:72 */
  assign n5213 = ir == 8'b10101101;
  /*# t80_mcode.vhd:1525:72 */
  assign n5214 = n5211 | n5213;
  /*# t80_mcode.vhd:1525:83 */
  assign n5216 = ir == 8'b10101111;
  /*# t80_mcode.vhd:1525:83 */
  assign n5217 = n5214 | n5216;
  /*# t80_mcode.vhd:1526:17 */
  assign n5219 = ir == 8'b10110000;
  /*# t80_mcode.vhd:1526:17 */
  assign n5220 = n5217 | n5219;
  /*# t80_mcode.vhd:1526:28 */
  assign n5222 = ir == 8'b10110001;
  /*# t80_mcode.vhd:1526:28 */
  assign n5223 = n5220 | n5222;
  /*# t80_mcode.vhd:1526:39 */
  assign n5225 = ir == 8'b10110010;
  /*# t80_mcode.vhd:1526:39 */
  assign n5226 = n5223 | n5225;
  /*# t80_mcode.vhd:1526:50 */
  assign n5228 = ir == 8'b10110011;
  /*# t80_mcode.vhd:1526:50 */
  assign n5229 = n5226 | n5228;
  /*# t80_mcode.vhd:1526:61 */
  assign n5231 = ir == 8'b10110100;
  /*# t80_mcode.vhd:1526:61 */
  assign n5232 = n5229 | n5231;
  /*# t80_mcode.vhd:1526:72 */
  assign n5234 = ir == 8'b10110101;
  /*# t80_mcode.vhd:1526:72 */
  assign n5235 = n5232 | n5234;
  /*# t80_mcode.vhd:1526:83 */
  assign n5237 = ir == 8'b10110111;
  /*# t80_mcode.vhd:1526:83 */
  assign n5238 = n5235 | n5237;
  /*# t80_mcode.vhd:1527:17 */
  assign n5240 = ir == 8'b10111000;
  /*# t80_mcode.vhd:1527:17 */
  assign n5241 = n5238 | n5240;
  /*# t80_mcode.vhd:1527:28 */
  assign n5243 = ir == 8'b10111001;
  /*# t80_mcode.vhd:1527:28 */
  assign n5244 = n5241 | n5243;
  /*# t80_mcode.vhd:1527:39 */
  assign n5246 = ir == 8'b10111010;
  /*# t80_mcode.vhd:1527:39 */
  assign n5247 = n5244 | n5246;
  /*# t80_mcode.vhd:1527:50 */
  assign n5249 = ir == 8'b10111011;
  /*# t80_mcode.vhd:1527:50 */
  assign n5250 = n5247 | n5249;
  /*# t80_mcode.vhd:1527:61 */
  assign n5252 = ir == 8'b10111100;
  /*# t80_mcode.vhd:1527:61 */
  assign n5253 = n5250 | n5252;
  /*# t80_mcode.vhd:1527:72 */
  assign n5255 = ir == 8'b10111101;
  /*# t80_mcode.vhd:1527:72 */
  assign n5256 = n5253 | n5255;
  /*# t80_mcode.vhd:1527:83 */
  assign n5258 = ir == 8'b10111111;
  /*# t80_mcode.vhd:1527:83 */
  assign n5259 = n5256 | n5258;
  /*# t80_mcode.vhd:1557:22 */
  assign n5260 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1558:17 */
  assign n5262 = n5260 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1558:24 */
  assign n5264 = n5260 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1558:24 */
  assign n5265 = n5262 | n5264;
  /*# t80_mcode.vhd:1560:17 */
  assign n5267 = n5260 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1566:17 */
  assign n5269 = n5260 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1557:17 */
  assign n5270 = {n5269, n5267, n5265};
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5270)
      3'b100: n5272 = n2048;
      3'b010: n5272 = 3'b100;
      3'b001: n5272 = n2048;
      default: n5272 = n2048;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5270)
      3'b100: n5275 = 1'b0;
      3'b010: n5275 = 1'b1;
      3'b001: n5275 = 1'b0;
      default: n5275 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5270)
      3'b100: n5277 = n2051;
      3'b010: n5277 = 4'b1011;
      3'b001: n5277 = n2051;
      default: n5277 = n2051;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5270)
      3'b100: n5280 = 1'b0;
      3'b010: n5280 = 1'b1;
      3'b001: n5280 = 1'b0;
      default: n5280 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5270)
      3'b100: n5284 = 3'b111;
      3'b010: n5284 = 3'b010;
      3'b001: n5284 = 3'b010;
      default: n5284 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5270)
      3'b100: n5287 = 1'b1;
      3'b010: n5287 = 1'b0;
      3'b001: n5287 = 1'b0;
      default: n5287 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1554:13 */
  assign n5289 = ir == 8'b10000110;
  /*# t80_mcode.vhd:1554:28 */
  assign n5291 = ir == 8'b10001110;
  /*# t80_mcode.vhd:1554:28 */
  assign n5292 = n5289 | n5291;
  /*# t80_mcode.vhd:1554:39 */
  assign n5294 = ir == 8'b10010110;
  /*# t80_mcode.vhd:1554:39 */
  assign n5295 = n5292 | n5294;
  /*# t80_mcode.vhd:1554:50 */
  assign n5297 = ir == 8'b10011110;
  /*# t80_mcode.vhd:1554:50 */
  assign n5298 = n5295 | n5297;
  /*# t80_mcode.vhd:1554:61 */
  assign n5300 = ir == 8'b10100110;
  /*# t80_mcode.vhd:1554:61 */
  assign n5301 = n5298 | n5300;
  /*# t80_mcode.vhd:1554:72 */
  assign n5303 = ir == 8'b10101110;
  /*# t80_mcode.vhd:1554:72 */
  assign n5304 = n5301 | n5303;
  /*# t80_mcode.vhd:1554:83 */
  assign n5306 = ir == 8'b10110110;
  /*# t80_mcode.vhd:1554:83 */
  assign n5307 = n5304 | n5306;
  /*# t80_mcode.vhd:1554:94 */
  assign n5309 = ir == 8'b10111110;
  /*# t80_mcode.vhd:1554:94 */
  assign n5310 = n5307 | n5309;
  /*# t80_mcode.vhd:1368:13 */
  assign n5311 = {n5310, n5259, n5038, n4987, n4766, n4727, n4525, n4474};
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5311)
      8'b10000000: n5317 = 3'b011;
      8'b01000000: n5317 = n5081;
      8'b00100000: n5317 = 3'b011;
      8'b00010000: n5317 = n4809;
      8'b00001000: n5317 = 3'b010;
      8'b00000100: n5317 = n4552;
      8'b00000010: n5317 = 3'b011;
      8'b00000001: n5317 = n4296;
      default: n5317 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5311)
      8'b10000000: n5319 = n5272;
      8'b01000000: n5319 = n5082;
      8'b00100000: n5319 = n5000;
      8'b00010000: n5319 = n4810;
      8'b00001000: n5319 = n4738;
      8'b00000100: n5319 = n4553;
      8'b00000010: n5319 = n4487;
      8'b00000001: n5319 = n4297;
      default: n5319 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5311)
      8'b10000000: n5322 = n5275;
      8'b01000000: n5322 = n5083;
      8'b00100000: n5322 = n5003;
      8'b00010000: n5322 = n4811;
      8'b00001000: n5322 = 1'b0;
      8'b00000100: n5322 = 1'b0;
      8'b00000010: n5322 = n4490;
      8'b00000001: n5322 = n4298;
      default: n5322 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5311)
      8'b10000000: n5324 = n4253;
      8'b01000000: n5324 = n4253;
      8'b00100000: n5324 = n4253;
      8'b00010000: n5324 = n4253;
      8'b00001000: n5324 = n4253;
      8'b00000100: n5324 = n4531;
      8'b00000010: n5324 = n4253;
      8'b00000001: n5324 = n4253;
      default: n5324 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5311)
      8'b10000000: n5326 = n5277;
      8'b01000000: n5326 = n5084;
      8'b00100000: n5326 = n5005;
      8'b00010000: n5326 = n4812;
      8'b00001000: n5326 = n4740;
      8'b00000100: n5326 = n4555;
      8'b00000010: n5326 = n4492;
      8'b00000001: n5326 = n4299;
      default: n5326 = 4'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5311)
      8'b10000000: n5329 = n5280;
      8'b01000000: n5329 = n5085;
      8'b00100000: n5329 = n5008;
      8'b00010000: n5329 = n4813;
      8'b00001000: n5329 = 1'b0;
      8'b00000100: n5329 = 1'b0;
      8'b00000010: n5329 = n4495;
      8'b00000001: n5329 = n4300;
      default: n5329 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5311)
      8'b10000000: n5331 = n5284;
      8'b01000000: n5331 = n5087;
      8'b00100000: n5331 = n5012;
      8'b00010000: n5331 = n4815;
      8'b00001000: n5331 = n4743;
      8'b00000100: n5331 = n4557;
      8'b00000010: n5331 = n4499;
      8'b00000001: n5331 = n4302;
      default: n5331 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5311)
      8'b10000000: n5334 = n5287;
      8'b01000000: n5334 = n5089;
      8'b00100000: n5334 = n5015;
      8'b00010000: n5334 = n4817;
      8'b00001000: n5334 = 1'b0;
      8'b00000100: n5334 = 1'b0;
      8'b00000010: n5334 = n4502;
      8'b00000001: n5334 = n4304;
      default: n5334 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5311)
      8'b10000000: n5337 = 1'b0;
      8'b01000000: n5337 = n5092;
      8'b00100000: n5337 = 1'b0;
      8'b00010000: n5337 = n4820;
      8'b00001000: n5337 = 1'b0;
      8'b00000100: n5337 = n4560;
      8'b00000010: n5337 = 1'b0;
      8'b00000001: n5337 = n4307;
      default: n5337 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1357:17 */
  assign n5339 = iset == 2'b01;
  /*# t80_mcode.vhd:1581:25 */
  assign n5341 = ir == 8'b00000000;
  /*# t80_mcode.vhd:1581:40 */
  assign n5343 = ir == 8'b00000001;
  /*# t80_mcode.vhd:1581:40 */
  assign n5344 = n5341 | n5343;
  /*# t80_mcode.vhd:1581:51 */
  assign n5346 = ir == 8'b00000010;
  /*# t80_mcode.vhd:1581:51 */
  assign n5347 = n5344 | n5346;
  /*# t80_mcode.vhd:1581:62 */
  assign n5349 = ir == 8'b00000011;
  /*# t80_mcode.vhd:1581:62 */
  assign n5350 = n5347 | n5349;
  /*# t80_mcode.vhd:1581:73 */
  assign n5352 = ir == 8'b00000100;
  /*# t80_mcode.vhd:1581:73 */
  assign n5353 = n5350 | n5352;
  /*# t80_mcode.vhd:1581:84 */
  assign n5355 = ir == 8'b00000101;
  /*# t80_mcode.vhd:1581:84 */
  assign n5356 = n5353 | n5355;
  /*# t80_mcode.vhd:1581:95 */
  assign n5358 = ir == 8'b00000110;
  /*# t80_mcode.vhd:1581:95 */
  assign n5359 = n5356 | n5358;
  /*# t80_mcode.vhd:1581:106 */
  assign n5361 = ir == 8'b00000111;
  /*# t80_mcode.vhd:1581:106 */
  assign n5362 = n5359 | n5361;
  /*# t80_mcode.vhd:1582:33 */
  assign n5364 = ir == 8'b00001000;
  /*# t80_mcode.vhd:1582:33 */
  assign n5365 = n5362 | n5364;
  /*# t80_mcode.vhd:1582:44 */
  assign n5367 = ir == 8'b00001001;
  /*# t80_mcode.vhd:1582:44 */
  assign n5368 = n5365 | n5367;
  /*# t80_mcode.vhd:1582:55 */
  assign n5370 = ir == 8'b00001010;
  /*# t80_mcode.vhd:1582:55 */
  assign n5371 = n5368 | n5370;
  /*# t80_mcode.vhd:1582:66 */
  assign n5373 = ir == 8'b00001011;
  /*# t80_mcode.vhd:1582:66 */
  assign n5374 = n5371 | n5373;
  /*# t80_mcode.vhd:1582:77 */
  assign n5376 = ir == 8'b00001100;
  /*# t80_mcode.vhd:1582:77 */
  assign n5377 = n5374 | n5376;
  /*# t80_mcode.vhd:1582:88 */
  assign n5379 = ir == 8'b00001101;
  /*# t80_mcode.vhd:1582:88 */
  assign n5380 = n5377 | n5379;
  /*# t80_mcode.vhd:1582:99 */
  assign n5382 = ir == 8'b00001110;
  /*# t80_mcode.vhd:1582:99 */
  assign n5383 = n5380 | n5382;
  /*# t80_mcode.vhd:1582:110 */
  assign n5385 = ir == 8'b00001111;
  /*# t80_mcode.vhd:1582:110 */
  assign n5386 = n5383 | n5385;
  /*# t80_mcode.vhd:1583:33 */
  assign n5388 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1583:33 */
  assign n5389 = n5386 | n5388;
  /*# t80_mcode.vhd:1583:44 */
  assign n5391 = ir == 8'b00010001;
  /*# t80_mcode.vhd:1583:44 */
  assign n5392 = n5389 | n5391;
  /*# t80_mcode.vhd:1583:55 */
  assign n5394 = ir == 8'b00010010;
  /*# t80_mcode.vhd:1583:55 */
  assign n5395 = n5392 | n5394;
  /*# t80_mcode.vhd:1583:66 */
  assign n5397 = ir == 8'b00010011;
  /*# t80_mcode.vhd:1583:66 */
  assign n5398 = n5395 | n5397;
  /*# t80_mcode.vhd:1583:77 */
  assign n5400 = ir == 8'b00010100;
  /*# t80_mcode.vhd:1583:77 */
  assign n5401 = n5398 | n5400;
  /*# t80_mcode.vhd:1583:88 */
  assign n5403 = ir == 8'b00010101;
  /*# t80_mcode.vhd:1583:88 */
  assign n5404 = n5401 | n5403;
  /*# t80_mcode.vhd:1583:99 */
  assign n5406 = ir == 8'b00010110;
  /*# t80_mcode.vhd:1583:99 */
  assign n5407 = n5404 | n5406;
  /*# t80_mcode.vhd:1583:110 */
  assign n5409 = ir == 8'b00010111;
  /*# t80_mcode.vhd:1583:110 */
  assign n5410 = n5407 | n5409;
  /*# t80_mcode.vhd:1584:33 */
  assign n5412 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1584:33 */
  assign n5413 = n5410 | n5412;
  /*# t80_mcode.vhd:1584:44 */
  assign n5415 = ir == 8'b00011001;
  /*# t80_mcode.vhd:1584:44 */
  assign n5416 = n5413 | n5415;
  /*# t80_mcode.vhd:1584:55 */
  assign n5418 = ir == 8'b00011010;
  /*# t80_mcode.vhd:1584:55 */
  assign n5419 = n5416 | n5418;
  /*# t80_mcode.vhd:1584:66 */
  assign n5421 = ir == 8'b00011011;
  /*# t80_mcode.vhd:1584:66 */
  assign n5422 = n5419 | n5421;
  /*# t80_mcode.vhd:1584:77 */
  assign n5424 = ir == 8'b00011100;
  /*# t80_mcode.vhd:1584:77 */
  assign n5425 = n5422 | n5424;
  /*# t80_mcode.vhd:1584:88 */
  assign n5427 = ir == 8'b00011101;
  /*# t80_mcode.vhd:1584:88 */
  assign n5428 = n5425 | n5427;
  /*# t80_mcode.vhd:1584:99 */
  assign n5430 = ir == 8'b00011110;
  /*# t80_mcode.vhd:1584:99 */
  assign n5431 = n5428 | n5430;
  /*# t80_mcode.vhd:1584:110 */
  assign n5433 = ir == 8'b00011111;
  /*# t80_mcode.vhd:1584:110 */
  assign n5434 = n5431 | n5433;
  /*# t80_mcode.vhd:1585:33 */
  assign n5436 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1585:33 */
  assign n5437 = n5434 | n5436;
  /*# t80_mcode.vhd:1585:44 */
  assign n5439 = ir == 8'b00100001;
  /*# t80_mcode.vhd:1585:44 */
  assign n5440 = n5437 | n5439;
  /*# t80_mcode.vhd:1585:55 */
  assign n5442 = ir == 8'b00100010;
  /*# t80_mcode.vhd:1585:55 */
  assign n5443 = n5440 | n5442;
  /*# t80_mcode.vhd:1585:66 */
  assign n5445 = ir == 8'b00100011;
  /*# t80_mcode.vhd:1585:66 */
  assign n5446 = n5443 | n5445;
  /*# t80_mcode.vhd:1585:77 */
  assign n5448 = ir == 8'b00100100;
  /*# t80_mcode.vhd:1585:77 */
  assign n5449 = n5446 | n5448;
  /*# t80_mcode.vhd:1585:88 */
  assign n5451 = ir == 8'b00100101;
  /*# t80_mcode.vhd:1585:88 */
  assign n5452 = n5449 | n5451;
  /*# t80_mcode.vhd:1585:99 */
  assign n5454 = ir == 8'b00100110;
  /*# t80_mcode.vhd:1585:99 */
  assign n5455 = n5452 | n5454;
  /*# t80_mcode.vhd:1585:110 */
  assign n5457 = ir == 8'b00100111;
  /*# t80_mcode.vhd:1585:110 */
  assign n5458 = n5455 | n5457;
  /*# t80_mcode.vhd:1586:33 */
  assign n5460 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1586:33 */
  assign n5461 = n5458 | n5460;
  /*# t80_mcode.vhd:1586:44 */
  assign n5463 = ir == 8'b00101001;
  /*# t80_mcode.vhd:1586:44 */
  assign n5464 = n5461 | n5463;
  /*# t80_mcode.vhd:1586:55 */
  assign n5466 = ir == 8'b00101010;
  /*# t80_mcode.vhd:1586:55 */
  assign n5467 = n5464 | n5466;
  /*# t80_mcode.vhd:1586:66 */
  assign n5469 = ir == 8'b00101011;
  /*# t80_mcode.vhd:1586:66 */
  assign n5470 = n5467 | n5469;
  /*# t80_mcode.vhd:1586:77 */
  assign n5472 = ir == 8'b00101100;
  /*# t80_mcode.vhd:1586:77 */
  assign n5473 = n5470 | n5472;
  /*# t80_mcode.vhd:1586:88 */
  assign n5475 = ir == 8'b00101101;
  /*# t80_mcode.vhd:1586:88 */
  assign n5476 = n5473 | n5475;
  /*# t80_mcode.vhd:1586:99 */
  assign n5478 = ir == 8'b00101110;
  /*# t80_mcode.vhd:1586:99 */
  assign n5479 = n5476 | n5478;
  /*# t80_mcode.vhd:1586:110 */
  assign n5481 = ir == 8'b00101111;
  /*# t80_mcode.vhd:1586:110 */
  assign n5482 = n5479 | n5481;
  /*# t80_mcode.vhd:1587:33 */
  assign n5484 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1587:33 */
  assign n5485 = n5482 | n5484;
  /*# t80_mcode.vhd:1587:44 */
  assign n5487 = ir == 8'b00110001;
  /*# t80_mcode.vhd:1587:44 */
  assign n5488 = n5485 | n5487;
  /*# t80_mcode.vhd:1587:55 */
  assign n5490 = ir == 8'b00110010;
  /*# t80_mcode.vhd:1587:55 */
  assign n5491 = n5488 | n5490;
  /*# t80_mcode.vhd:1587:66 */
  assign n5493 = ir == 8'b00110011;
  /*# t80_mcode.vhd:1587:66 */
  assign n5494 = n5491 | n5493;
  /*# t80_mcode.vhd:1587:77 */
  assign n5496 = ir == 8'b00110100;
  /*# t80_mcode.vhd:1587:77 */
  assign n5497 = n5494 | n5496;
  /*# t80_mcode.vhd:1587:88 */
  assign n5499 = ir == 8'b00110101;
  /*# t80_mcode.vhd:1587:88 */
  assign n5500 = n5497 | n5499;
  /*# t80_mcode.vhd:1587:99 */
  assign n5502 = ir == 8'b00110110;
  /*# t80_mcode.vhd:1587:99 */
  assign n5503 = n5500 | n5502;
  /*# t80_mcode.vhd:1587:110 */
  assign n5505 = ir == 8'b00110111;
  /*# t80_mcode.vhd:1587:110 */
  assign n5506 = n5503 | n5505;
  /*# t80_mcode.vhd:1588:33 */
  assign n5508 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1588:33 */
  assign n5509 = n5506 | n5508;
  /*# t80_mcode.vhd:1588:44 */
  assign n5511 = ir == 8'b00111001;
  /*# t80_mcode.vhd:1588:44 */
  assign n5512 = n5509 | n5511;
  /*# t80_mcode.vhd:1588:55 */
  assign n5514 = ir == 8'b00111010;
  /*# t80_mcode.vhd:1588:55 */
  assign n5515 = n5512 | n5514;
  /*# t80_mcode.vhd:1588:66 */
  assign n5517 = ir == 8'b00111011;
  /*# t80_mcode.vhd:1588:66 */
  assign n5518 = n5515 | n5517;
  /*# t80_mcode.vhd:1588:77 */
  assign n5520 = ir == 8'b00111100;
  /*# t80_mcode.vhd:1588:77 */
  assign n5521 = n5518 | n5520;
  /*# t80_mcode.vhd:1588:88 */
  assign n5523 = ir == 8'b00111101;
  /*# t80_mcode.vhd:1588:88 */
  assign n5524 = n5521 | n5523;
  /*# t80_mcode.vhd:1588:99 */
  assign n5526 = ir == 8'b00111110;
  /*# t80_mcode.vhd:1588:99 */
  assign n5527 = n5524 | n5526;
  /*# t80_mcode.vhd:1588:110 */
  assign n5529 = ir == 8'b00111111;
  /*# t80_mcode.vhd:1588:110 */
  assign n5530 = n5527 | n5529;
  /*# t80_mcode.vhd:1591:33 */
  assign n5532 = ir == 8'b10000000;
  /*# t80_mcode.vhd:1591:33 */
  assign n5533 = n5530 | n5532;
  /*# t80_mcode.vhd:1591:44 */
  assign n5535 = ir == 8'b10000001;
  /*# t80_mcode.vhd:1591:44 */
  assign n5536 = n5533 | n5535;
  /*# t80_mcode.vhd:1591:55 */
  assign n5538 = ir == 8'b10000010;
  /*# t80_mcode.vhd:1591:55 */
  assign n5539 = n5536 | n5538;
  /*# t80_mcode.vhd:1591:66 */
  assign n5541 = ir == 8'b10000011;
  /*# t80_mcode.vhd:1591:66 */
  assign n5542 = n5539 | n5541;
  /*# t80_mcode.vhd:1591:77 */
  assign n5544 = ir == 8'b10000100;
  /*# t80_mcode.vhd:1591:77 */
  assign n5545 = n5542 | n5544;
  /*# t80_mcode.vhd:1591:88 */
  assign n5547 = ir == 8'b10000101;
  /*# t80_mcode.vhd:1591:88 */
  assign n5548 = n5545 | n5547;
  /*# t80_mcode.vhd:1591:99 */
  assign n5550 = ir == 8'b10000110;
  /*# t80_mcode.vhd:1591:99 */
  assign n5551 = n5548 | n5550;
  /*# t80_mcode.vhd:1591:110 */
  assign n5553 = ir == 8'b10000111;
  /*# t80_mcode.vhd:1591:110 */
  assign n5554 = n5551 | n5553;
  /*# t80_mcode.vhd:1592:33 */
  assign n5556 = ir == 8'b10001000;
  /*# t80_mcode.vhd:1592:33 */
  assign n5557 = n5554 | n5556;
  /*# t80_mcode.vhd:1592:44 */
  assign n5559 = ir == 8'b10001001;
  /*# t80_mcode.vhd:1592:44 */
  assign n5560 = n5557 | n5559;
  /*# t80_mcode.vhd:1592:55 */
  assign n5562 = ir == 8'b10001010;
  /*# t80_mcode.vhd:1592:55 */
  assign n5563 = n5560 | n5562;
  /*# t80_mcode.vhd:1592:66 */
  assign n5565 = ir == 8'b10001011;
  /*# t80_mcode.vhd:1592:66 */
  assign n5566 = n5563 | n5565;
  /*# t80_mcode.vhd:1592:77 */
  assign n5568 = ir == 8'b10001100;
  /*# t80_mcode.vhd:1592:77 */
  assign n5569 = n5566 | n5568;
  /*# t80_mcode.vhd:1592:88 */
  assign n5571 = ir == 8'b10001101;
  /*# t80_mcode.vhd:1592:88 */
  assign n5572 = n5569 | n5571;
  /*# t80_mcode.vhd:1592:99 */
  assign n5574 = ir == 8'b10001110;
  /*# t80_mcode.vhd:1592:99 */
  assign n5575 = n5572 | n5574;
  /*# t80_mcode.vhd:1592:110 */
  assign n5577 = ir == 8'b10001111;
  /*# t80_mcode.vhd:1592:110 */
  assign n5578 = n5575 | n5577;
  /*# t80_mcode.vhd:1593:33 */
  assign n5580 = ir == 8'b10010000;
  /*# t80_mcode.vhd:1593:33 */
  assign n5581 = n5578 | n5580;
  /*# t80_mcode.vhd:1593:44 */
  assign n5583 = ir == 8'b10010001;
  /*# t80_mcode.vhd:1593:44 */
  assign n5584 = n5581 | n5583;
  /*# t80_mcode.vhd:1593:55 */
  assign n5586 = ir == 8'b10010010;
  /*# t80_mcode.vhd:1593:55 */
  assign n5587 = n5584 | n5586;
  /*# t80_mcode.vhd:1593:66 */
  assign n5589 = ir == 8'b10010011;
  /*# t80_mcode.vhd:1593:66 */
  assign n5590 = n5587 | n5589;
  /*# t80_mcode.vhd:1593:77 */
  assign n5592 = ir == 8'b10010100;
  /*# t80_mcode.vhd:1593:77 */
  assign n5593 = n5590 | n5592;
  /*# t80_mcode.vhd:1593:88 */
  assign n5595 = ir == 8'b10010101;
  /*# t80_mcode.vhd:1593:88 */
  assign n5596 = n5593 | n5595;
  /*# t80_mcode.vhd:1593:99 */
  assign n5598 = ir == 8'b10010110;
  /*# t80_mcode.vhd:1593:99 */
  assign n5599 = n5596 | n5598;
  /*# t80_mcode.vhd:1593:110 */
  assign n5601 = ir == 8'b10010111;
  /*# t80_mcode.vhd:1593:110 */
  assign n5602 = n5599 | n5601;
  /*# t80_mcode.vhd:1594:33 */
  assign n5604 = ir == 8'b10011000;
  /*# t80_mcode.vhd:1594:33 */
  assign n5605 = n5602 | n5604;
  /*# t80_mcode.vhd:1594:44 */
  assign n5607 = ir == 8'b10011001;
  /*# t80_mcode.vhd:1594:44 */
  assign n5608 = n5605 | n5607;
  /*# t80_mcode.vhd:1594:55 */
  assign n5610 = ir == 8'b10011010;
  /*# t80_mcode.vhd:1594:55 */
  assign n5611 = n5608 | n5610;
  /*# t80_mcode.vhd:1594:66 */
  assign n5613 = ir == 8'b10011011;
  /*# t80_mcode.vhd:1594:66 */
  assign n5614 = n5611 | n5613;
  /*# t80_mcode.vhd:1594:77 */
  assign n5616 = ir == 8'b10011100;
  /*# t80_mcode.vhd:1594:77 */
  assign n5617 = n5614 | n5616;
  /*# t80_mcode.vhd:1594:88 */
  assign n5619 = ir == 8'b10011101;
  /*# t80_mcode.vhd:1594:88 */
  assign n5620 = n5617 | n5619;
  /*# t80_mcode.vhd:1594:99 */
  assign n5622 = ir == 8'b10011110;
  /*# t80_mcode.vhd:1594:99 */
  assign n5623 = n5620 | n5622;
  /*# t80_mcode.vhd:1594:110 */
  assign n5625 = ir == 8'b10011111;
  /*# t80_mcode.vhd:1594:110 */
  assign n5626 = n5623 | n5625;
  /*# t80_mcode.vhd:1595:33 */
  assign n5628 = ir == 8'b10100100;
  /*# t80_mcode.vhd:1595:33 */
  assign n5629 = n5626 | n5628;
  /*# t80_mcode.vhd:1595:88 */
  assign n5631 = ir == 8'b10100101;
  /*# t80_mcode.vhd:1595:88 */
  assign n5632 = n5629 | n5631;
  /*# t80_mcode.vhd:1595:99 */
  assign n5634 = ir == 8'b10100110;
  /*# t80_mcode.vhd:1595:99 */
  assign n5635 = n5632 | n5634;
  /*# t80_mcode.vhd:1595:110 */
  assign n5637 = ir == 8'b10100111;
  /*# t80_mcode.vhd:1595:110 */
  assign n5638 = n5635 | n5637;
  /*# t80_mcode.vhd:1596:33 */
  assign n5640 = ir == 8'b10101100;
  /*# t80_mcode.vhd:1596:33 */
  assign n5641 = n5638 | n5640;
  /*# t80_mcode.vhd:1596:88 */
  assign n5643 = ir == 8'b10101101;
  /*# t80_mcode.vhd:1596:88 */
  assign n5644 = n5641 | n5643;
  /*# t80_mcode.vhd:1596:99 */
  assign n5646 = ir == 8'b10101110;
  /*# t80_mcode.vhd:1596:99 */
  assign n5647 = n5644 | n5646;
  /*# t80_mcode.vhd:1596:110 */
  assign n5649 = ir == 8'b10101111;
  /*# t80_mcode.vhd:1596:110 */
  assign n5650 = n5647 | n5649;
  /*# t80_mcode.vhd:1597:33 */
  assign n5652 = ir == 8'b10110100;
  /*# t80_mcode.vhd:1597:33 */
  assign n5653 = n5650 | n5652;
  /*# t80_mcode.vhd:1597:88 */
  assign n5655 = ir == 8'b10110101;
  /*# t80_mcode.vhd:1597:88 */
  assign n5656 = n5653 | n5655;
  /*# t80_mcode.vhd:1597:99 */
  assign n5658 = ir == 8'b10110110;
  /*# t80_mcode.vhd:1597:99 */
  assign n5659 = n5656 | n5658;
  /*# t80_mcode.vhd:1597:110 */
  assign n5661 = ir == 8'b10110111;
  /*# t80_mcode.vhd:1597:110 */
  assign n5662 = n5659 | n5661;
  /*# t80_mcode.vhd:1598:33 */
  assign n5664 = ir == 8'b10111100;
  /*# t80_mcode.vhd:1598:33 */
  assign n5665 = n5662 | n5664;
  /*# t80_mcode.vhd:1598:88 */
  assign n5667 = ir == 8'b10111101;
  /*# t80_mcode.vhd:1598:88 */
  assign n5668 = n5665 | n5667;
  /*# t80_mcode.vhd:1598:99 */
  assign n5670 = ir == 8'b10111110;
  /*# t80_mcode.vhd:1598:99 */
  assign n5671 = n5668 | n5670;
  /*# t80_mcode.vhd:1598:110 */
  assign n5673 = ir == 8'b10111111;
  /*# t80_mcode.vhd:1598:110 */
  assign n5674 = n5671 | n5673;
  /*# t80_mcode.vhd:1599:33 */
  assign n5676 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1599:33 */
  assign n5677 = n5674 | n5676;
  /*# t80_mcode.vhd:1599:44 */
  assign n5679 = ir == 8'b11000010;
  /*# t80_mcode.vhd:1599:44 */
  assign n5680 = n5677 | n5679;
  /*# t80_mcode.vhd:1599:66 */
  assign n5682 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1599:66 */
  assign n5683 = n5680 | n5682;
  /*# t80_mcode.vhd:1599:88 */
  assign n5685 = ir == 8'b11000101;
  /*# t80_mcode.vhd:1599:88 */
  assign n5686 = n5683 | n5685;
  /*# t80_mcode.vhd:1599:99 */
  assign n5688 = ir == 8'b11000110;
  /*# t80_mcode.vhd:1599:99 */
  assign n5689 = n5686 | n5688;
  /*# t80_mcode.vhd:1599:110 */
  assign n5691 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1599:110 */
  assign n5692 = n5689 | n5691;
  /*# t80_mcode.vhd:1600:33 */
  assign n5694 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1600:33 */
  assign n5695 = n5692 | n5694;
  /*# t80_mcode.vhd:1600:44 */
  assign n5697 = ir == 8'b11001010;
  /*# t80_mcode.vhd:1600:44 */
  assign n5698 = n5695 | n5697;
  /*# t80_mcode.vhd:1600:66 */
  assign n5700 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1600:66 */
  assign n5701 = n5698 | n5700;
  /*# t80_mcode.vhd:1600:77 */
  assign n5703 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1600:77 */
  assign n5704 = n5701 | n5703;
  /*# t80_mcode.vhd:1600:88 */
  assign n5706 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1600:88 */
  assign n5707 = n5704 | n5706;
  /*# t80_mcode.vhd:1600:99 */
  assign n5709 = ir == 8'b11001110;
  /*# t80_mcode.vhd:1600:99 */
  assign n5710 = n5707 | n5709;
  /*# t80_mcode.vhd:1600:110 */
  assign n5712 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1600:110 */
  assign n5713 = n5710 | n5712;
  /*# t80_mcode.vhd:1601:33 */
  assign n5715 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1601:33 */
  assign n5716 = n5713 | n5715;
  /*# t80_mcode.vhd:1601:44 */
  assign n5718 = ir == 8'b11010010;
  /*# t80_mcode.vhd:1601:44 */
  assign n5719 = n5716 | n5718;
  /*# t80_mcode.vhd:1601:66 */
  assign n5721 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1601:66 */
  assign n5722 = n5719 | n5721;
  /*# t80_mcode.vhd:1601:77 */
  assign n5724 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1601:77 */
  assign n5725 = n5722 | n5724;
  /*# t80_mcode.vhd:1601:88 */
  assign n5727 = ir == 8'b11010101;
  /*# t80_mcode.vhd:1601:88 */
  assign n5728 = n5725 | n5727;
  /*# t80_mcode.vhd:1601:99 */
  assign n5730 = ir == 8'b11010110;
  /*# t80_mcode.vhd:1601:99 */
  assign n5731 = n5728 | n5730;
  /*# t80_mcode.vhd:1601:110 */
  assign n5733 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1601:110 */
  assign n5734 = n5731 | n5733;
  /*# t80_mcode.vhd:1602:33 */
  assign n5736 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1602:33 */
  assign n5737 = n5734 | n5736;
  /*# t80_mcode.vhd:1602:44 */
  assign n5739 = ir == 8'b11011010;
  /*# t80_mcode.vhd:1602:44 */
  assign n5740 = n5737 | n5739;
  /*# t80_mcode.vhd:1602:66 */
  assign n5742 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1602:66 */
  assign n5743 = n5740 | n5742;
  /*# t80_mcode.vhd:1602:77 */
  assign n5745 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1602:77 */
  assign n5746 = n5743 | n5745;
  /*# t80_mcode.vhd:1602:88 */
  assign n5748 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1602:88 */
  assign n5749 = n5746 | n5748;
  /*# t80_mcode.vhd:1602:99 */
  assign n5751 = ir == 8'b11011110;
  /*# t80_mcode.vhd:1602:99 */
  assign n5752 = n5749 | n5751;
  /*# t80_mcode.vhd:1602:110 */
  assign n5754 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1602:110 */
  assign n5755 = n5752 | n5754;
  /*# t80_mcode.vhd:1603:33 */
  assign n5757 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1603:33 */
  assign n5758 = n5755 | n5757;
  /*# t80_mcode.vhd:1603:44 */
  assign n5760 = ir == 8'b11100001;
  /*# t80_mcode.vhd:1603:44 */
  assign n5761 = n5758 | n5760;
  /*# t80_mcode.vhd:1603:55 */
  assign n5763 = ir == 8'b11100010;
  /*# t80_mcode.vhd:1603:55 */
  assign n5764 = n5761 | n5763;
  /*# t80_mcode.vhd:1603:66 */
  assign n5766 = ir == 8'b11100011;
  /*# t80_mcode.vhd:1603:66 */
  assign n5767 = n5764 | n5766;
  /*# t80_mcode.vhd:1603:77 */
  assign n5769 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1603:77 */
  assign n5770 = n5767 | n5769;
  /*# t80_mcode.vhd:1603:88 */
  assign n5772 = ir == 8'b11100101;
  /*# t80_mcode.vhd:1603:88 */
  assign n5773 = n5770 | n5772;
  /*# t80_mcode.vhd:1603:99 */
  assign n5775 = ir == 8'b11100110;
  /*# t80_mcode.vhd:1603:99 */
  assign n5776 = n5773 | n5775;
  /*# t80_mcode.vhd:1603:110 */
  assign n5778 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1603:110 */
  assign n5779 = n5776 | n5778;
  /*# t80_mcode.vhd:1604:33 */
  assign n5781 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1604:33 */
  assign n5782 = n5779 | n5781;
  /*# t80_mcode.vhd:1604:44 */
  assign n5784 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1604:44 */
  assign n5785 = n5782 | n5784;
  /*# t80_mcode.vhd:1604:55 */
  assign n5787 = ir == 8'b11101010;
  /*# t80_mcode.vhd:1604:55 */
  assign n5788 = n5785 | n5787;
  /*# t80_mcode.vhd:1604:66 */
  assign n5790 = ir == 8'b11101011;
  /*# t80_mcode.vhd:1604:66 */
  assign n5791 = n5788 | n5790;
  /*# t80_mcode.vhd:1604:77 */
  assign n5793 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1604:77 */
  assign n5794 = n5791 | n5793;
  /*# t80_mcode.vhd:1604:88 */
  assign n5796 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1604:88 */
  assign n5797 = n5794 | n5796;
  /*# t80_mcode.vhd:1604:99 */
  assign n5799 = ir == 8'b11101110;
  /*# t80_mcode.vhd:1604:99 */
  assign n5800 = n5797 | n5799;
  /*# t80_mcode.vhd:1604:110 */
  assign n5802 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1604:110 */
  assign n5803 = n5800 | n5802;
  /*# t80_mcode.vhd:1605:33 */
  assign n5805 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1605:33 */
  assign n5806 = n5803 | n5805;
  /*# t80_mcode.vhd:1605:44 */
  assign n5808 = ir == 8'b11110001;
  /*# t80_mcode.vhd:1605:44 */
  assign n5809 = n5806 | n5808;
  /*# t80_mcode.vhd:1605:55 */
  assign n5811 = ir == 8'b11110010;
  /*# t80_mcode.vhd:1605:55 */
  assign n5812 = n5809 | n5811;
  /*# t80_mcode.vhd:1605:66 */
  assign n5814 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1605:66 */
  assign n5815 = n5812 | n5814;
  /*# t80_mcode.vhd:1605:88 */
  assign n5817 = ir == 8'b11110101;
  /*# t80_mcode.vhd:1605:88 */
  assign n5818 = n5815 | n5817;
  /*# t80_mcode.vhd:1605:99 */
  assign n5820 = ir == 8'b11110110;
  /*# t80_mcode.vhd:1605:99 */
  assign n5821 = n5818 | n5820;
  /*# t80_mcode.vhd:1605:110 */
  assign n5823 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1605:110 */
  assign n5824 = n5821 | n5823;
  /*# t80_mcode.vhd:1606:33 */
  assign n5826 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1606:33 */
  assign n5827 = n5824 | n5826;
  /*# t80_mcode.vhd:1606:44 */
  assign n5829 = ir == 8'b11111001;
  /*# t80_mcode.vhd:1606:44 */
  assign n5830 = n5827 | n5829;
  /*# t80_mcode.vhd:1606:55 */
  assign n5832 = ir == 8'b11111010;
  /*# t80_mcode.vhd:1606:55 */
  assign n5833 = n5830 | n5832;
  /*# t80_mcode.vhd:1606:66 */
  assign n5835 = ir == 8'b11111011;
  /*# t80_mcode.vhd:1606:66 */
  assign n5836 = n5833 | n5835;
  /*# t80_mcode.vhd:1606:77 */
  assign n5838 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1606:77 */
  assign n5839 = n5836 | n5838;
  /*# t80_mcode.vhd:1606:88 */
  assign n5841 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1606:88 */
  assign n5842 = n5839 | n5841;
  /*# t80_mcode.vhd:1606:99 */
  assign n5844 = ir == 8'b11111110;
  /*# t80_mcode.vhd:1606:99 */
  assign n5845 = n5842 | n5844;
  /*# t80_mcode.vhd:1606:110 */
  assign n5847 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1606:110 */
  assign n5848 = n5845 | n5847;
  /*# t80_mcode.vhd:1608:25 */
  assign n5850 = ir == 8'b01110111;
  /*# t80_mcode.vhd:1608:40 */
  assign n5852 = ir == 8'b01111111;
  /*# t80_mcode.vhd:1608:40 */
  assign n5853 = n5850 | n5852;
  /*# t80_mcode.vhd:1612:25 */
  assign n5855 = ir == 8'b01010111;
  /*# t80_mcode.vhd:1616:25 */
  assign n5857 = ir == 8'b01011111;
  /*# t80_mcode.vhd:1620:25 */
  assign n5859 = ir == 8'b01000111;
  /*# t80_mcode.vhd:1624:25 */
  assign n5861 = ir == 8'b01001111;
  /*# t80_mcode.vhd:1632:38 */
  assign n5862 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1633:33 */
  assign n5864 = n5862 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1636:33 */
  assign n5866 = n5862 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1642:46 */
  assign n5867 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1642:59 */
  assign n5869 = n5867 == 2'b11;
  /*# t80_mcode.vhd:1645:78 */
  assign n5870 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1642:41 */
  assign n5872 = {n5870, 1'b1};
  /*# t80_mcode.vhd:1642:41 */
  assign n5874 = n5869 ? 3'b000 : n5872;
  /*# t80_mcode.vhd:1642:41 */
  assign n5877 = n5869 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1640:33 */
  assign n5879 = n5862 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1652:46 */
  assign n5880 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1652:59 */
  assign n5882 = n5880 == 2'b11;
  /*# t80_mcode.vhd:1655:78 */
  assign n5883 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1652:41 */
  assign n5885 = {n5883, 1'b0};
  /*# t80_mcode.vhd:1652:41 */
  assign n5887 = n5882 ? 3'b001 : n5885;
  /*# t80_mcode.vhd:1652:41 */
  assign n5890 = n5882 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1650:33 */
  assign n5892 = n5862 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1632:33 */
  assign n5893 = {n5892, n5879, n5866, n5864};
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5893)
      4'b1000: n5897 = 1'b0;
      4'b0100: n5897 = 1'b0;
      4'b0010: n5897 = 1'b1;
      4'b0001: n5897 = 1'b1;
      default: n5897 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5893)
      4'b1000: n5900 = 1'b0;
      4'b0100: n5900 = 1'b1;
      4'b0010: n5900 = 1'b0;
      4'b0001: n5900 = 1'b0;
      default: n5900 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5893)
      4'b1000: n5904 = 1'b1;
      4'b0100: n5904 = 1'b1;
      4'b0010: n5904 = 1'b0;
      4'b0001: n5904 = 1'b0;
      default: n5904 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5893)
      4'b1000: n5906 = n5887;
      4'b0100: n5906 = n5874;
      4'b0010: n5906 = 3'b000;
      4'b0001: n5906 = 3'b000;
      default: n5906 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5893)
      4'b1000: n5908 = n5890;
      4'b0100: n5908 = n5877;
      4'b0010: n5908 = 1'b0;
      4'b0001: n5908 = 1'b0;
      default: n5908 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5893)
      4'b1000: n5912 = 3'b111;
      4'b0100: n5912 = 3'b110;
      4'b0010: n5912 = 3'b110;
      4'b0001: n5912 = 3'b111;
      default: n5912 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5893)
      4'b1000: n5915 = 1'b0;
      4'b0100: n5915 = 1'b0;
      4'b0010: n5915 = 1'b0;
      4'b0001: n5915 = 1'b1;
      default: n5915 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5893)
      4'b1000: n5918 = 1'b0;
      4'b0100: n5918 = 1'b0;
      4'b0010: n5918 = 1'b1;
      4'b0001: n5918 = 1'b0;
      default: n5918 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:25 */
  assign n5920 = ir == 8'b01001011;
  /*# t80_mcode.vhd:1629:40 */
  assign n5922 = ir == 8'b01011011;
  /*# t80_mcode.vhd:1629:40 */
  assign n5923 = n5920 | n5922;
  /*# t80_mcode.vhd:1629:51 */
  assign n5925 = ir == 8'b01101011;
  /*# t80_mcode.vhd:1629:51 */
  assign n5926 = n5923 | n5925;
  /*# t80_mcode.vhd:1629:62 */
  assign n5928 = ir == 8'b01111011;
  /*# t80_mcode.vhd:1629:62 */
  assign n5929 = n5926 | n5928;
  /*# t80_mcode.vhd:1663:38 */
  assign n5930 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1664:33 */
  assign n5932 = n5930 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1671:46 */
  assign n5933 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1671:59 */
  assign n5935 = n5933 == 2'b11;
  /*# t80_mcode.vhd:1674:78 */
  assign n5936 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1671:41 */
  assign n5939 = {1'b0, n5936, 1'b1};
  /*# t80_mcode.vhd:1671:41 */
  assign n5941 = n5935 ? 4'b1000 : n5939;
  /*# t80_mcode.vhd:1667:33 */
  assign n5943 = n5930 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1682:46 */
  assign n5944 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1682:59 */
  assign n5946 = n5944 == 2'b11;
  /*# t80_mcode.vhd:1685:78 */
  assign n5947 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1682:41 */
  assign n5950 = {1'b0, n5947, 1'b0};
  /*# t80_mcode.vhd:1682:41 */
  assign n5952 = n5946 ? 4'b1001 : n5950;
  /*# t80_mcode.vhd:1678:33 */
  assign n5954 = n5930 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1689:33 */
  assign n5956 = n5930 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1663:33 */
  assign n5957 = {n5956, n5954, n5943, n5932};
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5957)
      4'b1000: n5961 = 1'b0;
      4'b0100: n5961 = 1'b0;
      4'b0010: n5961 = 1'b1;
      4'b0001: n5961 = 1'b1;
      default: n5961 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5957)
      4'b1000: n5964 = 1'b0;
      4'b0100: n5964 = 1'b1;
      4'b0010: n5964 = 1'b0;
      4'b0001: n5964 = 1'b0;
      default: n5964 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5957)
      4'b1000: n5966 = 4'b0000;
      4'b0100: n5966 = n5952;
      4'b0010: n5966 = n5941;
      4'b0001: n5966 = 4'b0000;
      default: n5966 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5957)
      4'b1000: n5970 = 3'b111;
      4'b0100: n5970 = 3'b110;
      4'b0010: n5970 = 3'b110;
      4'b0001: n5970 = 3'b111;
      default: n5970 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5957)
      4'b1000: n5973 = 1'b0;
      4'b0100: n5973 = 1'b0;
      4'b0010: n5973 = 1'b0;
      4'b0001: n5973 = 1'b1;
      default: n5973 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5957)
      4'b1000: n5976 = 1'b0;
      4'b0100: n5976 = 1'b0;
      4'b0010: n5976 = 1'b1;
      4'b0001: n5976 = 1'b0;
      default: n5976 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5957)
      4'b1000: n5980 = 1'b1;
      4'b0100: n5980 = 1'b1;
      4'b0010: n5980 = 1'b0;
      4'b0001: n5980 = 1'b0;
      default: n5980 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:25 */
  assign n5982 = ir == 8'b01000011;
  /*# t80_mcode.vhd:1660:40 */
  assign n5984 = ir == 8'b01010011;
  /*# t80_mcode.vhd:1660:40 */
  assign n5985 = n5982 | n5984;
  /*# t80_mcode.vhd:1660:51 */
  assign n5987 = ir == 8'b01100011;
  /*# t80_mcode.vhd:1660:51 */
  assign n5988 = n5985 | n5987;
  /*# t80_mcode.vhd:1660:62 */
  assign n5990 = ir == 8'b01110011;
  /*# t80_mcode.vhd:1660:62 */
  assign n5991 = n5988 | n5990;
  /*# t80_mcode.vhd:1696:38 */
  assign n5992 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1697:33 */
  assign n5994 = n5992 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1705:46 */
  assign n5996 = ir[3]; // extract
  /*# t80_mcode.vhd:1705:50 */
  assign n5997 = ~n5996;
  /*# t80_mcode.vhd:1705:41 */
  assign n6000 = n5997 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1700:33 */
  assign n6002 = n5992 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1714:46 */
  assign n6003 = ir[3]; // extract
  /*# t80_mcode.vhd:1714:50 */
  assign n6004 = ~n6003;
  /*# t80_mcode.vhd:1714:41 */
  assign n6007 = n6004 ? 4'b0101 : 4'b1101;
  /*# t80_mcode.vhd:1710:33 */
  assign n6009 = n5992 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1719:33 */
  assign n6011 = n5992 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1696:33 */
  assign n6012 = {n6011, n6009, n6002, n5994};
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6012)
      4'b1000: n6015 = 3'b101;
      4'b0100: n6015 = 3'b101;
      4'b0010: n6015 = n2048;
      4'b0001: n6015 = n2048;
      default: n6015 = n2048;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6012)
      4'b1000: n6018 = 4'b0000;
      4'b0100: n6018 = n6007;
      4'b0010: n6018 = n6000;
      4'b0001: n6018 = 4'b1100;
      default: n6018 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6012)
      4'b1000: n6020 = 3'b000;
      4'b0100: n6020 = 3'b000;
      4'b0010: n6020 = 3'b111;
      4'b0001: n6020 = 3'b000;
      default: n6020 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6012)
      4'b1000: n6023 = 4'b0000;
      4'b0100: n6023 = 4'b0000;
      4'b0010: n6023 = 4'b0110;
      4'b0001: n6023 = 4'b0000;
      default: n6023 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6012)
      4'b1000: n6025 = n2051;
      4'b0100: n6025 = n2051;
      4'b0010: n6025 = 4'b0000;
      4'b0001: n6025 = n2051;
      default: n6025 = n2051;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6012)
      4'b1000: n6029 = 3'b111;
      4'b0100: n6029 = 3'b111;
      4'b0010: n6029 = 3'b001;
      4'b0001: n6029 = 3'b010;
      default: n6029 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6012)
      4'b1000: n6032 = 1'b0;
      4'b0100: n6032 = 1'b1;
      4'b0010: n6032 = 1'b0;
      4'b0001: n6032 = 1'b0;
      default: n6032 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6012)
      4'b1000: n6035 = 1'b1;
      4'b0100: n6035 = 1'b0;
      4'b0010: n6035 = 1'b0;
      4'b0001: n6035 = 1'b0;
      default: n6035 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6012)
      4'b1000: n6038 = 1'b0;
      4'b0100: n6038 = 1'b1;
      4'b0010: n6038 = 1'b0;
      4'b0001: n6038 = 1'b0;
      default: n6038 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1693:25 */
  assign n6040 = ir == 8'b10100000;
  /*# t80_mcode.vhd:1693:41 */
  assign n6042 = ir == 8'b10101000;
  /*# t80_mcode.vhd:1693:41 */
  assign n6043 = n6040 | n6042;
  /*# t80_mcode.vhd:1693:54 */
  assign n6045 = ir == 8'b10110000;
  /*# t80_mcode.vhd:1693:54 */
  assign n6046 = n6043 | n6045;
  /*# t80_mcode.vhd:1693:67 */
  assign n6048 = ir == 8'b10111000;
  /*# t80_mcode.vhd:1693:67 */
  assign n6049 = n6046 | n6048;
  /*# t80_mcode.vhd:1727:38 */
  assign n6050 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1728:33 */
  assign n6052 = n6050 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1737:46 */
  assign n6054 = ir[3]; // extract
  /*# t80_mcode.vhd:1737:50 */
  assign n6055 = ~n6054;
  /*# t80_mcode.vhd:1737:41 */
  assign n6058 = n6055 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1731:33 */
  assign n6060 = n6050 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1742:33 */
  assign n6062 = n6050 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1746:33 */
  assign n6064 = n6050 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1727:33 */
  assign n6065 = {n6064, n6062, n6060, n6052};
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6065)
      4'b1000: n6068 = 3'b101;
      4'b0100: n6068 = 3'b101;
      4'b0010: n6068 = n2048;
      4'b0001: n6068 = n2048;
      default: n6068 = n2048;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6065)
      4'b1000: n6071 = 4'b0000;
      4'b0100: n6071 = 4'b0000;
      4'b0010: n6071 = n6058;
      4'b0001: n6071 = 4'b1100;
      default: n6071 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6065)
      4'b1000: n6073 = 3'b000;
      4'b0100: n6073 = 3'b000;
      4'b0010: n6073 = 3'b111;
      4'b0001: n6073 = 3'b000;
      default: n6073 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6065)
      4'b1000: n6076 = 4'b0000;
      4'b0100: n6076 = 4'b0000;
      4'b0010: n6076 = 4'b0110;
      4'b0001: n6076 = 4'b0000;
      default: n6076 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6065)
      4'b1000: n6078 = n2051;
      4'b0100: n6078 = n2051;
      4'b0010: n6078 = 4'b0111;
      4'b0001: n6078 = n2051;
      default: n6078 = n2051;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6065)
      4'b1000: n6081 = 1'b0;
      4'b0100: n6081 = 1'b0;
      4'b0010: n6081 = 1'b1;
      4'b0001: n6081 = 1'b0;
      default: n6081 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6065)
      4'b1000: n6084 = 1'b0;
      4'b0100: n6084 = 1'b0;
      4'b0010: n6084 = 1'b1;
      4'b0001: n6084 = 1'b0;
      default: n6084 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6065)
      4'b1000: n6087 = 3'b111;
      4'b0100: n6087 = 3'b111;
      4'b0010: n6087 = 3'b111;
      4'b0001: n6087 = 3'b010;
      default: n6087 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6065)
      4'b1000: n6090 = 1'b0;
      4'b0100: n6090 = 1'b1;
      4'b0010: n6090 = 1'b0;
      4'b0001: n6090 = 1'b0;
      default: n6090 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6065)
      4'b1000: n6094 = 1'b1;
      4'b0100: n6094 = 1'b1;
      4'b0010: n6094 = 1'b0;
      4'b0001: n6094 = 1'b0;
      default: n6094 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1724:25 */
  assign n6096 = ir == 8'b10100001;
  /*# t80_mcode.vhd:1724:41 */
  assign n6098 = ir == 8'b10101001;
  /*# t80_mcode.vhd:1724:41 */
  assign n6099 = n6096 | n6098;
  /*# t80_mcode.vhd:1724:54 */
  assign n6101 = ir == 8'b10110001;
  /*# t80_mcode.vhd:1724:54 */
  assign n6102 = n6099 | n6101;
  /*# t80_mcode.vhd:1724:67 */
  assign n6104 = ir == 8'b10111001;
  /*# t80_mcode.vhd:1724:67 */
  assign n6105 = n6102 | n6104;
  /*# t80_mcode.vhd:1751:25 */
  assign n6107 = ir == 8'b01000100;
  /*# t80_mcode.vhd:1751:40 */
  assign n6109 = ir == 8'b01001100;
  /*# t80_mcode.vhd:1751:40 */
  assign n6110 = n6107 | n6109;
  /*# t80_mcode.vhd:1751:51 */
  assign n6112 = ir == 8'b01010100;
  /*# t80_mcode.vhd:1751:51 */
  assign n6113 = n6110 | n6112;
  /*# t80_mcode.vhd:1751:62 */
  assign n6115 = ir == 8'b01011100;
  /*# t80_mcode.vhd:1751:62 */
  assign n6116 = n6113 | n6115;
  /*# t80_mcode.vhd:1751:73 */
  assign n6118 = ir == 8'b01100100;
  /*# t80_mcode.vhd:1751:73 */
  assign n6119 = n6116 | n6118;
  /*# t80_mcode.vhd:1751:84 */
  assign n6121 = ir == 8'b01101100;
  /*# t80_mcode.vhd:1751:84 */
  assign n6122 = n6119 | n6121;
  /*# t80_mcode.vhd:1751:95 */
  assign n6124 = ir == 8'b01110100;
  /*# t80_mcode.vhd:1751:95 */
  assign n6125 = n6122 | n6124;
  /*# t80_mcode.vhd:1751:106 */
  assign n6127 = ir == 8'b01111100;
  /*# t80_mcode.vhd:1751:106 */
  assign n6128 = n6125 | n6127;
  /*# t80_mcode.vhd:1758:25 */
  assign n6130 = ir == 8'b01000110;
  /*# t80_mcode.vhd:1758:40 */
  assign n6132 = ir == 8'b01001110;
  /*# t80_mcode.vhd:1758:40 */
  assign n6133 = n6130 | n6132;
  /*# t80_mcode.vhd:1758:51 */
  assign n6135 = ir == 8'b01100110;
  /*# t80_mcode.vhd:1758:51 */
  assign n6136 = n6133 | n6135;
  /*# t80_mcode.vhd:1758:62 */
  assign n6138 = ir == 8'b01101110;
  /*# t80_mcode.vhd:1758:62 */
  assign n6139 = n6136 | n6138;
  /*# t80_mcode.vhd:1761:25 */
  assign n6141 = ir == 8'b01010110;
  /*# t80_mcode.vhd:1761:40 */
  assign n6143 = ir == 8'b01110110;
  /*# t80_mcode.vhd:1761:40 */
  assign n6144 = n6141 | n6143;
  /*# t80_mcode.vhd:1764:25 */
  assign n6146 = ir == 8'b01011110;
  /*# t80_mcode.vhd:1764:40 */
  assign n6148 = ir == 8'b01111110;
  /*# t80_mcode.vhd:1764:40 */
  assign n6149 = n6146 | n6148;
  /*# t80_mcode.vhd:1771:38 */
  assign n6150 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1778:68 */
  assign n6152 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1778:46 */
  assign n6153 = {29'b0, n6152};  // uext
  /*# t80_mcode.vhd:1780:78 */
  assign n6154 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1779:41 */
  assign n6157 = n6153 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1779:47 */
  assign n6159 = n6153 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1779:47 */
  assign n6160 = n6157 | n6159;
  /*# t80_mcode.vhd:1779:49 */
  assign n6162 = n6153 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1779:49 */
  assign n6163 = n6160 | n6162;
  /*# t80_mcode.vhd:1778:41 */
  always @*
    case (n6163)
      1'b1: n6165 = 1'b1;
      default: n6165 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1778:41 */
  always @*
    case (n6163)
      1'b1: n6167 = n6154;
      default: n6167 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1778:41 */
  always @*
    case (n6163)
      1'b1: n6170 = 1'b0;
      default: n6170 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1772:33 */
  assign n6172 = n6150 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1793:68 */
  assign n6174 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1793:46 */
  assign n6175 = {29'b0, n6174};  // uext
  /*# t80_mcode.vhd:1795:78 */
  assign n6176 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1794:41 */
  assign n6179 = n6175 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1794:47 */
  assign n6181 = n6175 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1794:47 */
  assign n6182 = n6179 | n6181;
  /*# t80_mcode.vhd:1794:49 */
  assign n6184 = n6175 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1794:49 */
  assign n6185 = n6182 | n6184;
  /*# t80_mcode.vhd:1793:41 */
  always @*
    case (n6185)
      1'b1: n6187 = 1'b0;
      default: n6187 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1793:41 */
  always @*
    case (n6185)
      1'b1: n6189 = n6176;
      default: n6189 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1793:41 */
  always @*
    case (n6185)
      1'b1: n6192 = 1'b0;
      default: n6192 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1787:33 */
  assign n6194 = n6150 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1771:33 */
  assign n6195 = {n6194, n6172};
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6195)
      2'b10: n6197 = n2048;
      2'b01: n6197 = 3'b100;
      default: n6197 = n2048;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6195)
      2'b10: n6201 = 1'b1;
      2'b01: n6201 = 1'b1;
      default: n6201 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6195)
      2'b10: n6203 = 3'b100;
      2'b01: n6203 = 3'b101;
      default: n6203 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6195)
      2'b10: n6205 = n6187;
      2'b01: n6205 = n6165;
      default: n6205 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6195)
      2'b10: n6207 = n6189;
      2'b01: n6207 = n6167;
      default: n6207 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6195)
      2'b10: n6209 = n6192;
      2'b01: n6209 = n6170;
      default: n6209 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6195)
      2'b10: n6212 = 4'b0001;
      2'b01: n6212 = 4'b0001;
      default: n6212 = n2051;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6195)
      2'b10: n6216 = 1'b1;
      2'b01: n6216 = 1'b1;
      default: n6216 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6195)
      2'b10: n6219 = 2'b00;
      2'b01: n6219 = 2'b11;
      default: n6219 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6195)
      2'b10: n6223 = 1'b1;
      2'b01: n6223 = 1'b1;
      default: n6223 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:25 */
  assign n6225 = ir == 8'b01001010;
  /*# t80_mcode.vhd:1768:40 */
  assign n6227 = ir == 8'b01011010;
  /*# t80_mcode.vhd:1768:40 */
  assign n6228 = n6225 | n6227;
  /*# t80_mcode.vhd:1768:51 */
  assign n6230 = ir == 8'b01101010;
  /*# t80_mcode.vhd:1768:51 */
  assign n6231 = n6228 | n6230;
  /*# t80_mcode.vhd:1768:62 */
  assign n6233 = ir == 8'b01111010;
  /*# t80_mcode.vhd:1768:62 */
  assign n6234 = n6231 | n6233;
  /*# t80_mcode.vhd:1805:38 */
  assign n6235 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1812:68 */
  assign n6237 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1812:46 */
  assign n6238 = {29'b0, n6237};  // uext
  /*# t80_mcode.vhd:1814:78 */
  assign n6239 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1813:41 */
  assign n6242 = n6238 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1813:47 */
  assign n6244 = n6238 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1813:47 */
  assign n6245 = n6242 | n6244;
  /*# t80_mcode.vhd:1813:49 */
  assign n6247 = n6238 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1813:49 */
  assign n6248 = n6245 | n6247;
  /*# t80_mcode.vhd:1812:41 */
  always @*
    case (n6248)
      1'b1: n6250 = 1'b1;
      default: n6250 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1812:41 */
  always @*
    case (n6248)
      1'b1: n6252 = n6239;
      default: n6252 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1812:41 */
  always @*
    case (n6248)
      1'b1: n6255 = 1'b0;
      default: n6255 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1806:33 */
  assign n6257 = n6235 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1827:68 */
  assign n6259 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1827:46 */
  assign n6260 = {29'b0, n6259};  // uext
  /*# t80_mcode.vhd:1829:78 */
  assign n6261 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1828:41 */
  assign n6263 = n6260 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1828:47 */
  assign n6265 = n6260 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1828:47 */
  assign n6266 = n6263 | n6265;
  /*# t80_mcode.vhd:1828:49 */
  assign n6268 = n6260 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1828:49 */
  assign n6269 = n6266 | n6268;
  /*# t80_mcode.vhd:1827:41 */
  always @*
    case (n6269)
      1'b1: n6272 = 1'b0;
      default: n6272 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1827:41 */
  always @*
    case (n6269)
      1'b1: n6274 = n6261;
      default: n6274 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1827:41 */
  always @*
    case (n6269)
      1'b1: n6277 = 1'b0;
      default: n6277 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1821:33 */
  assign n6279 = n6235 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1805:33 */
  assign n6280 = {n6279, n6257};
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6280)
      2'b10: n6282 = n2048;
      2'b01: n6282 = 3'b100;
      default: n6282 = n2048;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6280)
      2'b10: n6286 = 1'b1;
      2'b01: n6286 = 1'b1;
      default: n6286 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6280)
      2'b10: n6288 = 3'b100;
      2'b01: n6288 = 3'b101;
      default: n6288 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6280)
      2'b10: n6290 = n6272;
      2'b01: n6290 = n6250;
      default: n6290 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6280)
      2'b10: n6292 = n6274;
      2'b01: n6292 = n6252;
      default: n6292 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6280)
      2'b10: n6294 = n6277;
      2'b01: n6294 = n6255;
      default: n6294 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6280)
      2'b10: n6297 = 4'b0011;
      2'b01: n6297 = 4'b0011;
      default: n6297 = n2051;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6280)
      2'b10: n6301 = 1'b1;
      2'b01: n6301 = 1'b1;
      default: n6301 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6280)
      2'b10: n6304 = 2'b00;
      2'b01: n6304 = 2'b11;
      default: n6304 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6280)
      2'b10: n6308 = 1'b1;
      2'b01: n6308 = 1'b1;
      default: n6308 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:25 */
  assign n6310 = ir == 8'b01000010;
  /*# t80_mcode.vhd:1802:40 */
  assign n6312 = ir == 8'b01010010;
  /*# t80_mcode.vhd:1802:40 */
  assign n6313 = n6310 | n6312;
  /*# t80_mcode.vhd:1802:51 */
  assign n6315 = ir == 8'b01100010;
  /*# t80_mcode.vhd:1802:51 */
  assign n6316 = n6313 | n6315;
  /*# t80_mcode.vhd:1802:62 */
  assign n6318 = ir == 8'b01110010;
  /*# t80_mcode.vhd:1802:62 */
  assign n6319 = n6316 | n6318;
  /*# t80_mcode.vhd:1838:38 */
  assign n6320 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1839:33 */
  assign n6322 = n6320 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1842:33 */
  assign n6326 = n6320 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1848:33 */
  assign n6328 = n6320 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1853:33 */
  assign n6330 = n6320 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1838:33 */
  assign n6331 = {n6330, n6328, n6326, n6322};
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6333 = n2048;
      4'b0100: n6333 = 3'b100;
      4'b0010: n6333 = n2048;
      4'b0001: n6333 = n2048;
      default: n6333 = n2048;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6336 = 1'b0;
      4'b0100: n6336 = 1'b0;
      4'b0010: n6336 = 1'b1;
      4'b0001: n6336 = 1'b0;
      default: n6336 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6338 = 3'b000;
      4'b0100: n6338 = 3'b000;
      4'b0010: n6338 = 3'b111;
      4'b0001: n6338 = 3'b000;
      default: n6338 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6340 = 3'b000;
      4'b0100: n6340 = 3'b000;
      4'b0010: n6340 = 3'b110;
      4'b0001: n6340 = 3'b000;
      default: n6340 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6342 = n2051;
      4'b0100: n6342 = n2051;
      4'b0010: n6342 = 4'b1101;
      4'b0001: n6342 = n2051;
      default: n6342 = n2051;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6345 = 1'b0;
      4'b0100: n6345 = 1'b0;
      4'b0010: n6345 = 1'b1;
      4'b0001: n6345 = 1'b0;
      default: n6345 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6349 = 3'b111;
      4'b0100: n6349 = 3'b010;
      4'b0010: n6349 = 3'b111;
      4'b0001: n6349 = 3'b010;
      default: n6349 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6352 = 1'b0;
      4'b0100: n6352 = 1'b1;
      4'b0010: n6352 = 1'b0;
      4'b0001: n6352 = 1'b0;
      default: n6352 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6355 = 2'b00;
      4'b0100: n6355 = 2'b00;
      4'b0010: n6355 = 2'b00;
      4'b0001: n6355 = 2'b01;
      default: n6355 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6358 = 1'b0;
      4'b0100: n6358 = 1'b1;
      4'b0010: n6358 = 1'b0;
      4'b0001: n6358 = 1'b0;
      default: n6358 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6331)
      4'b1000: n6361 = 1'b1;
      4'b0100: n6361 = 1'b0;
      4'b0010: n6361 = 1'b0;
      4'b0001: n6361 = 1'b0;
      default: n6361 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:25 */
  assign n6363 = ir == 8'b01101111;
  /*# t80_mcode.vhd:1860:38 */
  assign n6364 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1861:33 */
  assign n6366 = n6364 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1864:33 */
  assign n6370 = n6364 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1870:33 */
  assign n6372 = n6364 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1875:33 */
  assign n6374 = n6364 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1860:33 */
  assign n6375 = {n6374, n6372, n6370, n6366};
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6377 = n2048;
      4'b0100: n6377 = 3'b100;
      4'b0010: n6377 = n2048;
      4'b0001: n6377 = n2048;
      default: n6377 = n2048;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6380 = 1'b0;
      4'b0100: n6380 = 1'b0;
      4'b0010: n6380 = 1'b1;
      4'b0001: n6380 = 1'b0;
      default: n6380 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6382 = 3'b000;
      4'b0100: n6382 = 3'b000;
      4'b0010: n6382 = 3'b111;
      4'b0001: n6382 = 3'b000;
      default: n6382 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6384 = 3'b000;
      4'b0100: n6384 = 3'b000;
      4'b0010: n6384 = 3'b110;
      4'b0001: n6384 = 3'b000;
      default: n6384 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6386 = n2051;
      4'b0100: n6386 = n2051;
      4'b0010: n6386 = 4'b1110;
      4'b0001: n6386 = n2051;
      default: n6386 = n2051;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6389 = 1'b0;
      4'b0100: n6389 = 1'b0;
      4'b0010: n6389 = 1'b1;
      4'b0001: n6389 = 1'b0;
      default: n6389 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6393 = 3'b111;
      4'b0100: n6393 = 3'b010;
      4'b0010: n6393 = 3'b111;
      4'b0001: n6393 = 3'b010;
      default: n6393 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6396 = 1'b0;
      4'b0100: n6396 = 1'b1;
      4'b0010: n6396 = 1'b0;
      4'b0001: n6396 = 1'b0;
      default: n6396 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6399 = 2'b00;
      4'b0100: n6399 = 2'b00;
      4'b0010: n6399 = 2'b00;
      4'b0001: n6399 = 2'b01;
      default: n6399 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6402 = 1'b0;
      4'b0100: n6402 = 1'b1;
      4'b0010: n6402 = 1'b0;
      4'b0001: n6402 = 1'b0;
      default: n6402 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6375)
      4'b1000: n6405 = 1'b1;
      4'b0100: n6405 = 1'b0;
      4'b0010: n6405 = 1'b0;
      4'b0001: n6405 = 1'b0;
      default: n6405 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1857:25 */
  assign n6407 = ir == 8'b01100111;
  /*# t80_mcode.vhd:1882:38 */
  assign n6408 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1883:33 */
  assign n6410 = n6408 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1885:33 */
  assign n6412 = n6408 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1889:33 */
  assign n6414 = n6408 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1882:33 */
  assign n6415 = {n6414, n6412, n6410};
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6415)
      3'b100: n6419 = 4'b0111;
      3'b010: n6419 = 4'b0111;
      3'b001: n6419 = 4'b0000;
      default: n6419 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6415)
      3'b100: n6423 = 3'b111;
      3'b010: n6423 = 3'b101;
      3'b001: n6423 = 3'b101;
      default: n6423 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6415)
      3'b100: n6426 = 1'b1;
      3'b010: n6426 = 1'b0;
      3'b001: n6426 = 1'b0;
      default: n6426 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6415)
      3'b100: n6429 = 1'b0;
      3'b010: n6429 = 1'b1;
      3'b001: n6429 = 1'b0;
      default: n6429 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6415)
      3'b100: n6432 = 1'b1;
      3'b010: n6432 = 1'b0;
      3'b001: n6432 = 1'b0;
      default: n6432 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6415)
      3'b100: n6435 = 1'b1;
      3'b010: n6435 = 1'b0;
      3'b001: n6435 = 1'b0;
      default: n6435 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1879:25 */
  assign n6437 = ir == 8'b01000101;
  /*# t80_mcode.vhd:1879:40 */
  assign n6439 = ir == 8'b01001101;
  /*# t80_mcode.vhd:1879:40 */
  assign n6440 = n6437 | n6439;
  /*# t80_mcode.vhd:1879:51 */
  assign n6442 = ir == 8'b01010101;
  /*# t80_mcode.vhd:1879:51 */
  assign n6443 = n6440 | n6442;
  /*# t80_mcode.vhd:1879:62 */
  assign n6445 = ir == 8'b01011101;
  /*# t80_mcode.vhd:1879:62 */
  assign n6446 = n6443 | n6445;
  /*# t80_mcode.vhd:1879:73 */
  assign n6448 = ir == 8'b01100101;
  /*# t80_mcode.vhd:1879:73 */
  assign n6449 = n6446 | n6448;
  /*# t80_mcode.vhd:1879:84 */
  assign n6451 = ir == 8'b01101101;
  /*# t80_mcode.vhd:1879:84 */
  assign n6452 = n6449 | n6451;
  /*# t80_mcode.vhd:1879:95 */
  assign n6454 = ir == 8'b01110101;
  /*# t80_mcode.vhd:1879:95 */
  assign n6455 = n6452 | n6454;
  /*# t80_mcode.vhd:1879:106 */
  assign n6457 = ir == 8'b01111101;
  /*# t80_mcode.vhd:1879:106 */
  assign n6458 = n6455 | n6457;
  /*# t80_mcode.vhd:1899:38 */
  assign n6459 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1900:33 */
  assign n6461 = n6459 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1905:46 */
  assign n6462 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1905:59 */
  assign n6464 = n6462 != 3'b110;
  /*# t80_mcode.vhd:1907:78 */
  assign n6465 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1905:41 */
  assign n6468 = n6464 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1905:41 */
  assign n6470 = n6464 ? n6465 : 3'b000;
  /*# t80_mcode.vhd:1903:33 */
  assign n6472 = n6459 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1899:33 */
  assign n6473 = {n6472, n6461};
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6473)
      2'b10: n6475 = n6468;
      2'b01: n6475 = 1'b0;
      default: n6475 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6473)
      2'b10: n6477 = n6470;
      2'b01: n6477 = 3'b000;
      default: n6477 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6473)
      2'b10: n6480 = 3'b111;
      2'b01: n6480 = 3'b000;
      default: n6480 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6473)
      2'b10: n6483 = 1'b1;
      2'b01: n6483 = 1'b0;
      default: n6483 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6473)
      2'b10: n6486 = 1'b1;
      2'b01: n6486 = 1'b0;
      default: n6486 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6473)
      2'b10: n6489 = 2'b00;
      2'b01: n6489 = 2'b01;
      default: n6489 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1896:25 */
  assign n6491 = ir == 8'b01000000;
  /*# t80_mcode.vhd:1896:40 */
  assign n6493 = ir == 8'b01001000;
  /*# t80_mcode.vhd:1896:40 */
  assign n6494 = n6491 | n6493;
  /*# t80_mcode.vhd:1896:51 */
  assign n6496 = ir == 8'b01010000;
  /*# t80_mcode.vhd:1896:51 */
  assign n6497 = n6494 | n6496;
  /*# t80_mcode.vhd:1896:62 */
  assign n6499 = ir == 8'b01011000;
  /*# t80_mcode.vhd:1896:62 */
  assign n6500 = n6497 | n6499;
  /*# t80_mcode.vhd:1896:73 */
  assign n6502 = ir == 8'b01100000;
  /*# t80_mcode.vhd:1896:73 */
  assign n6503 = n6500 | n6502;
  /*# t80_mcode.vhd:1896:84 */
  assign n6505 = ir == 8'b01101000;
  /*# t80_mcode.vhd:1896:84 */
  assign n6506 = n6503 | n6505;
  /*# t80_mcode.vhd:1896:95 */
  assign n6508 = ir == 8'b01110000;
  /*# t80_mcode.vhd:1896:95 */
  assign n6509 = n6506 | n6508;
  /*# t80_mcode.vhd:1896:106 */
  assign n6511 = ir == 8'b01111000;
  /*# t80_mcode.vhd:1896:106 */
  assign n6512 = n6509 | n6511;
  /*# t80_mcode.vhd:1916:38 */
  assign n6513 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1920:70 */
  assign n6514 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1921:46 */
  assign n6515 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1921:59 */
  assign n6517 = n6515 == 3'b110;
  /*# t80_mcode.vhd:1921:41 */
  assign n6520 = n6517 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1917:33 */
  assign n6522 = n6513 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1924:33 */
  assign n6524 = n6513 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1916:33 */
  assign n6525 = {n6524, n6522};
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6525)
      2'b10: n6527 = 3'b000;
      2'b01: n6527 = n6514;
      default: n6527 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6525)
      2'b10: n6529 = 1'b0;
      2'b01: n6529 = n6520;
      default: n6529 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6525)
      2'b10: n6532 = 3'b111;
      2'b01: n6532 = 3'b000;
      default: n6532 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6525)
      2'b10: n6535 = 1'b1;
      2'b01: n6535 = 1'b0;
      default: n6535 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6525)
      2'b10: n6538 = 2'b00;
      2'b01: n6538 = 2'b01;
      default: n6538 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6525)
      2'b10: n6541 = 1'b1;
      2'b01: n6541 = 1'b0;
      default: n6541 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1912:25 */
  assign n6543 = ir == 8'b01000001;
  /*# t80_mcode.vhd:1912:40 */
  assign n6545 = ir == 8'b01001001;
  /*# t80_mcode.vhd:1912:40 */
  assign n6546 = n6543 | n6545;
  /*# t80_mcode.vhd:1912:51 */
  assign n6548 = ir == 8'b01010001;
  /*# t80_mcode.vhd:1912:51 */
  assign n6549 = n6546 | n6548;
  /*# t80_mcode.vhd:1912:62 */
  assign n6551 = ir == 8'b01011001;
  /*# t80_mcode.vhd:1912:62 */
  assign n6552 = n6549 | n6551;
  /*# t80_mcode.vhd:1912:73 */
  assign n6554 = ir == 8'b01100001;
  /*# t80_mcode.vhd:1912:73 */
  assign n6555 = n6552 | n6554;
  /*# t80_mcode.vhd:1912:84 */
  assign n6557 = ir == 8'b01101001;
  /*# t80_mcode.vhd:1912:84 */
  assign n6558 = n6555 | n6557;
  /*# t80_mcode.vhd:1912:95 */
  assign n6560 = ir == 8'b01110001;
  /*# t80_mcode.vhd:1912:95 */
  assign n6561 = n6558 | n6560;
  /*# t80_mcode.vhd:1912:106 */
  assign n6563 = ir == 8'b01111001;
  /*# t80_mcode.vhd:1912:106 */
  assign n6564 = n6561 | n6563;
  /*# t80_mcode.vhd:1932:38 */
  assign n6565 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1942:59 */
  assign n6566 = ir[3]; // extract
  /*# t80_mcode.vhd:1933:33 */
  assign n6568 = n6565 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1943:33 */
  assign n6570 = n6565 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1948:46 */
  assign n6571 = ir[3]; // extract
  /*# t80_mcode.vhd:1948:50 */
  assign n6572 = ~n6571;
  /*# t80_mcode.vhd:1948:41 */
  assign n6575 = n6572 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1947:33 */
  assign n6577 = n6565 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1955:33 */
  assign n6579 = n6565 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1932:33 */
  assign n6580 = {n6579, n6577, n6570, n6568};
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6583 = 3'b101;
      4'b0100: n6583 = n2048;
      4'b0010: n6583 = n2048;
      4'b0001: n6583 = 3'b101;
      default: n6583 = n2048;
    endcase
  /*# t80_mcode.vhd:1948:41 */
  assign n6584 = n6575[2:0]; // extract
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6586 = 3'b000;
      4'b0100: n6586 = n6584;
      4'b0010: n6586 = 3'b000;
      4'b0001: n6586 = 3'b000;
      default: n6586 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1948:41 */
  assign n6587 = n6575[3]; // extract
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6589 = 1'b0;
      4'b0100: n6589 = n6587;
      4'b0010: n6589 = 1'b0;
      4'b0001: n6589 = n6566;
      default: n6589 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6592 = 1'b0;
      4'b0100: n6592 = 1'b0;
      4'b0010: n6592 = 1'b0;
      4'b0001: n6592 = 1'b1;
      default: n6592 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6595 = 4'b0000;
      4'b0100: n6595 = 4'b0000;
      4'b0010: n6595 = 4'b0000;
      4'b0001: n6595 = 4'b0000;
      default: n6595 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6599 = 4'b0000;
      4'b0100: n6599 = 4'b0000;
      4'b0010: n6599 = 4'b0110;
      4'b0001: n6599 = 4'b1010;
      default: n6599 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6601 = n2051;
      4'b0100: n6601 = n2051;
      4'b0010: n6601 = n2051;
      4'b0001: n6601 = 4'b0010;
      default: n6601 = n2051;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6604 = 1'b0;
      4'b0100: n6604 = 1'b0;
      4'b0010: n6604 = 1'b0;
      4'b0001: n6604 = 1'b1;
      default: n6604 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6608 = 3'b111;
      4'b0100: n6608 = 3'b111;
      4'b0010: n6608 = 3'b010;
      4'b0001: n6608 = 3'b000;
      default: n6608 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6611 = 1'b0;
      4'b0100: n6611 = 1'b0;
      4'b0010: n6611 = 1'b1;
      4'b0001: n6611 = 1'b0;
      default: n6611 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6614 = 1'b0;
      4'b0100: n6614 = 1'b1;
      4'b0010: n6614 = 1'b0;
      4'b0001: n6614 = 1'b0;
      default: n6614 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6617 = 2'b00;
      4'b0100: n6617 = 2'b00;
      4'b0010: n6617 = 2'b00;
      4'b0001: n6617 = 2'b11;
      default: n6617 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6620 = 1'b1;
      4'b0100: n6620 = 1'b0;
      4'b0010: n6620 = 1'b0;
      4'b0001: n6620 = 1'b0;
      default: n6620 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6580)
      4'b1000: n6623 = 1'b0;
      4'b0100: n6623 = 1'b1;
      4'b0010: n6623 = 1'b0;
      4'b0001: n6623 = 1'b0;
      default: n6623 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1929:25 */
  assign n6625 = ir == 8'b10100010;
  /*# t80_mcode.vhd:1929:41 */
  assign n6627 = ir == 8'b10101010;
  /*# t80_mcode.vhd:1929:41 */
  assign n6628 = n6625 | n6627;
  /*# t80_mcode.vhd:1929:54 */
  assign n6630 = ir == 8'b10110010;
  /*# t80_mcode.vhd:1929:54 */
  assign n6631 = n6628 | n6630;
  /*# t80_mcode.vhd:1929:67 */
  assign n6633 = ir == 8'b10111010;
  /*# t80_mcode.vhd:1929:67 */
  assign n6634 = n6631 | n6633;
  /*# t80_mcode.vhd:1963:38 */
  assign n6635 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1964:33 */
  assign n6637 = n6635 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1976:59 */
  assign n6638 = ir[3]; // extract
  /*# t80_mcode.vhd:1972:33 */
  assign n6640 = n6635 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1978:46 */
  assign n6641 = ir[3]; // extract
  /*# t80_mcode.vhd:1978:50 */
  assign n6642 = ~n6641;
  /*# t80_mcode.vhd:1978:41 */
  assign n6645 = n6642 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1977:33 */
  assign n6647 = n6635 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1986:33 */
  assign n6649 = n6635 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1963:33 */
  assign n6650 = {n6649, n6647, n6640, n6637};
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6653 = 3'b101;
      4'b0100: n6653 = n2048;
      4'b0010: n6653 = n2048;
      4'b0001: n6653 = 3'b101;
      default: n6653 = n2048;
    endcase
  /*# t80_mcode.vhd:1978:41 */
  assign n6654 = n6645[2:0]; // extract
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6656 = 3'b000;
      4'b0100: n6656 = n6654;
      4'b0010: n6656 = 3'b000;
      4'b0001: n6656 = 3'b000;
      default: n6656 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1978:41 */
  assign n6657 = n6645[3]; // extract
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6659 = 1'b0;
      4'b0100: n6659 = n6657;
      4'b0010: n6659 = n6638;
      4'b0001: n6659 = 1'b0;
      default: n6659 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6662 = 1'b0;
      4'b0100: n6662 = 1'b0;
      4'b0010: n6662 = 1'b0;
      4'b0001: n6662 = 1'b1;
      default: n6662 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6665 = 4'b0000;
      4'b0100: n6665 = 4'b0000;
      4'b0010: n6665 = 4'b0000;
      4'b0001: n6665 = 4'b0000;
      default: n6665 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6669 = 4'b0000;
      4'b0100: n6669 = 4'b0000;
      4'b0010: n6669 = 4'b0110;
      4'b0001: n6669 = 4'b1010;
      default: n6669 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6671 = n2051;
      4'b0100: n6671 = n2051;
      4'b0010: n6671 = n2051;
      4'b0001: n6671 = 4'b0010;
      default: n6671 = n2051;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6674 = 1'b0;
      4'b0100: n6674 = 1'b0;
      4'b0010: n6674 = 1'b0;
      4'b0001: n6674 = 1'b1;
      default: n6674 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6678 = 3'b111;
      4'b0100: n6678 = 3'b111;
      4'b0010: n6678 = 3'b000;
      4'b0001: n6678 = 3'b010;
      default: n6678 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6681 = 1'b0;
      4'b0100: n6681 = 1'b1;
      4'b0010: n6681 = 1'b0;
      4'b0001: n6681 = 1'b0;
      default: n6681 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6684 = 1'b0;
      4'b0100: n6684 = 1'b1;
      4'b0010: n6684 = 1'b0;
      4'b0001: n6684 = 1'b0;
      default: n6684 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6687 = 2'b00;
      4'b0100: n6687 = 2'b00;
      4'b0010: n6687 = 2'b11;
      4'b0001: n6687 = 2'b00;
      default: n6687 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6690 = 1'b1;
      4'b0100: n6690 = 1'b0;
      4'b0010: n6690 = 1'b0;
      4'b0001: n6690 = 1'b0;
      default: n6690 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6650)
      4'b1000: n6693 = 1'b0;
      4'b0100: n6693 = 1'b1;
      4'b0010: n6693 = 1'b0;
      4'b0001: n6693 = 1'b0;
      default: n6693 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1960:25 */
  assign n6695 = ir == 8'b10100011;
  /*# t80_mcode.vhd:1960:41 */
  assign n6697 = ir == 8'b10101011;
  /*# t80_mcode.vhd:1960:41 */
  assign n6698 = n6695 | n6697;
  /*# t80_mcode.vhd:1960:54 */
  assign n6700 = ir == 8'b10110011;
  /*# t80_mcode.vhd:1960:54 */
  assign n6701 = n6698 | n6700;
  /*# t80_mcode.vhd:1960:67 */
  assign n6703 = ir == 8'b10111011;
  /*# t80_mcode.vhd:1960:67 */
  assign n6704 = n6701 | n6703;
  /*# t80_mcode.vhd:1991:25 */
  assign n6706 = ir == 8'b11000001;
  /*# t80_mcode.vhd:1991:40 */
  assign n6708 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1991:40 */
  assign n6709 = n6706 | n6708;
  /*# t80_mcode.vhd:1991:51 */
  assign n6711 = ir == 8'b11010001;
  /*# t80_mcode.vhd:1991:51 */
  assign n6712 = n6709 | n6711;
  /*# t80_mcode.vhd:1991:62 */
  assign n6714 = ir == 8'b11011001;
  /*# t80_mcode.vhd:1991:62 */
  assign n6715 = n6712 | n6714;
  /*# t80_mcode.vhd:2008:25 */
  assign n6717 = ir == 8'b11000011;
  /*# t80_mcode.vhd:2008:40 */
  assign n6719 = ir == 8'b11110011;
  /*# t80_mcode.vhd:2008:40 */
  assign n6720 = n6717 | n6719;
  /*# t80_mcode.vhd:1580:25 */
  assign n6721 = {n6720, n6715, n6704, n6634, n6564, n6512, n6458, n6407, n6363, n6319, n6234, n6149, n6144, n6139, n6128, n6105, n6049, n5991, n5929, n5861, n5859, n5857, n5855, n5853, n5848};
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6737 = 3'b001;
      25'b0100000000000000000000000: n6737 = 3'b001;
      25'b0010000000000000000000000: n6737 = 3'b100;
      25'b0001000000000000000000000: n6737 = 3'b100;
      25'b0000100000000000000000000: n6737 = 3'b010;
      25'b0000010000000000000000000: n6737 = 3'b010;
      25'b0000001000000000000000000: n6737 = 3'b011;
      25'b0000000100000000000000000: n6737 = 3'b100;
      25'b0000000010000000000000000: n6737 = 3'b100;
      25'b0000000001000000000000000: n6737 = 3'b011;
      25'b0000000000100000000000000: n6737 = 3'b011;
      25'b0000000000010000000000000: n6737 = 3'b001;
      25'b0000000000001000000000000: n6737 = 3'b001;
      25'b0000000000000100000000000: n6737 = 3'b001;
      25'b0000000000000010000000000: n6737 = 3'b001;
      25'b0000000000000001000000000: n6737 = 3'b100;
      25'b0000000000000000100000000: n6737 = 3'b100;
      25'b0000000000000000010000000: n6737 = 3'b101;
      25'b0000000000000000001000000: n6737 = 3'b101;
      25'b0000000000000000000100000: n6737 = 3'b001;
      25'b0000000000000000000010000: n6737 = 3'b001;
      25'b0000000000000000000001000: n6737 = 3'b001;
      25'b0000000000000000000000100: n6737 = 3'b001;
      25'b0000000000000000000000010: n6737 = 3'b001;
      25'b0000000000000000000000001: n6737 = 3'b001;
      default: n6737 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6743 = n2048;
      25'b0100000000000000000000000: n6743 = n2048;
      25'b0010000000000000000000000: n6743 = n6653;
      25'b0001000000000000000000000: n6743 = n6583;
      25'b0000100000000000000000000: n6743 = n2048;
      25'b0000010000000000000000000: n6743 = n2048;
      25'b0000001000000000000000000: n6743 = n2048;
      25'b0000000100000000000000000: n6743 = n6377;
      25'b0000000010000000000000000: n6743 = n6333;
      25'b0000000001000000000000000: n6743 = n6282;
      25'b0000000000100000000000000: n6743 = n6197;
      25'b0000000000010000000000000: n6743 = n2048;
      25'b0000000000001000000000000: n6743 = n2048;
      25'b0000000000000100000000000: n6743 = n2048;
      25'b0000000000000010000000000: n6743 = n2048;
      25'b0000000000000001000000000: n6743 = n6068;
      25'b0000000000000000100000000: n6743 = n6015;
      25'b0000000000000000010000000: n6743 = n2048;
      25'b0000000000000000001000000: n6743 = n2048;
      25'b0000000000000000000100000: n6743 = 3'b101;
      25'b0000000000000000000010000: n6743 = 3'b101;
      25'b0000000000000000000001000: n6743 = 3'b101;
      25'b0000000000000000000000100: n6743 = 3'b101;
      25'b0000000000000000000000010: n6743 = n2048;
      25'b0000000000000000000000001: n6743 = n2048;
      default: n6743 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6746 = 1'b0;
      25'b0100000000000000000000000: n6746 = 1'b0;
      25'b0010000000000000000000000: n6746 = 1'b0;
      25'b0001000000000000000000000: n6746 = 1'b0;
      25'b0000100000000000000000000: n6746 = 1'b0;
      25'b0000010000000000000000000: n6746 = 1'b0;
      25'b0000001000000000000000000: n6746 = 1'b0;
      25'b0000000100000000000000000: n6746 = 1'b0;
      25'b0000000010000000000000000: n6746 = 1'b0;
      25'b0000000001000000000000000: n6746 = 1'b0;
      25'b0000000000100000000000000: n6746 = 1'b0;
      25'b0000000000010000000000000: n6746 = 1'b0;
      25'b0000000000001000000000000: n6746 = 1'b0;
      25'b0000000000000100000000000: n6746 = 1'b0;
      25'b0000000000000010000000000: n6746 = 1'b0;
      25'b0000000000000001000000000: n6746 = 1'b0;
      25'b0000000000000000100000000: n6746 = 1'b0;
      25'b0000000000000000010000000: n6746 = n5961;
      25'b0000000000000000001000000: n6746 = n5897;
      25'b0000000000000000000100000: n6746 = 1'b0;
      25'b0000000000000000000010000: n6746 = 1'b0;
      25'b0000000000000000000001000: n6746 = 1'b0;
      25'b0000000000000000000000100: n6746 = 1'b0;
      25'b0000000000000000000000010: n6746 = 1'b0;
      25'b0000000000000000000000001: n6746 = 1'b0;
      default: n6746 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6749 = 1'b0;
      25'b0100000000000000000000000: n6749 = 1'b0;
      25'b0010000000000000000000000: n6749 = 1'b0;
      25'b0001000000000000000000000: n6749 = 1'b0;
      25'b0000100000000000000000000: n6749 = 1'b0;
      25'b0000010000000000000000000: n6749 = 1'b0;
      25'b0000001000000000000000000: n6749 = 1'b0;
      25'b0000000100000000000000000: n6749 = 1'b0;
      25'b0000000010000000000000000: n6749 = 1'b0;
      25'b0000000001000000000000000: n6749 = 1'b0;
      25'b0000000000100000000000000: n6749 = 1'b0;
      25'b0000000000010000000000000: n6749 = 1'b0;
      25'b0000000000001000000000000: n6749 = 1'b0;
      25'b0000000000000100000000000: n6749 = 1'b0;
      25'b0000000000000010000000000: n6749 = 1'b0;
      25'b0000000000000001000000000: n6749 = 1'b0;
      25'b0000000000000000100000000: n6749 = 1'b0;
      25'b0000000000000000010000000: n6749 = n5964;
      25'b0000000000000000001000000: n6749 = n5900;
      25'b0000000000000000000100000: n6749 = 1'b0;
      25'b0000000000000000000010000: n6749 = 1'b0;
      25'b0000000000000000000001000: n6749 = 1'b0;
      25'b0000000000000000000000100: n6749 = 1'b0;
      25'b0000000000000000000000010: n6749 = 1'b0;
      25'b0000000000000000000000001: n6749 = 1'b0;
      default: n6749 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  assign n6750 = n6018[2:0]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6751 = n6071[2:0]; // extract
  /*# t80_mcode.vhd:1882:33 */
  assign n6752 = n6419[2:0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6755 = 3'b000;
      25'b0100000000000000000000000: n6755 = 3'b000;
      25'b0010000000000000000000000: n6755 = n6656;
      25'b0001000000000000000000000: n6755 = n6586;
      25'b0000100000000000000000000: n6755 = 3'b000;
      25'b0000010000000000000000000: n6755 = 3'b000;
      25'b0000001000000000000000000: n6755 = n6752;
      25'b0000000100000000000000000: n6755 = 3'b000;
      25'b0000000010000000000000000: n6755 = 3'b000;
      25'b0000000001000000000000000: n6755 = 3'b000;
      25'b0000000000100000000000000: n6755 = 3'b000;
      25'b0000000000010000000000000: n6755 = 3'b000;
      25'b0000000000001000000000000: n6755 = 3'b000;
      25'b0000000000000100000000000: n6755 = 3'b000;
      25'b0000000000000010000000000: n6755 = 3'b000;
      25'b0000000000000001000000000: n6755 = n6751;
      25'b0000000000000000100000000: n6755 = n6750;
      25'b0000000000000000010000000: n6755 = 3'b000;
      25'b0000000000000000001000000: n6755 = 3'b000;
      25'b0000000000000000000100000: n6755 = 3'b000;
      25'b0000000000000000000010000: n6755 = 3'b000;
      25'b0000000000000000000001000: n6755 = 3'b000;
      25'b0000000000000000000000100: n6755 = 3'b000;
      25'b0000000000000000000000010: n6755 = 3'b000;
      25'b0000000000000000000000001: n6755 = 3'b000;
      default: n6755 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  assign n6756 = n6018[3]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6757 = n6071[3]; // extract
  /*# t80_mcode.vhd:1882:33 */
  assign n6758 = n6419[3]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6761 = 1'b0;
      25'b0100000000000000000000000: n6761 = 1'b0;
      25'b0010000000000000000000000: n6761 = n6659;
      25'b0001000000000000000000000: n6761 = n6589;
      25'b0000100000000000000000000: n6761 = 1'b0;
      25'b0000010000000000000000000: n6761 = 1'b0;
      25'b0000001000000000000000000: n6761 = n6758;
      25'b0000000100000000000000000: n6761 = 1'b0;
      25'b0000000010000000000000000: n6761 = 1'b0;
      25'b0000000001000000000000000: n6761 = 1'b0;
      25'b0000000000100000000000000: n6761 = 1'b0;
      25'b0000000000010000000000000: n6761 = 1'b0;
      25'b0000000000001000000000000: n6761 = 1'b0;
      25'b0000000000000100000000000: n6761 = 1'b0;
      25'b0000000000000010000000000: n6761 = 1'b0;
      25'b0000000000000001000000000: n6761 = n6757;
      25'b0000000000000000100000000: n6761 = n6756;
      25'b0000000000000000010000000: n6761 = 1'b0;
      25'b0000000000000000001000000: n6761 = 1'b0;
      25'b0000000000000000000100000: n6761 = 1'b0;
      25'b0000000000000000000010000: n6761 = 1'b0;
      25'b0000000000000000000001000: n6761 = 1'b0;
      25'b0000000000000000000000100: n6761 = 1'b0;
      25'b0000000000000000000000010: n6761 = 1'b0;
      25'b0000000000000000000000001: n6761 = 1'b0;
      default: n6761 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6764 = 1'b0;
      25'b0100000000000000000000000: n6764 = 1'b0;
      25'b0010000000000000000000000: n6764 = n6662;
      25'b0001000000000000000000000: n6764 = n6592;
      25'b0000100000000000000000000: n6764 = 1'b0;
      25'b0000010000000000000000000: n6764 = n6475;
      25'b0000001000000000000000000: n6764 = 1'b0;
      25'b0000000100000000000000000: n6764 = n6380;
      25'b0000000010000000000000000: n6764 = n6336;
      25'b0000000001000000000000000: n6764 = n6286;
      25'b0000000000100000000000000: n6764 = n6201;
      25'b0000000000010000000000000: n6764 = 1'b0;
      25'b0000000000001000000000000: n6764 = 1'b0;
      25'b0000000000000100000000000: n6764 = 1'b0;
      25'b0000000000000010000000000: n6764 = 1'b0;
      25'b0000000000000001000000000: n6764 = 1'b0;
      25'b0000000000000000100000000: n6764 = 1'b0;
      25'b0000000000000000010000000: n6764 = 1'b0;
      25'b0000000000000000001000000: n6764 = n5904;
      25'b0000000000000000000100000: n6764 = 1'b0;
      25'b0000000000000000000010000: n6764 = 1'b0;
      25'b0000000000000000000001000: n6764 = 1'b0;
      25'b0000000000000000000000100: n6764 = 1'b0;
      25'b0000000000000000000000010: n6764 = 1'b0;
      25'b0000000000000000000000001: n6764 = 1'b0;
      default: n6764 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6768 = 1'b0;
      25'b0100000000000000000000000: n6768 = 1'b0;
      25'b0010000000000000000000000: n6768 = 1'b0;
      25'b0001000000000000000000000: n6768 = 1'b0;
      25'b0000100000000000000000000: n6768 = 1'b0;
      25'b0000010000000000000000000: n6768 = 1'b0;
      25'b0000001000000000000000000: n6768 = 1'b0;
      25'b0000000100000000000000000: n6768 = 1'b0;
      25'b0000000010000000000000000: n6768 = 1'b0;
      25'b0000000001000000000000000: n6768 = 1'b0;
      25'b0000000000100000000000000: n6768 = 1'b0;
      25'b0000000000010000000000000: n6768 = 1'b0;
      25'b0000000000001000000000000: n6768 = 1'b0;
      25'b0000000000000100000000000: n6768 = 1'b0;
      25'b0000000000000010000000000: n6768 = 1'b1;
      25'b0000000000000001000000000: n6768 = 1'b0;
      25'b0000000000000000100000000: n6768 = 1'b0;
      25'b0000000000000000010000000: n6768 = 1'b0;
      25'b0000000000000000001000000: n6768 = 1'b0;
      25'b0000000000000000000100000: n6768 = 1'b0;
      25'b0000000000000000000010000: n6768 = 1'b0;
      25'b0000000000000000000001000: n6768 = 1'b0;
      25'b0000000000000000000000100: n6768 = 1'b0;
      25'b0000000000000000000000010: n6768 = 1'b0;
      25'b0000000000000000000000001: n6768 = 1'b0;
      default: n6768 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  assign n6770 = n6595[2:0]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6771 = n6665[2:0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6774 = 3'b000;
      25'b0100000000000000000000000: n6774 = 3'b000;
      25'b0010000000000000000000000: n6774 = n6771;
      25'b0001000000000000000000000: n6774 = n6770;
      25'b0000100000000000000000000: n6774 = 3'b000;
      25'b0000010000000000000000000: n6774 = n6477;
      25'b0000001000000000000000000: n6774 = 3'b000;
      25'b0000000100000000000000000: n6774 = n6382;
      25'b0000000010000000000000000: n6774 = n6338;
      25'b0000000001000000000000000: n6774 = n6288;
      25'b0000000000100000000000000: n6774 = n6203;
      25'b0000000000010000000000000: n6774 = 3'b000;
      25'b0000000000001000000000000: n6774 = 3'b000;
      25'b0000000000000100000000000: n6774 = 3'b000;
      25'b0000000000000010000000000: n6774 = 3'b010;
      25'b0000000000000001000000000: n6774 = n6073;
      25'b0000000000000000100000000: n6774 = n6020;
      25'b0000000000000000010000000: n6774 = 3'b000;
      25'b0000000000000000001000000: n6774 = n5906;
      25'b0000000000000000000100000: n6774 = 3'b000;
      25'b0000000000000000000010000: n6774 = 3'b000;
      25'b0000000000000000000001000: n6774 = 3'b000;
      25'b0000000000000000000000100: n6774 = 3'b000;
      25'b0000000000000000000000010: n6774 = 3'b000;
      25'b0000000000000000000000001: n6774 = 3'b000;
      default: n6774 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  assign n6776 = n6595[3]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6777 = n6665[3]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6780 = 1'b0;
      25'b0100000000000000000000000: n6780 = 1'b0;
      25'b0010000000000000000000000: n6780 = n6777;
      25'b0001000000000000000000000: n6780 = n6776;
      25'b0000100000000000000000000: n6780 = 1'b0;
      25'b0000010000000000000000000: n6780 = 1'b0;
      25'b0000001000000000000000000: n6780 = 1'b0;
      25'b0000000100000000000000000: n6780 = 1'b0;
      25'b0000000010000000000000000: n6780 = 1'b0;
      25'b0000000001000000000000000: n6780 = 1'b0;
      25'b0000000000100000000000000: n6780 = 1'b0;
      25'b0000000000010000000000000: n6780 = 1'b0;
      25'b0000000000001000000000000: n6780 = 1'b0;
      25'b0000000000000100000000000: n6780 = 1'b0;
      25'b0000000000000010000000000: n6780 = 1'b1;
      25'b0000000000000001000000000: n6780 = 1'b0;
      25'b0000000000000000100000000: n6780 = 1'b0;
      25'b0000000000000000010000000: n6780 = 1'b0;
      25'b0000000000000000001000000: n6780 = n5908;
      25'b0000000000000000000100000: n6780 = 1'b0;
      25'b0000000000000000000010000: n6780 = 1'b0;
      25'b0000000000000000000001000: n6780 = 1'b0;
      25'b0000000000000000000000100: n6780 = 1'b0;
      25'b0000000000000000000000010: n6780 = 1'b0;
      25'b0000000000000000000000001: n6780 = 1'b0;
      default: n6780 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  assign n6781 = n5966[0]; // extract
  /*# t80_mcode.vhd:1696:33 */
  assign n6782 = n6023[0]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6783 = n6076[0]; // extract
  /*# t80_mcode.vhd:1838:33 */
  assign n6785 = n6340[0]; // extract
  /*# t80_mcode.vhd:1860:33 */
  assign n6786 = n6384[0]; // extract
  /*# t80_mcode.vhd:1916:33 */
  assign n6787 = n6527[0]; // extract
  /*# t80_mcode.vhd:1932:33 */
  assign n6788 = n6599[0]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6789 = n6669[0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6792 = 1'b0;
      25'b0100000000000000000000000: n6792 = 1'b0;
      25'b0010000000000000000000000: n6792 = n6789;
      25'b0001000000000000000000000: n6792 = n6788;
      25'b0000100000000000000000000: n6792 = n6787;
      25'b0000010000000000000000000: n6792 = 1'b0;
      25'b0000001000000000000000000: n6792 = 1'b0;
      25'b0000000100000000000000000: n6792 = n6786;
      25'b0000000010000000000000000: n6792 = n6785;
      25'b0000000001000000000000000: n6792 = n6290;
      25'b0000000000100000000000000: n6792 = n6205;
      25'b0000000000010000000000000: n6792 = 1'b0;
      25'b0000000000001000000000000: n6792 = 1'b0;
      25'b0000000000000100000000000: n6792 = 1'b0;
      25'b0000000000000010000000000: n6792 = 1'b1;
      25'b0000000000000001000000000: n6792 = n6783;
      25'b0000000000000000100000000: n6792 = n6782;
      25'b0000000000000000010000000: n6792 = n6781;
      25'b0000000000000000001000000: n6792 = 1'b0;
      25'b0000000000000000000100000: n6792 = 1'b0;
      25'b0000000000000000000010000: n6792 = 1'b0;
      25'b0000000000000000000001000: n6792 = 1'b0;
      25'b0000000000000000000000100: n6792 = 1'b0;
      25'b0000000000000000000000010: n6792 = 1'b0;
      25'b0000000000000000000000001: n6792 = 1'b0;
      default: n6792 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  assign n6793 = n5966[2:1]; // extract
  /*# t80_mcode.vhd:1696:33 */
  assign n6794 = n6023[2:1]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6795 = n6076[2:1]; // extract
  /*# t80_mcode.vhd:1838:33 */
  assign n6797 = n6340[2:1]; // extract
  /*# t80_mcode.vhd:1860:33 */
  assign n6798 = n6384[2:1]; // extract
  /*# t80_mcode.vhd:1916:33 */
  assign n6799 = n6527[2:1]; // extract
  /*# t80_mcode.vhd:1932:33 */
  assign n6800 = n6599[2:1]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6801 = n6669[2:1]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6804 = 2'b00;
      25'b0100000000000000000000000: n6804 = 2'b00;
      25'b0010000000000000000000000: n6804 = n6801;
      25'b0001000000000000000000000: n6804 = n6800;
      25'b0000100000000000000000000: n6804 = n6799;
      25'b0000010000000000000000000: n6804 = 2'b00;
      25'b0000001000000000000000000: n6804 = 2'b00;
      25'b0000000100000000000000000: n6804 = n6798;
      25'b0000000010000000000000000: n6804 = n6797;
      25'b0000000001000000000000000: n6804 = n6292;
      25'b0000000000100000000000000: n6804 = n6207;
      25'b0000000000010000000000000: n6804 = 2'b00;
      25'b0000000000001000000000000: n6804 = 2'b00;
      25'b0000000000000100000000000: n6804 = 2'b00;
      25'b0000000000000010000000000: n6804 = 2'b11;
      25'b0000000000000001000000000: n6804 = n6795;
      25'b0000000000000000100000000: n6804 = n6794;
      25'b0000000000000000010000000: n6804 = n6793;
      25'b0000000000000000001000000: n6804 = 2'b00;
      25'b0000000000000000000100000: n6804 = 2'b00;
      25'b0000000000000000000010000: n6804 = 2'b00;
      25'b0000000000000000000001000: n6804 = 2'b00;
      25'b0000000000000000000000100: n6804 = 2'b00;
      25'b0000000000000000000000010: n6804 = 2'b00;
      25'b0000000000000000000000001: n6804 = 2'b00;
      default: n6804 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  assign n6805 = n5966[3]; // extract
  /*# t80_mcode.vhd:1696:33 */
  assign n6806 = n6023[3]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6807 = n6076[3]; // extract
  /*# t80_mcode.vhd:1932:33 */
  assign n6809 = n6599[3]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6810 = n6669[3]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6813 = 1'b0;
      25'b0100000000000000000000000: n6813 = 1'b0;
      25'b0010000000000000000000000: n6813 = n6810;
      25'b0001000000000000000000000: n6813 = n6809;
      25'b0000100000000000000000000: n6813 = n6529;
      25'b0000010000000000000000000: n6813 = 1'b0;
      25'b0000001000000000000000000: n6813 = 1'b0;
      25'b0000000100000000000000000: n6813 = 1'b0;
      25'b0000000010000000000000000: n6813 = 1'b0;
      25'b0000000001000000000000000: n6813 = n6294;
      25'b0000000000100000000000000: n6813 = n6209;
      25'b0000000000010000000000000: n6813 = 1'b0;
      25'b0000000000001000000000000: n6813 = 1'b0;
      25'b0000000000000100000000000: n6813 = 1'b0;
      25'b0000000000000010000000000: n6813 = 1'b0;
      25'b0000000000000001000000000: n6813 = n6807;
      25'b0000000000000000100000000: n6813 = n6806;
      25'b0000000000000000010000000: n6813 = n6805;
      25'b0000000000000000001000000: n6813 = 1'b0;
      25'b0000000000000000000100000: n6813 = 1'b0;
      25'b0000000000000000000010000: n6813 = 1'b0;
      25'b0000000000000000000001000: n6813 = 1'b0;
      25'b0000000000000000000000100: n6813 = 1'b0;
      25'b0000000000000000000000010: n6813 = 1'b0;
      25'b0000000000000000000000001: n6813 = 1'b0;
      default: n6813 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6816 = n2051;
      25'b0100000000000000000000000: n6816 = n2051;
      25'b0010000000000000000000000: n6816 = n6671;
      25'b0001000000000000000000000: n6816 = n6601;
      25'b0000100000000000000000000: n6816 = n2051;
      25'b0000010000000000000000000: n6816 = n2051;
      25'b0000001000000000000000000: n6816 = n2051;
      25'b0000000100000000000000000: n6816 = n6386;
      25'b0000000010000000000000000: n6816 = n6342;
      25'b0000000001000000000000000: n6816 = n6297;
      25'b0000000000100000000000000: n6816 = n6212;
      25'b0000000000010000000000000: n6816 = n2051;
      25'b0000000000001000000000000: n6816 = n2051;
      25'b0000000000000100000000000: n6816 = n2051;
      25'b0000000000000010000000000: n6816 = 4'b0010;
      25'b0000000000000001000000000: n6816 = n6078;
      25'b0000000000000000100000000: n6816 = n6025;
      25'b0000000000000000010000000: n6816 = n2051;
      25'b0000000000000000001000000: n6816 = n2051;
      25'b0000000000000000000100000: n6816 = n2051;
      25'b0000000000000000000010000: n6816 = n2051;
      25'b0000000000000000000001000: n6816 = n2051;
      25'b0000000000000000000000100: n6816 = n2051;
      25'b0000000000000000000000010: n6816 = n2051;
      25'b0000000000000000000000001: n6816 = n2051;
      default: n6816 = 4'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6820 = 1'b0;
      25'b0100000000000000000000000: n6820 = 1'b0;
      25'b0010000000000000000000000: n6820 = n6674;
      25'b0001000000000000000000000: n6820 = n6604;
      25'b0000100000000000000000000: n6820 = 1'b0;
      25'b0000010000000000000000000: n6820 = 1'b0;
      25'b0000001000000000000000000: n6820 = 1'b0;
      25'b0000000100000000000000000: n6820 = n6389;
      25'b0000000010000000000000000: n6820 = n6345;
      25'b0000000001000000000000000: n6820 = n6301;
      25'b0000000000100000000000000: n6820 = n6216;
      25'b0000000000010000000000000: n6820 = 1'b0;
      25'b0000000000001000000000000: n6820 = 1'b0;
      25'b0000000000000100000000000: n6820 = 1'b0;
      25'b0000000000000010000000000: n6820 = 1'b1;
      25'b0000000000000001000000000: n6820 = n6081;
      25'b0000000000000000100000000: n6820 = 1'b0;
      25'b0000000000000000010000000: n6820 = 1'b0;
      25'b0000000000000000001000000: n6820 = 1'b0;
      25'b0000000000000000000100000: n6820 = 1'b0;
      25'b0000000000000000000010000: n6820 = 1'b0;
      25'b0000000000000000000001000: n6820 = 1'b0;
      25'b0000000000000000000000100: n6820 = 1'b0;
      25'b0000000000000000000000010: n6820 = 1'b0;
      25'b0000000000000000000000001: n6820 = 1'b0;
      default: n6820 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6823 = 1'b0;
      25'b0100000000000000000000000: n6823 = 1'b0;
      25'b0010000000000000000000000: n6823 = 1'b0;
      25'b0001000000000000000000000: n6823 = 1'b0;
      25'b0000100000000000000000000: n6823 = 1'b0;
      25'b0000010000000000000000000: n6823 = 1'b0;
      25'b0000001000000000000000000: n6823 = 1'b0;
      25'b0000000100000000000000000: n6823 = 1'b0;
      25'b0000000010000000000000000: n6823 = 1'b0;
      25'b0000000001000000000000000: n6823 = 1'b0;
      25'b0000000000100000000000000: n6823 = 1'b0;
      25'b0000000000010000000000000: n6823 = 1'b0;
      25'b0000000000001000000000000: n6823 = 1'b0;
      25'b0000000000000100000000000: n6823 = 1'b0;
      25'b0000000000000010000000000: n6823 = 1'b0;
      25'b0000000000000001000000000: n6823 = n6084;
      25'b0000000000000000100000000: n6823 = 1'b0;
      25'b0000000000000000010000000: n6823 = 1'b0;
      25'b0000000000000000001000000: n6823 = 1'b0;
      25'b0000000000000000000100000: n6823 = 1'b0;
      25'b0000000000000000000010000: n6823 = 1'b0;
      25'b0000000000000000000001000: n6823 = 1'b0;
      25'b0000000000000000000000100: n6823 = 1'b0;
      25'b0000000000000000000000010: n6823 = 1'b0;
      25'b0000000000000000000000001: n6823 = 1'b0;
      default: n6823 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6826 = 3'b111;
      25'b0100000000000000000000000: n6826 = 3'b111;
      25'b0010000000000000000000000: n6826 = n6678;
      25'b0001000000000000000000000: n6826 = n6608;
      25'b0000100000000000000000000: n6826 = n6532;
      25'b0000010000000000000000000: n6826 = n6480;
      25'b0000001000000000000000000: n6826 = n6423;
      25'b0000000100000000000000000: n6826 = n6393;
      25'b0000000010000000000000000: n6826 = n6349;
      25'b0000000001000000000000000: n6826 = 3'b111;
      25'b0000000000100000000000000: n6826 = 3'b111;
      25'b0000000000010000000000000: n6826 = 3'b111;
      25'b0000000000001000000000000: n6826 = 3'b111;
      25'b0000000000000100000000000: n6826 = 3'b111;
      25'b0000000000000010000000000: n6826 = 3'b111;
      25'b0000000000000001000000000: n6826 = n6087;
      25'b0000000000000000100000000: n6826 = n6029;
      25'b0000000000000000010000000: n6826 = n5970;
      25'b0000000000000000001000000: n6826 = n5912;
      25'b0000000000000000000100000: n6826 = 3'b111;
      25'b0000000000000000000010000: n6826 = 3'b111;
      25'b0000000000000000000001000: n6826 = 3'b111;
      25'b0000000000000000000000100: n6826 = 3'b111;
      25'b0000000000000000000000010: n6826 = 3'b111;
      25'b0000000000000000000000001: n6826 = 3'b111;
      default: n6826 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6829 = 1'b0;
      25'b0100000000000000000000000: n6829 = 1'b0;
      25'b0010000000000000000000000: n6829 = n6681;
      25'b0001000000000000000000000: n6829 = n6611;
      25'b0000100000000000000000000: n6829 = n6535;
      25'b0000010000000000000000000: n6829 = n6483;
      25'b0000001000000000000000000: n6829 = 1'b0;
      25'b0000000100000000000000000: n6829 = 1'b0;
      25'b0000000010000000000000000: n6829 = 1'b0;
      25'b0000000001000000000000000: n6829 = 1'b0;
      25'b0000000000100000000000000: n6829 = 1'b0;
      25'b0000000000010000000000000: n6829 = 1'b0;
      25'b0000000000001000000000000: n6829 = 1'b0;
      25'b0000000000000100000000000: n6829 = 1'b0;
      25'b0000000000000010000000000: n6829 = 1'b0;
      25'b0000000000000001000000000: n6829 = 1'b0;
      25'b0000000000000000100000000: n6829 = 1'b0;
      25'b0000000000000000010000000: n6829 = 1'b0;
      25'b0000000000000000001000000: n6829 = 1'b0;
      25'b0000000000000000000100000: n6829 = 1'b0;
      25'b0000000000000000000010000: n6829 = 1'b0;
      25'b0000000000000000000001000: n6829 = 1'b0;
      25'b0000000000000000000000100: n6829 = 1'b0;
      25'b0000000000000000000000010: n6829 = 1'b0;
      25'b0000000000000000000000001: n6829 = 1'b0;
      default: n6829 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6832 = 1'b0;
      25'b0100000000000000000000000: n6832 = 1'b0;
      25'b0010000000000000000000000: n6832 = 1'b0;
      25'b0001000000000000000000000: n6832 = 1'b0;
      25'b0000100000000000000000000: n6832 = 1'b0;
      25'b0000010000000000000000000: n6832 = 1'b0;
      25'b0000001000000000000000000: n6832 = n6426;
      25'b0000000100000000000000000: n6832 = 1'b0;
      25'b0000000010000000000000000: n6832 = 1'b0;
      25'b0000000001000000000000000: n6832 = 1'b0;
      25'b0000000000100000000000000: n6832 = 1'b0;
      25'b0000000000010000000000000: n6832 = 1'b0;
      25'b0000000000001000000000000: n6832 = 1'b0;
      25'b0000000000000100000000000: n6832 = 1'b0;
      25'b0000000000000010000000000: n6832 = 1'b0;
      25'b0000000000000001000000000: n6832 = 1'b0;
      25'b0000000000000000100000000: n6832 = 1'b0;
      25'b0000000000000000010000000: n6832 = 1'b0;
      25'b0000000000000000001000000: n6832 = 1'b0;
      25'b0000000000000000000100000: n6832 = 1'b0;
      25'b0000000000000000000010000: n6832 = 1'b0;
      25'b0000000000000000000001000: n6832 = 1'b0;
      25'b0000000000000000000000100: n6832 = 1'b0;
      25'b0000000000000000000000010: n6832 = 1'b0;
      25'b0000000000000000000000001: n6832 = 1'b0;
      default: n6832 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6835 = 1'b0;
      25'b0100000000000000000000000: n6835 = 1'b0;
      25'b0010000000000000000000000: n6835 = 1'b0;
      25'b0001000000000000000000000: n6835 = 1'b0;
      25'b0000100000000000000000000: n6835 = 1'b0;
      25'b0000010000000000000000000: n6835 = 1'b0;
      25'b0000001000000000000000000: n6835 = n6429;
      25'b0000000100000000000000000: n6835 = 1'b0;
      25'b0000000010000000000000000: n6835 = 1'b0;
      25'b0000000001000000000000000: n6835 = 1'b0;
      25'b0000000000100000000000000: n6835 = 1'b0;
      25'b0000000000010000000000000: n6835 = 1'b0;
      25'b0000000000001000000000000: n6835 = 1'b0;
      25'b0000000000000100000000000: n6835 = 1'b0;
      25'b0000000000000010000000000: n6835 = 1'b0;
      25'b0000000000000001000000000: n6835 = 1'b0;
      25'b0000000000000000100000000: n6835 = 1'b0;
      25'b0000000000000000010000000: n6835 = n5973;
      25'b0000000000000000001000000: n6835 = n5915;
      25'b0000000000000000000100000: n6835 = 1'b0;
      25'b0000000000000000000010000: n6835 = 1'b0;
      25'b0000000000000000000001000: n6835 = 1'b0;
      25'b0000000000000000000000100: n6835 = 1'b0;
      25'b0000000000000000000000010: n6835 = 1'b0;
      25'b0000000000000000000000001: n6835 = 1'b0;
      default: n6835 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6838 = 1'b0;
      25'b0100000000000000000000000: n6838 = 1'b0;
      25'b0010000000000000000000000: n6838 = 1'b0;
      25'b0001000000000000000000000: n6838 = 1'b0;
      25'b0000100000000000000000000: n6838 = 1'b0;
      25'b0000010000000000000000000: n6838 = 1'b0;
      25'b0000001000000000000000000: n6838 = n6432;
      25'b0000000100000000000000000: n6838 = 1'b0;
      25'b0000000010000000000000000: n6838 = 1'b0;
      25'b0000000001000000000000000: n6838 = 1'b0;
      25'b0000000000100000000000000: n6838 = 1'b0;
      25'b0000000000010000000000000: n6838 = 1'b0;
      25'b0000000000001000000000000: n6838 = 1'b0;
      25'b0000000000000100000000000: n6838 = 1'b0;
      25'b0000000000000010000000000: n6838 = 1'b0;
      25'b0000000000000001000000000: n6838 = 1'b0;
      25'b0000000000000000100000000: n6838 = 1'b0;
      25'b0000000000000000010000000: n6838 = n5976;
      25'b0000000000000000001000000: n6838 = n5918;
      25'b0000000000000000000100000: n6838 = 1'b0;
      25'b0000000000000000000010000: n6838 = 1'b0;
      25'b0000000000000000000001000: n6838 = 1'b0;
      25'b0000000000000000000000100: n6838 = 1'b0;
      25'b0000000000000000000000010: n6838 = 1'b0;
      25'b0000000000000000000000001: n6838 = 1'b0;
      default: n6838 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6845 = 3'b000;
      25'b0100000000000000000000000: n6845 = 3'b000;
      25'b0010000000000000000000000: n6845 = 3'b000;
      25'b0001000000000000000000000: n6845 = 3'b000;
      25'b0000100000000000000000000: n6845 = 3'b000;
      25'b0000010000000000000000000: n6845 = 3'b000;
      25'b0000001000000000000000000: n6845 = 3'b000;
      25'b0000000100000000000000000: n6845 = 3'b000;
      25'b0000000010000000000000000: n6845 = 3'b000;
      25'b0000000001000000000000000: n6845 = 3'b000;
      25'b0000000000100000000000000: n6845 = 3'b000;
      25'b0000000000010000000000000: n6845 = 3'b000;
      25'b0000000000001000000000000: n6845 = 3'b000;
      25'b0000000000000100000000000: n6845 = 3'b000;
      25'b0000000000000010000000000: n6845 = 3'b000;
      25'b0000000000000001000000000: n6845 = 3'b000;
      25'b0000000000000000100000000: n6845 = 3'b000;
      25'b0000000000000000010000000: n6845 = 3'b000;
      25'b0000000000000000001000000: n6845 = 3'b000;
      25'b0000000000000000000100000: n6845 = 3'b111;
      25'b0000000000000000000010000: n6845 = 3'b110;
      25'b0000000000000000000001000: n6845 = 3'b101;
      25'b0000000000000000000000100: n6845 = 3'b100;
      25'b0000000000000000000000010: n6845 = 3'b000;
      25'b0000000000000000000000001: n6845 = 3'b000;
      default: n6845 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6848 = 1'b0;
      25'b0100000000000000000000000: n6848 = 1'b0;
      25'b0010000000000000000000000: n6848 = 1'b0;
      25'b0001000000000000000000000: n6848 = 1'b0;
      25'b0000100000000000000000000: n6848 = 1'b0;
      25'b0000010000000000000000000: n6848 = 1'b0;
      25'b0000001000000000000000000: n6848 = n6435;
      25'b0000000100000000000000000: n6848 = 1'b0;
      25'b0000000010000000000000000: n6848 = 1'b0;
      25'b0000000001000000000000000: n6848 = 1'b0;
      25'b0000000000100000000000000: n6848 = 1'b0;
      25'b0000000000010000000000000: n6848 = 1'b0;
      25'b0000000000001000000000000: n6848 = 1'b0;
      25'b0000000000000100000000000: n6848 = 1'b0;
      25'b0000000000000010000000000: n6848 = 1'b0;
      25'b0000000000000001000000000: n6848 = 1'b0;
      25'b0000000000000000100000000: n6848 = 1'b0;
      25'b0000000000000000010000000: n6848 = 1'b0;
      25'b0000000000000000001000000: n6848 = 1'b0;
      25'b0000000000000000000100000: n6848 = 1'b0;
      25'b0000000000000000000010000: n6848 = 1'b0;
      25'b0000000000000000000001000: n6848 = 1'b0;
      25'b0000000000000000000000100: n6848 = 1'b0;
      25'b0000000000000000000000010: n6848 = 1'b0;
      25'b0000000000000000000000001: n6848 = 1'b0;
      default: n6848 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6851 = 1'b0;
      25'b0100000000000000000000000: n6851 = 1'b0;
      25'b0010000000000000000000000: n6851 = 1'b0;
      25'b0001000000000000000000000: n6851 = 1'b0;
      25'b0000100000000000000000000: n6851 = 1'b0;
      25'b0000010000000000000000000: n6851 = 1'b0;
      25'b0000001000000000000000000: n6851 = 1'b0;
      25'b0000000100000000000000000: n6851 = 1'b0;
      25'b0000000010000000000000000: n6851 = 1'b0;
      25'b0000000001000000000000000: n6851 = 1'b0;
      25'b0000000000100000000000000: n6851 = 1'b0;
      25'b0000000000010000000000000: n6851 = 1'b0;
      25'b0000000000001000000000000: n6851 = 1'b0;
      25'b0000000000000100000000000: n6851 = 1'b0;
      25'b0000000000000010000000000: n6851 = 1'b0;
      25'b0000000000000001000000000: n6851 = 1'b0;
      25'b0000000000000000100000000: n6851 = n6032;
      25'b0000000000000000010000000: n6851 = 1'b0;
      25'b0000000000000000001000000: n6851 = 1'b0;
      25'b0000000000000000000100000: n6851 = 1'b0;
      25'b0000000000000000000010000: n6851 = 1'b0;
      25'b0000000000000000000001000: n6851 = 1'b0;
      25'b0000000000000000000000100: n6851 = 1'b0;
      25'b0000000000000000000000010: n6851 = 1'b0;
      25'b0000000000000000000000001: n6851 = 1'b0;
      default: n6851 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6854 = 1'b0;
      25'b0100000000000000000000000: n6854 = 1'b0;
      25'b0010000000000000000000000: n6854 = 1'b0;
      25'b0001000000000000000000000: n6854 = 1'b0;
      25'b0000100000000000000000000: n6854 = 1'b0;
      25'b0000010000000000000000000: n6854 = 1'b0;
      25'b0000001000000000000000000: n6854 = 1'b0;
      25'b0000000100000000000000000: n6854 = 1'b0;
      25'b0000000010000000000000000: n6854 = 1'b0;
      25'b0000000001000000000000000: n6854 = 1'b0;
      25'b0000000000100000000000000: n6854 = 1'b0;
      25'b0000000000010000000000000: n6854 = 1'b0;
      25'b0000000000001000000000000: n6854 = 1'b0;
      25'b0000000000000100000000000: n6854 = 1'b0;
      25'b0000000000000010000000000: n6854 = 1'b0;
      25'b0000000000000001000000000: n6854 = n6090;
      25'b0000000000000000100000000: n6854 = 1'b0;
      25'b0000000000000000010000000: n6854 = 1'b0;
      25'b0000000000000000001000000: n6854 = 1'b0;
      25'b0000000000000000000100000: n6854 = 1'b0;
      25'b0000000000000000000010000: n6854 = 1'b0;
      25'b0000000000000000000001000: n6854 = 1'b0;
      25'b0000000000000000000000100: n6854 = 1'b0;
      25'b0000000000000000000000010: n6854 = 1'b0;
      25'b0000000000000000000000001: n6854 = 1'b0;
      default: n6854 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6857 = 1'b0;
      25'b0100000000000000000000000: n6857 = 1'b0;
      25'b0010000000000000000000000: n6857 = n6684;
      25'b0001000000000000000000000: n6857 = n6614;
      25'b0000100000000000000000000: n6857 = 1'b0;
      25'b0000010000000000000000000: n6857 = 1'b0;
      25'b0000001000000000000000000: n6857 = 1'b0;
      25'b0000000100000000000000000: n6857 = 1'b0;
      25'b0000000010000000000000000: n6857 = 1'b0;
      25'b0000000001000000000000000: n6857 = 1'b0;
      25'b0000000000100000000000000: n6857 = 1'b0;
      25'b0000000000010000000000000: n6857 = 1'b0;
      25'b0000000000001000000000000: n6857 = 1'b0;
      25'b0000000000000100000000000: n6857 = 1'b0;
      25'b0000000000000010000000000: n6857 = 1'b0;
      25'b0000000000000001000000000: n6857 = 1'b0;
      25'b0000000000000000100000000: n6857 = 1'b0;
      25'b0000000000000000010000000: n6857 = 1'b0;
      25'b0000000000000000001000000: n6857 = 1'b0;
      25'b0000000000000000000100000: n6857 = 1'b0;
      25'b0000000000000000000010000: n6857 = 1'b0;
      25'b0000000000000000000001000: n6857 = 1'b0;
      25'b0000000000000000000000100: n6857 = 1'b0;
      25'b0000000000000000000000010: n6857 = 1'b0;
      25'b0000000000000000000000001: n6857 = 1'b0;
      default: n6857 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6860 = 1'b0;
      25'b0100000000000000000000000: n6860 = 1'b0;
      25'b0010000000000000000000000: n6860 = 1'b0;
      25'b0001000000000000000000000: n6860 = 1'b0;
      25'b0000100000000000000000000: n6860 = 1'b0;
      25'b0000010000000000000000000: n6860 = 1'b0;
      25'b0000001000000000000000000: n6860 = 1'b0;
      25'b0000000100000000000000000: n6860 = 1'b0;
      25'b0000000010000000000000000: n6860 = n6352;
      25'b0000000001000000000000000: n6860 = 1'b0;
      25'b0000000000100000000000000: n6860 = 1'b0;
      25'b0000000000010000000000000: n6860 = 1'b0;
      25'b0000000000001000000000000: n6860 = 1'b0;
      25'b0000000000000100000000000: n6860 = 1'b0;
      25'b0000000000000010000000000: n6860 = 1'b0;
      25'b0000000000000001000000000: n6860 = 1'b0;
      25'b0000000000000000100000000: n6860 = 1'b0;
      25'b0000000000000000010000000: n6860 = 1'b0;
      25'b0000000000000000001000000: n6860 = 1'b0;
      25'b0000000000000000000100000: n6860 = 1'b0;
      25'b0000000000000000000010000: n6860 = 1'b0;
      25'b0000000000000000000001000: n6860 = 1'b0;
      25'b0000000000000000000000100: n6860 = 1'b0;
      25'b0000000000000000000000010: n6860 = 1'b0;
      25'b0000000000000000000000001: n6860 = 1'b0;
      default: n6860 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6863 = 1'b0;
      25'b0100000000000000000000000: n6863 = 1'b0;
      25'b0010000000000000000000000: n6863 = 1'b0;
      25'b0001000000000000000000000: n6863 = 1'b0;
      25'b0000100000000000000000000: n6863 = 1'b0;
      25'b0000010000000000000000000: n6863 = 1'b0;
      25'b0000001000000000000000000: n6863 = 1'b0;
      25'b0000000100000000000000000: n6863 = n6396;
      25'b0000000010000000000000000: n6863 = 1'b0;
      25'b0000000001000000000000000: n6863 = 1'b0;
      25'b0000000000100000000000000: n6863 = 1'b0;
      25'b0000000000010000000000000: n6863 = 1'b0;
      25'b0000000000001000000000000: n6863 = 1'b0;
      25'b0000000000000100000000000: n6863 = 1'b0;
      25'b0000000000000010000000000: n6863 = 1'b0;
      25'b0000000000000001000000000: n6863 = 1'b0;
      25'b0000000000000000100000000: n6863 = 1'b0;
      25'b0000000000000000010000000: n6863 = 1'b0;
      25'b0000000000000000001000000: n6863 = 1'b0;
      25'b0000000000000000000100000: n6863 = 1'b0;
      25'b0000000000000000000010000: n6863 = 1'b0;
      25'b0000000000000000000001000: n6863 = 1'b0;
      25'b0000000000000000000000100: n6863 = 1'b0;
      25'b0000000000000000000000010: n6863 = 1'b0;
      25'b0000000000000000000000001: n6863 = 1'b0;
      default: n6863 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6866 = 1'b0;
      25'b0100000000000000000000000: n6866 = 1'b0;
      25'b0010000000000000000000000: n6866 = 1'b0;
      25'b0001000000000000000000000: n6866 = 1'b0;
      25'b0000100000000000000000000: n6866 = 1'b0;
      25'b0000010000000000000000000: n6866 = n6486;
      25'b0000001000000000000000000: n6866 = 1'b0;
      25'b0000000100000000000000000: n6866 = 1'b0;
      25'b0000000010000000000000000: n6866 = 1'b0;
      25'b0000000001000000000000000: n6866 = 1'b0;
      25'b0000000000100000000000000: n6866 = 1'b0;
      25'b0000000000010000000000000: n6866 = 1'b0;
      25'b0000000000001000000000000: n6866 = 1'b0;
      25'b0000000000000100000000000: n6866 = 1'b0;
      25'b0000000000000010000000000: n6866 = 1'b0;
      25'b0000000000000001000000000: n6866 = 1'b0;
      25'b0000000000000000100000000: n6866 = 1'b0;
      25'b0000000000000000010000000: n6866 = 1'b0;
      25'b0000000000000000001000000: n6866 = 1'b0;
      25'b0000000000000000000100000: n6866 = 1'b0;
      25'b0000000000000000000010000: n6866 = 1'b0;
      25'b0000000000000000000001000: n6866 = 1'b0;
      25'b0000000000000000000000100: n6866 = 1'b0;
      25'b0000000000000000000000010: n6866 = 1'b0;
      25'b0000000000000000000000001: n6866 = 1'b0;
      default: n6866 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6869 = 2'b00;
      25'b0100000000000000000000000: n6869 = 2'b00;
      25'b0010000000000000000000000: n6869 = n6687;
      25'b0001000000000000000000000: n6869 = n6617;
      25'b0000100000000000000000000: n6869 = n6538;
      25'b0000010000000000000000000: n6869 = n6489;
      25'b0000001000000000000000000: n6869 = 2'b00;
      25'b0000000100000000000000000: n6869 = n6399;
      25'b0000000010000000000000000: n6869 = n6355;
      25'b0000000001000000000000000: n6869 = n6304;
      25'b0000000000100000000000000: n6869 = n6219;
      25'b0000000000010000000000000: n6869 = 2'b00;
      25'b0000000000001000000000000: n6869 = 2'b00;
      25'b0000000000000100000000000: n6869 = 2'b00;
      25'b0000000000000010000000000: n6869 = 2'b00;
      25'b0000000000000001000000000: n6869 = 2'b00;
      25'b0000000000000000100000000: n6869 = 2'b00;
      25'b0000000000000000010000000: n6869 = 2'b00;
      25'b0000000000000000001000000: n6869 = 2'b00;
      25'b0000000000000000000100000: n6869 = 2'b00;
      25'b0000000000000000000010000: n6869 = 2'b00;
      25'b0000000000000000000001000: n6869 = 2'b00;
      25'b0000000000000000000000100: n6869 = 2'b00;
      25'b0000000000000000000000010: n6869 = 2'b00;
      25'b0000000000000000000000001: n6869 = 2'b00;
      default: n6869 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6875 = 2'b11;
      25'b0100000000000000000000000: n6875 = 2'b11;
      25'b0010000000000000000000000: n6875 = 2'b11;
      25'b0001000000000000000000000: n6875 = 2'b11;
      25'b0000100000000000000000000: n6875 = 2'b11;
      25'b0000010000000000000000000: n6875 = 2'b11;
      25'b0000001000000000000000000: n6875 = 2'b11;
      25'b0000000100000000000000000: n6875 = 2'b11;
      25'b0000000010000000000000000: n6875 = 2'b11;
      25'b0000000001000000000000000: n6875 = 2'b11;
      25'b0000000000100000000000000: n6875 = 2'b11;
      25'b0000000000010000000000000: n6875 = 2'b10;
      25'b0000000000001000000000000: n6875 = 2'b01;
      25'b0000000000000100000000000: n6875 = 2'b00;
      25'b0000000000000010000000000: n6875 = 2'b11;
      25'b0000000000000001000000000: n6875 = 2'b11;
      25'b0000000000000000100000000: n6875 = 2'b11;
      25'b0000000000000000010000000: n6875 = 2'b11;
      25'b0000000000000000001000000: n6875 = 2'b11;
      25'b0000000000000000000100000: n6875 = 2'b11;
      25'b0000000000000000000010000: n6875 = 2'b11;
      25'b0000000000000000000001000: n6875 = 2'b11;
      25'b0000000000000000000000100: n6875 = 2'b11;
      25'b0000000000000000000000010: n6875 = 2'b11;
      25'b0000000000000000000000001: n6875 = 2'b11;
      default: n6875 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6878 = 1'b0;
      25'b0100000000000000000000000: n6878 = 1'b0;
      25'b0010000000000000000000000: n6878 = n6690;
      25'b0001000000000000000000000: n6878 = n6620;
      25'b0000100000000000000000000: n6878 = 1'b0;
      25'b0000010000000000000000000: n6878 = 1'b0;
      25'b0000001000000000000000000: n6878 = 1'b0;
      25'b0000000100000000000000000: n6878 = n6402;
      25'b0000000010000000000000000: n6878 = n6358;
      25'b0000000001000000000000000: n6878 = n6308;
      25'b0000000000100000000000000: n6878 = n6223;
      25'b0000000000010000000000000: n6878 = 1'b0;
      25'b0000000000001000000000000: n6878 = 1'b0;
      25'b0000000000000100000000000: n6878 = 1'b0;
      25'b0000000000000010000000000: n6878 = 1'b0;
      25'b0000000000000001000000000: n6878 = n6094;
      25'b0000000000000000100000000: n6878 = n6035;
      25'b0000000000000000010000000: n6878 = 1'b0;
      25'b0000000000000000001000000: n6878 = 1'b0;
      25'b0000000000000000000100000: n6878 = 1'b0;
      25'b0000000000000000000010000: n6878 = 1'b0;
      25'b0000000000000000000001000: n6878 = 1'b0;
      25'b0000000000000000000000100: n6878 = 1'b0;
      25'b0000000000000000000000010: n6878 = 1'b0;
      25'b0000000000000000000000001: n6878 = 1'b0;
      default: n6878 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6721)
      25'b1000000000000000000000000: n6881 = 1'b0;
      25'b0100000000000000000000000: n6881 = 1'b0;
      25'b0010000000000000000000000: n6881 = n6693;
      25'b0001000000000000000000000: n6881 = n6623;
      25'b0000100000000000000000000: n6881 = n6541;
      25'b0000010000000000000000000: n6881 = 1'b0;
      25'b0000001000000000000000000: n6881 = 1'b0;
      25'b0000000100000000000000000: n6881 = n6405;
      25'b0000000010000000000000000: n6881 = n6361;
      25'b0000000001000000000000000: n6881 = 1'b0;
      25'b0000000000100000000000000: n6881 = 1'b0;
      25'b0000000000010000000000000: n6881 = 1'b0;
      25'b0000000000001000000000000: n6881 = 1'b0;
      25'b0000000000000100000000000: n6881 = 1'b0;
      25'b0000000000000010000000000: n6881 = 1'b0;
      25'b0000000000000001000000000: n6881 = 1'b0;
      25'b0000000000000000100000000: n6881 = n6038;
      25'b0000000000000000010000000: n6881 = n5980;
      25'b0000000000000000001000000: n6881 = 1'b0;
      25'b0000000000000000000100000: n6881 = 1'b0;
      25'b0000000000000000000010000: n6881 = 1'b0;
      25'b0000000000000000000001000: n6881 = 1'b0;
      25'b0000000000000000000000100: n6881 = 1'b0;
      25'b0000000000000000000000010: n6881 = 1'b0;
      25'b0000000000000000000000001: n6881 = 1'b0;
      default: n6881 = 1'bX;
    endcase
  /*# t80_mcode.vhd:262:17 */
  assign n6882 = {n5339, n4251};
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6883 = n5317;
      2'b01: n6883 = n4013;
      default: n6883 = n6737;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6885 = n5319;
      2'b01: n6885 = n4018;
      default: n6885 = n6743;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6887 = 2'b00;
      2'b01: n6887 = n4024;
      default: n6887 = 2'b00;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6890 = 1'b0;
      2'b01: n6890 = n4027;
      default: n6890 = n6746;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6893 = 1'b0;
      2'b01: n6893 = n4030;
      default: n6893 = n6749;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  assign n6895 = n6755[1:0]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6897 = 2'b00;
      2'b01: n6897 = n4042;
      default: n6897 = n6895;
    endcase
  /*# t80_mcode.vhd:271:17 */
  assign n6898 = n4054[0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  assign n6899 = n6755[2]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6901 = 1'b0;
      2'b01: n6901 = n6898;
      default: n6901 = n6899;
    endcase
  /*# t80_mcode.vhd:271:17 */
  assign n6902 = n4054[1]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6904 = 1'b0;
      2'b01: n6904 = n6902;
      default: n6904 = n6761;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6908 = n5322;
      2'b01: n6908 = n4063;
      default: n6908 = n6764;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6911 = 1'b0;
      2'b01: n6911 = n4066;
      default: n6911 = n6768;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6913 = n4252;
      2'b01: n6913 = n4070;
      default: n6913 = n6774;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6915 = 1'b0;
      2'b01: n6915 = n4074;
      default: n6915 = n6780;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  assign n6918 = n5324[0]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6919 = n6918;
      2'b01: n6919 = n4099;
      default: n6919 = n6792;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  assign n6920 = n5324[2:1]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6921 = n6920;
      2'b01: n6921 = n4124;
      default: n6921 = n6804;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6923 = 1'b0;
      2'b01: n6923 = n4143;
      default: n6923 = n6813;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6927 = n5326;
      2'b01: n6927 = n4149;
      default: n6927 = n6816;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6928 = n5329;
      2'b01: n6928 = n4157;
      default: n6928 = n6820;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6931 = 1'b0;
      2'b01: n6931 = n4162;
      default: n6931 = n6823;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6934 = 1'b0;
      2'b01: n6934 = n4165;
      default: n6934 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6936 = n5331;
      2'b01: n6936 = n4168;
      default: n6936 = n6826;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6939 = 1'b0;
      2'b01: n6939 = n4171;
      default: n6939 = n6829;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6942 = 1'b0;
      2'b01: n6942 = n4174;
      default: n6942 = n6832;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6945 = 1'b0;
      2'b01: n6945 = n4177;
      default: n6945 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6948 = 1'b0;
      2'b01: n6948 = n4181;
      default: n6948 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6951 = 1'b0;
      2'b01: n6951 = n4184;
      default: n6951 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6954 = 1'b0;
      2'b01: n6954 = n4187;
      default: n6954 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6957 = 1'b0;
      2'b01: n6957 = n4190;
      default: n6957 = n6835;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6960 = 1'b0;
      2'b01: n6960 = n4193;
      default: n6960 = n6838;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6963 = 1'b0;
      2'b01: n6963 = n4197;
      default: n6963 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6966 = 3'b000;
      2'b01: n6966 = 3'b000;
      default: n6966 = n6845;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6969 = 1'b0;
      2'b01: n6969 = n4201;
      default: n6969 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6972 = 1'b0;
      2'b01: n6972 = n4205;
      default: n6972 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6975 = 1'b0;
      2'b01: n6975 = n4209;
      default: n6975 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6978 = 1'b0;
      2'b01: n6978 = n4213;
      default: n6978 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6981 = 1'b0;
      2'b01: n6981 = n4216;
      default: n6981 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6984 = 1'b0;
      2'b01: n6984 = n4220;
      default: n6984 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6987 = 1'b0;
      2'b01: n6987 = n4224;
      default: n6987 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6990 = 1'b0;
      2'b01: n6990 = n4228;
      default: n6990 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6993 = 1'b0;
      2'b01: n6993 = 1'b0;
      default: n6993 = n6848;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6996 = 1'b0;
      2'b01: n6996 = 1'b0;
      default: n6996 = n6851;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n6999 = 1'b0;
      2'b01: n6999 = 1'b0;
      default: n6999 = n6854;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7002 = 1'b0;
      2'b01: n7002 = 1'b0;
      default: n7002 = n6857;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7005 = 1'b0;
      2'b01: n7005 = 1'b0;
      default: n7005 = n6860;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7008 = 1'b0;
      2'b01: n7008 = 1'b0;
      default: n7008 = n6863;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7011 = 1'b0;
      2'b01: n7011 = 1'b0;
      default: n7011 = n6866;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7014 = 2'b00;
      2'b01: n7014 = n4231;
      default: n7014 = n6869;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7017 = 1'b0;
      2'b01: n7017 = n4235;
      default: n7017 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7020 = 1'b0;
      2'b01: n7020 = n4239;
      default: n7020 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7023 = 2'b11;
      2'b01: n7023 = 2'b11;
      default: n7023 = n6875;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7026 = 1'b0;
      2'b01: n7026 = n4243;
      default: n7026 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7029 = 1'b0;
      2'b01: n7029 = n4246;
      default: n7029 = n6878;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7031 = n5334;
      2'b01: n7031 = n4249;
      default: n7031 = n6881;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6882)
      2'b10: n7034 = n5337;
      2'b01: n7034 = 1'b0;
      default: n7034 = 1'b0;
    endcase
  /*# t80_mcode.vhd:2052:35 */
  assign n7037 = mcycle == 3'b110;
  /*# t80_mcode.vhd:2060:40 */
  assign n7039 = ir == 8'b00110110;
  /*# t80_mcode.vhd:2060:60 */
  assign n7041 = ir == 8'b11001011;
  /*# t80_mcode.vhd:2060:53 */
  assign n7042 = n7039 | n7041;
  /*# t80_mcode.vhd:2052:25 */
  assign n7044 = n7047 ? 3'b111 : n6936;
  /*# t80_mcode.vhd:2052:25 */
  assign n7046 = n7037 ? 1'b1 : n6890;
  /*# t80_mcode.vhd:2052:25 */
  assign n7047 = n7042 & n7037;
  /*# t80_mcode.vhd:2064:35 */
  assign n7049 = mcycle == 3'b111;
  /*# t80_mcode.vhd:2068:41 */
  assign n7051 = iset != 2'b01;
  /*# t80_mcode.vhd:2064:25 */
  assign n7053 = n7070 ? 3'b010 : n7044;
  /*# t80_mcode.vhd:2073:40 */
  assign n7056 = ir == 8'b00110110;
  /*# t80_mcode.vhd:2073:61 */
  assign n7058 = iset == 2'b01;
  /*# t80_mcode.vhd:2073:53 */
  assign n7059 = n7056 | n7058;
  /*# t80_mcode.vhd:2064:25 */
  assign n7061 = n7066 ? 1'b1 : n7046;
  /*# t80_mcode.vhd:2073:33 */
  assign n7063 = n7059 ? n7029 : 1'b1;
  /*# t80_mcode.vhd:2064:25 */
  assign n7065 = n7049 ? 3'b101 : n6885;
  /*# t80_mcode.vhd:2064:25 */
  assign n7066 = n7059 & n7049;
  /*# t80_mcode.vhd:2064:25 */
  assign n7067 = {1'b0, n2042};
  /*# t80_mcode.vhd:108:17 */
  assign n7068 = {n6923, n6921, n6919};
  /*# t80_mcode.vhd:2064:25 */
  assign n7069 = n7049 ? n7067 : n7068;
  /*# t80_mcode.vhd:2064:25 */
  assign n7070 = n7051 & n7049;
  /*# t80_mcode.vhd:2064:25 */
  assign n7071 = n7049 ? n7063 : n7029;
  /*# t80_mcode.vhd:104:17 */
  assign n7075 = {n6904, n6901, n6897};
  /*# t80_mcode.vhd:107:17 */
  assign n7076 = {n6915, n6913};
endmodule

module t80_Brtl_0_0_1_0_1_2_3_4_5_6_7
  (input  reset_n,
   input  clk_n,
   input  cen,
   input  wait_n,
   input  int_n,
   input  nmi_n,
   input  busrq_n,
   output m1_n,
   output iorq,
   output noread,
   output write,
   output rfsh_n,
   output halt_n,
   output busak_n,
   output [15:0] a,
   input  [7:0] dinst,
   input  [7:0] di,
   output [7:0] \do ,
   output [2:0] mc,
   output [2:0] ts,
   output intcycle_n,
   input  r800_mode,
   output inte,
   output stop,
   input  out0,
   output [211:0] \reg ,
   input  dirset,
   input  [211:0] dir);
  wire [7:0] acc;
  wire [7:0] f;
  wire [7:0] ap;
  wire [7:0] fp;
  wire [7:0] i;
  wire [7:0] r;
  wire [15:0] sp;
  wire [15:0] pc;
  wire [7:0] regdih;
  wire [7:0] regdil;
  wire [15:0] regbusa;
  wire [15:0] regbusb;
  wire [15:0] regbusc;
  wire [2:0] regaddra_r;
  wire [2:0] regaddra;
  wire [2:0] regaddrb_r;
  wire [2:0] regaddrb;
  wire [2:0] regaddrc;
  wire regweh;
  wire regwel;
  wire alternate;
  wire [15:0] wz;
  wire [7:0] ir;
  wire [1:0] iset;
  wire [15:0] regbusa_r;
  wire [31:0] mulu_prod32;
  wire [31:0] mulu_tmp;
  wire [15:0] mulu_fakt1;
  wire [15:0] id16;
  wire [7:0] save_mux;
  wire [2:0] tstate;
  wire [2:0] mcycle;
  wire inte_ff1;
  wire inte_ff2;
  wire ldair;
  wire halt_ff;
  wire busreq_s;
  wire busack;
  wire clken;
  wire nmi_s;
  wire [1:0] istatus;
  wire [7:0] di_reg;
  wire t_res;
  wire [1:0] xy_state;
  wire [2:0] pre_xy_f_m;
  wire nextis_xy_fetch;
  wire xy_ind;
  wire no_btr;
  wire btr_r;
  wire auto_wait;
  wire auto_wait_t1;
  wire auto_wait_t2;
  wire incdecz;
  wire [7:0] busb;
  wire [7:0] busa;
  wire [7:0] alu_q;
  wire [7:0] f_out;
  wire [4:0] read_to_reg_r;
  wire arith16_r;
  wire z16_r;
  wire [3:0] alu_op_r;
  wire save_alu_r;
  wire preservec_r;
  wire [2:0] mcycles;
  wire [2:0] mcycles_d;
  wire [2:0] tstates;
  wire intcycle;
  wire nmicycle;
  wire inc_pc;
  wire inc_wz;
  wire [3:0] incdec_16;
  wire [1:0] prefix;
  wire read_to_acc;
  wire read_to_reg;
  wire [3:0] set_busb_to;
  wire [3:0] set_busa_to;
  wire [3:0] alu_op;
  wire save_alu;
  wire preservec;
  wire arith16;
  wire [2:0] set_addr_to;
  wire jump;
  wire jumpe;
  wire jumpxy;
  wire call;
  wire rstp;
  wire ldz;
  wire ldw;
  wire ldsphl;
  wire iorq_i;
  wire [2:0] special_ld;
  wire exchangedh;
  wire exchangerp;
  wire exchangeaf;
  wire exchangers;
  wire i_djnz;
  wire i_cpl;
  wire i_ccf;
  wire i_scf;
  wire i_retn;
  wire i_bt;
  wire i_bc;
  wire i_btr;
  wire i_rld;
  wire i_rrd;
  wire i_rxdd;
  wire i_inrc;
  wire i_mulub;
  wire i_mulu;
  wire [1:0] setwz;
  wire setdi;
  wire setei;
  wire [1:0] imode;
  wire halt;
  wire xybit_undoc;
  wire [127:0] dor;
  wire [1:0] n189;
  wire [3:0] n190;
  wire [131:0] n191;
  wire [147:0] n192;
  wire [163:0] n193;
  wire [171:0] n194;
  wire [179:0] n195;
  wire [187:0] n196;
  wire [195:0] n197;
  wire [203:0] n198;
  wire [211:0] n199;
  wire n200;
  wire [211:0] n201;
  wire [1:0] n202;
  wire [3:0] n203;
  wire [15:0] n204;
  wire [19:0] n205;
  wire [47:0] n206;
  wire [67:0] n207;
  wire [15:0] n208;
  wire [83:0] n209;
  wire [47:0] n210;
  wire [131:0] n211;
  wire [147:0] n212;
  wire [163:0] n213;
  wire [171:0] n214;
  wire [179:0] n215;
  wire [187:0] n216;
  wire [195:0] n217;
  wire [203:0] n218;
  wire [211:0] n219;
  wire [5:0] n270;
  wire n273;
  wire n274;
  wire n276;
  wire n277;
  wire n281;
  wire n282;
  wire n283;
  wire n285;
  wire n287;
  wire n289;
  wire n290;
  wire n291;
  wire n293;
  wire n295;
  wire n296;
  wire n297;
  wire n298;
  wire n299;
  wire [7:0] n301;
  wire n302;
  wire [7:0] n303;
  wire n308;
  wire [7:0] n310;
  wire [7:0] n311;
  wire [7:0] n312;
  wire [7:0] n313;
  wire [7:0] n314;
  wire [7:0] n315;
  wire [15:0] n316;
  wire [15:0] n317;
  wire [15:0] n318;
  wire [1:0] n319;
  wire n321;
  wire [1:0] n322;
  wire n324;
  wire n325;
  wire n326;
  wire n327;
  wire n328;
  wire n329;
  wire n331;
  wire n332;
  wire n335;
  wire n337;
  wire n338;
  wire n339;
  wire n340;
  wire [30:0] n341;
  wire n343;
  wire n344;
  wire [6:0] n345;
  wire [6:0] n347;
  wire n348;
  wire n349;
  wire n350;
  wire n351;
  wire n352;
  wire n353;
  wire n354;
  wire n355;
  wire n356;
  wire n357;
  wire [15:0] n359;
  wire [15:0] n360;
  wire n362;
  wire n363;
  wire n365;
  wire n366;
  wire n367;
  wire n368;
  wire [7:0] n370;
  wire [7:0] n372;
  wire n374;
  wire n376;
  wire n377;
  wire [1:0] n380;
  wire n382;
  wire [1:0] n384;
  wire n386;
  wire [1:0] n388;
  wire [1:0] n389;
  wire n390;
  wire [1:0] n392;
  wire [1:0] n395;
  wire n397;
  wire [15:0] n398;
  wire [15:0] n399;
  wire [6:0] n400;
  wire [6:0] n401;
  wire n402;
  wire [7:0] n403;
  wire [1:0] n404;
  wire [1:0] n405;
  wire n406;
  wire n408;
  wire n410;
  wire [1:0] n412;
  wire n413;
  wire n415;
  wire n416;
  wire n417;
  wire n418;
  wire n419;
  wire [7:0] n420;
  wire [7:0] n421;
  wire n422;
  wire n423;
  wire n424;
  wire n426;
  wire n427;
  wire n429;
  wire n430;
  wire [7:0] n431;
  wire [7:0] n432;
  wire n434;
  wire n436;
  wire [15:0] n439;
  wire [15:0] n440;
  wire [15:0] n441;
  wire [15:0] n442;
  wire n443;
  wire n445;
  wire [15:0] n446;
  wire [15:0] n449;
  wire n451;
  wire n453;
  wire n455;
  wire [15:0] n458;
  wire [15:0] n459;
  wire n461;
  wire [7:0] n462;
  wire [7:0] n465;
  wire [15:0] n466;
  wire [15:0] n467;
  wire n469;
  wire n471;
  wire [15:0] n474;
  wire [15:0] n475;
  wire n477;
  wire [7:0] n478;
  wire [7:0] n481;
  wire [15:0] n482;
  wire [15:0] n483;
  wire n485;
  wire [15:0] n487;
  wire [7:0] n488;
  wire n490;
  wire [7:0] n491;
  wire [15:0] n492;
  wire [15:0] n495;
  wire [15:0] n496;
  wire n498;
  wire [7:0] n499;
  wire [7:0] n502;
  wire [15:0] n503;
  wire [15:0] n504;
  wire [15:0] n505;
  wire [15:0] n506;
  wire [15:0] n507;
  wire n509;
  wire [5:0] n510;
  wire [7:0] n511;
  wire [7:0] n512;
  wire [7:0] n513;
  wire [7:0] n514;
  wire [7:0] n515;
  wire [7:0] n516;
  reg [7:0] n517;
  wire [7:0] n518;
  wire [7:0] n519;
  wire [7:0] n520;
  wire [7:0] n521;
  wire [7:0] n522;
  wire [7:0] n523;
  reg [7:0] n524;
  reg [15:0] n525;
  wire [15:0] n526;
  wire [15:0] n527;
  wire [15:0] n528;
  wire [15:0] n529;
  wire [15:0] n530;
  wire [15:0] n531;
  wire [15:0] n533;
  wire [15:0] n535;
  wire [15:0] n536;
  wire [15:0] n537;
  wire [15:0] n538;
  wire [15:0] n539;
  wire [15:0] n540;
  wire [15:0] n541;
  wire [15:0] n542;
  wire [15:0] n543;
  wire [15:0] n544;
  wire [15:0] n545;
  wire [15:0] n546;
  wire [7:0] n547;
  wire [7:0] n548;
  wire [7:0] n549;
  wire [7:0] n550;
  wire [7:0] n551;
  wire n553;
  wire [15:0] n554;
  wire [15:0] n555;
  wire [7:0] n556;
  wire n557;
  wire n558;
  wire n560;
  wire n561;
  wire [7:0] n563;
  wire [2:0] n564;
  wire n565;
  wire n566;
  wire [2:0] n567;
  wire [2:0] n568;
  wire n569;
  wire n570;
  wire n571;
  wire n572;
  wire n573;
  wire [1:0] n575;
  wire [2:0] n576;
  wire n577;
  wire [1:0] n578;
  wire [1:0] n579;
  wire [2:0] n580;
  wire n582;
  wire n584;
  wire [1:0] n586;
  wire [2:0] n587;
  wire [1:0] n588;
  wire [2:0] n589;
  wire [15:0] n590;
  wire n591;
  wire [1:0] n592;
  wire [1:0] n593;
  wire [2:0] n594;
  wire [2:0] n595;
  wire [15:0] n596;
  wire [15:0] n597;
  wire n598;
  wire [3:0] n600;
  wire n602;
  wire [30:0] n603;
  wire n605;
  wire n606;
  wire n607;
  wire n608;
  wire [30:0] n609;
  wire n611;
  wire n612;
  wire n613;
  wire n614;
  wire n615;
  wire n616;
  wire [8:0] n618;
  wire [7:0] n619;
  wire [8:0] n621;
  wire [8:0] n622;
  wire n623;
  wire n624;
  wire n625;
  wire [8:0] n627;
  wire [8:0] n629;
  wire [8:0] n630;
  wire n631;
  wire n632;
  wire n633;
  wire n634;
  wire n635;
  wire n636;
  wire n637;
  wire n638;
  wire n639;
  wire n640;
  wire n641;
  wire n642;
  wire n643;
  wire n644;
  wire n645;
  wire n646;
  wire [2:0] n647;
  wire n648;
  wire [2:0] n649;
  wire [2:0] n650;
  wire n651;
  wire n652;
  wire n653;
  wire n654;
  wire [30:0] n656;
  wire n658;
  wire n659;
  wire n661;
  wire n663;
  wire n664;
  wire [7:0] n665;
  wire [15:0] n666;
  wire [15:0] n667;
  wire [15:0] n668;
  wire [15:0] n669;
  wire [15:0] n671;
  wire [15:0] n672;
  wire [15:0] n673;
  wire [15:0] n674;
  wire [15:0] n676;
  wire [15:0] n677;
  wire [2:0] n678;
  localparam [15:0] n679 = 16'b0000000000000000;
  wire [9:0] n680;
  wire [2:0] n681;
  wire [15:0] n682;
  wire [15:0] n683;
  wire [15:0] n684;
  wire [15:0] n685;
  wire n686;
  wire [30:0] n687;
  wire n689;
  wire n691;
  wire n692;
  wire [15:0] n693;
  wire [15:0] n694;
  wire [15:0] n695;
  wire n697;
  wire [30:0] n698;
  wire n700;
  wire n701;
  wire n702;
  wire n703;
  wire n704;
  wire [15:0] n707;
  wire [15:0] n708;
  wire n709;
  wire [30:0] n710;
  wire n712;
  wire n713;
  wire [30:0] n714;
  wire n716;
  wire n718;
  wire n719;
  wire n720;
  wire [2:0] n721;
  wire n723;
  wire n724;
  wire [15:0] n726;
  wire [15:0] n728;
  wire [15:0] n729;
  wire [15:0] n730;
  wire n731;
  wire [15:0] n732;
  wire [7:0] n733;
  wire [1:0] n734;
  wire [7:0] n735;
  wire [7:0] n736;
  wire [7:0] n737;
  wire [7:0] n738;
  wire n739;
  wire n740;
  wire [15:0] n741;
  wire [7:0] n742;
  wire [7:0] n743;
  wire [7:0] n744;
  wire [7:0] n745;
  wire n747;
  wire [15:0] n748;
  wire [15:0] n749;
  wire n750;
  wire [15:0] n751;
  wire [7:0] n752;
  wire [1:0] n753;
  wire n754;
  wire n755;
  wire n756;
  wire [3:0] n758;
  wire n761;
  wire [30:0] n764;
  wire n766;
  wire [7:0] n767;
  wire [7:0] n768;
  wire [7:0] n769;
  wire [7:0] n770;
  wire n771;
  wire [1:0] n772;
  wire n773;
  wire n775;
  wire n778;
  wire n779;
  wire n781;
  wire n784;
  wire n785;
  wire n787;
  wire n790;
  wire n791;
  wire n793;
  wire n796;
  wire n798;
  wire [2:0] n799;
  reg [7:0] n800;
  wire n801;
  reg n802;
  wire n803;
  reg n804;
  wire n805;
  reg n806;
  wire n807;
  reg n808;
  wire n809;
  reg n810;
  wire n811;
  reg n812;
  wire n813;
  reg n814;
  reg [7:0] n815;
  wire n816;
  wire [7:0] n817;
  reg [7:0] n818;
  wire [7:0] n819;
  wire [6:0] n820;
  wire [6:0] n821;
  wire [6:0] n822;
  wire [7:0] n823;
  wire n824;
  wire [7:0] n825;
  wire [7:0] n826;
  wire n827;
  wire n829;
  wire n830;
  wire n831;
  wire n832;
  wire [7:0] n833;
  wire [7:0] n834;
  wire [15:0] n835;
  wire [15:0] n836;
  wire [30:0] n837;
  wire n839;
  wire [1:0] n840;
  wire n842;
  wire n843;
  wire n845;
  wire [30:0] n846;
  wire n848;
  wire n849;
  wire n850;
  wire n852;
  wire n854;
  wire n855;
  wire n857;
  wire n859;
  wire n860;
  wire n861;
  wire [4:0] n862;
  wire n863;
  wire n865;
  wire n866;
  wire n867;
  wire n869;
  wire n870;
  wire [6:0] n871;
  wire n872;
  wire n873;
  wire n874;
  wire [7:0] n875;
  wire [7:0] n876;
  wire [7:0] n877;
  wire n878;
  wire n881;
  wire n882;
  wire n884;
  wire n887;
  wire n888;
  wire n889;
  wire n890;
  wire n891;
  wire n892;
  wire n893;
  wire n894;
  wire n895;
  wire n896;
  wire n897;
  wire n898;
  wire n899;
  wire n900;
  wire n901;
  wire n902;
  wire n903;
  wire n904;
  wire [6:0] n905;
  wire [6:0] n906;
  wire [6:0] n907;
  wire n908;
  wire [30:0] n909;
  wire n911;
  wire n912;
  wire n913;
  wire n914;
  wire n915;
  wire [7:0] n916;
  wire [3:0] n917;
  wire [3:0] n918;
  wire [7:0] n919;
  wire [7:0] n920;
  wire [3:0] n921;
  wire [3:0] n922;
  wire [7:0] n923;
  wire [7:0] n924;
  wire [7:0] n925;
  wire n926;
  wire [4:0] n929;
  wire [4:0] n930;
  wire [4:0] n931;
  wire [4:0] n933;
  wire [30:0] n935;
  wire n937;
  wire n938;
  wire n939;
  wire n940;
  wire [2:0] n943;
  wire n944;
  wire n945;
  wire [2:0] n946;
  wire [2:0] n947;
  wire [1:0] n949;
  wire n950;
  wire [30:0] n951;
  wire n953;
  wire n954;
  wire n955;
  wire [7:0] n957;
  wire [7:0] n958;
  wire n959;
  wire n960;
  wire n961;
  wire n962;
  wire n963;
  wire n964;
  wire n966;
  wire n968;
  wire n969;
  wire [30:0] n970;
  wire n972;
  wire n973;
  wire n974;
  wire n975;
  wire n976;
  wire n978;
  wire n979;
  wire n980;
  wire n982;
  wire n984;
  wire n986;
  wire n988;
  wire n990;
  wire [4:0] n991;
  reg [7:0] n992;
  reg [7:0] n993;
  wire [7:0] n994;
  reg [7:0] n995;
  wire [7:0] n996;
  reg [7:0] n997;
  wire [7:0] n998;
  reg [7:0] n999;
  wire [7:0] n1000;
  wire [7:0] n1001;
  wire [7:0] n1002;
  wire [7:0] n1003;
  wire [7:0] n1004;
  wire [15:0] n1005;
  wire [15:0] n1006;
  wire [15:0] n1007;
  wire [7:0] n1008;
  wire [7:0] n1009;
  wire [7:0] n1010;
  wire [7:0] n1011;
  wire [7:0] n1012;
  wire n1013;
  wire [7:0] n1014;
  wire [15:0] n1015;
  wire [15:0] n1016;
  wire n1017;
  wire [15:0] n1018;
  wire [7:0] n1019;
  wire [1:0] n1020;
  wire n1021;
  wire n1022;
  wire n1023;
  wire n1024;
  wire n1025;
  wire [4:0] n1026;
  wire n1027;
  wire n1028;
  wire [3:0] n1029;
  wire n1030;
  wire n1031;
  wire [2:0] n1032;
  wire n1033;
  wire [15:0] n1036;
  wire [7:0] n1037;
  wire [7:0] n1038;
  wire [7:0] n1039;
  wire [7:0] n1040;
  wire [7:0] n1041;
  wire [7:0] n1042;
  wire [7:0] n1043;
  wire [15:0] n1044;
  wire [15:0] n1045;
  wire n1046;
  wire [15:0] n1047;
  wire [7:0] n1048;
  wire [1:0] n1049;
  wire n1050;
  wire [1:0] n1051;
  wire [1:0] n1052;
  wire n1053;
  wire n1054;
  wire [4:0] n1055;
  wire n1056;
  wire n1057;
  wire [3:0] n1058;
  wire n1059;
  wire n1060;
  wire [2:0] n1061;
  wire n1062;
  wire [3:0] n1153;
  wire [19:0] n1154;
  wire [19:0] n1155;
  wire [19:0] n1156;
  wire [15:0] n1157;
  wire [19:0] n1159;
  wire [19:0] n1160;
  wire [11:0] n1161;
  wire n1166;
  wire [7:0] n1167;
  wire [7:0] n1168;
  wire [7:0] n1169;
  wire [31:0] n1171;
  wire [31:0] n1172;
  wire [31:0] n1173;
  wire [15:0] n1174;
  wire [15:0] n1175;
  wire [31:0] n1176;
  wire n1179;
  wire [1:0] n1186;
  wire [2:0] n1187;
  wire n1188;
  wire n1190;
  wire n1191;
  wire [1:0] n1192;
  wire n1194;
  wire n1195;
  wire n1196;
  wire [2:0] n1198;
  wire [2:0] n1199;
  wire [1:0] n1200;
  wire [2:0] n1201;
  wire n1202;
  wire n1204;
  wire n1205;
  wire [1:0] n1206;
  wire n1208;
  wire n1209;
  wire n1210;
  wire [2:0] n1212;
  wire [2:0] n1213;
  wire [1:0] n1214;
  wire [2:0] n1215;
  wire n1216;
  wire [2:0] n1218;
  wire [2:0] n1219;
  wire n1220;
  wire n1222;
  wire n1223;
  wire n1225;
  wire n1226;
  wire n1227;
  wire [2:0] n1229;
  wire [2:0] n1230;
  wire n1231;
  wire n1233;
  wire n1234;
  wire n1235;
  wire [30:0] n1236;
  wire n1238;
  wire [30:0] n1239;
  wire n1241;
  wire n1243;
  wire n1244;
  wire n1245;
  wire [2:0] n1246;
  wire n1248;
  wire n1249;
  wire [31:0] n1250;
  wire n1252;
  wire n1255;
  wire n1256;
  wire n1268;
  wire [2:0] n1270;
  wire [30:0] n1271;
  wire n1273;
  wire [30:0] n1274;
  wire n1276;
  wire n1278;
  wire n1279;
  wire n1280;
  wire n1281;
  wire n1282;
  wire n1284;
  wire n1285;
  wire [1:0] n1286;
  wire n1288;
  wire n1289;
  wire [2:0] n1290;
  wire [1:0] n1291;
  wire [2:0] n1292;
  wire [30:0] n1293;
  wire n1295;
  wire [30:0] n1296;
  wire n1298;
  wire n1300;
  wire n1301;
  wire n1302;
  wire n1303;
  wire n1304;
  wire [2:0] n1305;
  wire [2:0] n1307;
  wire [30:0] n1308;
  wire n1310;
  wire n1311;
  wire [2:0] n1312;
  wire [2:0] n1314;
  wire n1315;
  wire [30:0] n1316;
  wire n1318;
  wire n1319;
  wire [2:0] n1320;
  wire [2:0] n1322;
  wire [30:0] n1323;
  wire n1325;
  wire n1326;
  wire [2:0] n1327;
  wire [15:0] n1329;
  wire n1330;
  wire [15:0] n1331;
  wire [15:0] n1333;
  wire [30:0] n1336;
  wire n1338;
  wire n1339;
  wire n1340;
  wire n1341;
  wire n1342;
  wire n1344;
  wire n1345;
  wire n1346;
  wire n1347;
  wire n1348;
  wire n1349;
  wire n1351;
  wire n1353;
  wire n1354;
  wire n1356;
  wire n1357;
  wire n1359;
  wire n1360;
  wire n1362;
  wire n1363;
  wire n1365;
  wire n1366;
  reg n1368;
  reg n1370;
  wire n1372;
  wire n1375;
  wire [30:0] n1377;
  wire n1379;
  wire n1380;
  wire n1381;
  wire n1383;
  wire n1385;
  wire [30:0] n1386;
  wire n1388;
  wire [30:0] n1389;
  wire n1391;
  wire n1392;
  wire n1393;
  wire n1395;
  wire n1397;
  wire n1398;
  wire [30:0] n1399;
  wire n1401;
  wire n1402;
  wire n1404;
  wire n1405;
  wire [30:0] n1406;
  wire n1408;
  wire n1410;
  wire n1411;
  wire n1412;
  wire n1413;
  wire [1:0] n1414;
  wire n1416;
  wire n1418;
  wire n1419;
  wire n1421;
  wire n1422;
  reg n1424;
  reg n1426;
  wire n1427;
  wire n1428;
  wire [7:0] n1432;
  wire [7:0] n1433;
  wire [7:0] n1434;
  wire [7:0] n1435;
  wire [7:0] n1436;
  wire [7:0] n1437;
  wire [7:0] n1438;
  wire [7:0] n1439;
  wire [30:0] n1440;
  wire n1442;
  wire n1443;
  wire [7:0] n1444;
  wire [7:0] n1445;
  wire [7:0] n1446;
  wire [7:0] n1447;
  wire [30:0] n1448;
  wire n1450;
  wire n1451;
  wire [7:0] n1452;
  wire [7:0] n1453;
  wire [7:0] n1454;
  wire [7:0] n1455;
  wire n1456;
  wire [30:0] n1457;
  wire n1459;
  wire n1461;
  wire n1462;
  wire [30:0] n1463;
  wire n1465;
  wire n1467;
  wire n1468;
  wire n1469;
  wire n1470;
  wire [7:0] n1471;
  wire [7:0] n1472;
  wire [7:0] n1473;
  wire [7:0] n1474;
  wire [7:0] \regs.doah ;
  wire [7:0] \regs.doal ;
  wire [7:0] \regs.dobh ;
  wire [7:0] \regs.dobl ;
  wire [7:0] \regs.doch ;
  wire [7:0] \regs.docl ;
  wire [127:0] n1483;
  wire n1488;
  wire n1489;
  wire [7:0] n1490;
  wire [7:0] n1491;
  wire [7:0] n1492;
  wire n1494;
  wire n1496;
  wire n1497;
  wire n1499;
  wire n1500;
  wire n1502;
  wire n1503;
  wire n1505;
  wire n1506;
  wire n1508;
  wire n1509;
  wire n1511;
  wire [7:0] n1512;
  wire n1514;
  wire [7:0] n1515;
  wire n1517;
  wire n1519;
  wire n1521;
  wire [7:0] n1522;
  wire n1524;
  wire [7:0] n1525;
  wire n1527;
  wire n1529;
  wire n1530;
  wire [7:0] n1533;
  wire n1535;
  wire [9:0] n1536;
  reg [7:0] n1539;
  wire n1541;
  wire n1542;
  wire [7:0] n1543;
  wire [7:0] n1544;
  wire [7:0] n1545;
  wire n1547;
  wire n1549;
  wire n1550;
  wire n1552;
  wire n1553;
  wire n1555;
  wire n1556;
  wire n1558;
  wire n1559;
  wire n1561;
  wire n1562;
  wire n1564;
  wire [7:0] n1565;
  wire n1567;
  wire [7:0] n1568;
  wire n1570;
  wire n1572;
  wire [5:0] n1573;
  reg [7:0] n1576;
  wire [7:0] n1577;
  wire [7:0] n1578;
  wire n1586;
  wire n1588;
  wire n1589;
  wire n1591;
  wire [30:0] n1592;
  wire n1594;
  wire n1595;
  wire [30:0] n1596;
  wire n1598;
  wire n1599;
  wire n1600;
  wire n1603;
  wire n1609;
  wire n1610;
  wire n1611;
  reg n1612_oldnmi_n;
  wire n1615;
  wire n1617;
  wire n1618;
  wire n1619;
  wire n1620;
  wire n1622;
  wire n1623;
  wire n1624;
  wire n1626;
  wire n1628;
  wire n1629;
  wire n1630;
  wire n1631;
  wire n1632;
  wire n1633;
  wire n1634;
  wire n1635;
  wire n1636;
  wire n1637;
  wire n1638;
  wire n1639;
  wire n1640;
  wire n1641;
  wire n1642;
  wire n1643;
  wire n1644;
  wire n1645;
  wire n1646;
  wire n1647;
  wire n1648;
  wire n1649;
  wire [30:0] n1650;
  wire n1652;
  wire n1654;
  wire n1656;
  wire n1657;
  wire n1658;
  wire n1659;
  wire [30:0] n1660;
  wire n1662;
  wire n1664;
  wire n1666;
  wire n1667;
  wire n1668;
  wire n1669;
  wire n1671;
  wire n1673;
  wire [30:0] n1674;
  wire n1676;
  wire n1677;
  wire n1678;
  wire n1680;
  wire n1681;
  wire [30:0] n1682;
  wire n1684;
  wire n1685;
  wire n1686;
  wire n1688;
  wire n1690;
  wire n1692;
  wire [2:0] n1694;
  wire n1696;
  wire n1700;
  wire [2:0] n1702;
  wire n1703;
  wire n1704;
  wire n1706;
  wire n1707;
  wire n1708;
  wire n1709;
  wire n1711;
  wire n1712;
  wire n1713;
  wire n1714;
  wire n1716;
  wire n1717;
  wire n1718;
  wire n1719;
  wire n1721;
  wire n1723;
  wire n1726;
  wire n1728;
  wire n1729;
  wire n1731;
  wire n1733;
  wire n1737;
  wire [2:0] n1740;
  wire n1742;
  wire [2:0] n1744;
  wire n1745;
  wire n1746;
  wire n1747;
  wire n1748;
  wire n1749;
  wire n1750;
  wire [2:0] n1751;
  wire n1752;
  wire n1753;
  wire n1754;
  wire n1755;
  wire n1756;
  wire n1757;
  wire [2:0] n1759;
  wire n1760;
  wire n1761;
  wire n1762;
  wire [2:0] n1763;
  wire n1764;
  wire n1765;
  wire n1766;
  wire [2:0] n1768;
  wire [2:0] n1769;
  wire n1770;
  wire n1771;
  wire n1774;
  wire n1775;
  wire [2:0] n1776;
  wire n1777;
  wire n1778;
  wire n1779;
  wire n1780;
  wire n1782;
  wire n1783;
  wire n1784;
  wire n1785;
  wire n1786;
  wire [2:0] n1788;
  wire [2:0] n1789;
  wire n1790;
  wire [2:0] n1791;
  wire [2:0] n1792;
  wire n1793;
  wire n1794;
  wire n1795;
  wire n1797;
  wire n1798;
  wire [2:0] n1799;
  wire n1800;
  wire n1801;
  wire n1802;
  wire [2:0] n1803;
  wire [2:0] n1804;
  wire n1805;
  wire n1806;
  wire n1807;
  wire n1809;
  wire n1811;
  wire [2:0] n1812;
  wire n1813;
  wire n1814;
  wire n1815;
  wire [2:0] n1816;
  wire [2:0] n1817;
  wire n1818;
  wire n1819;
  wire n1820;
  wire n1821;
  wire n1822;
  wire [2:0] n1823;
  wire n1824;
  wire n1825;
  wire [30:0] n1826;
  wire n1828;
  wire n1830;
  wire n1831;
  wire [2:0] n1832;
  wire [2:0] n1833;
  wire n1834;
  wire n1835;
  wire n1836;
  wire n1837;
  wire n1838;
  wire n1839;
  wire [2:0] n1840;
  wire n1841;
  wire n1842;
  wire n1843;
  wire n1844;
  wire n1845;
  wire n1846;
  wire [2:0] n1847;
  wire [2:0] n1848;
  wire n1849;
  wire n1850;
  wire n1851;
  wire n1852;
  wire n1853;
  wire n1854;
  wire [2:0] n1855;
  wire n1856;
  wire n1857;
  wire n1858;
  wire n1859;
  wire n1860;
  wire n1861;
  wire n1912;
  wire n1913;
  wire n1914;
  wire [15:0] n1916;
  wire [15:0] n1917;
  wire [15:0] n1918;
  wire [31:0] n1919;
  reg n1920;
  wire n1921;
  reg n1922;
  reg [15:0] n1923;
  reg [7:0] n1924;
  reg [7:0] n1925;
  reg [7:0] n1926;
  reg [7:0] n1927;
  reg [7:0] n1928;
  reg [7:0] n1929;
  reg [7:0] n1930;
  reg [15:0] n1931;
  reg [15:0] n1932;
  wire [2:0] n1933;
  reg [2:0] n1934;
  wire [2:0] n1935;
  reg [2:0] n1936;
  wire [2:0] n1937;
  reg [2:0] n1938;
  reg n1939;
  reg [15:0] n1940;
  reg [7:0] n1941;
  reg [1:0] n1942;
  wire [15:0] n1943;
  reg [15:0] n1944;
  wire [31:0] n1945;
  reg [31:0] n1946;
  wire [15:0] n1947;
  reg [15:0] n1948;
  reg [2:0] n1949;
  reg [2:0] n1950;
  reg n1951;
  reg n1952;
  reg n1953;
  reg n1954;
  reg n1955;
  reg n1956;
  reg n1957;
  reg [1:0] n1958;
  reg [1:0] n1959;
  reg [2:0] n1960;
  reg n1961;
  reg n1962;
  reg n1963;
  reg n1964;
  reg n1965;
  wire n1966;
  reg n1967;
  wire [7:0] n1968;
  reg [7:0] n1969;
  wire [7:0] n1970;
  reg [7:0] n1971;
  reg [4:0] n1972;
  reg n1973;
  reg n1974;
  reg [3:0] n1975;
  reg n1976;
  reg n1977;
  reg [2:0] n1978;
  reg n1979;
  reg n1980;
  reg n1981;
  wire n1982;
  wire n1983;
  reg n1984;
  assign m1_n = n1920; //(module output)
  assign iorq = iorq_i; //(module output)
  assign rfsh_n = n1922; //(module output)
  assign halt_n = n1609; //(module output)
  assign busak_n = n1610; //(module output)
  assign a = n1923; //(module output)
  assign \do  = n1924; //(module output)
  assign mc = mcycle; //(module output)
  assign ts = tstate; //(module output)
  assign intcycle_n = n1611; //(module output)
  assign inte = inte_ff1; //(module output)
  assign stop = i_djnz; //(module output)
  assign \reg  = n201; //(module output)
  /*# t80.vhd:141:12 */
  assign acc = n1925; // (signal)
  /*# t80.vhd:141:17 */
  assign f = n1926; // (signal)
  /*# t80.vhd:142:12 */
  assign ap = n1927; // (signal)
  /*# t80.vhd:142:16 */
  assign fp = n1928; // (signal)
  /*# t80.vhd:143:12 */
  assign i = n1929; // (signal)
  /*# t80.vhd:144:12 */
  assign r = n1930; // (signal)
  /*# t80.vhd:145:12 */
  assign sp = n1931; // (signal)
  /*# t80.vhd:145:16 */
  assign pc = n1932; // (signal)
  /*# t80.vhd:146:12 */
  assign regdih = n1473; // (signal)
  /*# t80.vhd:147:12 */
  assign regdil = n1474; // (signal)
  /*# t80.vhd:148:12 */
  assign regbusa = n1916; // (signal)
  /*# t80.vhd:149:12 */
  assign regbusb = n1917; // (signal)
  /*# t80.vhd:150:12 */
  assign regbusc = n1918; // (signal)
  /*# t80.vhd:151:12 */
  assign regaddra_r = n1934; // (signal)
  /*# t80.vhd:152:12 */
  assign regaddra = n1290; // (signal)
  /*# t80.vhd:153:12 */
  assign regaddrb_r = n1936; // (signal)
  /*# t80.vhd:154:12 */
  assign regaddrb = n1327; // (signal)
  /*# t80.vhd:155:12 */
  assign regaddrc = n1938; // (signal)
  /*# t80.vhd:156:12 */
  assign regweh = n1427; // (signal)
  /*# t80.vhd:157:12 */
  assign regwel = n1428; // (signal)
  /*# t80.vhd:158:12 */
  assign alternate = n1939; // (signal)
  /*# t80.vhd:161:12 */
  assign wz = n1940; // (signal)
  /*# t80.vhd:162:12 */
  assign ir = n1941; // (signal)
  /*# t80.vhd:163:12 */
  assign iset = n1942; // (signal)
  /*# t80.vhd:164:12 */
  assign regbusa_r = n1944; // (signal)
  /*# t80.vhd:165:12 */
  assign mulu_prod32 = n1946; // (signal)
  /*# t80.vhd:166:12 */
  assign mulu_tmp = n1919; // (signal)
  /*# t80.vhd:167:12 */
  assign mulu_fakt1 = n1948; // (signal)
  /*# t80.vhd:169:12 */
  assign id16 = n1331; // (signal)
  /*# t80.vhd:170:12 */
  assign save_mux = n301; // (signal)
  /*# t80.vhd:172:12 */
  assign tstate = n1949; // (signal)
  /*# t80.vhd:173:12 */
  assign mcycle = n1950; // (signal)
  /*# t80.vhd:174:12 */
  assign inte_ff1 = n1951; // (signal)
  /*# t80.vhd:175:12 */
  assign inte_ff2 = n1952; // (signal)
  /*# t80.vhd:176:12 */
  assign ldair = n1953; // (signal)
  /*# t80.vhd:177:12 */
  assign halt_ff = n1954; // (signal)
  /*# t80.vhd:178:12 */
  assign busreq_s = n1955; // (signal)
  /*# t80.vhd:179:12 */
  assign busack = n1956; // (signal)
  /*# t80.vhd:180:12 */
  assign clken = n274; // (signal)
  /*# t80.vhd:181:12 */
  assign nmi_s = n1957; // (signal)
  /*# t80.vhd:182:12 */
  assign istatus = n1958; // (signal)
  /*# t80.vhd:184:12 */
  assign di_reg = di; // (signal)
  /*# t80.vhd:185:12 */
  assign t_res = n277; // (signal)
  /*# t80.vhd:186:12 */
  assign xy_state = n1959; // (signal)
  /*# t80.vhd:187:12 */
  assign pre_xy_f_m = n1960; // (signal)
  /*# t80.vhd:188:12 */
  assign nextis_xy_fetch = n299; // (signal)
  /*# t80.vhd:189:12 */
  assign xy_ind = n1961; // (signal)
  /*# t80.vhd:190:12 */
  assign no_btr = n1962; // (signal)
  /*# t80.vhd:191:12 */
  assign btr_r = n1963; // (signal)
  /*# t80.vhd:192:12 */
  assign auto_wait = n1914; // (signal)
  /*# t80.vhd:193:12 */
  assign auto_wait_t1 = n1964; // (signal)
  /*# t80.vhd:194:12 */
  assign auto_wait_t2 = n1965; // (signal)
  /*# t80.vhd:195:12 */
  assign incdecz = n1967; // (signal)
  /*# t80.vhd:198:12 */
  assign busb = n1969; // (signal)
  /*# t80.vhd:199:12 */
  assign busa = n1971; // (signal)
  /*# t80.vhd:204:12 */
  assign read_to_reg_r = n1972; // (signal)
  /*# t80.vhd:205:12 */
  assign arith16_r = n1973; // (signal)
  /*# t80.vhd:206:12 */
  assign z16_r = n1974; // (signal)
  /*# t80.vhd:207:12 */
  assign alu_op_r = n1975; // (signal)
  /*# t80.vhd:208:12 */
  assign save_alu_r = n1976; // (signal)
  /*# t80.vhd:209:12 */
  assign preservec_r = n1977; // (signal)
  /*# t80.vhd:210:12 */
  assign mcycles = n1978; // (signal)
  /*# t80.vhd:215:12 */
  assign intcycle = n1979; // (signal)
  /*# t80.vhd:216:12 */
  assign nmicycle = n1980; // (signal)
  /*# t80.vhd:254:12 */
  assign i_rxdd = n1981; // (signal)
  /*# t80.vhd:268:21 */
  assign n189 = {inte_ff2, inte_ff1};
  /*# t80.vhd:268:32 */
  assign n190 = {n189, istatus};
  /*# t80.vhd:268:42 */
  assign n191 = {n190, dor};
  /*# t80.vhd:268:48 */
  assign n192 = {n191, pc};
  /*# t80.vhd:268:71 */
  assign n193 = {n192, sp};
  /*# t80.vhd:268:94 */
  assign n194 = {n193, r};
  /*# t80.vhd:268:116 */
  assign n195 = {n194, i};
  /*# t80.vhd:268:120 */
  assign n196 = {n195, fp};
  /*# t80.vhd:268:125 */
  assign n197 = {n196, ap};
  /*# t80.vhd:268:130 */
  assign n198 = {n197, f};
  /*# t80.vhd:268:134 */
  assign n199 = {n198, acc};
  /*# t80.vhd:268:155 */
  assign n200 = ~alternate;
  /*# t80.vhd:268:140 */
  assign n201 = n200 ? n199 : n219;
  /*# t80.vhd:269:40 */
  assign n202 = {inte_ff2, inte_ff1};
  /*# t80.vhd:269:51 */
  assign n203 = {n202, istatus};
  /*# t80.vhd:269:66 */
  assign n204 = dor[127:112]; // extract
  /*# t80.vhd:269:61 */
  assign n205 = {n203, n204};
  /*# t80.vhd:269:88 */
  assign n206 = dor[47:0]; // extract
  /*# t80.vhd:269:83 */
  assign n207 = {n205, n206};
  /*# t80.vhd:269:107 */
  assign n208 = dor[63:48]; // extract
  /*# t80.vhd:269:102 */
  assign n209 = {n207, n208};
  /*# t80.vhd:269:127 */
  assign n210 = dor[111:64]; // extract
  /*# t80.vhd:269:122 */
  assign n211 = {n209, n210};
  /*# t80.vhd:269:143 */
  assign n212 = {n211, pc};
  /*# t80.vhd:270:70 */
  assign n213 = {n212, sp};
  /*# t80.vhd:270:93 */
  assign n214 = {n213, r};
  /*# t80.vhd:270:115 */
  assign n215 = {n214, i};
  /*# t80.vhd:270:119 */
  assign n216 = {n215, fp};
  /*# t80.vhd:270:124 */
  assign n217 = {n216, ap};
  /*# t80.vhd:270:129 */
  assign n218 = {n217, f};
  /*# t80.vhd:270:133 */
  assign n219 = {n218, acc};
  /*# t80.vhd:272:5 */
  t80_mcode_Brtl_0_0_0_1_2_3_4_5_6_7 mcode (
    .ir(ir),
    .iset(iset),
    .mcycle(mcycle),
    .f(f),
    .nmicycle(nmicycle),
    .intcycle(intcycle),
    .xy_state(xy_state),
    .r800_mode(r800_mode),
    .mcycles(mcycles_d),
    .tstates(tstates),
    .prefix(prefix),
    .inc_pc(inc_pc),
    .inc_wz(inc_wz),
    .incdec_16(incdec_16),
    .read_to_reg(read_to_reg),
    .read_to_acc(read_to_acc),
    .set_busa_to(set_busa_to),
    .set_busb_to(set_busb_to),
    .alu_op(alu_op),
    .save_alu(save_alu),
    .preservec(preservec),
    .arith16(arith16),
    .set_addr_to(set_addr_to),
    .iorq(iorq_i),
    .jump(jump),
    .jumpe(jumpe),
    .jumpxy(jumpxy),
    .call(call),
    .rstp(rstp),
    .ldz(ldz),
    .ldw(ldw),
    .ldsphl(ldsphl),
    .special_ld(special_ld),
    .exchangedh(exchangedh),
    .exchangerp(exchangerp),
    .exchangeaf(exchangeaf),
    .exchangers(exchangers),
    .i_djnz(i_djnz),
    .i_cpl(i_cpl),
    .i_ccf(i_ccf),
    .i_scf(i_scf),
    .i_retn(i_retn),
    .i_bt(i_bt),
    .i_bc(i_bc),
    .i_btr(i_btr),
    .i_rld(i_rld),
    .i_rrd(i_rrd),
    .i_inrc(i_inrc),
    .i_mulub(i_mulub),
    .i_mulu(i_mulu),
    .setwz(setwz),
    .setdi(setdi),
    .setei(setei),
    .imode(imode),
    .halt(halt),
    .noread(noread),
    .write(write),
    .xybit_undoc(xybit_undoc));
  /*# t80.vhd:344:9 */
  t80_alu_Brtl_0_0_1_2_3_4_5_6_7 alu (
    .arith16(arith16_r),
    .z16(z16_r),
    .wz(wz),
    .xy_state(xy_state),
    .alu_op(alu_op_r),
    .ir(n270),
    .iset(iset),
    .busa(busa),
    .busb(busb),
    .f_in(f),
    .q(alu_q),
    .f_out(f_out));
  /*# t80.vhd:361:21 */
  assign n270 = ir[5:0]; // extract
  /*# t80.vhd:369:22 */
  assign n273 = ~busack;
  /*# t80.vhd:369:18 */
  assign n274 = cen & n273;
  /*# t80.vhd:371:30 */
  assign n276 = tstate == tstates;
  /*# t80.vhd:371:18 */
  assign n277 = n276 ? 1'b1 : 1'b0;
  /*# t80.vhd:373:42 */
  assign n281 = xy_state != 2'b00;
  /*# t80.vhd:373:61 */
  assign n282 = ~xy_ind;
  /*# t80.vhd:373:50 */
  assign n283 = n282 & n281;
  /*# t80.vhd:374:43 */
  assign n285 = set_addr_to == 3'b010;
  /*# t80.vhd:375:37 */
  assign n287 = mcycle == 3'b001;
  /*# t80.vhd:375:52 */
  assign n289 = ir == 8'b11001011;
  /*# t80.vhd:375:45 */
  assign n290 = n289 & n287;
  /*# t80.vhd:374:50 */
  assign n291 = n285 | n290;
  /*# t80.vhd:376:37 */
  assign n293 = mcycle == 3'b001;
  /*# t80.vhd:376:52 */
  assign n295 = ir == 8'b00110110;
  /*# t80.vhd:376:45 */
  assign n296 = n295 & n293;
  /*# t80.vhd:375:66 */
  assign n297 = n291 | n296;
  /*# t80.vhd:373:67 */
  assign n298 = n297 & n283;
  /*# t80.vhd:373:28 */
  assign n299 = n298 ? 1'b1 : 1'b0;
  /*# t80.vhd:378:22 */
  assign n301 = exchangerp ? busb : n303;
  /*# t80.vhd:379:32 */
  assign n302 = ~save_alu_r;
  /*# t80.vhd:378:44 */
  assign n303 = n302 ? di_reg : alu_q;
  /*# t80.vhd:386:20 */
  assign n308 = ~reset_n;
  /*# t80.vhd:420:26 */
  assign n310 = dir[7:0]; // extract
  /*# t80.vhd:421:26 */
  assign n311 = dir[15:8]; // extract
  /*# t80.vhd:422:26 */
  assign n312 = dir[23:16]; // extract
  /*# t80.vhd:423:26 */
  assign n313 = dir[31:24]; // extract
  /*# t80.vhd:424:26 */
  assign n314 = dir[39:32]; // extract
  /*# t80.vhd:425:35 */
  assign n315 = dir[47:40]; // extract
  /*# t80.vhd:426:35 */
  assign n316 = dir[63:48]; // extract
  /*# t80.vhd:427:35 */
  assign n317 = dir[79:64]; // extract
  /*# t80.vhd:428:26 */
  assign n318 = dir[79:64]; // extract
  /*# t80.vhd:429:30 */
  assign n319 = dir[209:208]; // extract
  /*# t80.vhd:438:22 */
  assign n321 = imode != 2'b11;
  /*# t80.vhd:431:12 */
  assign n322 = n1022 ? imode : istatus;
  /*# t80.vhd:444:21 */
  assign n324 = iset == 2'b10;
  /*# t80.vhd:444:38 */
  assign n325 = alu_op[2]; // extract
  /*# t80.vhd:444:42 */
  assign n326 = ~n325;
  /*# t80.vhd:444:28 */
  assign n327 = n326 & n324;
  /*# t80.vhd:444:58 */
  assign n328 = alu_op[0]; // extract
  /*# t80.vhd:444:48 */
  assign n329 = n328 & n327;
  /*# t80.vhd:444:79 */
  assign n331 = mcycle == 3'b011;
  /*# t80.vhd:444:68 */
  assign n332 = n331 & n329;
  /*# t80.vhd:444:13 */
  assign n335 = n332 ? 1'b1 : 1'b0;
  /*# t80.vhd:450:24 */
  assign n337 = mcycle == 3'b001;
  /*# t80.vhd:450:42 */
  assign n338 = tstate[2]; // extract
  /*# t80.vhd:450:46 */
  assign n339 = ~n338;
  /*# t80.vhd:450:32 */
  assign n340 = n339 & n337;
  /*# t80.vhd:453:27 */
  assign n341 = {28'b0, tstate};  // uext
  /*# t80.vhd:453:27 */
  assign n343 = n341 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:453:31 */
  assign n344 = wait_n & n343;
  /*# t80.vhd:457:43 */
  assign n345 = r[6:0]; // extract
  /*# t80.vhd:457:56 */
  assign n347 = n345 + 7'b0000001;
  /*# t80.vhd:460:29 */
  assign n348 = ~jump;
  /*# t80.vhd:460:44 */
  assign n349 = ~call;
  /*# t80.vhd:460:35 */
  assign n350 = n349 & n348;
  /*# t80.vhd:460:63 */
  assign n351 = ~nmicycle;
  /*# t80.vhd:460:50 */
  assign n352 = n351 & n350;
  /*# t80.vhd:460:82 */
  assign n353 = ~intcycle;
  /*# t80.vhd:460:69 */
  assign n354 = n353 & n352;
  /*# t80.vhd:460:111 */
  assign n355 = halt_ff | halt;
  /*# t80.vhd:460:92 */
  assign n356 = ~n355;
  /*# t80.vhd:460:88 */
  assign n357 = n356 & n354;
  /*# t80.vhd:461:34 */
  assign n359 = pc + 16'b0000000000000001;
  /*# t80.vhd:453:17 */
  assign n360 = n402 ? n359 : pc;
  /*# t80.vhd:464:51 */
  assign n362 = istatus == 2'b01;
  /*# t80.vhd:464:39 */
  assign n363 = n362 & intcycle;
  /*# t80.vhd:466:72 */
  assign n365 = istatus == 2'b10;
  /*# t80.vhd:466:60 */
  assign n366 = n365 & intcycle;
  /*# t80.vhd:466:41 */
  assign n367 = halt_ff | n366;
  /*# t80.vhd:466:80 */
  assign n368 = n367 | nmicycle;
  /*# t80.vhd:466:21 */
  assign n370 = n368 ? 8'b00000000 : dinst;
  /*# t80.vhd:464:21 */
  assign n372 = n363 ? 8'b11111111 : n370;
  /*# t80.vhd:473:31 */
  assign n374 = prefix != 2'b00;
  /*# t80.vhd:474:35 */
  assign n376 = prefix == 2'b11;
  /*# t80.vhd:475:34 */
  assign n377 = ir[5]; // extract
  /*# t80.vhd:475:29 */
  assign n380 = n377 ? 2'b10 : 2'b01;
  /*# t80.vhd:481:39 */
  assign n382 = prefix == 2'b10;
  /*# t80.vhd:481:29 */
  assign n384 = n382 ? 2'b00 : xy_state;
  /*# t80.vhd:481:29 */
  assign n386 = n382 ? 1'b0 : xy_ind;
  /*# t80.vhd:474:25 */
  assign n388 = n376 ? 2'b00 : prefix;
  /*# t80.vhd:474:25 */
  assign n389 = n376 ? n380 : n384;
  /*# t80.vhd:474:25 */
  assign n390 = n376 ? xy_ind : n386;
  /*# t80.vhd:473:21 */
  assign n392 = n374 ? n388 : 2'b00;
  /*# t80.vhd:473:21 */
  assign n395 = n374 ? n389 : 2'b00;
  /*# t80.vhd:473:21 */
  assign n397 = n374 ? n390 : 1'b0;
  /*# t80.vhd:453:17 */
  assign n398 = {i, r};
  /*# t80.vhd:453:17 */
  assign n399 = n344 ? n398 : n1923;
  /*# t80.vhd:144:12 */
  assign n400 = r[6:0]; // extract
  /*# t80.vhd:450:13 */
  assign n401 = n747 ? n347 : n400;
  /*# t80.vhd:453:17 */
  assign n402 = n357 & n344;
  /*# t80.vhd:453:17 */
  assign n403 = n344 ? n372 : ir;
  /*# t80.vhd:453:17 */
  assign n404 = n344 ? n392 : iset;
  /*# t80.vhd:431:12 */
  assign n405 = n1023 ? n395 : xy_state;
  /*# t80.vhd:453:17 */
  assign n406 = n344 ? n397 : xy_ind;
  /*# t80.vhd:496:27 */
  assign n408 = mcycle == 3'b110;
  /*# t80.vhd:498:31 */
  assign n410 = prefix == 2'b01;
  /*# t80.vhd:496:17 */
  assign n412 = n413 ? 2'b01 : iset;
  /*# t80.vhd:496:17 */
  assign n413 = n410 & n408;
  /*# t80.vhd:496:17 */
  assign n415 = n408 ? 1'b1 : xy_ind;
  /*# t80.vhd:504:36 */
  assign n416 = i_bt | i_bc;
  /*# t80.vhd:504:44 */
  assign n417 = n416 | i_btr;
  /*# t80.vhd:504:58 */
  assign n418 = ~no_btr;
  /*# t80.vhd:504:54 */
  assign n419 = n417 & n418;
  /*# t80.vhd:507:76 */
  assign n420 = wz[7:0]; // extract
  /*# t80.vhd:509:86 */
  assign n421 = wz[7:0]; // extract
  /*# t80.vhd:514:38 */
  assign n422 = call | rstp;
  /*# t80.vhd:517:34 */
  assign n423 = mcycle == mcycles;
  /*# t80.vhd:517:44 */
  assign n424 = nmicycle & n423;
  /*# t80.vhd:520:34 */
  assign n426 = mcycle == 3'b011;
  /*# t80.vhd:520:42 */
  assign n427 = intcycle & n426;
  /*# t80.vhd:520:73 */
  assign n429 = istatus == 2'b10;
  /*# t80.vhd:520:61 */
  assign n430 = n429 & n427;
  /*# t80.vhd:522:76 */
  assign n431 = wz[7:0]; // extract
  /*# t80.vhd:524:86 */
  assign n432 = wz[7:0]; // extract
  /*# t80.vhd:528:41 */
  assign n434 = xy_state == 2'b00;
  /*# t80.vhd:530:42 */
  assign n436 = setwz == 2'b01;
  /*# t80.vhd:531:51 */
  assign n439 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:528:29 */
  assign n440 = n443 ? n439 : wz;
  /*# t80.vhd:534:33 */
  assign n441 = nextis_xy_fetch ? pc : wz;
  /*# t80.vhd:528:29 */
  assign n442 = n434 ? regbusc : n441;
  /*# t80.vhd:528:29 */
  assign n443 = n436 & n434;
  /*# t80.vhd:527:25 */
  assign n445 = set_addr_to == 3'b010;
  /*# t80.vhd:551:76 */
  assign n446 = {acc, di_reg};
  /*# t80.vhd:551:86 */
  assign n449 = n446 + 16'b0000000000000001;
  /*# t80.vhd:540:25 */
  assign n451 = set_addr_to == 3'b100;
  /*# t80.vhd:552:25 */
  assign n453 = set_addr_to == 3'b101;
  /*# t80.vhd:561:82 */
  assign n455 = setwz == 2'b01;
  /*# t80.vhd:562:95 */
  assign n458 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:561:73 */
  assign n459 = n455 ? n458 : wz;
  /*# t80.vhd:564:82 */
  assign n461 = setwz == 2'b10;
  /*# t80.vhd:565:106 */
  assign n462 = regbusc[7:0]; // extract
  /*# t80.vhd:565:119 */
  assign n465 = n462 + 8'b00000001;
  /*# t80.vhd:564:73 */
  assign n466 = {acc, n465};
  /*# t80.vhd:564:73 */
  assign n467 = n461 ? n466 : n459;
  /*# t80.vhd:554:25 */
  assign n469 = set_addr_to == 3'b000;
  /*# t80.vhd:571:74 */
  assign n471 = setwz == 2'b01;
  /*# t80.vhd:572:87 */
  assign n474 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:571:65 */
  assign n475 = n471 ? n474 : wz;
  /*# t80.vhd:574:74 */
  assign n477 = setwz == 2'b10;
  /*# t80.vhd:575:98 */
  assign n478 = regbusc[7:0]; // extract
  /*# t80.vhd:575:111 */
  assign n481 = n478 + 8'b00000001;
  /*# t80.vhd:574:65 */
  assign n482 = {acc, n481};
  /*# t80.vhd:574:65 */
  assign n483 = n477 ? n482 : n475;
  /*# t80.vhd:569:25 */
  assign n485 = set_addr_to == 3'b001;
  /*# t80.vhd:580:108 */
  assign n487 = wz + 16'b0000000000000001;
  /*# t80.vhd:583:92 */
  assign n488 = wz[7:0]; // extract
  /*# t80.vhd:584:82 */
  assign n490 = setwz == 2'b01;
  /*# t80.vhd:585:99 */
  assign n491 = wz[7:0]; // extract
  /*# t80.vhd:585:95 */
  assign n492 = {di_reg, n491};
  /*# t80.vhd:585:113 */
  assign n495 = n492 + 16'b0000000000000001;
  /*# t80.vhd:584:73 */
  assign n496 = n490 ? n495 : wz;
  /*# t80.vhd:587:82 */
  assign n498 = setwz == 2'b10;
  /*# t80.vhd:588:101 */
  assign n499 = wz[7:0]; // extract
  /*# t80.vhd:588:114 */
  assign n502 = n499 + 8'b00000001;
  /*# t80.vhd:587:73 */
  assign n503 = {acc, n502};
  /*# t80.vhd:587:73 */
  assign n504 = n498 ? n503 : n496;
  /*# t80.vhd:579:29 */
  assign n505 = {di_reg, n488};
  /*# t80.vhd:579:29 */
  assign n506 = inc_wz ? n487 : n505;
  /*# t80.vhd:579:29 */
  assign n507 = inc_wz ? wz : n504;
  /*# t80.vhd:578:25 */
  assign n509 = set_addr_to == 3'b110;
  /*# t80.vhd:526:25 */
  assign n510 = {n509, n485, n469, n453, n451, n445};
  /*# t80.vhd:528:29 */
  assign n511 = n442[7:0]; // extract
  /*# t80.vhd:145:12 */
  assign n512 = sp[7:0]; // extract
  /*# t80.vhd:150:12 */
  assign n513 = regbusc[7:0]; // extract
  /*# t80.vhd:150:12 */
  assign n514 = regbusc[7:0]; // extract
  /*# t80.vhd:579:29 */
  assign n515 = n506[7:0]; // extract
  /*# t80.vhd:145:16 */
  assign n516 = pc[7:0]; // extract
  /*# t80.vhd:526:25 */
  always @*
    case (n510)
      6'b100000: n517 = n515;
      6'b010000: n517 = n514;
      6'b001000: n517 = n513;
      6'b000100: n517 = n512;
      6'b000010: n517 = di_reg;
      6'b000001: n517 = n511;
      default: n517 = n516;
    endcase
  /*# t80.vhd:528:29 */
  assign n518 = n442[15:8]; // extract
  /*# t80.vhd:145:12 */
  assign n519 = sp[15:8]; // extract
  /*# t80.vhd:150:12 */
  assign n520 = regbusc[15:8]; // extract
  /*# t80.vhd:150:12 */
  assign n521 = regbusc[15:8]; // extract
  /*# t80.vhd:579:29 */
  assign n522 = n506[15:8]; // extract
  /*# t80.vhd:145:16 */
  assign n523 = pc[15:8]; // extract
  /*# t80.vhd:526:25 */
  always @*
    case (n510)
      6'b100000: n524 = n522;
      6'b010000: n524 = n521;
      6'b001000: n524 = n520;
      6'b000100: n524 = n519;
      6'b000010: n524 = acc;
      6'b000001: n524 = n518;
      default: n524 = n523;
    endcase
  /*# t80.vhd:526:25 */
  always @*
    case (n510)
      6'b100000: n525 = n507;
      6'b010000: n525 = n483;
      6'b001000: n525 = n467;
      6'b000100: n525 = wz;
      6'b000010: n525 = n449;
      6'b000001: n525 = n440;
      default: n525 = wz;
    endcase
  /*# t80.vhd:520:21 */
  assign n526 = {n524, n517};
  /*# t80.vhd:520:21 */
  assign n527 = {i, n431};
  /*# t80.vhd:520:21 */
  assign n528 = n430 ? n527 : n526;
  /*# t80.vhd:520:21 */
  assign n529 = {i, n432};
  /*# t80.vhd:520:21 */
  assign n530 = n430 ? n529 : pc;
  /*# t80.vhd:520:21 */
  assign n531 = n430 ? wz : n525;
  /*# t80.vhd:517:21 */
  assign n533 = n424 ? 16'b0000000001100110 : n528;
  /*# t80.vhd:517:21 */
  assign n535 = n424 ? 16'b0000000001100110 : n530;
  /*# t80.vhd:517:21 */
  assign n536 = n424 ? wz : n531;
  /*# t80.vhd:514:21 */
  assign n537 = n422 ? wz : n533;
  /*# t80.vhd:514:21 */
  assign n538 = n422 ? wz : n535;
  /*# t80.vhd:514:21 */
  assign n539 = n422 ? wz : n536;
  /*# t80.vhd:511:21 */
  assign n540 = jumpxy ? regbusc : n537;
  /*# t80.vhd:511:21 */
  assign n541 = jumpxy ? regbusc : n538;
  /*# t80.vhd:511:21 */
  assign n542 = jumpxy ? wz : n539;
  /*# t80.vhd:505:21 */
  assign n543 = {di_reg, n420};
  /*# t80.vhd:505:21 */
  assign n544 = jump ? n543 : n540;
  /*# t80.vhd:505:21 */
  assign n545 = {di_reg, n421};
  /*# t80.vhd:505:21 */
  assign n546 = jump ? n545 : n541;
  /*# t80.vhd:511:21 */
  assign n547 = n542[7:0]; // extract
  /*# t80.vhd:161:12 */
  assign n548 = wz[7:0]; // extract
  /*# t80.vhd:505:21 */
  assign n549 = jump ? n548 : n547;
  /*# t80.vhd:511:21 */
  assign n550 = n542[15:8]; // extract
  /*# t80.vhd:505:21 */
  assign n551 = jump ? di_reg : n550;
  /*# t80.vhd:597:58 */
  assign n553 = setwz == 2'b11;
  /*# t80.vhd:161:12 */
  assign n554 = {n551, n549};
  /*# t80.vhd:597:49 */
  assign n555 = n553 ? id16 : n554;
  /*# t80.vhd:606:32 */
  assign n556 = ~acc;
  /*# t80.vhd:607:45 */
  assign n557 = acc[5]; // extract
  /*# t80.vhd:607:38 */
  assign n558 = ~n557;
  /*# t80.vhd:609:45 */
  assign n560 = acc[3]; // extract
  /*# t80.vhd:609:38 */
  assign n561 = ~n560;
  /*# t80.vhd:503:17 */
  assign n563 = n591 ? n556 : acc;
  /*# t80.vhd:604:21 */
  assign n564 = {n558, 1'b1, n561};
  /*# t80.vhd:141:17 */
  assign n565 = f[1]; // extract
  /*# t80.vhd:604:21 */
  assign n566 = i_cpl ? 1'b1 : n565;
  /*# t80.vhd:141:17 */
  assign n567 = f[5:3]; // extract
  /*# t80.vhd:604:21 */
  assign n568 = i_cpl ? n564 : n567;
  /*# t80.vhd:614:43 */
  assign n569 = f[0]; // extract
  /*# t80.vhd:614:38 */
  assign n570 = ~n569;
  /*# t80.vhd:619:41 */
  assign n571 = acc[5]; // extract
  /*# t80.vhd:620:39 */
  assign n572 = f[0]; // extract
  /*# t80.vhd:621:41 */
  assign n573 = acc[3]; // extract
  /*# t80.vhd:612:21 */
  assign n575 = {1'b0, n570};
  /*# t80.vhd:612:21 */
  assign n576 = {n571, n572, n573};
  /*# t80.vhd:141:17 */
  assign n577 = f[0]; // extract
  /*# t80.vhd:141:17 */
  assign n578 = {n566, n577};
  /*# t80.vhd:612:21 */
  assign n579 = i_ccf ? n575 : n578;
  /*# t80.vhd:612:21 */
  assign n580 = i_ccf ? n576 : n568;
  /*# t80.vhd:627:41 */
  assign n582 = acc[5]; // extract
  /*# t80.vhd:629:41 */
  assign n584 = acc[3]; // extract
  /*# t80.vhd:624:21 */
  assign n586 = {1'b0, 1'b1};
  /*# t80.vhd:624:21 */
  assign n587 = {n582, 1'b0, n584};
  /*# t80.vhd:624:21 */
  assign n588 = i_scf ? n586 : n579;
  /*# t80.vhd:624:21 */
  assign n589 = i_scf ? n587 : n580;
  /*# t80.vhd:503:17 */
  assign n590 = t_res ? n544 : n1923;
  /*# t80.vhd:503:17 */
  assign n591 = i_cpl & t_res;
  /*# t80.vhd:141:17 */
  assign n592 = f[1:0]; // extract
  /*# t80.vhd:503:17 */
  assign n593 = t_res ? n588 : n592;
  /*# t80.vhd:141:17 */
  assign n594 = f[5:3]; // extract
  /*# t80.vhd:503:17 */
  assign n595 = t_res ? n589 : n594;
  /*# t80.vhd:503:17 */
  assign n596 = t_res ? n546 : pc;
  /*# t80.vhd:503:17 */
  assign n597 = t_res ? n555 : wz;
  /*# t80.vhd:503:17 */
  assign n598 = t_res ? n419 : btr_r;
  /*# t80.vhd:503:17 */
  assign n600 = t_res ? alu_op : 4'b0000;
  /*# t80.vhd:503:17 */
  assign n602 = t_res ? save_alu : 1'b0;
  /*# t80.vhd:634:52 */
  assign n603 = {28'b0, tstate};  // uext
  /*# t80.vhd:634:52 */
  assign n605 = n603 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:634:56 */
  assign n606 = i_btr & n605;
  /*# t80.vhd:634:78 */
  assign n607 = ir[0]; // extract
  /*# t80.vhd:634:72 */
  assign n608 = n607 & n606;
  /*# t80.vhd:634:100 */
  assign n609 = {28'b0, tstate};  // uext
  /*# t80.vhd:634:100 */
  assign n611 = n609 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:634:104 */
  assign n612 = i_btr & n611;
  /*# t80.vhd:634:126 */
  assign n613 = ir[0]; // extract
  /*# t80.vhd:634:130 */
  assign n614 = ~n613;
  /*# t80.vhd:634:120 */
  assign n615 = n614 & n612;
  /*# t80.vhd:634:89 */
  assign n616 = n608 | n615;
  /*# t80.vhd:635:61 */
  assign n618 = {1'b0, di_reg};
  /*# t80.vhd:635:101 */
  assign n619 = id16[7:0]; // extract
  /*# t80.vhd:635:78 */
  assign n621 = {1'b0, n619};
  /*# t80.vhd:635:71 */
  assign n622 = n618 + n621;
  /*# t80.vhd:636:68 */
  assign n623 = di_reg[7]; // extract
  /*# t80.vhd:637:65 */
  assign n624 = n622[8]; // extract
  /*# t80.vhd:638:65 */
  assign n625 = n622[8]; // extract
  /*# t80.vhd:639:61 */
  assign n627 = n622 & 9'b000000111;
  /*# t80.vhd:639:86 */
  assign n629 = {1'b0, busa};
  /*# t80.vhd:639:78 */
  assign n630 = n627 ^ n629;
  /*# t80.vhd:640:70 */
  assign n631 = n630[0]; // extract
  /*# t80.vhd:640:81 */
  assign n632 = n630[1]; // extract
  /*# t80.vhd:640:74 */
  assign n633 = n631 ^ n632;
  /*# t80.vhd:640:92 */
  assign n634 = n630[2]; // extract
  /*# t80.vhd:640:85 */
  assign n635 = n633 ^ n634;
  /*# t80.vhd:640:103 */
  assign n636 = n630[3]; // extract
  /*# t80.vhd:640:96 */
  assign n637 = n635 ^ n636;
  /*# t80.vhd:640:114 */
  assign n638 = n630[4]; // extract
  /*# t80.vhd:640:107 */
  assign n639 = n637 ^ n638;
  /*# t80.vhd:640:125 */
  assign n640 = n630[5]; // extract
  /*# t80.vhd:640:118 */
  assign n641 = n639 ^ n640;
  /*# t80.vhd:640:136 */
  assign n642 = n630[6]; // extract
  /*# t80.vhd:640:129 */
  assign n643 = n641 ^ n642;
  /*# t80.vhd:640:147 */
  assign n644 = n630[7]; // extract
  /*# t80.vhd:640:140 */
  assign n645 = n643 ^ n644;
  /*# t80.vhd:640:62 */
  assign n646 = ~n645;
  /*# t80.vhd:634:41 */
  assign n647 = {n646, n623, n624};
  /*# t80.vhd:141:17 */
  assign n648 = f[2]; // extract
  /*# t80.vhd:141:17 */
  assign n649 = {n648, n593};
  /*# t80.vhd:634:41 */
  assign n650 = n616 ? n647 : n649;
  /*# t80.vhd:141:17 */
  assign n651 = n595[1]; // extract
  /*# t80.vhd:634:41 */
  assign n652 = n616 ? n625 : n651;
  /*# t80.vhd:141:17 */
  assign n653 = n595[2]; // extract
  /*# t80.vhd:141:17 */
  assign n654 = n595[0]; // extract
  /*# t80.vhd:643:27 */
  assign n656 = {28'b0, tstate};  // uext
  /*# t80.vhd:643:27 */
  assign n658 = n656 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:643:31 */
  assign n659 = wait_n & n658;
  /*# t80.vhd:644:29 */
  assign n661 = iset == 2'b01;
  /*# t80.vhd:644:47 */
  assign n663 = mcycle == 3'b111;
  /*# t80.vhd:644:36 */
  assign n664 = n663 & n661;
  /*# t80.vhd:643:17 */
  assign n665 = n686 ? dinst : ir;
  /*# t80.vhd:648:51 */
  assign n666 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:648:51 */
  assign n667 = pc + n666;
  /*# t80.vhd:649:91 */
  assign n668 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:649:91 */
  assign n669 = pc + n668;
  /*# t80.vhd:651:34 */
  assign n671 = pc + 16'b0000000000000001;
  /*# t80.vhd:650:21 */
  assign n672 = inc_pc ? n671 : n596;
  /*# t80.vhd:647:21 */
  assign n673 = jumpe ? n667 : n672;
  /*# t80.vhd:647:21 */
  assign n674 = jumpe ? n669 : n597;
  /*# t80.vhd:654:34 */
  assign n676 = pc - 16'b0000000000000010;
  /*# t80.vhd:653:21 */
  assign n677 = btr_r ? n676 : n673;
  /*# t80.vhd:658:77 */
  assign n678 = ir[5:3]; // extract
  /*# t80.vhd:161:12 */
  assign n680 = n679[15:6]; // extract
  /*# t80.vhd:161:12 */
  assign n681 = n679[2:0]; // extract
  /*# t80.vhd:656:21 */
  assign n682 = {n680, n678, n681};
  /*# t80.vhd:656:21 */
  assign n683 = rstp ? n682 : n674;
  /*# t80.vhd:643:17 */
  assign n684 = n659 ? n677 : n596;
  /*# t80.vhd:643:17 */
  assign n685 = n659 ? n683 : n597;
  /*# t80.vhd:643:17 */
  assign n686 = n664 & n659;
  /*# t80.vhd:661:27 */
  assign n687 = {28'b0, tstate};  // uext
  /*# t80.vhd:661:27 */
  assign n689 = n687 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:661:42 */
  assign n691 = mcycle == 3'b110;
  /*# t80.vhd:661:31 */
  assign n692 = n691 & n689;
  /*# t80.vhd:662:88 */
  assign n693 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:662:88 */
  assign n694 = regbusc + n693;
  /*# t80.vhd:661:17 */
  assign n695 = n692 ? n694 : n685;
  /*# t80.vhd:665:51 */
  assign n697 = mcycle == 3'b011;
  /*# t80.vhd:665:70 */
  assign n698 = {28'b0, tstate};  // uext
  /*# t80.vhd:665:70 */
  assign n700 = n698 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:665:59 */
  assign n701 = n700 & n697;
  /*# t80.vhd:665:85 */
  assign n702 = ~no_btr;
  /*# t80.vhd:665:74 */
  assign n703 = n702 & n701;
  /*# t80.vhd:666:63 */
  assign n704 = i_bt | i_bc;
  /*# t80.vhd:667:83 */
  assign n707 = pc - 16'b0000000000000001;
  /*# t80.vhd:665:41 */
  assign n708 = n709 ? n707 : n695;
  /*# t80.vhd:665:41 */
  assign n709 = n704 & n703;
  /*# t80.vhd:671:28 */
  assign n710 = {28'b0, tstate};  // uext
  /*# t80.vhd:671:28 */
  assign n712 = n710 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:671:32 */
  assign n713 = wait_n & n712;
  /*# t80.vhd:671:61 */
  assign n714 = {28'b0, tstate};  // uext
  /*# t80.vhd:671:61 */
  assign n716 = n714 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:671:76 */
  assign n718 = mcycle == 3'b001;
  /*# t80.vhd:671:65 */
  assign n719 = n718 & n716;
  /*# t80.vhd:671:50 */
  assign n720 = n713 | n719;
  /*# t80.vhd:672:33 */
  assign n721 = incdec_16[2:0]; // extract
  /*# t80.vhd:672:46 */
  assign n723 = n721 == 3'b111;
  /*# t80.vhd:673:37 */
  assign n724 = incdec_16[3]; // extract
  /*# t80.vhd:674:38 */
  assign n726 = sp - 16'b0000000000000001;
  /*# t80.vhd:676:38 */
  assign n728 = sp + 16'b0000000000000001;
  /*# t80.vhd:673:25 */
  assign n729 = n724 ? n726 : n728;
  /*# t80.vhd:671:17 */
  assign n730 = n731 ? n729 : sp;
  /*# t80.vhd:671:17 */
  assign n731 = n723 & n720;
  /*# t80.vhd:681:17 */
  assign n732 = ldsphl ? regbusc : n730;
  /*# t80.vhd:684:17 */
  assign n733 = exchangeaf ? ap : n563;
  /*# t80.vhd:141:17 */
  assign n734 = f[7:6]; // extract
  /*# t80.vhd:141:17 */
  assign n735 = {n734, n653, n652, n654, n650};
  /*# t80.vhd:684:17 */
  assign n736 = exchangeaf ? fp : n735;
  /*# t80.vhd:684:17 */
  assign n737 = exchangeaf ? acc : ap;
  /*# t80.vhd:684:17 */
  assign n738 = exchangeaf ? f : fp;
  /*# t80.vhd:691:34 */
  assign n739 = ~alternate;
  /*# t80.vhd:690:17 */
  assign n740 = exchangers ? n739 : alternate;
  /*# t80.vhd:450:13 */
  assign n741 = n340 ? n399 : n590;
  /*# t80.vhd:450:13 */
  assign n742 = n340 ? acc : n733;
  /*# t80.vhd:450:13 */
  assign n743 = n340 ? f : n736;
  /*# t80.vhd:450:13 */
  assign n744 = n340 ? ap : n737;
  /*# t80.vhd:450:13 */
  assign n745 = n340 ? fp : n738;
  /*# t80.vhd:450:13 */
  assign n747 = n344 & n340;
  /*# t80.vhd:450:13 */
  assign n748 = n340 ? sp : n732;
  /*# t80.vhd:450:13 */
  assign n749 = n340 ? n360 : n684;
  /*# t80.vhd:450:13 */
  assign n750 = n340 ? alternate : n740;
  /*# t80.vhd:450:13 */
  assign n751 = n340 ? wz : n708;
  /*# t80.vhd:450:13 */
  assign n752 = n340 ? n403 : n665;
  /*# t80.vhd:450:13 */
  assign n753 = n340 ? n404 : n412;
  /*# t80.vhd:450:13 */
  assign n754 = n344 & n340;
  /*# t80.vhd:450:13 */
  assign n755 = n340 ? n406 : n415;
  /*# t80.vhd:450:13 */
  assign n756 = n340 ? btr_r : n598;
  /*# t80.vhd:450:13 */
  assign n758 = n340 ? 4'b0000 : n600;
  /*# t80.vhd:450:13 */
  assign n761 = n340 ? 1'b0 : n602;
  /*# t80.vhd:695:23 */
  assign n764 = {28'b0, tstate};  // uext
  /*# t80.vhd:695:23 */
  assign n766 = n764 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:161:12 */
  assign n767 = n751[7:0]; // extract
  /*# t80.vhd:696:17 */
  assign n768 = ldz ? di_reg : n767;
  /*# t80.vhd:161:12 */
  assign n769 = n751[15:8]; // extract
  /*# t80.vhd:699:17 */
  assign n770 = ldw ? di_reg : n769;
  /*# t80.vhd:703:30 */
  assign n771 = special_ld[2]; // extract
  /*# t80.vhd:704:36 */
  assign n772 = special_ld[1:0]; // extract
  /*# t80.vhd:708:71 */
  assign n773 = i[7]; // extract
  /*# t80.vhd:710:62 */
  assign n775 = i == 8'b00000000;
  /*# t80.vhd:710:57 */
  assign n778 = n775 ? 1'b1 : 1'b0;
  /*# t80.vhd:716:71 */
  assign n779 = i[5]; // extract
  /*# t80.vhd:718:71 */
  assign n781 = i[3]; // extract
  /*# t80.vhd:705:21 */
  assign n784 = n772 == 2'b00;
  /*# t80.vhd:725:71 */
  assign n785 = r[7]; // extract
  /*# t80.vhd:727:62 */
  assign n787 = r == 8'b00000000;
  /*# t80.vhd:727:57 */
  assign n790 = n787 ? 1'b1 : 1'b0;
  /*# t80.vhd:733:71 */
  assign n791 = r[5]; // extract
  /*# t80.vhd:735:71 */
  assign n793 = r[3]; // extract
  /*# t80.vhd:722:21 */
  assign n796 = n772 == 2'b01;
  /*# t80.vhd:738:21 */
  assign n798 = n772 == 2'b10;
  /*# t80.vhd:704:21 */
  assign n799 = {n798, n796, n784};
  /*# t80.vhd:704:21 */
  always @*
    case (n799)
      3'b100: n800 = n742;
      3'b010: n800 = r;
      3'b001: n800 = i;
      default: n800 = n742;
    endcase
  /*# t80.vhd:141:17 */
  assign n801 = n743[1]; // extract
  /*# t80.vhd:704:21 */
  always @*
    case (n799)
      3'b100: n802 = n801;
      3'b010: n802 = 1'b0;
      3'b001: n802 = 1'b0;
      default: n802 = n801;
    endcase
  /*# t80.vhd:141:17 */
  assign n803 = n743[2]; // extract
  /*# t80.vhd:704:21 */
  always @*
    case (n799)
      3'b100: n804 = n803;
      3'b010: n804 = inte_ff2;
      3'b001: n804 = inte_ff2;
      default: n804 = n803;
    endcase
  /*# t80.vhd:141:17 */
  assign n805 = n743[3]; // extract
  /*# t80.vhd:704:21 */
  always @*
    case (n799)
      3'b100: n806 = n805;
      3'b010: n806 = n793;
      3'b001: n806 = n781;
      default: n806 = n805;
    endcase
  /*# t80.vhd:141:17 */
  assign n807 = n743[4]; // extract
  /*# t80.vhd:704:21 */
  always @*
    case (n799)
      3'b100: n808 = n807;
      3'b010: n808 = 1'b0;
      3'b001: n808 = 1'b0;
      default: n808 = n807;
    endcase
  /*# t80.vhd:141:17 */
  assign n809 = n743[5]; // extract
  /*# t80.vhd:704:21 */
  always @*
    case (n799)
      3'b100: n810 = n809;
      3'b010: n810 = n791;
      3'b001: n810 = n779;
      default: n810 = n809;
    endcase
  /*# t80.vhd:141:17 */
  assign n811 = n743[6]; // extract
  /*# t80.vhd:704:21 */
  always @*
    case (n799)
      3'b100: n812 = n811;
      3'b010: n812 = n790;
      3'b001: n812 = n778;
      default: n812 = n811;
    endcase
  /*# t80.vhd:141:17 */
  assign n813 = n743[7]; // extract
  /*# t80.vhd:704:21 */
  always @*
    case (n799)
      3'b100: n814 = n813;
      3'b010: n814 = n785;
      3'b001: n814 = n773;
      default: n814 = n813;
    endcase
  /*# t80.vhd:704:21 */
  always @*
    case (n799)
      3'b100: n815 = acc;
      3'b010: n815 = i;
      3'b001: n815 = i;
      default: n815 = i;
    endcase
  /*# t80.vhd:144:12 */
  assign n816 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n817 = {n816, n401};
  /*# t80.vhd:704:21 */
  always @*
    case (n799)
      3'b100: n818 = n817;
      3'b010: n818 = n817;
      3'b001: n818 = n817;
      default: n818 = acc;
    endcase
  /*# t80.vhd:695:13 */
  assign n819 = n827 ? n800 : n742;
  /*# t80.vhd:703:17 */
  assign n820 = {n814, n812, n810, n808, n806, n804, n802};
  /*# t80.vhd:141:17 */
  assign n821 = n743[7:1]; // extract
  /*# t80.vhd:695:13 */
  assign n822 = n829 ? n820 : n821;
  /*# t80.vhd:431:12 */
  assign n823 = n1013 ? n815 : i;
  /*# t80.vhd:144:12 */
  assign n824 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n825 = {n824, n401};
  /*# t80.vhd:703:17 */
  assign n826 = n771 ? n818 : n825;
  /*# t80.vhd:695:13 */
  assign n827 = n771 & n766;
  /*# t80.vhd:695:13 */
  assign n829 = n771 & n766;
  /*# t80.vhd:141:17 */
  assign n830 = n743[0]; // extract
  /*# t80.vhd:695:13 */
  assign n831 = n771 & n766;
  /*# t80.vhd:144:12 */
  assign n832 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n833 = {n832, n401};
  /*# t80.vhd:695:13 */
  assign n834 = n766 ? n826 : n833;
  /*# t80.vhd:695:13 */
  assign n835 = {n770, n768};
  /*# t80.vhd:695:13 */
  assign n836 = n766 ? n835 : n751;
  /*# t80.vhd:749:23 */
  assign n837 = {28'b0, tstate};  // uext
  /*# t80.vhd:749:23 */
  assign n839 = n837 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:749:41 */
  assign n840 = special_ld[2:1]; // extract
  /*# t80.vhd:749:54 */
  assign n842 = n840 == 2'b10;
  /*# t80.vhd:749:27 */
  assign n843 = n842 & n839;
  /*# t80.vhd:751:26 */
  assign n845 = mcycle == 3'b001;
  /*# t80.vhd:751:45 */
  assign n846 = {28'b0, tstate};  // uext
  /*# t80.vhd:751:45 */
  assign n848 = n846 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:751:34 */
  assign n849 = n848 & n845;
  /*# t80.vhd:752:35 */
  assign n850 = ldair & intcycle;
  /*# t80.vhd:752:51 */
  assign n852 = 1'b1 & n850;
  /*# t80.vhd:141:17 */
  assign n854 = n822[1]; // extract
  /*# t80.vhd:751:13 */
  assign n855 = n857 ? 1'b0 : n854;
  /*# t80.vhd:751:13 */
  assign n857 = n852 & n849;
  /*# t80.vhd:751:13 */
  assign n859 = n849 ? 1'b0 : ldair;
  /*# t80.vhd:141:17 */
  assign n860 = n822[1]; // extract
  /*# t80.vhd:749:13 */
  assign n861 = n843 ? n860 : n855;
  /*# t80.vhd:141:17 */
  assign n862 = n822[6:2]; // extract
  /*# t80.vhd:141:17 */
  assign n863 = n822[0]; // extract
  /*# t80.vhd:749:13 */
  assign n865 = n843 ? 1'b1 : n859;
  /*# t80.vhd:758:24 */
  assign n866 = ~i_djnz;
  /*# t80.vhd:758:30 */
  assign n867 = save_alu_r & n866;
  /*# t80.vhd:758:64 */
  assign n869 = alu_op_r == 4'b1001;
  /*# t80.vhd:758:52 */
  assign n870 = n867 | n869;
  /*# t80.vhd:767:43 */
  assign n871 = f_out[7:1]; // extract
  /*# t80.vhd:768:36 */
  assign n872 = ~preservec_r;
  /*# t80.vhd:769:43 */
  assign n873 = f_out[0]; // extract
  /*# t80.vhd:768:21 */
  assign n874 = n872 ? n873 : n830;
  /*# t80.vhd:758:13 */
  assign n875 = {n871, n874};
  /*# t80.vhd:141:17 */
  assign n876 = {n862, n861, n863, n830};
  /*# t80.vhd:758:13 */
  assign n877 = n870 ? n875 : n876;
  /*# t80.vhd:773:28 */
  assign n878 = i_inrc & t_res;
  /*# t80.vhd:776:60 */
  assign n881 = di_reg[3]; // extract
  /*# t80.vhd:777:60 */
  assign n882 = di_reg[5]; // extract
  /*# t80.vhd:778:39 */
  assign n884 = di_reg == 8'b00000000;
  /*# t80.vhd:778:17 */
  assign n887 = n884 ? 1'b1 : 1'b0;
  /*# t80.vhd:783:36 */
  assign n888 = di_reg[7]; // extract
  /*# t80.vhd:784:41 */
  assign n889 = di_reg[0]; // extract
  /*# t80.vhd:784:55 */
  assign n890 = di_reg[1]; // extract
  /*# t80.vhd:784:45 */
  assign n891 = n889 ^ n890;
  /*# t80.vhd:784:69 */
  assign n892 = di_reg[2]; // extract
  /*# t80.vhd:784:59 */
  assign n893 = n891 ^ n892;
  /*# t80.vhd:784:83 */
  assign n894 = di_reg[3]; // extract
  /*# t80.vhd:784:73 */
  assign n895 = n893 ^ n894;
  /*# t80.vhd:785:27 */
  assign n896 = di_reg[4]; // extract
  /*# t80.vhd:784:87 */
  assign n897 = n895 ^ n896;
  /*# t80.vhd:785:41 */
  assign n898 = di_reg[5]; // extract
  /*# t80.vhd:785:31 */
  assign n899 = n897 ^ n898;
  /*# t80.vhd:785:55 */
  assign n900 = di_reg[6]; // extract
  /*# t80.vhd:785:45 */
  assign n901 = n899 ^ n900;
  /*# t80.vhd:785:69 */
  assign n902 = di_reg[7]; // extract
  /*# t80.vhd:785:59 */
  assign n903 = n901 ^ n902;
  /*# t80.vhd:784:30 */
  assign n904 = ~n903;
  /*# t80.vhd:773:13 */
  assign n905 = {n888, n887, n882, 1'b0, n881, n904, 1'b0};
  /*# t80.vhd:141:17 */
  assign n906 = n877[7:1]; // extract
  /*# t80.vhd:773:13 */
  assign n907 = n878 ? n905 : n906;
  /*# t80.vhd:141:17 */
  assign n908 = n877[0]; // extract
  /*# t80.vhd:788:23 */
  assign n909 = {28'b0, tstate};  // uext
  /*# t80.vhd:788:23 */
  assign n911 = n909 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:788:44 */
  assign n912 = ~auto_wait_t1;
  /*# t80.vhd:788:27 */
  assign n913 = n912 & n911;
  /*# t80.vhd:790:57 */
  assign n914 = i_rld | i_rrd;
  /*# t80.vhd:791:50 */
  assign n915 = ~i_rxdd;
  /*# t80.vhd:791:41 */
  assign n916 = n915 ? busb : n1924;
  /*# t80.vhd:795:43 */
  assign n917 = busa[3:0]; // extract
  /*# t80.vhd:796:43 */
  assign n918 = busb[3:0]; // extract
  /*# t80.vhd:794:17 */
  assign n919 = {n918, n917};
  /*# t80.vhd:794:17 */
  assign n920 = i_rld ? n919 : n916;
  /*# t80.vhd:799:43 */
  assign n921 = busb[7:4]; // extract
  /*# t80.vhd:800:43 */
  assign n922 = busa[3:0]; // extract
  /*# t80.vhd:798:17 */
  assign n923 = {n922, n921};
  /*# t80.vhd:798:17 */
  assign n924 = i_rrd ? n923 : n920;
  /*# t80.vhd:788:13 */
  assign n925 = n913 ? n924 : n1924;
  /*# t80.vhd:431:12 */
  assign n926 = n1033 ? n914 : i_rxdd;
  /*# t80.vhd:807:17 */
  assign n929 = {1'b1, 4'b0111};
  /*# t80.vhd:204:12 */
  assign n930 = {read_to_reg, set_busa_to};
  /*# t80.vhd:807:17 */
  assign n931 = read_to_acc ? n929 : n930;
  /*# t80.vhd:804:13 */
  assign n933 = t_res ? n931 : 5'b00000;
  /*# t80.vhd:813:23 */
  assign n935 = {28'b0, tstate};  // uext
  /*# t80.vhd:813:23 */
  assign n937 = n935 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:813:27 */
  assign n938 = i_bt & n937;
  /*# t80.vhd:814:35 */
  assign n939 = alu_q[3]; // extract
  /*# t80.vhd:815:35 */
  assign n940 = alu_q[1]; // extract
  /*# t80.vhd:813:13 */
  assign n943 = {n940, 1'b0, n939};
  /*# t80.vhd:141:17 */
  assign n944 = n907[0]; // extract
  /*# t80.vhd:813:13 */
  assign n945 = n938 ? 1'b0 : n944;
  /*# t80.vhd:141:17 */
  assign n946 = n907[4:2]; // extract
  /*# t80.vhd:813:13 */
  assign n947 = n938 ? n943 : n946;
  /*# t80.vhd:141:17 */
  assign n949 = n907[6:5]; // extract
  /*# t80.vhd:141:17 */
  assign n950 = n907[1]; // extract
  /*# t80.vhd:819:43 */
  assign n951 = {28'b0, tstate};  // uext
  /*# t80.vhd:819:43 */
  assign n953 = n951 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:819:47 */
  assign n954 = i_bc & n953;
  /*# t80.vhd:820:72 */
  assign n955 = f_out[4]; // extract
  /*# t80.vhd:820:65 */
  assign n957 = {7'b0000000, n955};
  /*# t80.vhd:820:52 */
  assign n958 = alu_q - n957;
  /*# t80.vhd:821:55 */
  assign n959 = n958[3]; // extract
  /*# t80.vhd:822:55 */
  assign n960 = n958[1]; // extract
  /*# t80.vhd:141:17 */
  assign n961 = n947[0]; // extract
  /*# t80.vhd:819:33 */
  assign n962 = n954 ? n959 : n961;
  /*# t80.vhd:141:17 */
  assign n963 = n947[2]; // extract
  /*# t80.vhd:819:33 */
  assign n964 = n954 ? n960 : n963;
  /*# t80.vhd:141:17 */
  assign n966 = n947[1]; // extract
  /*# t80.vhd:824:27 */
  assign n968 = i_bc | i_bt;
  /*# t80.vhd:824:13 */
  assign n969 = n968 ? incdecz : n950;
  /*# t80.vhd:828:24 */
  assign n970 = {28'b0, tstate};  // uext
  /*# t80.vhd:828:24 */
  assign n972 = n970 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:828:43 */
  assign n973 = ~save_alu_r;
  /*# t80.vhd:828:28 */
  assign n974 = n973 & n972;
  /*# t80.vhd:828:66 */
  assign n975 = ~auto_wait_t1;
  /*# t80.vhd:828:49 */
  assign n976 = n975 & n974;
  /*# t80.vhd:829:48 */
  assign n978 = alu_op_r != 4'b0111;
  /*# t80.vhd:829:35 */
  assign n979 = n978 & save_alu_r;
  /*# t80.vhd:828:73 */
  assign n980 = n976 | n979;
  /*# t80.vhd:831:17 */
  assign n982 = read_to_reg_r == 5'b10111;
  /*# t80.vhd:833:17 */
  assign n984 = read_to_reg_r == 5'b10110;
  /*# t80.vhd:835:17 */
  assign n986 = read_to_reg_r == 5'b11000;
  /*# t80.vhd:837:17 */
  assign n988 = read_to_reg_r == 5'b11001;
  /*# t80.vhd:839:17 */
  assign n990 = read_to_reg_r == 5'b11011;
  /*# t80.vhd:830:17 */
  assign n991 = {n990, n988, n986, n984, n982};
  /*# t80.vhd:830:17 */
  always @*
    case (n991)
      5'b10000: n992 = n925;
      5'b01000: n992 = n925;
      5'b00100: n992 = n925;
      5'b00010: n992 = save_mux;
      5'b00001: n992 = n925;
      default: n992 = n925;
    endcase
  /*# t80.vhd:830:17 */
  always @*
    case (n991)
      5'b10000: n993 = n819;
      5'b01000: n993 = n819;
      5'b00100: n993 = n819;
      5'b00010: n993 = n819;
      5'b00001: n993 = save_mux;
      default: n993 = n819;
    endcase
  /*# t80.vhd:141:17 */
  assign n994 = {n949, n964, n966, n962, n969, n945, n908};
  /*# t80.vhd:830:17 */
  always @*
    case (n991)
      5'b10000: n995 = save_mux;
      5'b01000: n995 = n994;
      5'b00100: n995 = n994;
      5'b00010: n995 = n994;
      5'b00001: n995 = n994;
      default: n995 = n994;
    endcase
  /*# t80.vhd:145:12 */
  assign n996 = n748[7:0]; // extract
  /*# t80.vhd:830:17 */
  always @*
    case (n991)
      5'b10000: n997 = n996;
      5'b01000: n997 = n996;
      5'b00100: n997 = save_mux;
      5'b00010: n997 = n996;
      5'b00001: n997 = n996;
      default: n997 = n996;
    endcase
  /*# t80.vhd:145:12 */
  assign n998 = n748[15:8]; // extract
  /*# t80.vhd:830:17 */
  always @*
    case (n991)
      5'b10000: n999 = n998;
      5'b01000: n999 = save_mux;
      5'b00100: n999 = n998;
      5'b00010: n999 = n998;
      5'b00001: n999 = n998;
      default: n999 = n998;
    endcase
  /*# t80.vhd:843:17 */
  assign n1000 = xybit_undoc ? alu_q : n992;
  /*# t80.vhd:828:13 */
  assign n1001 = n980 ? n1000 : n925;
  /*# t80.vhd:828:13 */
  assign n1002 = n980 ? n993 : n819;
  /*# t80.vhd:141:17 */
  assign n1003 = {n949, n964, n966, n962, n969, n945, n908};
  /*# t80.vhd:828:13 */
  assign n1004 = n980 ? n995 : n1003;
  /*# t80.vhd:828:13 */
  assign n1005 = {n999, n997};
  /*# t80.vhd:828:13 */
  assign n1006 = n980 ? n1005 : n748;
  /*# t80.vhd:431:12 */
  assign n1007 = clken ? n741 : n1923;
  /*# t80.vhd:431:12 */
  assign n1008 = clken ? n1001 : n1924;
  /*# t80.vhd:431:12 */
  assign n1009 = clken ? n1002 : acc;
  /*# t80.vhd:431:12 */
  assign n1010 = clken ? n1004 : f;
  /*# t80.vhd:431:12 */
  assign n1011 = clken ? n744 : ap;
  /*# t80.vhd:431:12 */
  assign n1012 = clken ? n745 : fp;
  /*# t80.vhd:431:12 */
  assign n1013 = n831 & clken;
  /*# t80.vhd:431:12 */
  assign n1014 = clken ? n834 : r;
  /*# t80.vhd:431:12 */
  assign n1015 = clken ? n1006 : sp;
  /*# t80.vhd:431:12 */
  assign n1016 = clken ? n749 : pc;
  /*# t80.vhd:431:12 */
  assign n1017 = clken ? n750 : alternate;
  /*# t80.vhd:431:12 */
  assign n1018 = clken ? n836 : wz;
  /*# t80.vhd:431:12 */
  assign n1019 = clken ? n752 : ir;
  /*# t80.vhd:431:12 */
  assign n1020 = clken ? n753 : iset;
  /*# t80.vhd:431:12 */
  assign n1021 = clken ? n865 : ldair;
  /*# t80.vhd:431:12 */
  assign n1022 = n321 & clken;
  /*# t80.vhd:431:12 */
  assign n1023 = n754 & clken;
  /*# t80.vhd:431:12 */
  assign n1024 = clken ? n755 : xy_ind;
  /*# t80.vhd:431:12 */
  assign n1025 = clken ? n756 : btr_r;
  /*# t80.vhd:431:12 */
  assign n1026 = clken ? n933 : read_to_reg_r;
  /*# t80.vhd:431:12 */
  assign n1027 = clken ? arith16 : arith16_r;
  /*# t80.vhd:431:12 */
  assign n1028 = clken ? n335 : z16_r;
  /*# t80.vhd:431:12 */
  assign n1029 = clken ? n758 : alu_op_r;
  /*# t80.vhd:431:12 */
  assign n1030 = clken ? n761 : save_alu_r;
  /*# t80.vhd:431:12 */
  assign n1031 = clken ? preservec : preservec_r;
  /*# t80.vhd:431:12 */
  assign n1032 = clken ? mcycles_d : mcycles;
  /*# t80.vhd:431:12 */
  assign n1033 = n913 & clken;
  /*# t80.vhd:419:12 */
  assign n1036 = dirset ? n318 : n1007;
  /*# t80.vhd:419:12 */
  assign n1037 = dirset ? n1924 : n1008;
  /*# t80.vhd:419:12 */
  assign n1038 = dirset ? n310 : n1009;
  /*# t80.vhd:419:12 */
  assign n1039 = dirset ? n311 : n1010;
  /*# t80.vhd:419:12 */
  assign n1040 = dirset ? n312 : n1011;
  /*# t80.vhd:419:12 */
  assign n1041 = dirset ? n313 : n1012;
  /*# t80.vhd:419:12 */
  assign n1042 = dirset ? n314 : n823;
  /*# t80.vhd:419:12 */
  assign n1043 = dirset ? n315 : n1014;
  /*# t80.vhd:419:12 */
  assign n1044 = dirset ? n316 : n1015;
  /*# t80.vhd:419:12 */
  assign n1045 = dirset ? n317 : n1016;
  /*# t80.vhd:419:12 */
  assign n1046 = dirset ? alternate : n1017;
  /*# t80.vhd:419:12 */
  assign n1047 = dirset ? wz : n1018;
  /*# t80.vhd:419:12 */
  assign n1048 = dirset ? ir : n1019;
  /*# t80.vhd:419:12 */
  assign n1049 = dirset ? iset : n1020;
  /*# t80.vhd:419:12 */
  assign n1050 = dirset ? ldair : n1021;
  /*# t80.vhd:419:12 */
  assign n1051 = dirset ? n319 : n322;
  /*# t80.vhd:419:12 */
  assign n1052 = dirset ? xy_state : n405;
  /*# t80.vhd:419:12 */
  assign n1053 = dirset ? xy_ind : n1024;
  /*# t80.vhd:419:12 */
  assign n1054 = dirset ? btr_r : n1025;
  /*# t80.vhd:419:12 */
  assign n1055 = dirset ? read_to_reg_r : n1026;
  /*# t80.vhd:419:12 */
  assign n1056 = dirset ? arith16_r : n1027;
  /*# t80.vhd:419:12 */
  assign n1057 = dirset ? z16_r : n1028;
  /*# t80.vhd:419:12 */
  assign n1058 = dirset ? alu_op_r : n1029;
  /*# t80.vhd:419:12 */
  assign n1059 = dirset ? save_alu_r : n1030;
  /*# t80.vhd:419:12 */
  assign n1060 = dirset ? preservec_r : n1031;
  /*# t80.vhd:419:12 */
  assign n1061 = dirset ? mcycles : n1032;
  /*# t80.vhd:419:12 */
  assign n1062 = dirset ? i_rxdd : n926;
  /*# t80.vhd:862:94 */
  assign n1153 = mulu_prod32[3:0]; // extract
  /*# t80.vhd:862:73 */
  assign n1154 = {4'b0, mulu_fakt1};  // uext
  /*# t80.vhd:862:73 */
  assign n1155 = {16'b0, n1153};  // uext
  /*# t80.vhd:862:73 */
  assign n1156 = n1154 * n1155; // umul
  /*# t80.vhd:862:136 */
  assign n1157 = mulu_prod32[31:16]; // extract
  /*# t80.vhd:862:124 */
  assign n1159 = {4'b0000, n1157};
  /*# t80.vhd:862:108 */
  assign n1160 = n1156 + n1159;
  /*# t80.vhd:863:45 */
  assign n1161 = mulu_prod32[15:4]; // extract
  /*# t80.vhd:873:39 */
  assign n1166 = set_busb_to[0]; // extract
  /*# t80.vhd:874:63 */
  assign n1167 = regbusb[7:0]; // extract
  /*# t80.vhd:876:63 */
  assign n1168 = regbusb[15:8]; // extract
  /*# t80.vhd:873:25 */
  assign n1169 = n1166 ? n1167 : n1168;
  /*# t80.vhd:868:21 */
  assign n1171 = {16'b0000000000000000, regbusa};
  /*# t80.vhd:868:21 */
  assign n1172 = {16'b0000000000000000, 8'bX, acc};
  /*# t80.vhd:868:21 */
  assign n1173 = i_mulub ? n1172 : n1171;
  /*# t80.vhd:868:21 */
  assign n1174 = {n1169, 8'b00000000};
  /*# t80.vhd:868:21 */
  assign n1175 = i_mulub ? n1174 : regbusb;
  /*# t80.vhd:867:17 */
  assign n1176 = t_res ? n1173 : mulu_tmp;
  /*# t80.vhd:866:13 */
  assign n1179 = t_res & clken;
  /*# t80.vhd:901:54 */
  assign n1186 = set_busa_to[2:1]; // extract
  /*# t80.vhd:901:41 */
  assign n1187 = {alternate, n1186};
  /*# t80.vhd:902:27 */
  assign n1188 = ~xy_ind;
  /*# t80.vhd:902:46 */
  assign n1190 = xy_state != 2'b00;
  /*# t80.vhd:902:33 */
  assign n1191 = n1190 & n1188;
  /*# t80.vhd:902:69 */
  assign n1192 = set_busa_to[2:1]; // extract
  /*# t80.vhd:902:82 */
  assign n1194 = n1192 == 2'b10;
  /*# t80.vhd:902:54 */
  assign n1195 = n1194 & n1191;
  /*# t80.vhd:903:43 */
  assign n1196 = xy_state[1]; // extract
  /*# t80.vhd:903:47 */
  assign n1198 = {n1196, 2'b11};
  /*# t80.vhd:902:17 */
  assign n1199 = n1195 ? n1198 : n1187;
  /*# t80.vhd:907:54 */
  assign n1200 = set_busb_to[2:1]; // extract
  /*# t80.vhd:907:41 */
  assign n1201 = {alternate, n1200};
  /*# t80.vhd:908:27 */
  assign n1202 = ~xy_ind;
  /*# t80.vhd:908:46 */
  assign n1204 = xy_state != 2'b00;
  /*# t80.vhd:908:33 */
  assign n1205 = n1204 & n1202;
  /*# t80.vhd:908:69 */
  assign n1206 = set_busb_to[2:1]; // extract
  /*# t80.vhd:908:82 */
  assign n1208 = n1206 == 2'b10;
  /*# t80.vhd:908:54 */
  assign n1209 = n1208 & n1205;
  /*# t80.vhd:909:43 */
  assign n1210 = xy_state[1]; // extract
  /*# t80.vhd:909:47 */
  assign n1212 = {n1210, 2'b11};
  /*# t80.vhd:908:17 */
  assign n1213 = n1209 ? n1212 : n1201;
  /*# t80.vhd:913:52 */
  assign n1214 = set_addr_to[1:0]; // extract
  /*# t80.vhd:913:39 */
  assign n1215 = {alternate, n1214};
  /*# t80.vhd:915:34 */
  assign n1216 = jumpxy | ldsphl;
  /*# t80.vhd:916:43 */
  assign n1218 = {alternate, 2'b10};
  /*# t80.vhd:915:17 */
  assign n1219 = n1216 ? n1218 : n1215;
  /*# t80.vhd:918:35 */
  assign n1220 = jumpxy | ldsphl;
  /*# t80.vhd:918:65 */
  assign n1222 = xy_state != 2'b00;
  /*# t80.vhd:918:52 */
  assign n1223 = n1222 & n1220;
  /*# t80.vhd:918:85 */
  assign n1225 = mcycle == 3'b110;
  /*# t80.vhd:918:74 */
  assign n1226 = n1223 | n1225;
  /*# t80.vhd:919:41 */
  assign n1227 = xy_state[1]; // extract
  /*# t80.vhd:919:45 */
  assign n1229 = {n1227, 2'b11};
  /*# t80.vhd:918:17 */
  assign n1230 = n1226 ? n1229 : n1219;
  /*# t80.vhd:922:33 */
  assign n1231 = save_alu_r & i_djnz;
  /*# t80.vhd:922:54 */
  assign n1233 = 1'b1 & n1231;
  /*# t80.vhd:923:37 */
  assign n1234 = f_out[6]; // extract
  /*# t80.vhd:922:17 */
  assign n1235 = n1233 ? n1234 : incdecz;
  /*# t80.vhd:925:28 */
  assign n1236 = {28'b0, tstate};  // uext
  /*# t80.vhd:925:28 */
  assign n1238 = n1236 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:925:43 */
  assign n1239 = {28'b0, tstate};  // uext
  /*# t80.vhd:925:43 */
  assign n1241 = n1239 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:925:58 */
  assign n1243 = mcycle == 3'b001;
  /*# t80.vhd:925:47 */
  assign n1244 = n1243 & n1241;
  /*# t80.vhd:925:32 */
  assign n1245 = n1238 | n1244;
  /*# t80.vhd:925:81 */
  assign n1246 = incdec_16[2:0]; // extract
  /*# t80.vhd:925:94 */
  assign n1248 = n1246 == 3'b100;
  /*# t80.vhd:925:68 */
  assign n1249 = n1248 & n1245;
  /*# t80.vhd:926:29 */
  assign n1250 = {{16{id16[15]}}, id16}; // sext
  /*# t80.vhd:926:29 */
  assign n1252 = n1250 == 32'b00000000000000000000000000000000;
  /*# t80.vhd:926:21 */
  assign n1255 = n1252 ? 1'b0 : 1'b1;
  /*# t80.vhd:925:17 */
  assign n1256 = n1249 ? n1255 : n1235;
  /*# t80.vhd:941:21 */
  assign n1268 = xy_state[1]; // extract
  /*# t80.vhd:941:25 */
  assign n1270 = {n1268, 2'b11};
  /*# t80.vhd:941:45 */
  assign n1271 = {28'b0, tstate};  // uext
  /*# t80.vhd:941:45 */
  assign n1273 = n1271 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:942:25 */
  assign n1274 = {28'b0, tstate};  // uext
  /*# t80.vhd:942:25 */
  assign n1276 = n1274 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:942:40 */
  assign n1278 = mcycle == 3'b001;
  /*# t80.vhd:942:29 */
  assign n1279 = n1278 & n1276;
  /*# t80.vhd:942:61 */
  assign n1280 = incdec_16[2]; // extract
  /*# t80.vhd:942:48 */
  assign n1281 = n1280 & n1279;
  /*# t80.vhd:941:49 */
  assign n1282 = n1273 | n1281;
  /*# t80.vhd:942:86 */
  assign n1284 = xy_state != 2'b00;
  /*# t80.vhd:942:73 */
  assign n1285 = n1284 & n1282;
  /*# t80.vhd:942:107 */
  assign n1286 = incdec_16[1:0]; // extract
  /*# t80.vhd:942:120 */
  assign n1288 = n1286 == 2'b10;
  /*# t80.vhd:942:94 */
  assign n1289 = n1288 & n1285;
  /*# t80.vhd:941:32 */
  assign n1290 = n1289 ? n1270 : n1305;
  /*# t80.vhd:943:34 */
  assign n1291 = incdec_16[1:0]; // extract
  /*# t80.vhd:943:23 */
  assign n1292 = {alternate, n1291};
  /*# t80.vhd:943:60 */
  assign n1293 = {28'b0, tstate};  // uext
  /*# t80.vhd:943:60 */
  assign n1295 = n1293 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:944:25 */
  assign n1296 = {28'b0, tstate};  // uext
  /*# t80.vhd:944:25 */
  assign n1298 = n1296 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:944:40 */
  assign n1300 = mcycle == 3'b001;
  /*# t80.vhd:944:29 */
  assign n1301 = n1300 & n1298;
  /*# t80.vhd:944:61 */
  assign n1302 = incdec_16[2]; // extract
  /*# t80.vhd:944:48 */
  assign n1303 = n1302 & n1301;
  /*# t80.vhd:943:64 */
  assign n1304 = n1295 | n1303;
  /*# t80.vhd:942:127 */
  assign n1305 = n1304 ? n1292 : n1312;
  /*# t80.vhd:946:23 */
  assign n1307 = {alternate, 2'b10};
  /*# t80.vhd:946:63 */
  assign n1308 = {28'b0, tstate};  // uext
  /*# t80.vhd:946:63 */
  assign n1310 = n1308 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:946:52 */
  assign n1311 = n1310 & exchangedh;
  /*# t80.vhd:944:73 */
  assign n1312 = n1311 ? n1307 : n1320;
  /*# t80.vhd:947:23 */
  assign n1314 = {alternate, 2'b01};
  /*# t80.vhd:947:53 */
  assign n1315 = exchangedh | i_mulu;
  /*# t80.vhd:947:81 */
  assign n1316 = {28'b0, tstate};  // uext
  /*# t80.vhd:947:81 */
  assign n1318 = n1316 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:947:70 */
  assign n1319 = n1318 & n1315;
  /*# t80.vhd:946:67 */
  assign n1320 = n1319 ? n1314 : regaddra_r;
  /*# t80.vhd:953:23 */
  assign n1322 = {alternate, 2'b01};
  /*# t80.vhd:953:63 */
  assign n1323 = {28'b0, tstate};  // uext
  /*# t80.vhd:953:63 */
  assign n1325 = n1323 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:953:52 */
  assign n1326 = n1325 & exchangedh;
  /*# t80.vhd:953:30 */
  assign n1327 = n1326 ? n1322 : regaddrb_r;
  /*# t80.vhd:957:29 */
  assign n1329 = regbusa - 16'b0000000000000001;
  /*# t80.vhd:957:47 */
  assign n1330 = incdec_16[3]; // extract
  /*# t80.vhd:957:33 */
  assign n1331 = n1330 ? n1329 : n1333;
  /*# t80.vhd:958:29 */
  assign n1333 = regbusa + 16'b0000000000000001;
  /*# t80.vhd:965:20 */
  assign n1336 = {28'b0, tstate};  // uext
  /*# t80.vhd:965:20 */
  assign n1338 = n1336 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:965:39 */
  assign n1339 = ~save_alu_r;
  /*# t80.vhd:965:24 */
  assign n1340 = n1339 & n1338;
  /*# t80.vhd:965:62 */
  assign n1341 = ~auto_wait_t1;
  /*# t80.vhd:965:45 */
  assign n1342 = n1341 & n1340;
  /*# t80.vhd:966:44 */
  assign n1344 = alu_op_r != 4'b0111;
  /*# t80.vhd:966:31 */
  assign n1345 = n1344 & save_alu_r;
  /*# t80.vhd:965:69 */
  assign n1346 = n1342 | n1345;
  /*# t80.vhd:969:44 */
  assign n1347 = read_to_reg_r[0]; // extract
  /*# t80.vhd:969:27 */
  assign n1348 = ~n1347;
  /*# t80.vhd:970:40 */
  assign n1349 = read_to_reg_r[0]; // extract
  /*# t80.vhd:968:13 */
  assign n1351 = read_to_reg_r == 5'b10000;
  /*# t80.vhd:968:26 */
  assign n1353 = read_to_reg_r == 5'b10001;
  /*# t80.vhd:968:26 */
  assign n1354 = n1351 | n1353;
  /*# t80.vhd:968:36 */
  assign n1356 = read_to_reg_r == 5'b10010;
  /*# t80.vhd:968:36 */
  assign n1357 = n1354 | n1356;
  /*# t80.vhd:968:46 */
  assign n1359 = read_to_reg_r == 5'b10011;
  /*# t80.vhd:968:46 */
  assign n1360 = n1357 | n1359;
  /*# t80.vhd:968:56 */
  assign n1362 = read_to_reg_r == 5'b10100;
  /*# t80.vhd:968:56 */
  assign n1363 = n1360 | n1362;
  /*# t80.vhd:968:66 */
  assign n1365 = read_to_reg_r == 5'b10101;
  /*# t80.vhd:968:66 */
  assign n1366 = n1363 | n1365;
  /*# t80.vhd:967:13 */
  always @*
    case (n1366)
      1'b1: n1368 = n1348;
      default: n1368 = 1'b0;
    endcase
  /*# t80.vhd:967:13 */
  always @*
    case (n1366)
      1'b1: n1370 = n1349;
      default: n1370 = 1'b0;
    endcase
  /*# t80.vhd:965:9 */
  assign n1372 = n1346 ? n1368 : 1'b0;
  /*# t80.vhd:965:9 */
  assign n1375 = n1346 ? n1370 : 1'b0;
  /*# t80.vhd:975:52 */
  assign n1377 = {28'b0, tstate};  // uext
  /*# t80.vhd:975:52 */
  assign n1379 = n1377 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:975:42 */
  assign n1380 = t_res | n1379;
  /*# t80.vhd:975:25 */
  assign n1381 = n1380 & i_mulu;
  /*# t80.vhd:975:9 */
  assign n1383 = n1381 ? 1'b1 : n1372;
  /*# t80.vhd:975:9 */
  assign n1385 = n1381 ? 1'b1 : n1375;
  /*# t80.vhd:979:41 */
  assign n1386 = {28'b0, tstate};  // uext
  /*# t80.vhd:979:41 */
  assign n1388 = n1386 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:979:55 */
  assign n1389 = {28'b0, tstate};  // uext
  /*# t80.vhd:979:55 */
  assign n1391 = n1389 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:979:45 */
  assign n1392 = n1388 | n1391;
  /*# t80.vhd:979:29 */
  assign n1393 = n1392 & exchangedh;
  /*# t80.vhd:979:9 */
  assign n1395 = n1393 ? 1'b1 : n1383;
  /*# t80.vhd:979:9 */
  assign n1397 = n1393 ? 1'b1 : n1385;
  /*# t80.vhd:984:21 */
  assign n1398 = incdec_16[2]; // extract
  /*# t80.vhd:984:44 */
  assign n1399 = {28'b0, tstate};  // uext
  /*# t80.vhd:984:44 */
  assign n1401 = n1399 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:984:48 */
  assign n1402 = wait_n & n1401;
  /*# t80.vhd:984:76 */
  assign n1404 = mcycle != 3'b001;
  /*# t80.vhd:984:65 */
  assign n1405 = n1404 & n1402;
  /*# t80.vhd:984:97 */
  assign n1406 = {28'b0, tstate};  // uext
  /*# t80.vhd:984:97 */
  assign n1408 = n1406 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:984:112 */
  assign n1410 = mcycle == 3'b001;
  /*# t80.vhd:984:101 */
  assign n1411 = n1410 & n1408;
  /*# t80.vhd:984:86 */
  assign n1412 = n1405 | n1411;
  /*# t80.vhd:984:31 */
  assign n1413 = n1412 & n1398;
  /*# t80.vhd:985:27 */
  assign n1414 = incdec_16[1:0]; // extract
  /*# t80.vhd:986:13 */
  assign n1416 = n1414 == 2'b00;
  /*# t80.vhd:986:23 */
  assign n1418 = n1414 == 2'b01;
  /*# t80.vhd:986:23 */
  assign n1419 = n1416 | n1418;
  /*# t80.vhd:986:30 */
  assign n1421 = n1414 == 2'b10;
  /*# t80.vhd:986:30 */
  assign n1422 = n1419 | n1421;
  /*# t80.vhd:985:13 */
  always @*
    case (n1422)
      1'b1: n1424 = 1'b1;
      default: n1424 = n1395;
    endcase
  /*# t80.vhd:985:13 */
  always @*
    case (n1422)
      1'b1: n1426 = 1'b1;
      default: n1426 = n1397;
    endcase
  /*# t80.vhd:984:9 */
  assign n1427 = n1413 ? n1424 : n1395;
  /*# t80.vhd:984:9 */
  assign n1428 = n1413 ? n1426 : n1397;
  /*# t80.vhd:1002:38 */
  assign n1432 = mulu_prod32[31:24]; // extract
  /*# t80.vhd:1003:38 */
  assign n1433 = mulu_prod32[23:16]; // extract
  /*# t80.vhd:1005:35 */
  assign n1434 = mulu_tmp[15:8]; // extract
  /*# t80.vhd:1006:35 */
  assign n1435 = mulu_tmp[7:0]; // extract
  /*# t80.vhd:1001:13 */
  assign n1436 = t_res ? n1432 : n1434;
  /*# t80.vhd:1001:13 */
  assign n1437 = t_res ? n1433 : n1435;
  /*# t80.vhd:1000:9 */
  assign n1438 = i_mulu ? n1436 : save_mux;
  /*# t80.vhd:1000:9 */
  assign n1439 = i_mulu ? n1437 : save_mux;
  /*# t80.vhd:1010:40 */
  assign n1440 = {28'b0, tstate};  // uext
  /*# t80.vhd:1010:40 */
  assign n1442 = n1440 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1010:29 */
  assign n1443 = n1442 & exchangedh;
  /*# t80.vhd:1011:30 */
  assign n1444 = regbusb[15:8]; // extract
  /*# t80.vhd:1012:30 */
  assign n1445 = regbusb[7:0]; // extract
  /*# t80.vhd:1010:9 */
  assign n1446 = n1443 ? n1444 : n1438;
  /*# t80.vhd:1010:9 */
  assign n1447 = n1443 ? n1445 : n1439;
  /*# t80.vhd:1014:40 */
  assign n1448 = {28'b0, tstate};  // uext
  /*# t80.vhd:1014:40 */
  assign n1450 = n1448 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:1014:29 */
  assign n1451 = n1450 & exchangedh;
  /*# t80.vhd:1015:32 */
  assign n1452 = regbusa_r[15:8]; // extract
  /*# t80.vhd:1016:32 */
  assign n1453 = regbusa_r[7:0]; // extract
  /*# t80.vhd:1014:9 */
  assign n1454 = n1451 ? n1452 : n1446;
  /*# t80.vhd:1014:9 */
  assign n1455 = n1451 ? n1453 : n1447;
  /*# t80.vhd:1019:21 */
  assign n1456 = incdec_16[2]; // extract
  /*# t80.vhd:1019:44 */
  assign n1457 = {28'b0, tstate};  // uext
  /*# t80.vhd:1019:44 */
  assign n1459 = n1457 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1019:59 */
  assign n1461 = mcycle != 3'b001;
  /*# t80.vhd:1019:48 */
  assign n1462 = n1461 & n1459;
  /*# t80.vhd:1019:80 */
  assign n1463 = {28'b0, tstate};  // uext
  /*# t80.vhd:1019:80 */
  assign n1465 = n1463 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1019:95 */
  assign n1467 = mcycle == 3'b001;
  /*# t80.vhd:1019:84 */
  assign n1468 = n1467 & n1465;
  /*# t80.vhd:1019:69 */
  assign n1469 = n1462 | n1468;
  /*# t80.vhd:1019:31 */
  assign n1470 = n1469 & n1456;
  /*# t80.vhd:1020:44 */
  assign n1471 = id16[15:8]; // extract
  /*# t80.vhd:1021:44 */
  assign n1472 = id16[7:0]; // extract
  /*# t80.vhd:1019:9 */
  assign n1473 = n1470 ? n1471 : n1454;
  /*# t80.vhd:1019:9 */
  assign n1474 = n1470 ? n1472 : n1455;
  /*# t80.vhd:1025:9 */
  t80_reg_Brtl regs (
    .clk(clk_n),
    .cen(clken),
    .weh(regweh),
    .wel(regwel),
    .addra(regaddra),
    .addrb(regaddrb),
    .addrc(regaddrc),
    .dih(regdih),
    .dil(regdil),
    .dirset(dirset),
    .dir(n1483),
    .doah(\regs.doah ),
    .doal(\regs.doal ),
    .dobh(\regs.dobh ),
    .dobl(\regs.dobl ),
    .doch(\regs.doch ),
    .docl(\regs.docl ),
    .dor(dor));
  /*# t80.vhd:1044:36 */
  assign n1483 = dir[207:80]; // extract
  /*# t80.vhd:1056:13 */
  assign n1488 = set_busb_to == 4'b0111;
  /*# t80.vhd:1059:31 */
  assign n1489 = set_busb_to[0]; // extract
  /*# t80.vhd:1060:36 */
  assign n1490 = regbusb[7:0]; // extract
  /*# t80.vhd:1062:36 */
  assign n1491 = regbusb[15:8]; // extract
  /*# t80.vhd:1059:17 */
  assign n1492 = n1489 ? n1490 : n1491;
  /*# t80.vhd:1058:13 */
  assign n1494 = set_busb_to == 4'b0000;
  /*# t80.vhd:1058:25 */
  assign n1496 = set_busb_to == 4'b0001;
  /*# t80.vhd:1058:25 */
  assign n1497 = n1494 | n1496;
  /*# t80.vhd:1058:34 */
  assign n1499 = set_busb_to == 4'b0010;
  /*# t80.vhd:1058:34 */
  assign n1500 = n1497 | n1499;
  /*# t80.vhd:1058:43 */
  assign n1502 = set_busb_to == 4'b0011;
  /*# t80.vhd:1058:43 */
  assign n1503 = n1500 | n1502;
  /*# t80.vhd:1058:52 */
  assign n1505 = set_busb_to == 4'b0100;
  /*# t80.vhd:1058:52 */
  assign n1506 = n1503 | n1505;
  /*# t80.vhd:1058:61 */
  assign n1508 = set_busb_to == 4'b0101;
  /*# t80.vhd:1058:61 */
  assign n1509 = n1506 | n1508;
  /*# t80.vhd:1064:13 */
  assign n1511 = set_busb_to == 4'b0110;
  /*# t80.vhd:1067:44 */
  assign n1512 = sp[7:0]; // extract
  /*# t80.vhd:1066:13 */
  assign n1514 = set_busb_to == 4'b1000;
  /*# t80.vhd:1069:44 */
  assign n1515 = sp[15:8]; // extract
  /*# t80.vhd:1068:13 */
  assign n1517 = set_busb_to == 4'b1001;
  /*# t80.vhd:1070:13 */
  assign n1519 = set_busb_to == 4'b1010;
  /*# t80.vhd:1072:13 */
  assign n1521 = set_busb_to == 4'b1011;
  /*# t80.vhd:1075:44 */
  assign n1522 = pc[7:0]; // extract
  /*# t80.vhd:1074:13 */
  assign n1524 = set_busb_to == 4'b1100;
  /*# t80.vhd:1077:44 */
  assign n1525 = pc[15:8]; // extract
  /*# t80.vhd:1076:13 */
  assign n1527 = set_busb_to == 4'b1101;
  /*# t80.vhd:1079:47 */
  assign n1529 = ir == 8'b01110001;
  /*# t80.vhd:1079:55 */
  assign n1530 = out0 & n1529;
  /*# t80.vhd:1079:41 */
  assign n1533 = n1530 ? 8'b11111111 : 8'b00000000;
  /*# t80.vhd:1078:13 */
  assign n1535 = set_busb_to == 4'b1110;
  /*# t80.vhd:1055:13 */
  assign n1536 = {n1535, n1527, n1524, n1521, n1519, n1517, n1514, n1511, n1509, n1488};
  /*# t80.vhd:1055:13 */
  always @*
    case (n1536)
      10'b1000000000: n1539 = n1533;
      10'b0100000000: n1539 = n1525;
      10'b0010000000: n1539 = n1522;
      10'b0001000000: n1539 = f;
      10'b0000100000: n1539 = 8'b00000001;
      10'b0000010000: n1539 = n1515;
      10'b0000001000: n1539 = n1512;
      10'b0000000100: n1539 = di_reg;
      10'b0000000010: n1539 = n1492;
      10'b0000000001: n1539 = acc;
      default: n1539 = 8'bX;
    endcase
  /*# t80.vhd:1089:13 */
  assign n1541 = set_busa_to == 4'b0111;
  /*# t80.vhd:1092:31 */
  assign n1542 = set_busa_to[0]; // extract
  /*# t80.vhd:1093:36 */
  assign n1543 = regbusa[7:0]; // extract
  /*# t80.vhd:1095:36 */
  assign n1544 = regbusa[15:8]; // extract
  /*# t80.vhd:1092:17 */
  assign n1545 = n1542 ? n1543 : n1544;
  /*# t80.vhd:1091:13 */
  assign n1547 = set_busa_to == 4'b0000;
  /*# t80.vhd:1091:25 */
  assign n1549 = set_busa_to == 4'b0001;
  /*# t80.vhd:1091:25 */
  assign n1550 = n1547 | n1549;
  /*# t80.vhd:1091:34 */
  assign n1552 = set_busa_to == 4'b0010;
  /*# t80.vhd:1091:34 */
  assign n1553 = n1550 | n1552;
  /*# t80.vhd:1091:43 */
  assign n1555 = set_busa_to == 4'b0011;
  /*# t80.vhd:1091:43 */
  assign n1556 = n1553 | n1555;
  /*# t80.vhd:1091:52 */
  assign n1558 = set_busa_to == 4'b0100;
  /*# t80.vhd:1091:52 */
  assign n1559 = n1556 | n1558;
  /*# t80.vhd:1091:61 */
  assign n1561 = set_busa_to == 4'b0101;
  /*# t80.vhd:1091:61 */
  assign n1562 = n1559 | n1561;
  /*# t80.vhd:1097:13 */
  assign n1564 = set_busa_to == 4'b0110;
  /*# t80.vhd:1100:44 */
  assign n1565 = sp[7:0]; // extract
  /*# t80.vhd:1099:13 */
  assign n1567 = set_busa_to == 4'b1000;
  /*# t80.vhd:1102:44 */
  assign n1568 = sp[15:8]; // extract
  /*# t80.vhd:1101:13 */
  assign n1570 = set_busa_to == 4'b1001;
  /*# t80.vhd:1103:13 */
  assign n1572 = set_busa_to == 4'b1010;
  /*# t80.vhd:1088:13 */
  assign n1573 = {n1572, n1570, n1567, n1564, n1562, n1541};
  /*# t80.vhd:1088:13 */
  always @*
    case (n1573)
      6'b100000: n1576 = 8'b00000000;
      6'b010000: n1576 = n1568;
      6'b001000: n1576 = n1565;
      6'b000100: n1576 = di_reg;
      6'b000010: n1576 = n1545;
      6'b000001: n1576 = acc;
      default: n1576 = 8'bX;
    endcase
  /*# t80.vhd:1108:13 */
  assign n1577 = xybit_undoc ? di_reg : n1539;
  /*# t80.vhd:1108:13 */
  assign n1578 = xybit_undoc ? di_reg : n1576;
  /*# t80.vhd:1123:20 */
  assign n1586 = ~reset_n;
  /*# t80.vhd:1126:35 */
  assign n1588 = ~dirset;
  /*# t80.vhd:1126:41 */
  assign n1589 = cen & n1588;
  /*# t80.vhd:1127:23 */
  assign n1591 = mcycle == 3'b001;
  /*# t80.vhd:1127:44 */
  assign n1592 = {28'b0, tstate};  // uext
  /*# t80.vhd:1127:44 */
  assign n1594 = n1592 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1127:49 */
  assign n1595 = wait_n & n1594;
  /*# t80.vhd:1127:77 */
  assign n1596 = {28'b0, tstate};  // uext
  /*# t80.vhd:1127:77 */
  assign n1598 = n1596 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1127:67 */
  assign n1599 = n1595 | n1598;
  /*# t80.vhd:1127:31 */
  assign n1600 = n1599 & n1591;
  /*# t80.vhd:1127:13 */
  assign n1603 = n1600 ? 1'b0 : 1'b1;
  /*# t80.vhd:1139:15 */
  assign n1609 = ~halt_ff;
  /*# t80.vhd:1140:16 */
  assign n1610 = ~busack;
  /*# t80.vhd:1141:19 */
  assign n1611 = ~intcycle;
  /*# t80.vhd:1152:26 */
  always @*
    n1612_oldnmi_n = n1984; // (isignal)
  initial
    n1612_oldnmi_n = 1'bX;
  /*# t80.vhd:1154:20 */
  assign n1615 = ~reset_n;
  /*# t80.vhd:1173:48 */
  assign n1617 = dir[211]; // extract
  /*# t80.vhd:1174:48 */
  assign n1618 = dir[210]; // extract
  /*# t80.vhd:1176:42 */
  assign n1619 = ~nmi_n;
  /*# t80.vhd:1176:48 */
  assign n1620 = n1612_oldnmi_n & n1619;
  /*# t80.vhd:1176:33 */
  assign n1622 = n1620 ? 1'b1 : nmi_s;
  /*# t80.vhd:1182:53 */
  assign n1623 = ~busrq_n;
  /*# t80.vhd:1188:43 */
  assign n1624 = auto_wait | iorq_i;
  /*# t80.vhd:1184:13 */
  assign n1626 = t_res ? 1'b0 : n1624;
  /*# t80.vhd:1184:13 */
  assign n1628 = t_res ? 1'b0 : auto_wait_t1;
  /*# t80.vhd:1190:40 */
  assign n1629 = ir[4]; // extract
  /*# t80.vhd:1190:34 */
  assign n1630 = ~n1629;
  /*# t80.vhd:1190:52 */
  assign n1631 = f[2]; // extract
  /*# t80.vhd:1190:47 */
  assign n1632 = ~n1631;
  /*# t80.vhd:1190:44 */
  assign n1633 = n1630 | n1632;
  /*# t80.vhd:1190:29 */
  assign n1634 = i_bt & n1633;
  /*# t80.vhd:1191:38 */
  assign n1635 = ir[4]; // extract
  /*# t80.vhd:1191:32 */
  assign n1636 = ~n1635;
  /*# t80.vhd:1191:46 */
  assign n1637 = f[6]; // extract
  /*# t80.vhd:1191:42 */
  assign n1638 = n1636 | n1637;
  /*# t80.vhd:1191:63 */
  assign n1639 = f[2]; // extract
  /*# t80.vhd:1191:58 */
  assign n1640 = ~n1639;
  /*# t80.vhd:1191:55 */
  assign n1641 = n1638 | n1640;
  /*# t80.vhd:1191:27 */
  assign n1642 = i_bc & n1641;
  /*# t80.vhd:1190:63 */
  assign n1643 = n1634 | n1642;
  /*# t80.vhd:1192:39 */
  assign n1644 = ir[4]; // extract
  /*# t80.vhd:1192:33 */
  assign n1645 = ~n1644;
  /*# t80.vhd:1192:47 */
  assign n1646 = f[6]; // extract
  /*# t80.vhd:1192:43 */
  assign n1647 = n1645 | n1646;
  /*# t80.vhd:1192:28 */
  assign n1648 = i_btr & n1647;
  /*# t80.vhd:1191:74 */
  assign n1649 = n1643 | n1648;
  /*# t80.vhd:1193:23 */
  assign n1650 = {28'b0, tstate};  // uext
  /*# t80.vhd:1193:23 */
  assign n1652 = n1650 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1194:17 */
  assign n1654 = setei ? 1'b1 : inte_ff1;
  /*# t80.vhd:1193:13 */
  assign n1656 = n1659 ? 1'b1 : inte_ff2;
  /*# t80.vhd:1198:17 */
  assign n1657 = i_retn ? inte_ff2 : n1654;
  /*# t80.vhd:1193:13 */
  assign n1658 = n1652 ? n1657 : inte_ff1;
  /*# t80.vhd:1193:13 */
  assign n1659 = setei & n1652;
  /*# t80.vhd:1202:23 */
  assign n1660 = {28'b0, tstate};  // uext
  /*# t80.vhd:1202:23 */
  assign n1662 = n1660 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1202:13 */
  assign n1664 = n1667 ? 1'b0 : n1658;
  /*# t80.vhd:1202:13 */
  assign n1666 = n1668 ? 1'b0 : n1656;
  /*# t80.vhd:1202:13 */
  assign n1667 = setdi & n1662;
  /*# t80.vhd:1202:13 */
  assign n1668 = setdi & n1662;
  /*# t80.vhd:1208:31 */
  assign n1669 = intcycle | nmicycle;
  /*# t80.vhd:1208:13 */
  assign n1671 = n1669 ? 1'b0 : halt_ff;
  /*# t80.vhd:1211:23 */
  assign n1673 = mcycle == 3'b001;
  /*# t80.vhd:1211:42 */
  assign n1674 = {28'b0, tstate};  // uext
  /*# t80.vhd:1211:42 */
  assign n1676 = n1674 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1211:31 */
  assign n1677 = n1676 & n1673;
  /*# t80.vhd:1211:46 */
  assign n1678 = wait_n & n1677;
  /*# t80.vhd:1211:13 */
  assign n1680 = n1678 ? 1'b1 : n1920;
  /*# t80.vhd:1214:31 */
  assign n1681 = busack & busreq_s;
  /*# t80.vhd:1217:27 */
  assign n1682 = {28'b0, tstate};  // uext
  /*# t80.vhd:1217:27 */
  assign n1684 = n1682 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1217:42 */
  assign n1685 = ~wait_n;
  /*# t80.vhd:1217:31 */
  assign n1686 = n1685 & n1684;
  /*# t80.vhd:1218:17 */
  assign n1688 = n1795 ? 1'b1 : n1671;
  /*# t80.vhd:1229:35 */
  assign n1690 = ir == 8'b00110110;
  /*# t80.vhd:1229:48 */
  assign n1692 = 1'b1 & n1690;
  /*# t80.vhd:1229:29 */
  assign n1694 = n1692 ? 3'b010 : mcycle;
  /*# t80.vhd:1232:79 */
  assign n1696 = mcycle == 3'b111;
  /*# t80.vhd:1232:88 */
  assign n1700 = n1696 | 1'b0;
  /*# t80.vhd:1233:77 */
  assign n1702 = pre_xy_f_m + 3'b001;
  /*# t80.vhd:1234:79 */
  assign n1703 = mcycle == mcycles;
  /*# t80.vhd:1234:90 */
  assign n1704 = n1703 | no_btr;
  /*# t80.vhd:1234:117 */
  assign n1706 = mcycle == 3'b010;
  /*# t80.vhd:1234:125 */
  assign n1707 = i_djnz & n1706;
  /*# t80.vhd:1234:142 */
  assign n1708 = incdecz & n1707;
  /*# t80.vhd:1234:106 */
  assign n1709 = n1704 | n1708;
  /*# t80.vhd:1239:55 */
  assign n1711 = prefix == 2'b00;
  /*# t80.vhd:1239:44 */
  assign n1712 = n1711 & nmi_s;
  /*# t80.vhd:1243:103 */
  assign n1713 = ~int_n;
  /*# t80.vhd:1243:94 */
  assign n1714 = n1713 & inte_ff1;
  /*# t80.vhd:1243:119 */
  assign n1716 = prefix == 2'b00;
  /*# t80.vhd:1243:108 */
  assign n1717 = n1716 & n1714;
  /*# t80.vhd:1243:136 */
  assign n1718 = ~setei;
  /*# t80.vhd:1243:126 */
  assign n1719 = n1718 & n1717;
  /*# t80.vhd:1243:73 */
  assign n1721 = n1719 ? 1'b0 : n1664;
  /*# t80.vhd:1243:73 */
  assign n1723 = n1719 ? 1'b0 : n1666;
  /*# t80.vhd:1243:73 */
  assign n1726 = n1719 ? 1'b1 : 1'b0;
  /*# t80.vhd:1239:29 */
  assign n1728 = n1712 ? 1'b0 : n1721;
  /*# t80.vhd:1239:29 */
  assign n1729 = n1712 ? n1666 : n1723;
  /*# t80.vhd:1234:65 */
  assign n1731 = n1747 ? 1'b0 : n1622;
  /*# t80.vhd:1239:29 */
  assign n1733 = n1712 ? 1'b0 : n1726;
  /*# t80.vhd:1239:29 */
  assign n1737 = n1712 ? 1'b1 : 1'b0;
  /*# t80.vhd:1249:73 */
  assign n1740 = mcycle + 3'b001;
  /*# t80.vhd:1234:65 */
  assign n1742 = n1709 ? 1'b0 : n1680;
  /*# t80.vhd:1234:65 */
  assign n1744 = n1709 ? 3'b001 : n1740;
  /*# t80.vhd:1234:65 */
  assign n1745 = n1709 ? n1728 : n1664;
  /*# t80.vhd:1234:65 */
  assign n1746 = n1709 ? n1729 : n1666;
  /*# t80.vhd:1234:65 */
  assign n1747 = n1712 & n1709;
  /*# t80.vhd:1234:65 */
  assign n1748 = n1709 ? n1733 : intcycle;
  /*# t80.vhd:1234:65 */
  assign n1749 = n1709 ? n1737 : nmicycle;
  /*# t80.vhd:1232:65 */
  assign n1750 = n1700 ? n1680 : n1742;
  /*# t80.vhd:1232:65 */
  assign n1751 = n1700 ? n1702 : n1744;
  /*# t80.vhd:1232:65 */
  assign n1752 = n1700 ? n1664 : n1745;
  /*# t80.vhd:1232:65 */
  assign n1753 = n1700 ? n1666 : n1746;
  /*# t80.vhd:1232:65 */
  assign n1754 = n1700 ? n1622 : n1731;
  /*# t80.vhd:1232:65 */
  assign n1755 = n1700 ? intcycle : n1748;
  /*# t80.vhd:1232:65 */
  assign n1756 = n1700 ? nmicycle : n1749;
  /*# t80.vhd:1226:25 */
  assign n1757 = nextis_xy_fetch ? n1680 : n1750;
  /*# t80.vhd:1226:25 */
  assign n1759 = nextis_xy_fetch ? 3'b110 : n1751;
  /*# t80.vhd:1226:25 */
  assign n1760 = nextis_xy_fetch ? n1664 : n1752;
  /*# t80.vhd:1226:25 */
  assign n1761 = nextis_xy_fetch ? n1666 : n1753;
  /*# t80.vhd:1226:25 */
  assign n1762 = nextis_xy_fetch ? n1622 : n1754;
  /*# t80.vhd:1226:25 */
  assign n1763 = nextis_xy_fetch ? n1694 : pre_xy_f_m;
  /*# t80.vhd:1226:25 */
  assign n1764 = nextis_xy_fetch ? intcycle : n1755;
  /*# t80.vhd:1226:25 */
  assign n1765 = nextis_xy_fetch ? nmicycle : n1756;
  /*# t80.vhd:1222:21 */
  assign n1766 = busreq_s ? n1680 : n1757;
  /*# t80.vhd:1222:21 */
  assign n1768 = busreq_s ? tstate : 3'b001;
  /*# t80.vhd:1222:21 */
  assign n1769 = busreq_s ? mcycle : n1759;
  /*# t80.vhd:1222:21 */
  assign n1770 = busreq_s ? n1664 : n1760;
  /*# t80.vhd:1222:21 */
  assign n1771 = busreq_s ? n1666 : n1761;
  /*# t80.vhd:1222:21 */
  assign n1774 = busreq_s ? 1'b1 : 1'b0;
  /*# t80.vhd:1222:21 */
  assign n1775 = busreq_s ? n1622 : n1762;
  /*# t80.vhd:1222:21 */
  assign n1776 = busreq_s ? pre_xy_f_m : n1763;
  /*# t80.vhd:1222:21 */
  assign n1777 = busreq_s ? intcycle : n1764;
  /*# t80.vhd:1222:21 */
  assign n1778 = busreq_s ? nmicycle : n1765;
  /*# t80.vhd:1253:58 */
  assign n1779 = ~auto_wait_t2;
  /*# t80.vhd:1253:41 */
  assign n1780 = n1779 & auto_wait;
  /*# t80.vhd:1254:37 */
  assign n1782 = iorq_i & 1'b1;
  /*# t80.vhd:1254:71 */
  assign n1783 = ~auto_wait_t1;
  /*# t80.vhd:1254:54 */
  assign n1784 = n1783 & n1782;
  /*# t80.vhd:1253:65 */
  assign n1785 = n1780 | n1784;
  /*# t80.vhd:1253:65 */
  assign n1786 = ~n1785;
  /*# t80.vhd:1255:42 */
  assign n1788 = tstate + 3'b001;
  /*# t80.vhd:1253:21 */
  assign n1789 = n1786 ? n1788 : tstate;
  /*# t80.vhd:1218:17 */
  assign n1790 = t_res ? n1766 : n1680;
  /*# t80.vhd:1218:17 */
  assign n1791 = t_res ? n1768 : n1789;
  /*# t80.vhd:1218:17 */
  assign n1792 = t_res ? n1769 : mcycle;
  /*# t80.vhd:1218:17 */
  assign n1793 = t_res ? n1770 : n1664;
  /*# t80.vhd:1218:17 */
  assign n1794 = t_res ? n1771 : n1666;
  /*# t80.vhd:1218:17 */
  assign n1795 = halt & t_res;
  /*# t80.vhd:1218:17 */
  assign n1797 = t_res ? n1774 : 1'b0;
  /*# t80.vhd:1218:17 */
  assign n1798 = t_res ? n1775 : n1622;
  /*# t80.vhd:1218:17 */
  assign n1799 = t_res ? n1776 : pre_xy_f_m;
  /*# t80.vhd:1218:17 */
  assign n1800 = t_res ? n1777 : intcycle;
  /*# t80.vhd:1218:17 */
  assign n1801 = t_res ? n1778 : nmicycle;
  /*# t80.vhd:1217:17 */
  assign n1802 = n1686 ? n1680 : n1790;
  /*# t80.vhd:1217:17 */
  assign n1803 = n1686 ? tstate : n1791;
  /*# t80.vhd:1217:17 */
  assign n1804 = n1686 ? mcycle : n1792;
  /*# t80.vhd:1217:17 */
  assign n1805 = n1686 ? n1664 : n1793;
  /*# t80.vhd:1217:17 */
  assign n1806 = n1686 ? n1666 : n1794;
  /*# t80.vhd:1217:17 */
  assign n1807 = n1686 ? n1671 : n1688;
  /*# t80.vhd:1217:17 */
  assign n1809 = n1686 ? 1'b0 : n1797;
  /*# t80.vhd:1217:17 */
  assign n1811 = n1686 ? n1622 : n1798;
  /*# t80.vhd:1217:17 */
  assign n1812 = n1686 ? pre_xy_f_m : n1799;
  /*# t80.vhd:1217:17 */
  assign n1813 = n1686 ? intcycle : n1800;
  /*# t80.vhd:1217:17 */
  assign n1814 = n1686 ? nmicycle : n1801;
  /*# t80.vhd:1214:13 */
  assign n1815 = n1681 ? n1680 : n1802;
  /*# t80.vhd:1214:13 */
  assign n1816 = n1681 ? tstate : n1803;
  /*# t80.vhd:1214:13 */
  assign n1817 = n1681 ? mcycle : n1804;
  /*# t80.vhd:1214:13 */
  assign n1818 = n1681 ? n1664 : n1805;
  /*# t80.vhd:1214:13 */
  assign n1819 = n1681 ? n1666 : n1806;
  /*# t80.vhd:1214:13 */
  assign n1820 = n1681 ? n1671 : n1807;
  /*# t80.vhd:1214:13 */
  assign n1821 = n1681 ? busack : n1809;
  /*# t80.vhd:1214:13 */
  assign n1822 = n1681 ? n1622 : n1811;
  /*# t80.vhd:1214:13 */
  assign n1823 = n1681 ? pre_xy_f_m : n1812;
  /*# t80.vhd:1214:13 */
  assign n1824 = n1681 ? intcycle : n1813;
  /*# t80.vhd:1214:13 */
  assign n1825 = n1681 ? nmicycle : n1814;
  /*# t80.vhd:1259:23 */
  assign n1826 = {28'b0, tstate};  // uext
  /*# t80.vhd:1259:23 */
  assign n1828 = n1826 == 31'b0000000000000000000000000000000;
  /*# t80.vhd:1259:13 */
  assign n1830 = n1828 ? 1'b0 : n1815;
  /*# t80.vhd:1181:13 */
  assign n1831 = cen ? n1830 : n1920;
  /*# t80.vhd:1181:13 */
  assign n1832 = cen ? n1816 : tstate;
  /*# t80.vhd:1181:13 */
  assign n1833 = cen ? n1817 : mcycle;
  /*# t80.vhd:1181:13 */
  assign n1834 = cen ? n1818 : inte_ff1;
  /*# t80.vhd:1181:13 */
  assign n1835 = cen ? n1819 : inte_ff2;
  /*# t80.vhd:1181:13 */
  assign n1836 = cen ? n1820 : halt_ff;
  /*# t80.vhd:1181:13 */
  assign n1837 = cen ? n1623 : busreq_s;
  /*# t80.vhd:1181:13 */
  assign n1838 = cen ? n1821 : busack;
  /*# t80.vhd:1181:13 */
  assign n1839 = cen ? n1822 : n1622;
  /*# t80.vhd:1181:13 */
  assign n1840 = cen ? n1823 : pre_xy_f_m;
  /*# t80.vhd:1181:13 */
  assign n1841 = cen ? n1649 : no_btr;
  /*# t80.vhd:1181:13 */
  assign n1842 = cen ? n1626 : auto_wait_t1;
  /*# t80.vhd:1181:13 */
  assign n1843 = cen ? n1628 : auto_wait_t2;
  /*# t80.vhd:1181:13 */
  assign n1844 = cen ? n1824 : intcycle;
  /*# t80.vhd:1181:13 */
  assign n1845 = cen ? n1825 : nmicycle;
  /*# t80.vhd:1172:25 */
  assign n1846 = dirset ? n1920 : n1831;
  /*# t80.vhd:1172:25 */
  assign n1847 = dirset ? tstate : n1832;
  /*# t80.vhd:1172:25 */
  assign n1848 = dirset ? mcycle : n1833;
  /*# t80.vhd:1172:25 */
  assign n1849 = dirset ? n1618 : n1834;
  /*# t80.vhd:1172:25 */
  assign n1850 = dirset ? n1617 : n1835;
  /*# t80.vhd:1172:25 */
  assign n1851 = dirset ? halt_ff : n1836;
  /*# t80.vhd:1172:25 */
  assign n1852 = dirset ? busreq_s : n1837;
  /*# t80.vhd:1172:25 */
  assign n1853 = dirset ? busack : n1838;
  /*# t80.vhd:1172:25 */
  assign n1854 = dirset ? nmi_s : n1839;
  /*# t80.vhd:1172:25 */
  assign n1855 = dirset ? pre_xy_f_m : n1840;
  /*# t80.vhd:1172:25 */
  assign n1856 = dirset ? no_btr : n1841;
  /*# t80.vhd:1172:25 */
  assign n1857 = dirset ? auto_wait_t1 : n1842;
  /*# t80.vhd:1172:25 */
  assign n1858 = dirset ? auto_wait_t2 : n1843;
  /*# t80.vhd:1172:25 */
  assign n1859 = dirset ? intcycle : n1844;
  /*# t80.vhd:1172:25 */
  assign n1860 = dirset ? nmicycle : n1845;
  /*# t80.vhd:1172:25 */
  assign n1861 = dirset ? n1612_oldnmi_n : nmi_n;
  /*# t80.vhd:1267:57 */
  assign n1912 = mcycle == 3'b001;
  /*# t80.vhd:1267:46 */
  assign n1913 = n1912 & intcycle;
  /*# t80.vhd:1267:26 */
  assign n1914 = n1913 ? 1'b1 : 1'b0;
  /*# t80.vhd:148:12 */
  assign n1916 = {\regs.doah , \regs.doal };
  /*# t80.vhd:149:12 */
  assign n1917 = {\regs.dobh , \regs.dobl };
  /*# t80.vhd:150:12 */
  assign n1918 = {\regs.doch , \regs.docl };
  /*# t80.vhd:166:12 */
  assign n1919 = {n1160, n1161};
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1920 <= 1'b1;
    else
      n1920 <= n1846;
  /*# t80.vhd:1125:17 */
  assign n1921 = n1589 ? n1603 : n1922;
  /*# t80.vhd:1125:17 */
  always @(posedge clk_n or posedge n1586)
    if (n1586)
      n1922 <= 1'b1;
    else
      n1922 <= n1921;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1923 <= 16'b0000000000000000;
    else
      n1923 <= n1036;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1924 <= 8'b00000000;
    else
      n1924 <= n1037;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1925 <= 8'b11111111;
    else
      n1925 <= n1038;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1926 <= 8'b11111111;
    else
      n1926 <= n1039;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1927 <= 8'b11111111;
    else
      n1927 <= n1040;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1928 <= 8'b11111111;
    else
      n1928 <= n1041;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1929 <= 8'b00000000;
    else
      n1929 <= n1042;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1930 <= 8'b00000000;
    else
      n1930 <= n1043;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1931 <= 16'b1111111111111111;
    else
      n1931 <= n1044;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1932 <= 16'b0000000000000000;
    else
      n1932 <= n1045;
  /*# t80.vhd:898:17 */
  assign n1933 = clken ? n1199 : regaddra_r;
  /*# t80.vhd:898:17 */
  always @(posedge clk_n)
    n1934 <= n1933;
  /*# t80.vhd:898:17 */
  assign n1935 = clken ? n1213 : regaddrb_r;
  /*# t80.vhd:898:17 */
  always @(posedge clk_n)
    n1936 <= n1935;
  /*# t80.vhd:898:17 */
  assign n1937 = clken ? n1230 : regaddrc;
  /*# t80.vhd:898:17 */
  always @(posedge clk_n)
    n1938 <= n1937;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1939 <= 1'b0;
    else
      n1939 <= n1046;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1940 <= 16'b0000000000000000;
    else
      n1940 <= n1047;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1941 <= 8'b00000000;
    else
      n1941 <= n1048;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1942 <= 2'b00;
    else
      n1942 <= n1049;
  /*# t80.vhd:898:17 */
  assign n1943 = clken ? regbusa : regbusa_r;
  /*# t80.vhd:898:17 */
  always @(posedge clk_n)
    n1944 <= n1943;
  /*# t80.vhd:865:9 */
  assign n1945 = clken ? n1176 : mulu_prod32;
  /*# t80.vhd:865:9 */
  always @(posedge clk_n)
    n1946 <= n1945;
  /*# t80.vhd:865:9 */
  assign n1947 = n1179 ? n1175 : mulu_fakt1;
  /*# t80.vhd:865:9 */
  always @(posedge clk_n)
    n1948 <= n1947;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1949 <= 3'b000;
    else
      n1949 <= n1847;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1950 <= 3'b001;
    else
      n1950 <= n1848;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1951 <= 1'b0;
    else
      n1951 <= n1849;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1952 <= 1'b0;
    else
      n1952 <= n1850;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1953 <= 1'b0;
    else
      n1953 <= n1050;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1954 <= 1'b0;
    else
      n1954 <= n1851;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1955 <= 1'b0;
    else
      n1955 <= n1852;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1956 <= 1'b0;
    else
      n1956 <= n1853;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1957 <= 1'b0;
    else
      n1957 <= n1854;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1958 <= 2'b00;
    else
      n1958 <= n1051;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1959 <= 2'b00;
    else
      n1959 <= n1052;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1960 <= 3'b000;
    else
      n1960 <= n1855;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1961 <= 1'b0;
    else
      n1961 <= n1053;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1962 <= 1'b0;
    else
      n1962 <= n1856;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1963 <= 1'b0;
    else
      n1963 <= n1054;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1964 <= 1'b0;
    else
      n1964 <= n1857;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1965 <= 1'b0;
    else
      n1965 <= n1858;
  /*# t80.vhd:898:17 */
  assign n1966 = clken ? n1256 : incdecz;
  /*# t80.vhd:898:17 */
  always @(posedge clk_n)
    n1967 <= n1966;
  /*# t80.vhd:1053:17 */
  assign n1968 = clken ? n1577 : busb;
  /*# t80.vhd:1053:17 */
  always @(posedge clk_n)
    n1969 <= n1968;
  /*# t80.vhd:1053:17 */
  assign n1970 = clken ? n1578 : busa;
  /*# t80.vhd:1053:17 */
  always @(posedge clk_n)
    n1971 <= n1970;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1972 <= 5'b00000;
    else
      n1972 <= n1055;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1973 <= 1'b0;
    else
      n1973 <= n1056;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1974 <= 1'b0;
    else
      n1974 <= n1057;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1975 <= 4'b0000;
    else
      n1975 <= n1058;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1976 <= 1'b0;
    else
      n1976 <= n1059;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1977 <= 1'b0;
    else
      n1977 <= n1060;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1978 <= 3'b000;
    else
      n1978 <= n1061;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1979 <= 1'b0;
    else
      n1979 <= n1859;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n or posedge n1615)
    if (n1615)
      n1980 <= 1'b0;
    else
      n1980 <= n1860;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1981 <= 1'b0;
    else
      n1981 <= n1062;
  /*# t80.vhd:1152:26 */
  assign n1982 = ~n1615;
  /*# t80.vhd:1170:17 */
  assign n1983 = n1982 ? n1861 : n1612_oldnmi_n;
  /*# t80.vhd:1170:17 */
  always @(posedge clk_n)
    n1984 <= n1983;
endmodule

module T80pa
  (input  RESET_n,
   input  R800_mode,
   input  CLK,
   input  CEN_p,
   input  CEN_n,
   input  WAIT_n,
   input  INT_n,
   input  NMI_n,
   input  BUSRQ_n,
   output M1_n,
   output MREQ_n,
   output IORQ_n,
   output RD_n,
   output WR_n,
   output RFSH_n,
   output HALT_n,
   output BUSAK_n,
   input  OUT0,
   output [15:0] A,
   input  [7:0] DI,
   output [7:0] DO,
   output [211:0] REG,
   input  DIRSet,
   input  [211:0] DIR);
  wire intcycle_n;
  wire [1:0] intcycled_n;
  wire iorq;
  wire noread;
  wire write;
  wire busak;
  wire [7:0] di_reg;
  wire [2:0] mcycle;
  wire [2:0] tstate;
  wire cen_pol;
  wire [15:0] a_int;
  wire [15:0] a_last;
  wire n11;
  wire n12;
  wire [15:0] n13;
  wire \u0.inte ;
  wire \u0.stop ;
  wire n14;
  wire n15;
  localparam n16 = 1'b1;
  wire n33;
  wire n34;
  wire n35;
  wire n37;
  wire n39;
  wire n41;
  wire n43;
  wire n45;
  wire n47;
  wire n48;
  wire n49;
  wire n51;
  wire n52;
  wire n53;
  wire n54;
  wire n55;
  wire n56;
  wire n57;
  wire n58;
  wire n60;
  wire n61;
  wire n63;
  wire n65;
  wire n66;
  wire [7:0] n67;
  wire n69;
  wire n71;
  wire n72;
  wire [1:0] n73;
  wire n74;
  wire n75;
  wire n76;
  wire n77;
  wire n78;
  wire n79;
  wire [1:0] n80;
  wire [15:0] n81;
  wire n83;
  wire n85;
  wire n87;
  wire [1:0] n89;
  wire n91;
  wire n93;
  wire n94;
  wire n95;
  wire n96;
  wire n98;
  wire n100;
  wire n101;
  wire [15:0] n102;
  wire n103;
  wire n104;
  wire n105;
  wire n107;
  wire n108;
  wire n109;
  wire n111;
  wire n113;
  wire n115;
  wire n117;
  wire n119;
  wire n120;
  wire n121;
  wire n122;
  wire n123;
  wire [1:0] n124;
  wire [15:0] n125;
  wire n126;
  wire n127;
  wire n128;
  wire n129;
  wire n130;
  wire n131;
  wire n132;
  wire [15:0] n133;
  wire n134;
  wire n135;
  wire n136;
  wire n137;
  wire [1:0] n138;
  wire [7:0] n139;
  wire n141;
  wire [15:0] n142;
  wire n144;
  wire n146;
  wire n148;
  wire n150;
  wire [1:0] n151;
  wire [7:0] n153;
  wire n155;
  wire [15:0] n156;
  reg n166;
  reg n167;
  reg n168;
  reg n169;
  reg [1:0] n170;
  reg [7:0] n171;
  reg n172;
  reg [15:0] n173;
  wire [7:0] n7849;
  wire [211:0] n7850;
  assign MREQ_n = n166; //(module output)
  assign IORQ_n = n167; //(module output)
  assign RD_n = n168; //(module output)
  assign WR_n = n169; //(module output)
  assign BUSAK_n = busak; //(module output)
  assign A = n13; //(module output)
  assign DO = n7849; //(module output)
  assign REG = n7850; //(module output)
  /*# t80pa.vhd:98:16 */
  assign intcycled_n = n170; // (signal)
  /*# t80pa.vhd:103:16 */
  assign di_reg = n171; // (signal)
  /*# t80pa.vhd:106:16 */
  assign cen_pol = n172; // (signal)
  /*# t80pa.vhd:108:16 */
  assign a_last = n173; // (signal)
  /*# t80pa.vhd:112:32 */
  assign n11 = ~noread;
  /*# t80pa.vhd:112:38 */
  assign n12 = n11 | write;
  /*# t80pa.vhd:112:20 */
  assign n13 = n12 ? a_int : a_last;
  /*# t80pa.vhd:116:9 */
  t80_Brtl_0_0_1_0_1_2_3_4_5_6_7 u0 (
    .reset_n(RESET_n),
    .clk_n(CLK),
    .cen(n15),
    .wait_n(1'b1),
    .int_n(INT_n),
    .nmi_n(NMI_n),
    .busrq_n(BUSRQ_n),
    .dinst(DI),
    .di(di_reg),
    .r800_mode(R800_mode),
    .out0(OUT0),
    .dirset(DIRSet),
    .dir(DIR),
    .m1_n(M1_n),
    .iorq(iorq),
    .noread(noread),
    .write(write),
    .rfsh_n(RFSH_n),
    .halt_n(HALT_n),
    .busak_n(busak),
    .a(a_int),
    .\do (n7849),
    .mc(mcycle),
    .ts(tstate),
    .intcycle_n(intcycle_n),
    .inte(),
    .stop(),
    .\reg (n7850));
  /*# t80pa.vhd:123:46 */
  assign n14 = ~cen_pol;
  /*# t80pa.vhd:123:42 */
  assign n15 = CEN_p & n14;
  /*# t80pa.vhd:154:36 */
  assign n33 = ~RESET_n;
  /*# t80pa.vhd:161:55 */
  assign n34 = ~cen_pol;
  /*# t80pa.vhd:161:43 */
  assign n35 = n34 & CEN_p;
  /*# t80pa.vhd:163:43 */
  assign n37 = mcycle == 3'b001;
  /*# t80pa.vhd:164:51 */
  assign n39 = tstate == 3'b010;
  /*# t80pa.vhd:163:33 */
  assign n41 = n54 ? 1'b1 : n166;
  /*# t80pa.vhd:164:41 */
  assign n43 = n39 ? 1'b1 : n167;
  /*# t80pa.vhd:164:41 */
  assign n45 = n39 ? 1'b1 : n168;
  /*# t80pa.vhd:170:51 */
  assign n47 = tstate == 3'b001;
  /*# t80pa.vhd:170:59 */
  assign n48 = iorq & n47;
  /*# t80pa.vhd:171:59 */
  assign n49 = ~write;
  /*# t80pa.vhd:170:41 */
  assign n51 = n48 ? 1'b0 : n167;
  /*# t80pa.vhd:170:41 */
  assign n52 = n48 ? write : n168;
  /*# t80pa.vhd:170:41 */
  assign n53 = n48 ? n49 : n169;
  /*# t80pa.vhd:163:33 */
  assign n54 = n39 & n37;
  /*# t80pa.vhd:163:33 */
  assign n55 = n37 ? n43 : n51;
  /*# t80pa.vhd:163:33 */
  assign n56 = n37 ? n45 : n52;
  /*# t80pa.vhd:163:33 */
  assign n57 = n37 ? n169 : n53;
  /*# t80pa.vhd:176:43 */
  assign n58 = cen_pol & CEN_n;
  /*# t80pa.vhd:177:43 */
  assign n60 = tstate == 3'b010;
  /*# t80pa.vhd:178:52 */
  assign n61 = ~WAIT_n;
  /*# t80pa.vhd:177:33 */
  assign n63 = n60 ? n61 : 1'b0;
  /*# t80pa.vhd:182:43 */
  assign n65 = tstate == 3'b011;
  /*# t80pa.vhd:182:51 */
  assign n66 = busak & n65;
  /*# t80pa.vhd:176:25 */
  assign n67 = n131 ? DI : di_reg;
  /*# t80pa.vhd:185:43 */
  assign n69 = mcycle == 3'b001;
  /*# t80pa.vhd:186:51 */
  assign n71 = tstate == 3'b001;
  /*# t80pa.vhd:187:75 */
  assign n72 = intcycled_n[0]; // extract
  /*# t80pa.vhd:187:79 */
  assign n73 = {n72, intcycle_n};
  /*# t80pa.vhd:188:59 */
  assign n74 = ~intcycle_n;
  /*# t80pa.vhd:189:59 */
  assign n75 = ~intcycle_n;
  /*# t80pa.vhd:190:70 */
  assign n76 = intcycled_n[1]; // extract
  /*# t80pa.vhd:186:41 */
  assign n77 = n71 ? n75 : n166;
  /*# t80pa.vhd:186:41 */
  assign n78 = n71 ? n76 : n167;
  /*# t80pa.vhd:186:41 */
  assign n79 = n71 ? n74 : n168;
  /*# t80pa.vhd:186:41 */
  assign n80 = n71 ? n73 : intcycled_n;
  /*# t80pa.vhd:186:41 */
  assign n81 = n71 ? a_int : a_last;
  /*# t80pa.vhd:193:51 */
  assign n83 = tstate == 3'b011;
  /*# t80pa.vhd:193:41 */
  assign n85 = n83 ? 1'b0 : n77;
  /*# t80pa.vhd:193:41 */
  assign n87 = n83 ? 1'b1 : n79;
  /*# t80pa.vhd:193:41 */
  assign n89 = n83 ? 2'b11 : n80;
  /*# t80pa.vhd:198:51 */
  assign n91 = tstate == 3'b100;
  /*# t80pa.vhd:198:41 */
  assign n93 = n91 ? 1'b1 : n85;
  /*# t80pa.vhd:202:51 */
  assign n94 = ~noread;
  /*# t80pa.vhd:202:66 */
  assign n95 = ~iorq;
  /*# t80pa.vhd:202:57 */
  assign n96 = n95 & n94;
  /*# t80pa.vhd:203:59 */
  assign n98 = tstate == 3'b001;
  /*# t80pa.vhd:202:41 */
  assign n100 = n103 ? 1'b0 : n166;
  /*# t80pa.vhd:202:41 */
  assign n101 = n104 ? write : n168;
  /*# t80pa.vhd:202:41 */
  assign n102 = n105 ? a_int : a_last;
  /*# t80pa.vhd:202:41 */
  assign n103 = n98 & n96;
  /*# t80pa.vhd:202:41 */
  assign n104 = n98 & n96;
  /*# t80pa.vhd:202:41 */
  assign n105 = n98 & n96;
  /*# t80pa.vhd:209:51 */
  assign n107 = tstate == 3'b010;
  /*# t80pa.vhd:210:59 */
  assign n108 = ~write;
  /*# t80pa.vhd:209:41 */
  assign n109 = n107 ? n108 : n169;
  /*# t80pa.vhd:212:51 */
  assign n111 = tstate == 3'b011;
  /*# t80pa.vhd:212:41 */
  assign n113 = n111 ? 1'b1 : n100;
  /*# t80pa.vhd:212:41 */
  assign n115 = n111 ? 1'b1 : n167;
  /*# t80pa.vhd:212:41 */
  assign n117 = n111 ? 1'b1 : n101;
  /*# t80pa.vhd:212:41 */
  assign n119 = n111 ? 1'b1 : n109;
  /*# t80pa.vhd:185:33 */
  assign n120 = n69 ? n93 : n113;
  /*# t80pa.vhd:185:33 */
  assign n121 = n69 ? n78 : n115;
  /*# t80pa.vhd:185:33 */
  assign n122 = n69 ? n87 : n117;
  /*# t80pa.vhd:185:33 */
  assign n123 = n69 ? n169 : n119;
  /*# t80pa.vhd:176:25 */
  assign n124 = n130 ? n89 : intcycled_n;
  /*# t80pa.vhd:185:33 */
  assign n125 = n69 ? n81 : n102;
  /*# t80pa.vhd:176:25 */
  assign n126 = n58 ? n120 : n166;
  /*# t80pa.vhd:176:25 */
  assign n127 = n58 ? n121 : n167;
  /*# t80pa.vhd:176:25 */
  assign n128 = n58 ? n122 : n168;
  /*# t80pa.vhd:176:25 */
  assign n129 = n58 ? n123 : n169;
  /*# t80pa.vhd:176:25 */
  assign n130 = n69 & n58;
  /*# t80pa.vhd:176:25 */
  assign n131 = n66 & n58;
  /*# t80pa.vhd:176:25 */
  assign n132 = n58 ? n63 : cen_pol;
  /*# t80pa.vhd:176:25 */
  assign n133 = n58 ? n125 : a_last;
  /*# t80pa.vhd:161:25 */
  assign n134 = n35 ? n41 : n126;
  /*# t80pa.vhd:161:25 */
  assign n135 = n35 ? n55 : n127;
  /*# t80pa.vhd:161:25 */
  assign n136 = n35 ? n56 : n128;
  /*# t80pa.vhd:161:25 */
  assign n137 = n35 ? n57 : n129;
  /*# t80pa.vhd:161:25 */
  assign n138 = n35 ? intcycled_n : n124;
  /*# t80pa.vhd:161:25 */
  assign n139 = n35 ? di_reg : n67;
  /*# t80pa.vhd:161:25 */
  assign n141 = n35 ? 1'b1 : n132;
  /*# t80pa.vhd:161:25 */
  assign n142 = n35 ? a_last : n133;
  /*# t80pa.vhd:154:25 */
  assign n144 = n33 ? 1'b1 : n134;
  /*# t80pa.vhd:154:25 */
  assign n146 = n33 ? 1'b1 : n135;
  /*# t80pa.vhd:154:25 */
  assign n148 = n33 ? 1'b1 : n136;
  /*# t80pa.vhd:154:25 */
  assign n150 = n33 ? 1'b1 : n137;
  /*# t80pa.vhd:154:25 */
  assign n151 = n33 ? intcycled_n : n138;
  /*# t80pa.vhd:154:25 */
  assign n153 = n33 ? 8'b00000000 : n139;
  /*# t80pa.vhd:154:25 */
  assign n155 = n33 ? 1'b0 : n141;
  /*# t80pa.vhd:154:25 */
  assign n156 = n33 ? a_last : n142;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n166 <= n144;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n167 <= n146;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n168 <= n148;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n169 <= n150;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n170 <= n151;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n171 <= n153;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n172 <= n155;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n173 <= n156;
endmodule

