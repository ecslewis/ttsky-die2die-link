v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -10 -20 170 -20 {lab=tail}
N 170 -100 170 -80 {lab=q}
N -10 -100 -10 -80 {lab=p}
N -10 -130 -10 -100 {lab=p}
N 170 -130 170 -100 {lab=q}
N 170 -230 170 -190 {lab=outp}
N -10 -230 -10 -190 {lab=outn}
N -10 -300 -10 -290 {lab=vdd}
N -10 -320 -10 -300 {lab=vdd}
N -10 -320 170 -320 {lab=vdd}
N 170 -320 170 -290 {lab=vdd}
N 80 -20 80 20 {lab=tail}
N -10 -260 20 -260 {lab=vdd}
N 20 -290 20 -260 {lab=vdd}
N 20 -320 20 -290 {lab=vdd}
N 170 -260 200 -260 {lab=vdd}
N 200 -300 200 -260 {lab=vdd}
N 170 -300 200 -300 {lab=vdd}
N -160 130 -160 140 {lab=vdd}
N -160 120 -160 130 {lab=vdd}
N -160 140 290 140 {lab=vdd}
N -160 170 -130 170 {lab=vdd}
N -130 140 -130 170 {lab=vdd}
N -0 170 30 170 {lab=vdd}
N 30 140 30 170 {lab=vdd}
N 130 170 160 170 {lab=vdd}
N 160 140 160 170 {lab=vdd}
N 290 170 310 170 {lab=vdd}
N 310 140 310 170 {lab=vdd}
N 290 140 310 140 {lab=vdd}
C {sky130_fd_pr/nfet3_01v8.sym} -30 -50 0 0 {name=M1
W=4
L=0.15
body=GND
nf=2
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 150 -50 0 0 {name=M2
W=4
L=0.15
body=GND
nf=2
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 60 50 0 0 {name=M7
W=6
L=0.15
body=GND
nf=3
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -50 -50 0 0 {name=p1 sig_type=std_logic lab=rx}
C {lab_pin.sym} 130 -50 0 0 {name=p2 sig_type=std_logic lab=vref}
C {lab_pin.sym} 40 50 0 0 {name=p3 sig_type=std_logic lab=clk}
C {lab_pin.sym} -10 -100 0 0 {name=p4 sig_type=std_logic lab=p}
C {lab_pin.sym} 170 -100 0 0 {name=p5 sig_type=std_logic lab=q}
C {gnd.sym} 80 80 0 0 {name=l1 lab=0}
C {lab_pin.sym} 80 -20 1 0 {name=p6 sig_type=std_logic lab=tail}
C {sky130_fd_pr/nfet3_01v8.sym} -30 -160 0 0 {name=M3
W=4
L=0.15
body=GND
nf=2
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 150 -160 0 0 {name=M4
W=4
L=0.15
body=GND
nf=2
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -50 -160 0 0 {name=p7 sig_type=std_logic lab=outp}
C {lab_pin.sym} 130 -160 0 0 {name=p8 sig_type=std_logic lab=outn}
C {sky130_fd_pr/pfet_01v8.sym} 150 -260 0 0 {name=M5
W=4
L=0.15
nf=2
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -30 -260 0 0 {name=M6
W=4
L=0.15
nf=2
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -50 -260 0 0 {name=p9 sig_type=std_logic lab=outp}
C {lab_pin.sym} 130 -260 0 0 {name=p10 sig_type=std_logic lab=outn}
C {lab_pin.sym} 90 -320 1 0 {name=p11 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -10 -210 0 0 {name=p12 sig_type=std_logic lab=outn}
C {lab_pin.sym} 170 -210 0 0 {name=p13 sig_type=std_logic lab=outp}
C {sky130_fd_pr/pfet_01v8.sym} -180 170 0 0 {name=M8
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -20 170 0 0 {name=M9
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 110 170 0 0 {name=M10
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 270 170 0 0 {name=M11
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -40 170 0 0 {name=p14 sig_type=std_logic lab=clk}
C {lab_pin.sym} -200 170 0 0 {name=p15 sig_type=std_logic lab=clk}
C {lab_pin.sym} 90 170 0 0 {name=p16 sig_type=std_logic lab=clk}
C {lab_pin.sym} 250 170 0 0 {name=p17 sig_type=std_logic lab=clk}
C {lab_pin.sym} -160 120 2 0 {name=p18 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 130 200 0 0 {name=p19 sig_type=std_logic lab=p}
C {lab_pin.sym} 290 200 0 0 {name=p20 sig_type=std_logic lab=q}
C {lab_pin.sym} 0 200 0 0 {name=p21 sig_type=std_logic lab=outp}
C {lab_pin.sym} -160 200 0 0 {name=p22 sig_type=std_logic lab=outn}
C {code_shown.sym} 460 -100 0 0 {name=s1 only_toplevel=false
value="
.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
Vdd vdd 0 1.8
Vref vref 0 0.9
Vclk clk 0 pulse(0 1.8 0.5n 50p 50p 950p 2n)
Vrx rx 0 pulse(0.85 0.95 1.6n 50p 50p 1.95n 4n)
CL1 outn 0 5f
CL2 outp 0 5f
.control
tran 1p 8n
meas tran bit0 find v(outp) at=1.4n
meas tran bit1 find v(outp) at=3.4n
meas tran bit2 find v(outp) at=5.4n
meas tran bit3 find v(outp) at=7.4n
meas tran t_decide trig v(clk) val=0.9 rise=2 targ v(outn) val=0.9 fall=1
plot v(clk) v(rx) v(outp)+2 v(outn)+4
.endc
"
}
