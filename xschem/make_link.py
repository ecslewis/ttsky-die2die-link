import os, re
here = os.getcwd()
# PRBS7 bits, 1 ns each
s, bits = [1]*7, []
for _ in range(127):
    bits.append(s[6]); s = [s[6] ^ s[5]] + s[:6]
pts = ["0 %g" % (1.8*bits[0])]
for i in range(1, 127):
    if bits[i] != bits[i-1]:
        pts += ["%dn %g" % (i, 1.8*bits[i-1]), "%d.05n %g" % (i, 1.8*bits[i])]
open("prbs7.spice", "w").write("* PRBS7 at 1 Gb/s\nVin in 0 pwl(\n" + "".join("+ %s\n" % p for p in pts) + "+ )\n")
# schematic: place blocks, put a label on every pin
out = ["v {xschem version=3.4.4 file_version=1.2}", "G {}", "K {}", "V {}", "S {}", "E {}"]
n = 0
def place(block, name, x, y, nets):
    global n
    out.append("C {%s.sym} %d %d 0 0 {name=%s}" % (block, x, y, name))
    found = []
    for l in open(block + ".sym"):
        m = re.match(r"B 5 (\S+) (\S+) (\S+) (\S+) \{.*?name=(\w+)", l)
        if m:
            a, b, c, d = map(float, m.groups()[:4]); pin = m.group(5); found.append(pin); n += 1
            out.append("C {lab_pin.sym} %g %g 0 %d {name=l%d sig_type=std_logic lab=%s}"
                       % (x+(a+c)/2, y+(b+d)/2, 1 if a+c > 0 else 0, n, nets[pin]))
    assert sorted(found) == sorted(nets), (block, found)
P = dict(vdd="vdd", vss="vss")
place("driver", "x1", 0, 0, dict(P, **{"in": "in", "tx": "tx"}))
place("slicer", "x2", 500, -120, dict(P, rx="rx", vref="vref", clk="clk", qout="q_even"))
place("slicer", "x3", 500, 120, dict(P, rx="rx", vref="vref", clk="clkb", qout="q_odd"))
wire = []
for i in range(1, 11):
    a = "tx" if i == 1 else "n%d" % (i-1); b = "rx" if i == 10 else "n%d" % i
    wire += ["R%d %s %s 16" % (i, a, b), "C%d %s 0 20f" % (i, b)]
code = [".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt", ".include %s/prbs7.spice" % here,
  "Vdd vdd 0 1.8", "Vss vss 0 0", "Vref vref 0 0.9",
  "Vclk clk 0 pulse(0 1.8 0.6n 50p 50p 950p 2n)", "Vclkb clkb 0 pulse(1.8 0 0.6n 50p 50p 950p 2n)"] + wire + [
  ".save v(in) v(rx) v(clk) v(q_even) v(q_odd)", ".control", "tran 5p 127n", "set wr_singlescale",
  "wrdata link_out.txt v(in) v(rx) v(q_even) v(q_odd)",
  "plot v(in) v(rx)+2 v(clk)+4 v(q_even)+6 v(q_odd)+8 xlimit 0 20n", ".endc"]
out.append('C {code_shown.sym} -700 -300 0 0 {name=s1 only_toplevel=false value="\n%s\n"}' % "\n".join(code))
open("link_tb.sch", "w").write("\n".join(out) + "\n")
print("wrote link_tb.sch and prbs7.spice")
