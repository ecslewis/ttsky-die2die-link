v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -10 -80 -10 -60 {lab=tx}
N -90 -110 -50 -110 {lab=inb}
N -90 -110 -90 -70 {lab=inb}
N -90 -70 -90 -30 {lab=inb}
N 110 -140 110 -120 {lab=VDD}
N -10 -160 110 -160 {lab=VDD}
N 110 -60 110 20 {lab=0}
N -10 100 110 100 {lab=0}
N -150 -40 -90 -40 {lab=inb
}
N -10 -110 10 -110 {lab=VDD}
N 10 -140 10 -110 {lab=VDD}
N -90 -30 -90 30 {lab=inb}
N -90 30 -50 30 {lab=inb}
N -10 60 -10 100 {lab=0}
N 110 20 110 100 {lab=0}
N -10 -60 -10 -0 {lab=tx}
N -10 -160 -10 -140 {lab=VDD}
N 10 -160 10 -140 {lab=VDD}
N 110 -160 110 -140 {lab=VDD}
N -250 -50 -250 -0 {lab=inb}
N -250 -40 -150 -40 {lab=inb}
N -250 -160 -10 -160 {lab=VDD}
N -250 -160 -250 -110 {lab=VDD}
N -290 -80 -290 30 {lab=in}
N -390 -40 -290 -40 {lab=in}
N -250 -80 -220 -80 {lab=VDD}
N -220 -110 -220 -80 {lab=VDD}
N -250 -110 -220 -110 {lab=VDD}
C {sky130_fd_pr/nfet3_01v8.sym} -30 30 0 0 {name=M1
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
C {sky130_fd_pr/pfet_01v8.sym} -30 -110 0 0 {name=M2
W=18
L=0.15
nf=9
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
C {vsource.sym} 110 -90 0 0 {name=VDD value=1.8
savecurrent=false}
C {gnd.sym} -10 100 0 0 {name=l1 lab=0}
C {lab_pin.sym} 110 -120 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {code_shown.sym} 130 -10 0 0 {name=s1 only_toplevel=false 
value= "
.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
R1 tx n1 16
R2 n1 n2 16
R3 n2 n3 16
R4 n3 n4 16
R5 n4 n5 16
R6 n5 n6 16
R7 n6 n7 16
R8 n7 n8 16
R9 n8 n9 16
R10 n9 rx 16
C1 n1 0 20f
C2 n2 0 20f
C3 n3 0 20f
C4 n4 0 20f
C5 n5 0 20f
C6 n6 0 20f
C7 n7 0 20f
C8 n8 0 20f
C9 n9 0 20f
C10 rx 0 30f
.control
tran 1p 6n
meas tran t_rise trig v(rx) val=0.18 rise=1 targ v(rx) val=1.62 rise=1
meas tran t_fall trig v(rx) val=1.62 fall=2 targ v(rx) val=0.18 fall=2
plot v(in) v(tx) v(rx)
.endc"}
C {vsource.sym} -390 -10 0 1 {name=VIN value="pulse(0 1.8 1n 50p 50p 950p 2n)"
savecurrent=false}
C {gnd.sym} -390 20 0 0 {name=l2 lab=0}
C {lab_pin.sym} -10 -40 0 0 {name=p1 sig_type=std_logic lab=tx}
C {lab_pin.sym} -390 -40 0 0 {name=p2 sig_type=std_logic lab=in}
C {lab_pin.sym} -130 -40 1 0 {name=p3 sig_type=std_logic lab=inb}
C {sky130_fd_pr/pfet_01v8.sym} -270 -80 0 0 {name=M3
W=6
L=0.15
nf=3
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
C {sky130_fd_pr/nfet3_01v8.sym} -270 30 0 0 {name=M4
W=2
L=0.15
body=GND
nf=1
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
C {gnd.sym} -250 60 0 0 {name=l3 lab=0}
