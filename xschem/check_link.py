import sys
from bisect import bisect
s, bits = [1]*7, []
for _ in range(127):
    bits.append(s[6]); s = [s[6] ^ s[5]] + s[:6]
d = [list(map(float, l.split())) for l in open(sys.argv[1])]
t = [r[0]*1e9 for r in d]
sent, got = "", ""
for i in range(124):
    row = d[bisect(t, i + 0.6 + 1.4)]          # read 1.4 ns after the tick
    got += "1" if row[3 + i % 2] > 0.9 else "0"; sent += str(bits[i])
bad = sum(a != b for a, b in zip(sent, got))
print("sent", sent[:40]); print("got ", got[:40])
print("checked %d bits, %d wrong" % (len(sent), bad))
