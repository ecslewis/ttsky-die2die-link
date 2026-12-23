import re
s = open("driver.sch").read()
s = re.sub(r"C \{[^}]*(ipin|opin|iopin)\.sym\}[^\n]*\n", "", s)      # remove block pins
for old, new in (("inb", "m"), ("in", "a"), ("tx", "y")):
    s = re.sub(r"lab=%s(?=[\s}])" % old, "lab=" + new, s)            # rename wires
def resize(m):
    w = "1" if "nfet" in m.group(1) else "3"
    t = re.sub(r"\bW=\S+", "W=" + w, m.group(0), count=1)
    return re.sub(r"\bnf=\S+", "nf=1", t, count=1)
s = re.sub(r"C \{([^}]*[np]fet_01v8\.sym)\}[^{]*\{[^}]*\}", resize, s)
s += '''C {code_shown.sym} -700 -300 0 0 {name=s1 only_toplevel=false value="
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
'''
open("dly_tb.sch", "w").write(s)
print("wrote dly_tb.sch with", s.count("fet_01v8.sym"), "transistors")
