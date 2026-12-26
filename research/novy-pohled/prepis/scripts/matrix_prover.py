"""Termination prover for string rewriting systems via natural / arctic matrix
interpretations, with rule removal (relative termination), encoded in z3 QF_BV.
Natural: each letter a -> affine map x |-> M_a x + v_a on N^D, M_a[0][0] >= 1.
Rule l->r weakly decreasing iff [l] >= [r] entrywise; strictly iff additionally v_l[0] > v_r[0].
Arctic (max,+): each letter a -> M_a (x) (+) v_a over A = {-inf} U N, with M_a[0][0] >= 0;
 weak: entrywise >=, strict: entrywise > (with -inf > -inf allowed) -- standard arctic
 "absolute positivity" version (Koprowski-Waldmann 2008)."""
import z3, time, itertools, threading
from pysat.solvers import Solver as _SatSolver

def bvbits(name, k):
    bs = [z3.Bool(f"{name}_b{i}") for i in range(k)]
    parts = [z3.If(b, z3.BitVecVal(1, 1), z3.BitVecVal(0, 1)) for b in reversed(bs)]
    return parts[0] if k == 1 else z3.Concat(parts)

class SatModel:
    """minimal stand-in for a z3 model: evaluates expressions over named Bools"""
    def __init__(self, assign): self.assign = assign
    def eval(self, e, model_completion=True):
        consts = set(); seen = set(); stack = [e]
        while stack:
            x = stack.pop()
            if x.get_id() in seen: continue
            seen.add(x.get_id())
            if z3.is_const(x) and x.decl().kind() == z3.Z3_OP_UNINTERPRETED: consts.add(x.decl().name())
            stack.extend(x.children())
        subs = [(z3.Bool(n), z3.BoolVal(self.assign.get(n, False))) for n in consts]
        return z3.simplify(z3.substitute(e, *subs)) if subs else z3.simplify(e)

def _sat_worker(clauses, q, name, seed):
    import random
    if seed:
        random.seed(seed); clauses = clauses[:]; random.shuffle(clauses)
    S = _SatSolver(name=name, bootstrap_with=clauses)
    r = S.solve(); q.put((r, S.get_model() if r else None)); S.delete()

SAT_NAME = 'cadical195'
PORTFOLIO = 3
def run_sat(clauses, timeout_ms):
    """portfolio of PORTFOLIO CaDiCaL runs on shuffled clause orders in child processes
    (first answer wins, all killed on timeout) -- as in Yolcu et al., who ran 8 shuffled CaDiCaL copies"""
    import multiprocessing as mp, queue
    ctx = mp.get_context('fork'); q = ctx.Queue()
    ps = [ctx.Process(target=_sat_worker, args=(clauses, q, SAT_NAME, s)) for s in range(PORTFOLIO)]
    for p in ps: p.start()
    try:
        r = q.get(timeout=(timeout_ms/1000) if timeout_ms else None)
    except queue.Empty:
        r = (None, None)
    for p in ps:
        if p.is_alive(): p.kill()
        p.join()
    return r

class CadicalSolver:
    """collects z3 assertions; bit-blasts to CNF and solves with CaDiCaL (pysat)"""
    def __init__(self): self.cs = []; self.timeout = None; self._m = None
    def add(self, *c): self.cs.extend(c)
    def set(self, k, v): self.timeout = v
    def assertions(self): return self.cs
    def check(self):
        g = z3.Goal(); g.add(*self.cs)
        r = z3.Then('simplify', 'bit-blast', 'simplify', 'tseitin-cnf')(g)
        assert len(r) == 1
        txt = r[0].dimacs()
        names = {}; clauses = []
        for line in txt.splitlines():
            if line.startswith('c '):
                _, v, nm = line.split(' ', 2)
                if not nm.startswith('k!'): names[int(v)] = nm
            elif line.startswith('p') or not line.strip(): continue
            else:
                clauses.append([int(x) for x in line.split()[:-1]])
        if any(len(c) == 0 for c in clauses): return z3.unsat
        res, mdl = run_sat(clauses, self.timeout)
        if res is None: return z3.unknown
        if not res: return z3.unsat
        model = set(x for x in mdl if x > 0)
        assign = {nm: (v in model) for v, nm in names.items()}
        self._m = SatModel(assign); return z3.sat
    def model(self): return self._m


