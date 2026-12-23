v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {driver.sym} 0 0 0 0 {name=x1}
C {lab_pin.sym} -150 -20 0 0 {name=l1 sig_type=std_logic lab=in}
C {lab_pin.sym} 150 -20 0 1 {name=l2 sig_type=std_logic lab=tx}
C {lab_pin.sym} 150 0 0 1 {name=l3 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 150 20 0 1 {name=l4 sig_type=std_logic lab=vss}
C {slicer.sym} 1100 0 0 0 {name=x2}
C {lab_pin.sym} 950 -20 0 0 {name=l5 sig_type=std_logic lab=rx}
C {lab_pin.sym} 950 0 0 0 {name=l6 sig_type=std_logic lab=vref}
C {lab_pin.sym} 950 20 0 0 {name=l7 sig_type=std_logic lab=clk}
C {lab_pin.sym} 1250 -20 0 1 {name=l8 sig_type=std_logic lab=qa}
C {lab_pin.sym} 1250 0 0 1 {name=l9 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1250 20 0 1 {name=l10 sig_type=std_logic lab=vss}
C {slicer.sym} 1100 250 0 0 {name=x3}
C {lab_pin.sym} 950 230 0 0 {name=l11 sig_type=std_logic lab=rx}
C {lab_pin.sym} 950 250 0 0 {name=l12 sig_type=std_logic lab=vref}
C {lab_pin.sym} 950 270 0 0 {name=l13 sig_type=std_logic lab=clkb}
C {lab_pin.sym} 1250 230 0 1 {name=l14 sig_type=std_logic lab=qb}
C {lab_pin.sym} 1250 250 0 1 {name=l15 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1250 270 0 1 {name=l16 sig_type=std_logic lab=vss}
C {dline.sym} 0 350 0 0 {name=x4}
C {lab_pin.sym} -150 300 0 0 {name=l17 sig_type=std_logic lab=ck}
C {lab_pin.sym} -150 320 0 0 {name=l18 sig_type=std_logic lab=s0}
C {lab_pin.sym} -150 340 0 0 {name=l19 sig_type=std_logic lab=s1}
C {lab_pin.sym} -150 360 0 0 {name=l20 sig_type=std_logic lab=s2}
C {lab_pin.sym} -150 380 0 0 {name=l21 sig_type=std_logic lab=s3}
C {lab_pin.sym} -150 400 0 0 {name=l22 sig_type=std_logic lab=s4}
C {lab_pin.sym} 150 300 0 1 {name=l23 sig_type=std_logic lab=ckd}
C {lab_pin.sym} 150 320 0 1 {name=l24 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 150 340 0 1 {name=l25 sig_type=std_logic lab=vss}
C {ckbuf.sym} 550 350 0 0 {name=x5}
C {lab_pin.sym} 400 320 0 0 {name=l26 sig_type=std_logic lab=ckd}
C {lab_pin.sym} 700 320 0 1 {name=l27 sig_type=std_logic lab=clk}
C {lab_pin.sym} 700 340 0 1 {name=l28 sig_type=std_logic lab=clkb}
C {lab_pin.sym} 700 360 0 1 {name=l29 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 700 380 0 1 {name=l30 sig_type=std_logic lab=vss}
C {code_shown.sym} -900 -300 0 0 {name=s1 only_toplevel=false value="
.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.include /foss/designs/ttsky-die2die-link/xschem/sweep_in.spice
Vdd vdd 0 1.8
Vss vss 0 0
Vref vref 0 0.9
Vck ck 0 pulse(0 1.8 0.5n 50p 50p 950p 2n)
Vs0 s0 0 0
Vs1 s1 0 0
Vs2 s2 0 0
Vs3 s3 0 0
Vs4 s4 0 0
R1 tx n1 16
C1 n1 0 20f
R2 n1 n2 16
C2 n2 0 20f
R3 n2 n3 16
C3 n3 0 20f
R4 n3 n4 16
C4 n4 0 20f
R5 n4 n5 16
C5 n5 0 20f
R6 n5 n6 16
C6 n6 0 20f
R7 n6 n7 16
C7 n7 0 20f
R8 n7 n8 16
C8 n8 0 20f
R9 n8 n9 16
C9 n9 0 20f
R10 n9 rx 16
C10 rx 0 20f
.save v(rx) v(clk) v(clkb) v(qa) v(qb)
.control
set wr_singlescale
alter vs0 dc = 0
alter vs1 dc = 0
alter vs2 dc = 0
alter vs3 dc = 0
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_0.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 0 of 31
alter vs0 dc = 1.8
alter vs1 dc = 0
alter vs2 dc = 0
alter vs3 dc = 0
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_1.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 1 of 31
alter vs0 dc = 0
alter vs1 dc = 1.8
alter vs2 dc = 0
alter vs3 dc = 0
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_2.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 2 of 31
alter vs0 dc = 1.8
alter vs1 dc = 1.8
alter vs2 dc = 0
alter vs3 dc = 0
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_3.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 3 of 31
alter vs0 dc = 0
alter vs1 dc = 0
alter vs2 dc = 1.8
alter vs3 dc = 0
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_4.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 4 of 31
alter vs0 dc = 1.8
alter vs1 dc = 0
alter vs2 dc = 1.8
alter vs3 dc = 0
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_5.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 5 of 31
alter vs0 dc = 0
alter vs1 dc = 1.8
alter vs2 dc = 1.8
alter vs3 dc = 0
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_6.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 6 of 31
alter vs0 dc = 1.8
alter vs1 dc = 1.8
alter vs2 dc = 1.8
alter vs3 dc = 0
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_7.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 7 of 31
alter vs0 dc = 0
alter vs1 dc = 0
alter vs2 dc = 0
alter vs3 dc = 1.8
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_8.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 8 of 31
alter vs0 dc = 1.8
alter vs1 dc = 0
alter vs2 dc = 0
alter vs3 dc = 1.8
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_9.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 9 of 31
alter vs0 dc = 0
alter vs1 dc = 1.8
alter vs2 dc = 0
alter vs3 dc = 1.8
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_10.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 10 of 31
alter vs0 dc = 1.8
alter vs1 dc = 1.8
alter vs2 dc = 0
alter vs3 dc = 1.8
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_11.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 11 of 31
alter vs0 dc = 0
alter vs1 dc = 0
alter vs2 dc = 1.8
alter vs3 dc = 1.8
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_12.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 12 of 31
alter vs0 dc = 1.8
alter vs1 dc = 0
alter vs2 dc = 1.8
alter vs3 dc = 1.8
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_13.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 13 of 31
alter vs0 dc = 0
alter vs1 dc = 1.8
alter vs2 dc = 1.8
alter vs3 dc = 1.8
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_14.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 14 of 31
alter vs0 dc = 1.8
alter vs1 dc = 1.8
alter vs2 dc = 1.8
alter vs3 dc = 1.8
alter vs4 dc = 0
tran 5p 40n
wrdata sweep_15.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 15 of 31
alter vs0 dc = 0
alter vs1 dc = 0
alter vs2 dc = 0
alter vs3 dc = 0
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_16.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 16 of 31
alter vs0 dc = 1.8
alter vs1 dc = 0
alter vs2 dc = 0
alter vs3 dc = 0
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_17.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 17 of 31
alter vs0 dc = 0
alter vs1 dc = 1.8
alter vs2 dc = 0
alter vs3 dc = 0
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_18.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 18 of 31
alter vs0 dc = 1.8
alter vs1 dc = 1.8
alter vs2 dc = 0
alter vs3 dc = 0
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_19.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 19 of 31
alter vs0 dc = 0
alter vs1 dc = 0
alter vs2 dc = 1.8
alter vs3 dc = 0
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_20.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 20 of 31
alter vs0 dc = 1.8
alter vs1 dc = 0
alter vs2 dc = 1.8
alter vs3 dc = 0
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_21.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 21 of 31
alter vs0 dc = 0
alter vs1 dc = 1.8
alter vs2 dc = 1.8
alter vs3 dc = 0
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_22.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 22 of 31
alter vs0 dc = 1.8
alter vs1 dc = 1.8
alter vs2 dc = 1.8
alter vs3 dc = 0
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_23.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 23 of 31
alter vs0 dc = 0
alter vs1 dc = 0
alter vs2 dc = 0
alter vs3 dc = 1.8
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_24.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 24 of 31
alter vs0 dc = 1.8
alter vs1 dc = 0
alter vs2 dc = 0
alter vs3 dc = 1.8
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_25.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 25 of 31
alter vs0 dc = 0
alter vs1 dc = 1.8
alter vs2 dc = 0
alter vs3 dc = 1.8
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_26.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 26 of 31
alter vs0 dc = 1.8
alter vs1 dc = 1.8
alter vs2 dc = 0
alter vs3 dc = 1.8
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_27.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 27 of 31
alter vs0 dc = 0
alter vs1 dc = 0
alter vs2 dc = 1.8
alter vs3 dc = 1.8
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_28.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 28 of 31
alter vs0 dc = 1.8
alter vs1 dc = 0
alter vs2 dc = 1.8
alter vs3 dc = 1.8
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_29.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 29 of 31
alter vs0 dc = 0
alter vs1 dc = 1.8
alter vs2 dc = 1.8
alter vs3 dc = 1.8
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_30.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 30 of 31
alter vs0 dc = 1.8
alter vs1 dc = 1.8
alter vs2 dc = 1.8
alter vs3 dc = 1.8
alter vs4 dc = 1.8
tran 5p 40n
wrdata sweep_31.txt v(clk) v(clkb) v(qa) v(qb)
destroy all
echo finished setting 31 of 31
.endc
"}
