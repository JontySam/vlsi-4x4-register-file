** Generated for: hspiceD
** Generated on: Apr  8 19:47:56 2025
** Design library name: VD2_PROJECT2
** Design cell name: Reg4X1_sync_clk_test
** Design view name: schematic



** Library name: VD2_PROJECT2
** Cell name: And_gate
** View name: schematic
.subckt And_gate a b vdd vss y
xm4 y net1 vss vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm1 net2 b vss vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm0 net1 a net2 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm5 y net1 vdd vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm3 net1 b vdd vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm2 net1 a vdd vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
.ends And_gate
** End of subcircuit definition.

** Library name: VD2_PROJECT2
** Cell name: inverter
** View name: schematic
.subckt inverter a vdd vss y
xm0 y a vdd vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm1 y a vss vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
.ends inverter
** End of subcircuit definition.

** Library name: VD2_PROJECT2
** Cell name: DFF
** View name: schematic
.subckt DFF d q vdd vss clk
xm3 net2 net7 vss vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm2 q clk net2 vss nch_lvt_mac l=16e-9 nfin=1 w=10e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm1 net3 d vss vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm0 net7 y net3 vss nch_lvt_mac l=16e-9 nfin=1 w=10e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm7 q y net4 vdd pch_lvt_mac l=16e-9 nfin=1 w=10e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm6 net4 net7 vdd vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm5 net1 d vdd vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm4 net7 clk net1 vdd pch_lvt_mac l=16e-9 nfin=1 w=10e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xinverter clk vdd vss y inverter
.ends DFF
** End of subcircuit definition.

** Library name: VD2_PROJECT2
** Cell name: 2x4_decoder
** View name: schematic
.subckt VD2_PROJECT2_2x4_decoder_schematic a0 a1 vdd vss y0 y1 y2 y3
xm13 a0 a1 y3 vss nch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm12 vss net1 y3 vss nch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm11 y2 net1 vss vss nch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm10 y2 a0 vss vss nch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm4 vss a1 y1 vss nch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm3 y0 a0 vss vss nch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm2 y0 a1 vss vss nch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm8 y2 a0 a1 vdd pch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm6 a0 net1 y3 vdd pch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm5 a0 a1 y1 vdd pch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm1 y0 a1 net2 vdd pch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm0 net2 a0 vdd vdd pch_svt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xi6 a1 vdd vss net1 inverter
xm7 a0 net1 y1 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
.ends VD2_PROJECT2_2x4_decoder_schematic
** End of subcircuit definition.

** Library name: VD2_PROJECT2
** Cell name: mux_4x1
** View name: schematic
.subckt mux_4x1 a0 a1 a2 a3 s0 s1 vdd vss y
xm5 y s1 beta2 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm4 y s1_bar beta1 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm3 beta2 s0 a3 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm2 beta2 s0_bar a2 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm1 beta1 s0 a1 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm0 beta1 s0_bar a0 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm11 y s1_bar beta2 vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm10 y s1 beta1 vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm9 beta2 s0_bar a3 vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm8 beta2 s0 a2 vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm7 beta1 s0 a0 vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm6 beta1 s0_bar a1 vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xi1 s1 vdd vss s1_bar inverter
xi2 s0 vdd vss s0_bar inverter
.ends mux_4x1
** End of subcircuit definition.

** Library name: VD2_PROJECT2
** Cell name: 2x1_mux
** View name: schematic
.subckt VD2_PROJECT2_2x1_mux_schematic a0 a1 s0 vdd vss y
xm1 a0 s0_bar y vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm0 a1 s0 y vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm3 a1 s0_bar y vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm2 a0 s0 y vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xi0 s0 vdd vss s0_bar inverter
.ends VD2_PROJECT2_2x1_mux_schematic
** End of subcircuit definition.

