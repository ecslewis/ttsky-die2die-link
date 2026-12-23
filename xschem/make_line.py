import re
out = ["v {xschem version=3.4.4 file_version=1.2}", "G {}", "K {}", "V {}", "S {}", "E {}"]
n = 0
def place(block, name, px, py, **nets):
    global n
    nets.update(vdd="vdd", vss="vss"); found = []
    out.append("C {%s.sym} %d %d 0 0 {name=%s}" % (block, px, py, name))
    for l in open(block + ".sym"):
        m = re.match(r"B 5 (\S+) (\S+) (\S+) (\S+) \{.*?name=(\w+)", l)
        if m:
            a, b, c, d = map(float, m.groups()[:4]); pin = m.group(5); found.append(pin); n += 1
            out.append("C {lab_pin.sym} %g %g 0 %d {name=l%d sig_type=std_logic lab=%s}"
                       % (px+(a+c)/2, py+(b+d)/2, 1 if a+c > 0 else 0, n, nets[pin]))
    assert sorted(found) == sorted(nets), (block, found)
prev, units = "ck", 0
for k in range(5):                                  # stages of 1, 2, 4, 8, 16 units
    a = prev
    for j in range(2**k):
        b = "d%d_%d" % (k, j)
        place("dly", "xu%d_%d" % (k, j), 500*j, 250*k, a=a, y=b); a = b; units += 1
    o = "ckd" if k == 4 else "o%d" % k
    place("mux", "xm%d" % k, 500*2**k, 250*k, a=prev, b=a, s="s%d" % k, y=o); prev = o
code = [".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt", "Vdd vdd 0 1.8", "Vss vss 0 0",
        "Vck ck 0 pulse(0 1.8 0.5n 50p 50p 950p 2n)", "CL ckd 0 10f"] + ["Vs%d s%d 0 0" % (k, k) for k in range(5)]
code += [".save v(ck) v(ckd)", ".control"]
for c in range(32):
    code += ["alter vs%d dc = %g" % (k, 1.8*(c >> k & 1)) for k in range(5)]
    code += ["tran 2p 3.5n", "meas tran set%d trig v(ck) val=0.9 rise=1 targ v(ckd) val=0.9 rise=1" % c]
code += ["plot tran1.v(ck) tran1.v(ckd)+2 tran9.v(ckd)+4 tran17.v(ckd)+6 tran25.v(ckd)+8 tran32.v(ckd)+10", ".endc"]
out.append('C {code_shown.sym} -900 -300 0 0 {name=s1 only_toplevel=false value="\n%s\n"}' % "\n".join(code))
open("dline_tb.sch", "w").write("\n".join(out) + "\n")
print("wrote dline_tb.sch with", units, "units and 5 muxes")
