** Generated for: hspiceD
** Generated on: Apr  6 17:32:36 2025
** Design library name: VD2_PROJECT2
** Design cell name: Reg1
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
xm0 y a vdd vdd pch_lvt_mac l=16e-9 nfin=1 w=10e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm1 y a vss vss nch_lvt_mac l=16e-9 nfin=1 w=10e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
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
** Cell name: Reg1
** View name: schematic
xi9 clk net14 vdd vss net11 And_gate
xi8 clk net13 vdd vss net7 And_gate
xi7 clk net10 vdd vss net5 And_gate
xi6 clk net9 vdd vss _net0 And_gate
xi4 data_in0 data_out0 vdd vss _net0 DFF
xi1 data_in3 data_out3 vdd vss net11 DFF
xi2 data_in2 data_out2 vdd vss net7 DFF
xi3 data_in1 data_out1 vdd vss net5 DFF
xi5 addr_wr0 addr_wr1 vdd vss net4 net3 net2 net1 VD2_PROJECT2_2x4_decoder_schematic
xm3 net14 we net1 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm2 net13 we net2 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm1 net10 we net3 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm0 net9 we net4 vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
.END