** Library name: VD2_PROJECT2
** Cell name: Reg4X1_sync_clk_test
** View name: schematic
xi34 net12 re vdd vss data_out2 And_gate
xi35 net11 re vdd vss data_out1 And_gate
xi38 net7 re vdd vss data_out0 And_gate
xi15 net8 re vdd vss data_out3 And_gate
xi65 addr_wr1 net14 vdd vss clk DFF
xi66 addr_wr0 net13 vdd vss clk DFF
xi43 net17 net78 vdd vss clk DFF
xi42 net75 net7 vdd vss clk DFF
xi41 net76 net11 vdd vss clk DFF
xi40 net74 net12 vdd vss clk DFF
xi27 net83 net73 vdd vss clk DFF
xi26 net82 net70 vdd vss clk DFF
xi25 net66 net67 vdd vss clk DFF
xi24 net84 net64 vdd vss clk DFF
xi23 net80 net61 vdd vss clk DFF
xi22 net10 net58 vdd vss clk DFF
xi21 net71 net55 vdd vss clk DFF
xi20 net18 net16 vdd vss clk DFF
xi19 net98 net97 vdd vss clk DFF
xi18 net92 net91 vdd vss clk DFF
xi16 net69 net43 vdd vss clk DFF
xi17 net104 net103 vdd vss clk DFF
xi1 net68 net79 vdd vss clk DFF
xi39 net5 net8 vdd vss clk DFF
xi2 net86 net6 vdd vss clk DFF
xi3 net85 net77 vdd vss clk DFF
xi5 net13 net14 vdd vss net4 net3 net2 net1 VD2_PROJECT2_2x4_decoder_schematic
xm3 net95 we net1 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm2 net101 we net2 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm1 net81 we net3 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm0 net9 we net4 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xi33 net67 net64 net73 net70 addr_rd0 addr_rd1 vdd vss net75 mux_4x1
xi32 net55 net16 net61 net58 addr_rd0 addr_rd1 vdd vss net76 mux_4x1
xi31 net43 net103 net97 net91 addr_rd0 addr_rd1 vdd vss net74 mux_4x1
xi10 net78 net77 net6 net79 addr_rd0 addr_rd1 vdd vss net5 mux_4x1
xm7 net95 we vss vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm6 net101 we vss vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm8 net81 we vss vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm4 net9 we vss vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xi64 net70 data_in0 net95 vdd vss net82 VD2_PROJECT2_2x1_mux_schematic
xi63 net73 data_in0 net101 vdd vss net83 VD2_PROJECT2_2x1_mux_schematic
xi62 net64 data_in0 net81 vdd vss net84 VD2_PROJECT2_2x1_mux_schematic
xi61 net67 data_in0 net9 vdd vss net66 VD2_PROJECT2_2x1_mux_schematic
xi60 net58 data_in1 net95 vdd vss net10 VD2_PROJECT2_2x1_mux_schematic
xi54 net43 data_in2 net9 vdd vss net69 VD2_PROJECT2_2x1_mux_schematic
xi50 net55 data_in1 net9 vdd vss net71 VD2_PROJECT2_2x1_mux_schematic
xi49 net79 data_in3 net95 vdd vss net68 VD2_PROJECT2_2x1_mux_schematic
xi48 net6 data_in3 net101 vdd vss net86 VD2_PROJECT2_2x1_mux_schematic
xi47 net77 data_in3 net81 vdd vss net85 VD2_PROJECT2_2x1_mux_schematic
xi46 net78 data_in3 net9 vdd vss net17 VD2_PROJECT2_2x1_mux_schematic
xi59 net61 data_in1 net101 vdd vss net80 VD2_PROJECT2_2x1_mux_schematic
xi55 net103 data_in2 net81 vdd vss net104 VD2_PROJECT2_2x1_mux_schematic
xi56 net97 data_in2 net101 vdd vss net98 VD2_PROJECT2_2x1_mux_schematic
xi57 net91 data_in2 net95 vdd vss net92 VD2_PROJECT2_2x1_mux_schematic
xi58 net16 data_in1 net81 vdd vss net18 VD2_PROJECT2_2x1_mux_schematic
.END

