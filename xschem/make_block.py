import re, sys
name, ins, outs = sys.argv[1], sys.argv[2].split(","), sys.argv[3].split(",")
s = open(name + "_tb.sch").read()
# split into objects without breaking multi-line { ... } text
objs, cur, depth, esc = [], "", 0, False
for ch in s:
    cur += ch
    if esc: esc = False
    elif ch == "\\": esc = True
    elif ch == "{": depth += 1
    elif ch == "}": depth -= 1
    elif ch == "\n" and depth == 0:
        objs.append(cur); cur = ""
if cur: objs.append(cur)
drop = re.compile(r"C \{[^}]*(code|code_shown|vsource|corner|ipin|opin|iopin)\.sym\}")
keep = [o for o in objs if not drop.match(o)]
print("removed", len(objs) - len(keep), "test parts")
out = "".join(keep)
out = re.sub(r"gnd\.sym\}", "lab_pin.sym}", out)
out = re.sub(r"lab=(GND|gnd|0)(?=[\s}])", "lab=vss", out)
out = re.sub(r"lab=VDD(?=[\s}])", "lab=vdd", out)
if not out.endswith("\n"): out += "\n"
y = -600
for kind, pins in (("ipin", ins), ("opin", outs), ("iopin", ["vdd", "vss"])):
    for p in pins:
        out += "C {%s.sym} -500 %d 0 0 {name=pin_%s lab=%s}\n" % (kind, y, p, p); y += 40
open(name + ".sch", "w").write(out)
print("wrote", name + ".sch with", out.count("fet_01v8.sym"), "transistors")