class NatProver:
    def __init__(self, alphabet, D, V, width=None, mono=True, toponly=(), maxlen=4):
        self.D, self.V = D, V
        self.n = D + 1
        self.alphabet = sorted(alphabet)
        bitsV = max(1, (V-1).bit_length())
        self.bitsV = bitsV
        bound = (V-1)**maxlen * (D+1)**(maxlen-1) + 1
        self.w = width or max(bound.bit_length() + 1, bitsV + 1)
        self.s = CadicalSolver()
        self.var = {}; self.raw = {}
        for a in self.alphabet:
            M = [[None]*self.n for _ in range(self.n)]
            raw = [[None]*self.n for _ in range(self.n)]
            for i in range(self.n):
                for j in range(self.n):
                    if i == D:
                        M[i][j] = z3.BitVecVal(1 if j == D else 0, self.w)
                        raw[i][j] = 1 if j == D else 0
                    elif a in toponly and i > 0:
                        M[i][j] = z3.BitVecVal(0, self.w); raw[i][j] = 0
                    else:
                        x = bvbits(f"{a}_{i}_{j}", bitsV)
                        if V-1 < 2**bitsV - 1:
                            self.s.add(z3.ULE(x, V-1))
                        M[i][j] = z3.ZeroExt(self.w - bitsV, x); raw[i][j] = x
            if mono: self.s.add(z3.UGE(M[0][0], 1))
            self.var[a] = M; self.raw[a] = raw
        self.memo = {}

    def scal(self, y, x):
        """y (wide BV) times raw entry x (small BV or python int) via shift-and-add"""
        if isinstance(x, int):
            return y * x if x else None
        terms = [z3.If(z3.Extract(b, b, x) == 1, y << b if b else y, z3.BitVecVal(0, self.w))
                 for b in range(self.bitsV)]
        return terms

    def mul_letter(self, A, a):
        Bm = self.raw[a]; n = self.n
        R = [[None]*n for _ in range(n)]
        for i in range(n):
            for j in range(n):
                terms = []
                for k in range(n):
                    if isinstance(A[i][k], z3.BitVecNumRef) and A[i][k].as_long() == 0: continue
                    t = self.scal(A[i][k], Bm[k][j])
                    if t is None: continue
                    terms += t if isinstance(t, list) else [t]
                R[i][j] = z3.simplify(sum(terms, z3.BitVecVal(0, self.w))) if terms else z3.BitVecVal(0, self.w)
        return R

    def interp(self, w):
        if w in self.memo: return self.memo[w]
        if len(w) == 1: R = self.var[w]
        else: R = self.mul_letter(self.interp(w[:-1]), w[-1])
        self.memo[w] = R
        return R

    def weak(self, l, r):
        L, R = self.interp(l), self.interp(r)
        return z3.And([z3.UGE(L[i][j], R[i][j]) for i in range(self.D) for j in range(self.n)])

    def strict(self, l, r):
        L, R = self.interp(l), self.interp(r)
        return z3.UGT(L[0][self.D], R[0][self.D])

    def model_str(self, m):
        out = []
        for a in self.alphabet:
            M = [[m.eval(self.var[a][i][j]).as_long() for j in range(self.n)] for i in range(self.D)]
            out.append(f"  [{a}] = M {[[row[j] for j in range(self.D)] for row in M]} v {[row[self.D] for row in M]}")
        return "\n".join(out)

NEG = None  # -inf marker

