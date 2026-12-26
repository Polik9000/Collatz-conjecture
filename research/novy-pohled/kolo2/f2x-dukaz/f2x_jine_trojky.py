"""
Jine "trojky" nad F2[x]:  T(f) = f/x  pro x | f,  jinak  T(f) = (q f + r)/x   (q(0) = r(0) = 1).
Polynomy jako bitove masky, presna aritmetika (Python int, bezprenosove nasobeni).
Pro kazde (q, r): starty vsechny f s 1 <= f < 2^S; orbita se sleduje, dokud
  - nenarazi na znamy vysledek / neuzavre cyklus,
  - nebo stupen nepresahne DEGCAP ("unik", kandidat na divergenci),
  - nebo nepresahne STEPCAP kroku ("nerozhodnuto").
"""
import sys
from collections import Counter

def clmul(a, b):
    r = 0
    while b:
        if b & 1:
            r ^= a
        a <<= 1
        b >>= 1
    return r

def poly(m):
    if m == 0:
        return "0"
    t = []
    for i in range(m.bit_length() - 1, -1, -1):
        if (m >> i) & 1:
            t.append("1" if i == 0 else ("x" if i == 1 else f"x^{i}"))
    return "+".join(t)

def run(q, r, S, DEGCAP, STEPCAP):
    out = {}            # f -> id vysledku ('esc', 'und', nebo min cyklu)
    cycles = {}
    def step(f):
        return f >> 1 if f & 1 == 0 else (clmul(q, f) ^ r) >> 1
    for f0 in range(1, 1 << S):
        if f0 in out:
            continue
        path, pos = [], {}
        f = f0
        res = None
        while True:
            if f in out:
                res = out[f]; break
            if f in pos:
                cyc = path[pos[f]:]
                m = min(cyc)
                cycles[m] = cyc
                res = m
                for g in cyc:
                    out[g] = m
                break
            if f.bit_length() - 1 > DEGCAP:
                res = 'esc'; break
            if len(path) > STEPCAP:
                res = 'und'; break
            pos[f] = len(path)
            path.append(f)
            f = step(f)
        for g in path:
            if g not in out:
                out[g] = res
    stats = Counter(out[f] for f in range(1, 1 << S))
    return cycles, stats

if __name__ == "__main__":
    S = int(sys.argv[1]) if len(sys.argv) > 1 else 14
    DEGCAP, STEPCAP = 120, 200000
    cases = [(0b11, 1), (0b101, 1), (0b111, 1), (0b1001, 1), (0b1011, 1), (0b1101, 1), (0b1111, 1),
             (0b10011, 1), (0b11, 0b11), (0b11, 0b101), (0b11, 0b111), (0b11, 0b1011), (0b11, 0b1101),
             (0b11, 0b10011), (0b11, 0b100101), (0b111, 0b11), (0b101, 0b11)]
    for q, r in cases:
        cycles, stats = run(q, r, S, DEGCAP, STEPCAP)
        tot = (1 << S) - 1
        print(f"q = {poly(q)}, r = {poly(r)}  (starty: vsech {tot} polynomu stupne < {S})")
        lens = Counter(len(c) for c in cycles.values())
        print(f"   pocet cyklu: {len(cycles)};  delky (delka:pocet): {dict(sorted(lens.items()))}")
        top = sorted(cycles, key=lambda m: -stats.get(m, 0))[:4]
        for m in top:
            cyc = cycles[m]
            share = stats.get(m, 0) / tot
            shown = ", ".join(poly(g) for g in cyc[:6]) + (", ..." if len(cyc) > 6 else "")
            maxdeg = max(g.bit_length() - 1 for g in cyc)
            print(f"   cyklus delky {len(cyc):4d}, max stupen {maxdeg:3d}, podil startu {share:.4f}: {shown}")
        print(f"   unik (stupen > {DEGCAP}): podil {stats.get('esc', 0)/tot:.4f};  nerozhodnuto: {stats.get('und', 0)/tot:.4f}")
        sys.stdout.flush()
