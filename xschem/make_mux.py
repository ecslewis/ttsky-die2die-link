# 2:1 mux:  y = a when s=0,  y = b when s=1
PINS = {"n": [("D",20,-30),("G",-20,0),("S",20,30),("B",20,0)],
        "p": [("S",20,-30),("G",-20,0),("D",20,30),("B",20,0)]}
out = ["v {xschem version=3.4.4 file_version=1.2}", "G {}", "K {}", "V {}", "S {}", "E {}"]
num = lab = 0
def fet(kind, x, y, w, **net):
    global num, lab
    num += 1; net["B"] = "vss" if kind == "n" else "vdd"
    out.append("C {sky130_fd_pr/%sfet_01v8.sym} %d %d 0 0 {name=M%d\nL=0.15\nW=%g\nnf=1\nmult=1\nmodel=%sfet_01v8\nspiceprefix=X\n}"
               % (kind, x, y, num, w, kind))
    for pin, dx, dy in PINS[kind]:
        lab += 1
        out.append("C {lab_pin.sym} %d %d 0 %d {name=l%d sig_type=std_logic lab=%s}"
                   % (x+dx, y+dy, 0 if pin == "G" else 1, lab, net[pin]))
def inv(x, a, y):
    fet("p", x, 0, 3, D=y, G=a, S="vdd"); fet("n", x, 200, 1, D=y, G=a, S="vss")
def nand(x, a, b, y, mid):
    fet("p", x, 0, 3, D=y, G=a, S="vdd"); fet("p", x+180, 0, 3, D=y, G=b, S="vdd")
    fet("n", x, 200, 2, D=y, G=a, S=mid); fet("n", x, 320, 2, D=mid, G=b, S="vss")
inv(0, "s", "sb")                       # sb = NOT s
nand(220, "a", "sb", "p", "x1")         # passes a when s = 0
nand(640, "b", "s", "q", "x2")          # passes b when s = 1
nand(1060, "p", "q", "y", "x3")         # joins the two
out.append('''C {code_shown.sym} -700 -100 0 0 {name=s1 only_toplevel=false value="
.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
Vdd vdd 0 1.8
Vss vss 0 0
Va a 0 pulse(0 1.8 0.5n 50p 50p 950p 2n)
Vb b 0 pulse(1.8 0 0.5n 50p 50p 950p 2n)
Vs s 0 pulse(0 1.8 4.2n 50p 50p 10n 20n)
CL y 0 5f
.control
tran 1p 8n
meas tran pick1 find v(y) at=1.2n
meas tran pick2 find v(y) at=2.2n
meas tran pick3 find v(y) at=5.2n
meas tran pick4 find v(y) at=6.2n
plot v(a) v(b)+2 v(s)+4 v(y)+6
.endc
"}''')
open("mux_tb.sch", "w").write("\n".join(out) + "\n")
print("wrote mux_tb.sch with", num, "transistors")
