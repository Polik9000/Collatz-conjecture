#!/usr/bin/env python3
"""PESF certificate generator (T0006).  Mirrors lean/MCycles/PESF/Check.lean exactly.

usage: pesf.py MARSHALL_MIRROR_DIR N B [w e g b CHUNK] OUTDIR [--notest]
"""
import sys, os, math, time

def nsub(a, b): return a - b if a > b else 0

class Prm:
    def __init__(s, N, B, w, e, W, E1, LB, KB, g, b):
        s.N, s.B, s.w, s.e, s.W, s.E1, s.LB, s.KB, s.g, s.b = N, B, w, e, W, E1, LB, KB, g, b
        s.TB = LB + KB + 2
        s.wv = w + e
        s.S = s.TB + s.wv + 2
        s.i3 = ((1 << (W + 1)) + 1) // 3
        s.P = (1 << (s.S - 1)) - 1
        s.R = 1 << b
    def ok(s):
        return (1 <= s.w and s.w + s.N <= s.B + 3 and 2 <= s.N and s.N < (1 << s.KB) and
                s.N + s.W <= (1 << s.LB) and s.e + 2 + s.b <= s.w + s.e and 1 <= s.b and
                2 * s.N + s.w <= s.W and (3 * s.i3) % (1 << s.W) == 1)
    def lean(s):
        return f"⟨{s.N}, {s.B}, {s.w}, {s.e}, {s.W}, {s.E1}, {s.LB}, {s.KB}, {s.g}, {s.b}⟩"

def bL(N, w, K): return nsub(nsub(N + w, 1), K)

def hqE(w, e, A, c0, l0):
    H = nsub(A, 1) + w; M = 1 << H
    u = nsub(M + ((c0 >> l0) % M), c0 % M) % M
    return (u << e) >> nsub(A, 1)

def yfE(N, w, e, c, K, l1):
    L = bL(N, w, K)
    y = (c * ((1 << l1) - 1)) % (1 << L)
    return (y << e) >> nsub(nsub(N, K), 1)

def qSlot(LB, KB, w, e, V, k0, l0):
    if l0 <= e:
        return ((((V >> e) + (1 << w) - 1) % (1 << w)) << e << (LB + KB + 2)) + (k0 << LB) + l0
    return (V << (LB + KB + 2)) + (1 << (LB + KB + 1)) + (k0 << LB) + l0

def fSlot(LB, KB, V, K): return (V << (LB + KB + 2)) + (1 << (LB + KB)) + (K << LB)

def keepS(N, B, K, l1):
    return (1 << (B + 1 + l1)) <= 3 ** K * (1 << nsub(N, 1)) + 2 * 3 ** nsub(K, 1) + (1 << (K + l1))

