import re
for f in ("driver.sch", "slicer.sch", "dly_tb.sch"):
    try: s = open(f).read()
    except FileNotFoundError: continue
    s, n = re.subn(r"\bbody=(GND|gnd|0)\b", "body=vss", s)
    if f == "dly_tb.sch":
        def small(m):
            t = re.sub(r"\bW=\S+", "W=1", m.group(0), count=1)
            return re.sub(r"\bnf=\S+", "nf=1", t, count=1)
        s, k = re.subn(r"C \{[^}]*nfet3?_01v8\.sym\}[^{]*\{[^}]*\}", small, s)
        print("resized", k, "NMOS")
    open(f, "w").write(s); print(f, "body labels changed:", n)
