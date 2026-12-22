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
C {sky130_fd_pr/nfet3_01v8.sym} 60 10 0 0 {name=M7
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
C {lab_pin.sym} 40 10 0 0 {name=p3 sig_type=std_logic lab=clk}
C {lab_pin.sym} -10 -100 0 0 {name=p4 sig_type=std_logic lab=p}
C {lab_pin.sym} 170 -100 0 0 {name=p5 sig_type=std_logic lab=q}
C {gnd.sym} 80 40 0 0 {name=l1 lab=0}
C {lab_pin.sym} 80 -20 1 0 {name=p6 sig_type=std_logic lab=tail}
