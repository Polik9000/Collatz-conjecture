"""
Rodina Amleh-Grove-Kent-Ladas (J. Math. Anal. Appl. 223 (1998)), jak ji popisuje
Zeilberger (arXiv 0903.4050):

    x(n+1) = (beta*x(n-1) + alpha*x(n)) / 2   kdyz x(n-1) + x(n) je sude,
    x(n+1) =  delta*x(n-1) + gamma*x(n)       kdyz x(n-1) + x(n) je liche,
    alpha, beta, gamma, delta  in {-1, +1}   (16 voleb znamenek).

Podle Zeilbergera: AGKL dokazali neomezene drahy pro (1,1,1,1) a (1,-1,1,-1), pro 10 pripadu
dokazali, ze kazda draha skonci v cyklu (a cykly vypsali), 4 pripady nechali otevrene.
Clark-Lewis (1995) je pripad (alpha,beta,gamma,delta) = (1,1,1,-1).

Skript: pro kazdou volbu znamenek projde pocatecni dvojice (a, b) s |a|, |b| <= N a
gcd(a, b) = 1, iteruje a hleda cykly. Draha, ktera prekroci BIG v absolutni hodnote nebo
MAXSTEP kroku, se zapocita jako "utekla" (jen indicie divergence, ne dukaz).
Presna celociselna aritmetika. Vystup: pocet ruznych cyklu, jejich delky, pocet utecenych drah.
"""
import sys
from math import gcd
from itertools import product

N = int(sys.argv[1]) if len(sys.argv) > 1 else 60
BIG = 10 ** 30
MAXSTEP = 20000


def step(u, v, s):
    al, be, ga, de = s
    if (u + v) % 2 == 0:
        return v, (be * u + al * v) // 2
    return v, de * u + ga * v


def canon(cyc):
    """cyklus jako posloupnost hodnot x; kanonicka rotace"""
    k = len(cyc)
    return min(tuple(cyc[i:] + cyc[:i]) for i in range(k))


def run(s, N):
    fate = {}          # stav -> id cyklu nebo 'ESC'
    cycles = {}
    escaped = 0
    for a, b in product(range(-N, N + 1), repeat=2):
        if gcd(a, b) != 1:
            continue
        path = []
        pos = {}
        st = (a, b)
        res = None
        for _ in range(MAXSTEP):
            if st in fate:
                res = fate[st]
                break
            if st in pos:
                i = pos[st]
                cyc = [p[1] for p in path[i:]]
                c = canon(cyc)
                cycles.setdefault(c, len(cycles))
                res = c
                break
            if abs(st[0]) > BIG or abs(st[1]) > BIG:
                res = 'ESC'
                break
            pos[st] = len(path)
            path.append(st)
            st = step(st[0], st[1], s)
        else:
            res = 'ESC'
        if res == 'ESC':
            escaped += 1
        for p in path:
            fate[p] = res
    return cycles, escaped


if __name__ == "__main__":
    sel = None
    if len(sys.argv) > 2:
        sel = [tuple(int(t) for t in sys.argv[2].split(','))]
    pats = sel or list(product((1, -1), repeat=4))
    print(f"N = {N}, BIG = 1e30, MAXSTEP = {MAXSTEP}")
    print("(alpha,beta,gamma,delta) | #cyklu | delky cyklu | #utecenych pocatku")
    for s in pats:
        cycles, esc = run(s, N)
        lens = sorted(len(c) for c in cycles)
        print(f"{s} | {len(cycles)} | {lens} | {esc}")
        long = [c for c in cycles if len(c) > 12]
        for c in long:
            print("     dlouhy cyklus:", c)
