Run Inverter file

.TEMP 25
*.OPTION INGOLD=2 ARTIST=2 PSF=2 MEASOUT=1 PARHIER=LOCAL PROBE=0 MARCH=2 ACCURACY=1 POST RUNLVL=5
.OPTION POST

* Typical NMOS, typical PMOS process corner model file
.lib /home/vlsilab2/TSMCHOME/Executable_Package/Collaterals/Tech/SPICE/N16ADFP_SPICE_MODEL/n16adfp_spice_model_v1d0_usage.l TTMacro_MOS_MOSCAP
* Slow NMOS, slow PMOS process corner model file
*.lib /home/vlsilab2/TSMCHOME/Executable_Package/Collaterals/Tech/SPICE/N16ADFP_SPICE_MODEL/n16adfp_spice_model_v1d0_usage.l SSMacro_MOS_MOSCAP
* Fast NMOS, fast PMOS process corner model file 
*.lib /home/vlsilab2/TSMCHOME/Executable_Package/Collaterals/Tech/SPICE/N16ADFP_SPICE_MODEL/n16adfp_spice_model_v1d0_usage.l FFMacro_MOS_MOSCAP

.INCLUDE Run_test.sp 
*Voltage sources
V1 data_in0 0 PULSE(0 0.8 0p 17p 22p 500p 1040p)
V2 data_in1 0 PULSE(0 0.8 1000p 17p 22p 250p 540p)
V3 data_in2 0 PULSE(0 0.8 1000p 17p 22p 350p 740p)
V4 data_in3 0 PULSE(0 0.8 3000p 17p 22p 400p 840p)
*V5 WE 0 PULSE(0 0.8 0p 17p 22p 2.5n 5n)
V5 WE 0 0.8
V6 addr_wr0 0 PULSE(0.8 0 0p 17p 22p 5n 10n)
*V6 addr_wr0 0 PULSE(0.8 0 0p 17p 22p 2.5n 5n)
V9 addr_wr1 0 0
V7 VDD 0 0.8
V8 VSS 0 0

V10 addr_rd0 0 PULSE(0.8 0 2.5n 17p 22p 2.5n 5n)
V11 addr_rd1 0 PULSE(0.8 0 2.5n 17p 22p 5n 10n)
V12 clk 0 PULSE(0 0.8 250p 17p 22p 2.5n 5n)
*v13 re 0 PULSE(0.8 0 0p 17p 22p 2.5n 5n)
V13 re 0 0.8

* Small 1fF output capacitance for realistic simulation
*C1 Y 0 10fF
.OP
.TRAN 0.1p 20ns
*.DC V1 0 0.8 0.001

*.MEASURE TRAN thl TRIG V(a) VAL=0.35 TD=100p RISE=2 TARG V(y) VAL=0.35 TD=100p FALL=2
*.measure tran freq param= '20/t1'
*.measure power rms power
.END
