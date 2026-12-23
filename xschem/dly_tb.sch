v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -10 -80 -10 -60 {lab=y}
N -90 -110 -50 -110 {lab=m}
N -90 -110 -90 -70 {lab=m}
N -90 -70 -90 -30 {lab=m}
N 110 -140 110 -120 {lab=vdd}
N -10 -160 110 -160 {lab=vdd}
N 110 -60 110 20 {lab=vss}
N -10 100 110 100 {lab=vss}
N -150 -40 -90 -40 {lab=m
}
N -10 -110 10 -110 {lab=vdd}
N 10 -140 10 -110 {lab=vdd}
N -90 -30 -90 30 {lab=m}
N -90 30 -50 30 {lab=m}
N -10 60 -10 100 {lab=vss}
N 110 20 110 100 {lab=vss}
N -10 -60 -10 -0 {lab=y}
N -10 -160 -10 -140 {lab=vdd}
N 10 -160 10 -140 {lab=vdd}
N 110 -160 110 -140 {lab=vdd}
N -250 -50 -250 -0 {lab=m}
N -250 -40 -150 -40 {lab=m}
N -250 -160 -10 -160 {lab=vdd}
N -250 -160 -250 -110 {lab=vdd}
N -290 -80 -290 30 {lab=a}
N -390 -40 -290 -40 {lab=a}
N -250 -80 -220 -80 {lab=vdd}
N -220 -110 -220 -80 {lab=vdd}
N -250 -110 -220 -110 {lab=vdd}
C {sky130_fd_pr/nfet3_01v8.sym} -30 30 0 0 {name=M1
W=1
L=0.15
body=vss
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
C {sky130_fd_pr/pfet_01v8.sym} -30 -110 0 0 {name=M2
W=3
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
C {lab_pin.sym} -10 100 0 0 {name=l1 lab=vss}
C {lab_pin.sym} 110 -120 0 0 {name=p4 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -390 20 0 0 {name=l2 lab=vss}
C {lab_pin.sym} -10 -40 0 0 {name=p1 sig_type=std_logic lab=y}
C {lab_pin.sym} -390 -40 0 0 {name=p2 sig_type=std_logic lab=a}
C {lab_pin.sym} -130 -40 1 0 {name=p3 sig_type=std_logic lab=m}
C {sky130_fd_pr/pfet_01v8.sym} -270 -80 0 0 {name=M3
W=3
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
C {sky130_fd_pr/nfet3_01v8.sym} -270 30 0 0 {name=M4
W=1
L=0.15
body=vss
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
C {lab_pin.sym} -250 60 0 0 {name=l3 lab=vss}
C {code_shown.sym} -700 -300 0 0 {name=s1 only_toplevel=false value="
.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
Vdd vdd 0 1.8
Vss vss 0 0
Va a 0 pulse(0 1.8 1n 50p 50p 950p 2n)
CL y 0 5f
.control
tran 1p 6n
meas tran d_rise trig v(a) val=0.9 rise=1 targ v(y) val=0.9 rise=1
meas tran d_fall trig v(a) val=0.9 fall=1 targ v(y) val=0.9 fall=1
plot v(a) v(y) xlimit 0.9n 2.3n
.endc
"}
