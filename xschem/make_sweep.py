import os, re
here = os.getcwd(); N = 40                          # bits sent per setting
s, bits = [1]*7, []
for _ in range(127):
    bits.append(s[6]); s = [s[6] ^ s[5]] + s[:6]
bits = bits[4:4+N]
pts = ["0 %g" % (1.8*bits[0])]
for i in range(1, N):
    if bits[i] != bits[i-1]:
        pts += ["%dn %g" % (i, 1.8*bits[i-1]), "%d.05n %g" % (i, 1.8*bits[i])]
open("sweep_in.spice", "w").write("* test bits at 1 Gb/s\nVin in 0 pwl(\n" + "".join("+ %s\n" % p for p in pts) + "+ )\n")
out = ["v {xschem version=3.4.4 file_version=1.2}", "G {}", "K {}", "V {}", "S {}", "E {}"]
n = 0
def place(block, name, px, py, **nets):
    global n
    nets = {k.rstrip("_"): v for k, v in nets.items()}; nets.update(vdd="vdd", vss="vss"); found = []
    out.append("C {%s.sym} %d %d 0 0 {name=%s}" % (block, px, py, name))
    for l in open(block + ".sym"):
        m = re.match(r"B 5 (\S+) (\S+) (\S+) (\S+) \{.*?name=(\w+)", l)
        if m:
            a, b, c, d = map(float, m.groups()[:4]); pin = m.group(5); found.append(pin); n += 1
            out.append("C {lab_pin.sym} %g %g 0 %d {name=l%d sig_type=std_logic lab=%s}"
                       % (px+(a+c)/2, py+(b+d)/2, 1 if a+c > 0 else 0, n, nets[pin]))
    assert sorted(found) == sorted(nets), (block, found)
place("driver", "x1", 0, 0, in_="in", tx="tx")
place("slicer", "x2", 1100, 0, rx="rx", vref="vref", clk="clk", qout="qa")
place("slicer", "x3", 1100, 250, rx="rx", vref="vref", clk="clkb", qout="qb")
place("dline", "x4", 0, 350, ck="ck", ckd="ckd", **{"s%d" % k: "s%d" % k for k in range(5)})
place("ckbuf", "x5", 550, 350, ckd="ckd", clk="clk", clkb="clkb")
code = [".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt", ".include %s/sweep_in.spice" % here,
        "Vdd vdd 0 1.8", "Vss vss 0 0", "Vref vref 0 0.9", "Vck ck 0 pulse(0 1.8 0.5n 50p 50p 950p 2n)"]
code += ["Vs%d s%d 0 0" % (k, k) for k in range(5)]
for i in range(1, 11):
    a = "tx" if i == 1 else "n%d" % (i-1); b = "rx" if i == 10 else "n%d" % i
    code += ["R%d %s %s 16" % (i, a, b), "C%d %s 0 20f" % (i, b)]
code += [".save v(rx) v(clk) v(clkb) v(qa) v(qb)", ".control", "set wr_singlescale"]
for c in range(32):
    code += ["alter vs%d dc = %g" % (k, 1.8*(c >> k & 1)) for k in range(5)]
    code += ["tran 5p %dn" % N, "wrdata sweep_%d.txt v(clk) v(clkb) v(qa) v(qb)" % c, "destroy all", "echo finished setting %d of 31" % c]
code += [".endc"]
out.append('C {code_shown.sym} -900 -300 0 0 {name=s1 only_toplevel=false value="\n%s\n"}' % "\n".join(code))
open("sweep_tb.sch", "w").write("\n".join(out) + "\n")
print("wrote sweep_tb.sch and sweep_in.spice")