class ArcticProver:
    """Arctic (max,+) matrix interpretations for STRING rewriting (Koprowski-Waldmann 2008/2009):
    each letter a -> D x D matrix over {-inf} U {0..V-2}, with (M_a)_{1,1} finite.
    A string is the product of its letters' matrices; measure mu(w) = [w]_{1,1} in N.
    weak rule:   [l] >= [r] entrywise;  strict rule: [l] >> [r] entrywise
    (x >> y iff x > y or x = y = -inf).  Products preserve >> and >=, so mu decreases.
    NOTE: an earlier version used affine maps M x (+) v (augmented matrices); that is NOT
    strictly monotone in (max,+) (the constant v can dominate) and gave bogus 'proofs'."""
    def __init__(self, alphabet, D, V, width=None):
        self.D, self.V = D, V
        self.n = D
        self.alphabet = sorted(alphabet)
        self.w = width or 12
        self.s = CadicalSolver()
        self.var = {}
        bitsV = max(1, (V-2).bit_length())
        for a in self.alphabet:
            M = [[None]*D for _ in range(D)]
            for i in range(D):
                for j in range(D):
                    fin = z3.Bool(f"{a}_{i}_{j}_f")
                    x = bvbits(f"{a}_{i}_{j}", bitsV)
                    if V-2 < 2**bitsV - 1: self.s.add(z3.ULE(x, V-2))
                    M[i][j] = (fin, z3.ZeroExt(self.w-bitsV, x))
            self.s.add(M[0][0][0])
            self.var[a] = M
        self.memo = {}

    @staticmethod
    def amax(x, y):
        return (z3.Or(x[0], y[0]),
                z3.If(z3.And(x[0], y[0]), z3.If(z3.UGE(x[1], y[1]), x[1], y[1]), z3.If(x[0], x[1], y[1])))
    @staticmethod
    def aplus(x, y):
        return (z3.And(x[0], y[0]), x[1] + y[1])

    def mul(self, A, B):
        n = self.n
        R = [[None]*n for _ in range(n)]
        for i in range(n):
            for j in range(n):
                acc = None
                for k in range(n):
                    t = self.aplus(A[i][k], B[k][j])
                    acc = t if acc is None else self.amax(acc, t)
                R[i][j] = (z3.simplify(acc[0]), z3.simplify(acc[1]))
        return R

    def interp(self, w):
        if w in self.memo: return self.memo[w]
        R = self.var[w] if len(w) == 1 else self.mul(self.interp(w[:-1]), self.var[w[-1]])
        self.memo[w] = R
        return R

    @staticmethod
    def ge(x, y):
        return z3.Or(z3.Not(y[0]), z3.And(x[0], z3.UGE(x[1], y[1])))
    @staticmethod
    def gt(x, y):
        return z3.Or(z3.Not(y[0]), z3.And(x[0], z3.UGT(x[1], y[1])))

    def weak(self, l, r):
        L, R = self.interp(l), self.interp(r)
        return z3.And([self.ge(L[i][j], R[i][j]) for i in range(self.D) for j in range(self.D)])
    def strict(self, l, r):
        L, R = self.interp(l), self.interp(r)
        return z3.And([self.gt(L[i][j], R[i][j]) for i in range(self.D) for j in range(self.D)])
    def model_str(self, m):
        out = []
        for a in self.alphabet:
            rows = []
            for i in range(self.D):
                row = []
                for j in range(self.D):
                    f, x = self.var[a][i][j]
                    row.append(m.eval(x).as_long() if z3.is_true(m.eval(f, model_completion=True)) else "-inf")
                rows.append(row)
            out.append(f"  [{a}] = {rows}")
        return "\n".join(out)

def one_step(rules_R, rules_S, kind, D, V, timeout_ms):
    """Find interpretation: all rules weak, >=1 rule of R strict. Returns (set of strict rules, text) or None."""
    alphabet = set("".join(l+r for l, r in rules_R + rules_S))
    maxlen = max(len(x) for lr in rules_R + rules_S for x in lr)
    P = NatProver(alphabet, D, V, maxlen=maxlen) if kind == 'nat' else ArcticProver(alphabet, D, V)
    P.s.set("timeout", timeout_ms)
    for l, r in rules_R + rules_S:
        P.s.add(P.weak(l, r))
    stricts = [P.strict(l, r) for l, r in rules_R]
    P.s.add(z3.Or(stricts))
    res = P.s.check()
    if res != z3.sat:
        return None, str(res)
    m = P.s.model()
    removed = [rules_R[i] for i, c in enumerate(stricts) if z3.is_true(m.eval(c, model_completion=True))]
    return removed, P.model_str(m)

