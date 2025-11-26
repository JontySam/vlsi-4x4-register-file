** Generated for: hspiceD
** Generated on: Apr  7 08:24:58 2025
** Design library name: VD2_PROJECT2
** Design cell name: 2x1_mux
** Design view name: schematic



** Library name: VD2_PROJECT2
** Cell name: inverter
** View name: schematic
.subckt inverter a vdd vss y
xm0 y a vdd vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm1 y a vss vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
.ends inverter
** End of subcircuit definition.

** Library name: VD2_PROJECT2
** Cell name: 2x1_mux
** View name: schematic
xm1 a0 s0_bar y vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm0 a1 s0 y vss nch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm2 a0 s0 y vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xm3 a1 s0_bar y vdd pch_lvt_mac l=16e-9 nfin=2 w=58e-9 multi=1 nf=1 sa=90e-9 sb=90e-9
xi0 s0 vdd vss s0_bar inverter
.END

