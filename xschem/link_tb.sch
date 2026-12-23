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
C {slicer.sym} 500 -120 0 0 {name=x2}
C {lab_pin.sym} 350 -140 0 0 {name=l5 sig_type=std_logic lab=rx}
C {lab_pin.sym} 350 -120 0 0 {name=l6 sig_type=std_logic lab=vref}
C {lab_pin.sym} 350 -100 0 0 {name=l7 sig_type=std_logic lab=clk}
C {lab_pin.sym} 650 -140 0 1 {name=l8 sig_type=std_logic lab=q_even}
C {lab_pin.sym} 650 -120 0 1 {name=l9 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 650 -100 0 1 {name=l10 sig_type=std_logic lab=vss}
C {slicer.sym} 500 120 0 0 {name=x3}
C {lab_pin.sym} 350 100 0 0 {name=l11 sig_type=std_logic lab=rx}
C {lab_pin.sym} 350 120 0 0 {name=l12 sig_type=std_logic lab=vref}
C {lab_pin.sym} 350 140 0 0 {name=l13 sig_type=std_logic lab=clkb}
C {lab_pin.sym} 650 100 0 1 {name=l14 sig_type=std_logic lab=q_odd}
C {lab_pin.sym} 650 120 0 1 {name=l15 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 650 140 0 1 {name=l16 sig_type=std_logic lab=vss}
C {code_shown.sym} -700 -300 0 0 {name=s1 only_toplevel=false value="
.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.include /foss/designs/ttsky-die2die-link/xschem/prbs7.spice
Vdd vdd 0 1.8
Vss vss 0 0
Vref vref 0 0.9
Vclk clk 0 pulse(0 1.8 0.6n 50p 50p 950p 2n)
Vclkb clkb 0 pulse(1.8 0 0.6n 50p 50p 950p 2n)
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
.save v(in) v(rx) v(clk) v(q_even) v(q_odd)
.control
tran 5p 127n
set wr_singlescale
wrdata link_out.txt v(in) v(rx) v(q_even) v(q_odd)
plot v(in) v(rx)+2 v(clk)+4 v(q_even)+6 v(q_odd)+8 xlimit 0 20n
.endc
"}