def fmOf(N, B, w, K):
    L = bL(N, w, K); X = 3 ** K * (1 << nsub(N, 1)) + 2 * 3 ** nsub(K, 1); D = nsub(1 << (B + 1), 1 << K)
    if B + 1 <= K: return L
    if X < D: return 0
    return min(L, (X // D).bit_length() - 1)

def fmOK(N, B, w, K, nf):
    L = bL(N, w, K)
    return nf <= L and (nf == 0 or keepS(N, B, K, nf)) and (nf == L or not keepS(N, B, K, nf + 1))

def low_scan(x, f, s):
    for _ in range(f):
        if (x >> s) & 1: return s
        s += 1
    return s

class Gen:
    def __init__(s, M, p):
        s.M, s.p = M, p          # M: Marshall mirror module
    def block(s, k, c, cN):
        """entries (real, in order), slot count, ok"""
        p = s.p; A = nsub(p.N, k); W2 = 1 << p.W
        t0 = low_scan(c >> A, p.W, 0)
        nq = A + t0; nf = fmOf(p.N, p.B, p.w, k) if k >= 2 else 0
        G = 1 << p.g; ng = (nq + nf + G - 1) // G
        ents = [qSlot(p.LB, p.KB, p.w, p.e, hqE(p.w, p.e, A, c, l0), k, l0) for l0 in range(1, nq + 1)]
        ents += [fSlot(p.LB, p.KB, yfE(p.N, p.w, p.e, c, k, l1), k) for l1 in range(1, nf + 1)]
        ok = 1 <= k < p.N and c < W2 and ((c >> A) >> t0) & 1 == 1 and A + A + t0 + p.w <= p.W and \
            (k < 2 or fmOK(p.N, p.B, p.w, k, nf))
        if ok and s.side:
            for l0 in range(1, min(p.e, nq) + 1):
                if not s.side_body(A, k, c, l0, cN): ok = False; break
        # side-branch candidates: strict queries with zero low e + 1 value bits (index within block)
        cands = [l0 - 1 for l0 in range(p.e + 1, nq + 1) if (ents[l0 - 1] >> p.TB) % (1 << (p.e + 1)) == 0]
        return ents, ng * G, ok, cands
    def side_body(s, A, k0, c0, l0, cN):
        p = s.p; W2 = 1 << p.W
        x = c0 * (W2 + 1 - (1 << l0)) % W2
        t = low_scan(x >> A, p.W, 0)
        if not (((x >> A) >> t) & 1 == 1 and l0 <= A + t): return False
        cap = nsub(A + t, l0)
        if A <= cap:
            return s.M.k1_loop(p.B, p.E1, p.W, p.i3, A, 1 << A, W2, k0, x, l0, cap + 1 - A, A, cN)
        return True
    def trip_test(s, k0, l0, K):
        p = s.p; W2 = 1 << p.W
        c0 = pow(3, -k0, W2); cK = pow(3, -K, W2); A = nsub(p.N, k0)
        x = c0 * (W2 + 1 - (1 << l0)) % W2
        t = low_scan(x >> A, p.W, 0)
        if not (((x >> A) >> t) & 1 == 1 and l0 <= A + t and l0 <= p.W): return False
        if K - k0 <= nsub(A + t, l0):
            s.ntok += 1
            return s.M.t_ok(p.B, p.E1, p.W, A, 1 << A, W2, k0, x, l0, K - k0, cK)
        s.ncap += 1
        return True
    def pair_ok(s, a, b):
        p = s.p; LB, KB = p.LB, p.KB
        fa = (a >> (LB + KB)) & 1; fb = (b >> (LB + KB)) & 1
        sa = (a >> (LB + KB + 1)) & 1; sb = (b >> (LB + KB + 1)) & 1
        ka = (a >> LB) % (1 << KB); kb = (b >> LB) % (1 << KB)
        if fa and not sa and not fb: return s.trip_cond(kb, b % (1 << LB), ka)
        if fb and not sb and not fa: return s.trip_cond(ka, a % (1 << LB), kb)
        return True
    def trip_cond(s, k0, l0, K):
        if 1 <= k0 < K < s.p.N and 1 <= l0:
            return s.trip_test(k0, l0, K)
        return True

def main():
    a = [x for x in sys.argv[1:] if not x.startswith('--')]
    flags = [x for x in sys.argv[1:] if x.startswith('--')]
    sys.path.insert(0, a[0]); import threerise_mirror as M
    N, B = int(a[1]), int(a[2])
    w = int(a[3]) if len(a) > 4 else B + 3 - N
    e = int(a[4]) if len(a) > 5 else 10
    g = int(a[5]) if len(a) > 6 else 5
    b = int(a[6]) if len(a) > 7 else 8
    CH = int(a[7]) if len(a) > 8 else 1 << 15
    out = a[-1]
    E1 = 16; W = 2 * B + 2 * E1 + 64
    KB = N.bit_length(); LB = (N + W).bit_length()
    p = Prm(N, B, w, e, W, E1, LB, KB, g, b)
    assert p.ok(), "params"
    gen = Gen(M, p); gen.side = '--noside' not in flags; gen.ntok = 0; gen.ncap = 0
    W2 = 1 << W
    cN = pow(3, -(N - 1), W2)
    t_start = time.time()
    # chunks
    chunks = []          # (k, cnt, d, pieces, counts)
    k = 1; c = 1         # c = 3^-(k-1)
    allok = True
    while k < N:
        k0 = k; c_in = c; slots = 0; ents = []
        sc = []
        while k < N and (slots == 0 or slots < CH):
            c = c * p.i3 % W2
            e_, ns, ok, cands = gen.block(k, c, cN)
            allok &= ok
            if gen.side:
                for j in cands:
                    if not gen.side_body(nsub(N, k), k, c, (e_[j] % (1 << LB)), cN): allok = False
            sc += [slots + j for j in cands]
            ents += e_; slots += ns; k += 1
        d = max(0, (slots - 1).bit_length())
        ents.sort()
        sh = p.S - 2 - b
        pieces = [[] for _ in range(p.R)]
        for x in ents: pieces[x >> sh].append(x)
        chunks.append(dict(k=k0, cnt=k - k0, d=d, pieces=pieces, n=len(ents), slots=slots, sc=sc))
    print(f"pass1: {len(chunks)} chunks, {sum(ch['n'] for ch in chunks)} entries, "
          f"{sum(len(ch['sc']) for ch in chunks)} side candidates, ok={allok}, "
          f"{time.time()-t_start:.1f}s", flush=True)
    # pass 2
    TB = p.TB; Vmax = (1 << (p.wv + 1)) - 1; LBIT = TB - 1
    buckets = []
    for r in range(p.R):
        r1 = (r + 1) % p.R
        thr = (((r1) << (p.wv - b)) + (1 << (e + 1))) << TB
        Y = [x for ch in chunks for x in ch['pieces'][r]]
        ms = []
        shv = (1 << (p.S - 2)) if r + 1 == p.R else 0
        for ch in chunks:
            q = ch['pieces'][r1]; m = 0
            while m < len(q) and q[m] < thr: m += 1
            ms.append(m); Y += [x + shv for x in q[:m]]
        cnt = len(Y); d = max(0, (cnt - 1).bit_length()); n = 1 << d
        Y.sort(); Y += [p.P] * (n - cnt)
        V = [y >> TB for y in Y]
        kind = [(y >> (TB - 2)) & 3 for y in Y]      # 0 loose, 1 field, 2 strict, 3 pad
        T = 0; j = 0
        for i in range(n):
            if kind[i] == 1: lim = 2
            elif kind[i] == 0: lim = 1 << (e + 1)
            else: continue
            j = i
            while j + 1 < n and V[j + 1] - V[i] < lim: j += 1
            T = max(T, j - i)
        lists = []
        for t in range(1, T + 1):
            L = []
            for i in range(n - t):
                dlt = V[i + t] - V[i]
                if (kind[i] == 1 and kind[i + t] == 2 and dlt <= 1) or \
                   (kind[i] == 0 and kind[i + t] == 1 and dlt < (1 << (e + 1))):
                    L.append(i)
            lists.append(L)
        buckets.append(dict(r=r, d=d, ms=ms, lists=lists, Y=Y, cnt=cnt))
    npairs = sum(len(L) for bk in buckets for L in bk['lists'])
    print(f"pass2: {p.R} buckets, max size {max(bk['cnt'] for bk in buckets)}, "
          f"max T {max(len(bk['lists']) for bk in buckets)}, pairs {npairs}, {time.time()-t_start:.1f}s", flush=True)
    if '--notest' not in flags:
        bad = 0
        for bk in buckets:
            Y = bk['Y']
            for t, L in enumerate(bk['lists'], 1):
                for i in L:
                    if not gen.pair_ok(Y[i], Y[i + t]): bad += 1
        print(f"pair tests: {bad} failing, tOK {gen.ntok}, cap {gen.ncap}, {time.time()-t_start:.1f}s", flush=True)
    emit(p, chunks, buckets, out, flags)

def lst(xs): return "[" + ", ".join(str(x) for x in xs) + "]"
LIMB = 3000
def lit(x, nbits=None):
    """big literal as a balanced tree of raw literals of <= LIMB bits (fast to elaborate)"""
    if nbits is None: nbits = max(1, x.bit_length())
    if nbits <= LIMB: return f"(nat_lit {x})"
    h = max(1, nbits // LIMB // 2) * LIMB
    return f"(Nat.lor {lit(x % (1 << h), h)} (Nat.shiftLeft {lit(x >> h, nbits - h)} {h}))"

def emit(p, chunks, buckets, out, flags):
    G1 = int(os.environ.get("PESF_G1", "6")); G2 = int(os.environ.get("PESF_G2", "16"))
    ns = f"PESF.N{p.N}B{p.B}"
    os.makedirs(out, exist_ok=True)
    hdr = lambda imps: "".join(f"import {i}\n" for i in imps) + \
        f"\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nset_option Elab.async false\n\nnamespace {ns}\nopen MCycles.PESF\n\n"
    mod = f"MCycles.{ns}"
    open(f"{out}/Prm.lean", "w").write(hdr(["MCycles.PESF.Check"]) + f"def prm : Prm := {p.lean()}\n\nend {ns}\n")
    C = len(chunks); mods = ["Prm"]; groups1 = []
    for g0 in range(0, C, G1):
        L = []
        for ci in range(g0, min(C, g0 + G1)):
            ch = chunks[ci]
            L += [f"def pc{ci} : List Nat := [" + ",\n  ".join(
                      lit(sum(x << (p.S * i) for i, x in enumerate(pc))) for pc in ch['pieces']) + "]",
                  f"def nc{ci} : List Nat := {lst([len(pc) for pc in ch['pieces']])}",
                  f"theorem p1_{ci} : pass1 prm {ch['k']} {ch['cnt']} {ch['d']} pc{ci} nc{ci} {lst(ch['sc'])} = true := "
                  f"by decide +kernel"]
        name = f"C{g0 // G1}"; groups1.append(name); mods.append(name)
        open(f"{out}/{name}.lean", "w").write(hdr([f"{mod}.Prm"]) + "\n\n".join(L) + f"\n\nend {ns}\n")
    open(f"{out}/Mat.lean", "w").write(hdr([f"{mod}.{g}" for g in groups1]) +
        f"def PM : List (List Nat) := {lst([f'pc{ci}' for ci in range(C)])}\n"
        f"def NM : List (List Nat) := {lst([f'nc{ci}' for ci in range(C)])}\n\nend {ns}\n")
    mods.append("Mat")
    # layout: for 2^b >= 2^8 buckets the transposed matrices QC, QN (checked once in module T), else columns
    TRANS = {"auto": p.b >= 8, "1": True, "0": False}[os.environ.get("PESF_TRANS", "auto")]
    if not TRANS:
        # small 2^b: pass 2 reads the columns of PM, NM directly (O(r * chunks) kernel steps per bucket)
        for g0 in range(0, len(buckets), G2):
            L = []
            for bk in buckets[g0:g0 + G2]:
                r = bk['r']; r1 = (r + 1) % p.R
                L.append(f"theorem p2_{r} : pass2 prm {r} {bk['d']} (col {r} PM) (col {r} NM) (col {r1} PM) (col {r1} NM)\n"
                         f"    {lst(bk['ms'])}\n    {lst([lst(Li) for Li in bk['lists']])} = true := by decide +kernel")
            name = f"Q{g0 // G2}"; mods.append(name)
            open(f"{out}/{name}.lean", "w").write(hdr([f"{mod}.Mat"]) + "\n\n".join(L) + f"\n\nend {ns}\n")
    else:
        # the transposed matrices (one row per bucket), data only, about DBYTES of source per module
        DBYTES = int(os.environ.get("PESF_DBYTES", "3000000"))
        dgroups, cur, size = [], [], 0
        for bk in buckets:
            r = bk['r']
            qc = [lit(sum(x << (p.S * i) for i, x in enumerate(ch['pieces'][r]))) for ch in chunks]
            qn = [len(ch['pieces'][r]) for ch in chunks]
            txt = (f"def qc{r} : List Nat := [" + ",\n  ".join(qc) + "]\n\n" + f"def qn{r} : List Nat := {lst(qn)}")
            cur.append(txt); size += len(txt)
            if size >= DBYTES:
                dgroups.append(cur); cur, size = [], 0
        if cur: dgroups.append(cur)
        dnames = []
        for gi, L in enumerate(dgroups):
            name = f"D{gi}"; dnames.append(name); mods.append(name)
            open(f"{out}/{name}.lean", "w").write(hdr([f"{mod}.Prm"]) + "\n\n".join(L) + f"\n\nend {ns}\n")
        open(f"{out}/QD.lean", "w").write(hdr([f"{mod}.{g}" for g in dnames]) +
            f"def QC : List (List Nat) := {lst([f'qc{r}' for r in range(p.R)])}\n"
            f"def QN : List (List Nat) := {lst([f'qn{r}' for r in range(p.R)])}\n\nend {ns}\n")
        mods.append("QD")
        open(f"{out}/T.lean", "w").write(hdr([f"{mod}.Mat", f"{mod}.QD", "MCycles.PESF.Tr"]) +
            "theorem hT : eqLL (tr (2 ^ prm.b) PM) QC = true := by decide +kernel\n\n"
            "theorem hTN : eqLL (tr (2 ^ prm.b) NM) QN = true := by decide +kernel\n\n" + f"end {ns}\n")
        mods.append("T")
        for g0 in range(0, len(buckets), G2):
            L = []
            for bk in buckets[g0:g0 + G2]:
                r = bk['r']; r1 = (r + 1) % p.R
                L.append(f"theorem p2_{r} : pass2 prm {r} {bk['d']} (nthL QC {r}) (nthL QN {r}) (nthL QC {r1}) (nthL QN {r1})\n"
                         f"    {lst(bk['ms'])}\n    {lst([lst(Li) for Li in bk['lists']])} = true := by decide +kernel")
            name = f"Q{g0 // G2}"; mods.append(name)
            open(f"{out}/{name}.lean", "w").write(hdr([f"{mod}.QD"]) + "\n\n".join(L) + f"\n\nend {ns}\n")
    # assembly: chain the chunk and bucket theorems into the final bound
    qmods = [m for m in mods if m.startswith("Q")]
    L = [f"theorem hok : prm.ok = true := by decide +kernel",
         f"theorem hlen : NM.length = PM.length := rfl",
         f"theorem pa0 : PAll prm PM NM 0 := PAll.zero prm PM NM"]
    for ci in range(C):
        L.append(f"theorem pa{ci + 1} : PAll prm PM NM {ci + 1} := pa{ci}.succ (chunk_pieces (PM := PM) (NM := NM) (c := {ci}) p1_{ci})")
    hi = 1
    for ci, ch in enumerate(chunks):
        assert ch['k'] == hi
        hi = ch['k'] + ch['cnt']
        t = f"chunk_cov (PM := PM) (NM := NM) (c := {ci}) p1_{ci} (by decide)"
        L.append(f"theorem cv{ci} : CovR prm PM NM 1 {hi} := " + (t if ci == 0 else f"cv{ci - 1}.trans ({t})"))
    assert hi == p.N
    L.append(f"theorem qa0 : QAll prm PM NM 0 := QAll.zero prm PM NM")
    for bk in buckets:
        r = bk['r']
        L.append(f"theorem qa{r + 1} : QAll prm PM NM {r + 1} :=\n  qa{r}.succ (q2_ofT (p := prm) (PM := PM) (NM := NM) (QC := QC) (QN := QN) (r := {r}) hT hTN rfl p2_{r})"
                 if TRANS else
                 f"theorem qa{r + 1} : QAll prm PM NM {r + 1} := qa{r}.succ (q2_of (PM := PM) (NM := NM) p2_{r})")
    i3 = f"((2 ^ ({p.W} + 1) + 1) / 3)"
    L.append(f"theorem hN : RangeCond3 prm.N prm.B prm.N (prm.N + 1) :=\n"
             f"  rangeOK3_sound (N := {p.N}) (B := {p.B}) (E1 := {p.E1}) (W := {p.W}) (i3 := {i3}) (k := {p.N})\n"
             f"    (c0 := (Collatz.TwoRise.powMod (2 ^ {p.W}) 64 {i3} {p.N - 1} 1)) (cnt := 1) (by decide +kernel)")
    L.append(f"/-- **The three-rise bound `B3({p.N}) ≤ {p.B}`**, checked by PESF. -/\n"
             f"theorem threeRiseBound_{p.N}_{p.B} : Collatz.ThreeRiseBound {p.N} {p.B} :=\n"
             f"  pesf_final hok hlen pa{C} cv{C - 1} qa{p.R} hN")
    L.append(f"#print axioms threeRiseBound_{p.N}_{p.B}")
    open(f"{out}/All.lean", "w").write(hdr([f"{mod}.Mat"] + ([f"{mod}.T"] if TRANS else []) + [f"{mod}.{m}" for m in qmods] + ["MCycles.PESF.Tr"]).replace(
        "open MCycles.PESF\n", "open MCycles.PESF MCycles.Join3 Collatz.ThreeRise\n") + "\n\n".join(L) + f"\n\nend {ns}\n")
    mods.append("All")
    open(f"{out}/modules.txt", "w").write("\n".join(mods) + "\n")

if __name__ == "__main__":
    main()
