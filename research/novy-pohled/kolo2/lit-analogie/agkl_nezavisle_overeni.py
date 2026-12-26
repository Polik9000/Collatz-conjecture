"""
Nezavisla kontrola (oponent) cyklu v otevrenem pripadu AGKL (1,-1,1,1)
v Lagariasove znaceni (alfa u x_n):
    x_{n+1} = (x_n - x_{n-1})/2   kdyz x_n + x_{n-1} je sude,
    x_{n+1} =  x_n + x_{n-1}      kdyz x_n + x_{n-1} je liche.
Kod je napsany znovu, bez importu ze skriptu puvodniho agenta.
1) Overi 10-cyklus z literatury (AGKL podle Zeilbergera 2009).
2) Projde vsechny starty |a|,|b| <= N, gcd(a,b)=1, najde vsechny cykly (memoizace stavu).
3) Pro kazdy cyklus: delka, max |x|, symetrie vuci negaci, nejmensi start max(|a|,|b|), ktery do nej vede.
4) Druha kontrola: vlastnosti duality x_n -> (-1)^n x_n.
"""
import sys
from math import gcd

N = int(sys.argv[1]) if len(sys.argv) > 1 else 2000
LIMIT = 10**40


def nxt(p, q):  # p = x_{n-1}, q = x_n
    s = p + q
    if s & 1:
        return q + p
    return (q - p) // 2


def cyc_from(p, q):
    """vrati (kanonicky cyklus jako tuple dvojic) nebo None pri uniku"""
    seen = {}
    st = (p, q)
    i = 0
    while st not in seen:
        if abs(st[0]) > LIMIT:
            return None, None
        seen[st] = i
        st = (st[1], nxt(*st))
        i += 1
    return st, i - seen[st]


def cycle_states(st):
    out = [st]
    s = (st[1], nxt(*st))
    while s != st:
        out.append(s)
        s = (s[1], nxt(*s))
    return out


# 1) 10-cyklus
c10 = [2, 5, 7, 1, -3, -2, -5, -7, -1, 3]
ok = all(nxt(c10[i], c10[(i + 1) % 10]) == c10[(i + 2) % 10] for i in range(10))
print("10-cyklus (2,5,7,1,-3,...) je cyklem:", ok)

# 2) prohledani
state_cycle = {}   # stav na cyklu -> id
cycles = []        # list (frozenset stavu, seznam hodnot)
first_start = []   # nejmensi max(|a|,|b|), ze ktereho se cyklus dosahne
escapes = 0
memo = {}
order = sorted(((a, b) for a in range(-N, N + 1) for b in range(-N, N + 1) if gcd(a, b) == 1),
               key=lambda t: max(abs(t[0]), abs(t[1])))
for a, b in order:
    path = []
    st = (a, b)
    res = None
    local = set()
    steps = 0
    while True:
        if st in memo:
            res = memo[st]
            break
        if st in local:
            # novy cyklus
            sts = cycle_states(st)
            cid = len(cycles)
            cycles.append((frozenset(sts), [s[0] for s in sts]))
            first_start.append(max(abs(a), abs(b)))
            for s in sts:
                memo[s] = cid
            res = cid
            break
        if abs(st[0]) > LIMIT or steps > 10**6:
            res = -1
            break
        local.add(st)
        path.append(st)
        st = (st[1], nxt(*st))
        steps += 1
    if res == -1:
        escapes += 1
    for s in path:
        memo[s] = res

print(f"N = {N}: pocet cyklu = {len(cycles)}, uniky = {escapes}")
for cid, (sts, vals) in enumerate(cycles):
    neg = frozenset((-p, -q) for p, q in sts)
    selfsym = (neg == sts)
    negid = None
    for j, (s2, _) in enumerate(cycles):
        if s2 == neg:
            negid = j
    # primy test cyklu
    k = len(vals)
    direct = all(nxt(vals[i], vals[(i + 1) % k]) == vals[(i + 2) % k] for i in range(k))
    print(f"  cyklus {cid}: delka {k}, max|x| = {max(abs(v) for v in vals)}, "
          f"overen dosazenim: {direct}, symetricky vuci negaci: {selfsym}, "
          f"negace = cyklus {negid}, nejmensi start max(|a|,|b|) = {first_start[cid]}")
