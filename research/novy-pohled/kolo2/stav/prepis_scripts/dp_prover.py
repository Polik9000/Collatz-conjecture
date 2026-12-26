"""Dependency-pair method for string rewriting (leftmost letter = root), with natural matrix
interpretations for relative top termination SN_top(DP / R), DP-graph SCC split, rule removal."""
import z3, time, sys
sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from matrix_prover import NatProver

class _Mark(dict):
    def __missing__(self, k): return k.upper()
MARK = _Mark({'/':'S','f':'F','t':'T','0':'Z','1':'O','2':'W','.':'E'})

def dependency_pairs(rules):
    defined = {l[0] for l, r in rules}
    dps = []
    for l, r in rules:
        for i in range(len(r)):
            u = r[i:]
            if u[0] in defined and not (len(u) < len(l) and l.endswith(u)):
                dps.append((MARK[l[0]] + l[1:], MARK[u[0]] + u[1:]))
    return sorted(set(dps))

def sccs(dps):
    # edge p->q if rhs head of p equals lhs head of q (crude estimate)
    n = len(dps); adj = {i: [j for j in range(n) if dps[i][1][0] == dps[j][0][0]] for i in range(n)}
    idx = {}; low = {}; st = []; on = set(); out = []; c = [0]
    sys.setrecursionlimit(10000)
    def dfs(v):
        idx[v] = low[v] = c[0]; c[0] += 1; st.append(v); on.add(v)
        for w in adj[v]:
            if w not in idx: dfs(w); low[v] = min(low[v], low[w])
            elif w in on: low[v] = min(low[v], idx[w])
        if low[v] == idx[v]:
            comp = []
            while True:
                w = st.pop(); on.discard(w); comp.append(w)
                if w == v: break
            if len(comp) > 1 or v in adj[v]: out.append([dps[i] for i in comp])
    for v in range(n):
        if v not in idx: dfs(v)
    return out

class TopProver(NatProver):
    def __init__(self, alphabet, D, V, maxlen=5):
        super().__init__(alphabet, D, V, maxlen=maxlen, mono=False, toponly={c for c in alphabet if c.isupper()})

    def top_weak(self, l, r):
        L, R = self.interp(l), self.interp(r)
        return z3.And([z3.UGE(L[0][j], R[0][j]) for j in range(self.n)])

def prove_dp(rules, configs, timeout_ms=60000, verbose=False):
    t0 = time.time()
    dps = dependency_pairs(rules)
    work = sccs(dps); log = []
    if verbose: print(f"  {len(dps)} DPs, {len(work)} SCCs", flush=True)
    while work:
        comp = work.pop()
        done = False
        for kind, D, V in configs:
            alphabet = set("".join(l+r for l, r in rules + comp))
            P = TopProver(alphabet, D, V); P.s.set("timeout", timeout_ms)
            for l, r in rules: P.s.add(P.weak(l, r))
            for l, r in comp: P.s.add(P.top_weak(l, r))
            st = [P.strict(l, r) for l, r in comp]
            P.s.add(z3.Or(st))
            t1 = time.time(); res = P.s.check()
            if res == z3.sat:
                m = P.s.model()
                rem = [comp[i] for i, c in enumerate(st) if z3.is_true(m.eval(c, model_completion=True))]
                log.append((kind, D, V, rem, round(time.time()-t1, 1)))
                if verbose: print(f"   D={D} V={V} removed {len(rem)} DPs, comp {len(comp)} ({time.time()-t1:.1f}s)", flush=True)
                rest = [x for x in comp if x not in rem]
                work.extend(sccs(rest))
                done = True; break
            elif verbose: print(f"   D={D} V={V} {res} on comp of {len(comp)} ({time.time()-t1:.1f}s)", flush=True)
        if not done:
            return False, log, comp
    return True, log, []
