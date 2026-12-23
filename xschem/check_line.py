import re, sys
d = {int(a): float(b)*1e12 for a, b in re.findall(r"^set(\d+)\s*=\s*(\S+)", open(sys.argv[1]).read(), re.M)}
print("found", len(d), "of 32 settings")
v = [d[i] for i in sorted(d)]
for i in range(0, len(v), 8): print("  ".join("%2d:%5.0f" % (j, v[j]) for j in range(i, min(i+8, len(v)))), "ps")
st = [b-a for a, b in zip(v, v[1:])]
print("smallest step %.0f ps, biggest %.0f, average %.0f" % (min(st), max(st), sum(st)/len(st)))
print("total range %.0f ps" % (v[-1]-v[0]), "| always increasing:", "YES" if min(st) > 0 else "NO")
