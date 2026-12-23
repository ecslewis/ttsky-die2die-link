# clock buffer: clk follows ckd, clkb is the opposite
PINS = {"n": [("D",20,-30),("G",-20,0),("S",20,30),("B",20,0)],
        "p": [("S",20,-30),("G",-20,0),("D",20,30),("B",20,0)]}
out = ["v {xschem version=3.4.4 file_version=1.2}", "G {}", "K {}", "V {}", "S {}", "E {}"]
num = lab = 0
def fet(kind, x, y, w, nf, **net):
    global num, lab
    num += 1; net["B"] = "vss" if kind == "n" else "vdd"
    out.append("C {sky130_fd_pr/%sfet_01v8.sym} %d %d 0 0 {name=M%d\nL=0.15\nW=%g\nnf=%d\nmult=1\nmodel=%sfet_01v8\nspiceprefix=X\n}"
               % (kind, x, y, num, w, nf, kind))
    for pin, dx, dy in PINS[kind]:
        lab += 1
        out.append("C {lab_pin.sym} %d %d 0 %d {name=l%d sig_type=std_logic lab=%s}"
                   % (x+dx, y+dy, 0 if pin == "G" else 1, lab, net[pin]))
def inv(x, y, a, q, w, nf):
    fet("p", x, y, 3*w, 3*nf, D=q, G=a, S="vdd"); fet("n", x, y+200, w, nf, D=q, G=a, S="vss")
inv(0, 0, "ckd", "c1", 2, 1);   inv(220, 0, "c1", "clk", 6, 3)            # 2 flips: same as ckd
inv(0, 500, "ckd", "b1", 1, 1); inv(220, 500, "b1", "b2", 2, 1); inv(440, 500, "b2", "clkb", 6, 3)   # 3 flips
y = -600
for kind, pins in (("ipin", ["ckd"]), ("opin", ["clk", "clkb"]), ("iopin", ["vdd", "vss"])):
    for p in pins:
        out.append("C {%s.sym} -500 %d 0 0 {name=pin_%s lab=%s}" % (kind, y, p, p)); y += 40
open("ckbuf.sch", "w").write("\n".join(out) + "\n")
print("wrote ckbuf.sch with", num, "transistors")
