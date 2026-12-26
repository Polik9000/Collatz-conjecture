"""OVERENI (oponent): terminuje system T bez pravidla f.->. pro 3n-1 (a pro 3n+1)?

Rucni dukaz je v OVERENI.md. Tady jen pocitacova kontrola: pro VSECHNA slova delky <= L nad abecedou
{/, f, t, 0, 1, 2, .} (ne jen pro kodovani cisel) projdeme cely graf prepisu (vsechny strategie)
a hledame cyklus. Graf dosazitelnych slov je konecny (delka roste jen pravidly /1->/ff, /2->/ft,
a ta spotrebuji trojkove cislice), takze 'zadny cyklus' = 'zadne nekonecne odvozeni' z techto slov.
Vypise i nejdelsi odvozeni. Beh: nice python3 bez_f_tecka_overeni.py 6
"""
import sys, itertools, time
L = int(sys.argv[1]) if len(sys.argv) > 1 else 6
AUX = [("f0", "0f"), ("f1", "0t"), ("f2", "1f"), ("t0", "1t"), ("t1", "2f"), ("t2", "2t"),
       ("/0", "/t"), ("/1", "/ff"), ("/2", "/ft")]

def succ(s, R):
    out = []
    for l, r in R:
        i = s.find(l)
        while i != -1:
            out.append(s[:i] + r + s[i + len(l):]); i = s.find(l, i + 1)
    return out

for d in (-1, +1):
    for name, R in (("bez f.->.", [("t.", str((3 + d) // 2) + ".")] + AUX),):
        t0 = time.time()
        depth = {}           # slovo -> nejdelsi odvozeni (hotovo)
        onstack = set(); cyc = None
        for n in range(1, L + 1):
            for tup in itertools.product("/ft012.", repeat=n):
                w = "".join(tup)
                if w in depth: continue
                stack = [(w, iter(succ(w, R)))]; onstack.add(w); best = {w: 0}
                while stack and cyc is None:
                    s, it = stack[-1]
                    nxt = next(it, None)
                    if nxt is None:
                        stack.pop(); onstack.discard(s); depth[s] = best[s]
                        if stack:
                            p = stack[-1][0]; best[p] = max(best[p], depth[s] + 1)
                        continue
                    if nxt in onstack: cyc = (w, nxt); break
                    if nxt in depth:
                        best[s] = max(best[s], depth[nxt] + 1); continue
                    best[nxt] = 0; onstack.add(nxt); stack.append((nxt, iter(succ(nxt, R))))
                if cyc: break
            if cyc: break
        mx = max(depth.values()); arg = max(depth, key=depth.get)
        print(f"d={d:+d} {name}: slova delky <= {L}: {'CYKLUS ' + str(cyc) if cyc else 'zadny cyklus'}; "
              f"prozkoumano {len(depth)} slov; nejdelsi odvozeni {mx} kroku (od {arg!r}); {time.time()-t0:.0f} s", flush=True)
