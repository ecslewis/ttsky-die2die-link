# usage: python3 corner.py ss 100 1.62     (corner, temperature, supply)
import re, os, sys, subprocess
from bisect import bisect
c, T, V = sys.argv[1], sys.argv[2], float(sys.argv[3])
os.chdir("/headless/.xschem/simulations")
s = open("sweep_tb.spice").read()
inc = re.search(r"^\.include (\S*sweep_in\.spice)", s, re.M).group(1)
d = "corner_" + c; os.makedirs(d, exist_ok=True)
open(d + "/in.spice", "w").write(open(inc).read().replace(" 1.8\n", " %g\n" % V))
s = s.replace(inc, "in.spice")
s = re.sub(r"(sky130\.lib\.spice) tt", r"\1 " + c + "\n.temp " + T, s)
s = re.sub(r"^Vdd vdd 0 1\.8", "Vdd vdd 0 %g" % V, s, flags=re.M)
s = re.sub(r"^Vref vref 0 0\.9", "Vref vref 0 %g" % (V/2), s, flags=re.M)
s = s.replace("pulse(0 1.8 ", "pulse(0 %g " % V)
body = ["set wr_singlescale"]; codes = list(range(0, 32, 2))
for k in codes:
    body += ["alter vs%d dc = %g" % (b, V*(k >> b & 1)) for b in range(5)]
    body += ["tran 5p 40n", "wrdata s%d.txt v(clk) v(clkb) v(qa) v(qb)" % k, "destroy all"]
s = re.sub(r"\.control.*?\.endc", lambda m: ".control\n" + "\n".join(body) + "\n.endc", s, flags=re.S)
open(d + "/run.spice", "w").write(s)
print("running", c, T + " C", V, "V, 16 settings, please wait", flush=True)
os.chdir(d); subprocess.run("ngspice -b run.spice > log.txt 2>&1", shell=True)
r, bits = [1]*7, []
for _ in range(127): bits.append(r[6]); r = [r[6] ^ r[5]] + r[:6]
bits = bits[4:44]; good = []
for k in codes:
    w = [list(map(float, l.split())) for l in open("s%d.txt" % k)]
    t = [x[0]*1e9 for x in w]; bad = n = 0
    for ck, q, i in ((1, 3, 1), (2, 4, 2)):
        for a, b in zip(w, w[1:]):
            if a[ck] < V/2 <= b[ck] and a[0]*1e9 > (0.4 if ck == 1 else 1.4):
                j = bisect(t, a[0]*1e9 + 1.4)
                if i >= len(bits) or j >= len(w): break
                bad += (w[j][q] > V/2) != (bits[i] == 1); n += 1; i += 2
    print("setting %2d  %2d wrong of %d %s" % (k, bad, n, "GOOD" if bad == 0 else ""))
    if bad == 0: good.append(k)
print(c, "good settings:", good if good else "NONE")