def prove(rules, configs, timeout_ms=60000, verbose=False, relative_to=()):
    """Rule-removal loop. configs: list of (kind, D, V) tried in order at each step.
    Returns (True, log) if all of `rules` removed (SN(rules / relative_to))."""
    R = list(rules); S = list(relative_to); log = []
    while R:
        done = False
        for kind, D, V in configs:
            t0 = time.time()
            removed, info = one_step(R, S, kind, D, V, timeout_ms)
            dt = time.time() - t0
            if removed:
                log.append(dict(kind=kind, D=D, V=V, removed=removed, time=round(dt, 2), interp=info))
                if verbose: print(f"   {kind} D={D} V={V} removed {removed} ({dt:.1f}s)", flush=True)
                R = [x for x in R if x not in removed]
                S = S + removed if False else S   # removed rules are gone (standard rule removal)
                done = True
                break
            else:
                if verbose: print(f"   {kind} D={D} V={V}: {info} ({dt:.1f}s)", flush=True)
        if not done:
            return False, log, R
    return True, log, []

def verify_nat_log(rules, log):
    """Independent exact re-check of a natural-matrix rule-removal proof (pure Python ints)."""
    import re, ast
    R = list(rules)
    for step in log:
        if step['kind'] != 'nat':
            R = [x for x in R if x not in step['removed']]; continue
        D = step['D']; mats = {}
        for line in step['interp'].splitlines():
            m = re.match(r"\s*\[(.)\] = M (.*) v (.*)", line)
            a, M, v = m.group(1), ast.literal_eval(m.group(2)), ast.literal_eval(m.group(3))
            A = [M[i] + [v[i]] for i in range(D)] + [[0]*D + [1]]
            mats[a] = A
        def mm(A, B):
            n = len(A); return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
        def I(w):
            X = mats[w[0]]
            for c in w[1:]: X = mm(X, mats[c])
            return X
        assert all(mats[a][0][0] >= 1 for a in mats)
        for l, r in R:
            L, Rr = I(l), I(r)
            assert all(L[i][j] >= Rr[i][j] for i in range(D) for j in range(D+1)), (l, r)
        for l, r in step['removed']:
            assert I(l)[0][D] > I(r)[0][D]
        R = [x for x in R if x not in step['removed']]
    return True

def verify_arc_log(rules, log):
    """Exact re-check of arctic rule-removal steps (None = -inf)."""
    import ast, re
    R = list(rules)
    for step in log:
        if step['kind'] != 'arc': 
            R = [x for x in R if x not in step['removed']]; continue
        D = step['D']; mats = {}
        for line in step['interp'].splitlines():
            m = re.match(r"\s*\[(.)\] = (.*)", line)
            rows = ast.literal_eval(m.group(2).replace("'-inf'", "None"))
            mats[m.group(1)] = rows
        def mul(A, B):
            n = len(A); C = [[None]*n for _ in range(n)]
            for i in range(n):
                for j in range(n):
                    best = None
                    for k in range(n):
                        if A[i][k] is not None and B[k][j] is not None:
                            v = A[i][k] + B[k][j]; best = v if best is None or v > best else best
                    C[i][j] = best
            return C
        def I(w):
            X = mats[w[0]]
            for c in w[1:]: X = mul(X, mats[c])
            return X
        ge = lambda x, y: y is None or (x is not None and x >= y)
        gt = lambda x, y: y is None or (x is not None and x > y)
        assert all(mats[a][0][0] is not None for a in mats)
        for l, r in R:
            L, Rr = I(l), I(r)
            assert all(ge(L[i][j], Rr[i][j]) for i in range(D) for j in range(D)), (l, r)
        for l, r in step['removed']:
            L, Rr = I(l), I(r)
            assert all(gt(L[i][j], Rr[i][j]) for i in range(D) for j in range(D)), (l, r)
        R = [x for x in R if x not in step['removed']]
    return True
