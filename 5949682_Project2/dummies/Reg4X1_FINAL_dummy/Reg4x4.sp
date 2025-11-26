** Generated for: hspiceD
** Generated on: Apr  8 03:54:17 2025
** Design library name: VD2_PROJECT2
** Design cell name: Reg4X1_FINAL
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
xi1 a1 vdd vss net1 inverter
xi0 a0 vdd vss net2 inverter
xi5 a0 a1 vdd vss y3 And_gate
xi4 net2 a1 vdd vss y2 And_gate
xi3 a0 net1 vdd vss y1 And_gate
xi2 net2 net1 vdd vss y0 And_gate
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
** Cell name: Reg4X1_FINAL
** View name: schematic
xi34 net12 re vdd vss data_out2 And_gate
xi35 net11 re vdd vss data_out1 And_gate
xi38 net7 re vdd vss data_out0 And_gate
xi15 net8 re vdd vss data_out3 And_gate
xi9 clk net14 vdd vss clk4 And_gate
xi8 clk net13 vdd vss clk3 And_gate
xi7 clk net10 vdd vss clk2 And_gate
xi6 clk net9 vdd vss clk1 And_gate
xi43 data_in3 net78 vdd vss clk1 DFF
xi42 net75 net7 vdd vss clk DFF
xi41 net76 net11 vdd vss clk DFF
xi40 net74 net12 vdd vss clk DFF
xi39 net5 net8 vdd vss clk DFF
xi27 data_in0 net73 vdd vss clk3 DFF
xi26 data_in0 net70 vdd vss clk4 DFF
xi25 data_in0 net67 vdd vss clk1 DFF
xi24 data_in0 net64 vdd vss clk2 DFF
xi23 data_in1 net61 vdd vss clk3 DFF
xi22 data_in1 net58 vdd vss clk4 DFF
xi21 data_in1 net55 vdd vss clk1 DFF
xi20 data_in1 net52 vdd vss clk2 DFF
xi19 data_in2 net49 vdd vss clk3 DFF
xi18 data_in2 net46 vdd vss clk4 DFF
xi16 data_in2 net43 vdd vss clk1 DFF
xi17 data_in2 net40 vdd vss clk2 DFF
xi1 data_in3 net79 vdd vss clk4 DFF
xi2 data_in3 net6 vdd vss clk3 DFF
xi3 data_in3 net77 vdd vss clk2 DFF
xi5 addr_wr0 addr_wr1 vdd vss net4 net3 net2 net1 VD2_PROJECT2_2x4_decoder_schematic
xm3 net14 we net1 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm2 net13 we net2 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm1 net10 we net3 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm0 net9 we net4 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xi33 net67 net64 net73 net70 addr_rd0 addr_rd1 vdd vss net75 mux_4x1
xi32 net55 net52 net61 net58 addr_rd0 addr_rd1 vdd vss net76 mux_4x1
xi31 net43 net40 net49 net46 addr_rd0 addr_rd1 vdd vss net74 mux_4x1
xi10 net78 net77 net6 net79 addr_rd0 addr_rd1 vdd vss net5 mux_4x1
xm8 net10 we net3 vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm7 net14 we net1 vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm6 net13 we net2 vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm4 net9 we vss vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
.END

