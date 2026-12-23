from bisect import bisect
import os
s, bits = [1]*7, []
for _ in range(127):
    bits.append(s[6]); s = [s[6] ^ s[5]] + s[:6]
bits = bits[4:44]; good = []
for c in range(32):
    f = "sweep_%d.txt" % c
    if not os.path.exists(f): print("setting", c, "missing"); continue
    d = [list(map(float, l.split())) for l in open(f)]
    t = [r[0]*1e9 for r in d]; bad = total = 0
    for clk, q, first in ((1, 3, 1), (2, 4, 2)):     # clk slicer should read bits 1,3,5.. and clkb slicer 2,4,6..
        k, i = 0, first
        for a, b in zip(d, d[1:]):
            if a[clk] < 0.9 <= b[clk] and a[0]*1e9 > (0.4 if clk == 1 else 1.4):   # each rising edge = one read
                j = bisect(t, a[0]*1e9 + 1.4)
                if i >= len(bits) or j >= len(d): break
                bad += (d[j][q] > 0.9) != (bits[i] == 1); total += 1; i += 2
    print("setting %2d  %2d wrong of %d  %s" % (c, bad, total, "GOOD" if bad == 0 else ""))
    if bad == 0: good.append(c)
if good: print("green zone %d to %d, middle = (%d + %d) / 2 = %d" % (good[0], good[-1], good[0], good[-1], (good[0]+good[-1])//2))
