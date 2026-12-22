"""Generate the Lean certificate for PES. Usage: gen_lean.py N B w e b d1 d2 outdir [group]

Writes outdir/PESCert.lean? no: outdir/D<c>.lean (data of chunk c), outdir/P1_<c>.lean, outdir/P2_<g>.lean
(group of buckets), outdir/Top.lean, and outdir/manifest.txt (module build order).
"""
import sys, os
sys.set_int_max_str_digits(0)
import pescert

def lst(xs):
    return "[" + ", ".join(map(str, xs)) + "]"

LIMB = 3000
def lit(x, nbits=None):
    """big literal as a balanced tree of raw literals of <= LIMB bits (fast to elaborate)"""
    if nbits is None: nbits = max(1, x.bit_length())
    if nbits <= LIMB: return f"(nat_lit {x})"
    h = max(1, nbits // LIMB // 2) * LIMB
    return f"(Nat.lor {lit(x % (1 << h), h)} (Nat.shiftLeft {lit(x >> h, nbits - h)} {h}))"

def exps(n):
    """exponents e1..e4 of the first three rises of odd n (e0 known)"""
    def v2(x): return (x & -x).bit_length() - 1
    e0 = v2(n + 1); a0 = (n + 1) >> e0; m0 = 3**e0 * a0 - 1; e1 = v2(m0); n1 = m0 >> e1
    e2 = v2(n1 + 1); a1 = (n1 + 1) >> e2; m1 = 3**e2 * a1 - 1; e3 = v2(m1); n2 = m1 >> e3
    e4 = v2(n2 + 1)
    return [e1, e2, e3, e4]

def main():
    N, B, w, e, b, d1, d2 = map(int, sys.argv[1:8]); out = sys.argv[8]
    group = int(sys.argv[9]) if len(sys.argv) > 9 else 16
    os.makedirs(out, exist_ok=True)
    P, C, Bk = pescert.make_cert(N, B, w, b, d1, e)
    if d2 == 0:
        d2 = max(1, (max(bk['cnt'] for bk in Bk) - 1).bit_length())
    R = 1 << b
    rr = (P.W - 1).bit_length()
    ns_ = f"PES.N{N}B{B}"
    mods = []
    # inverse powers needed by the pair tests
    Y_all = {}
    need = set()
    for r in range(R):
        Y = [s for cc in C for s in cc['pieces'][r]] + [s for cc in C for s in cc['over'][r]]
        if r == R - 1:
            Y = [s ^ (1 << (P.wv - 1 + P.TB)) for s in Y]
        Y.sort(); Y_all[r] = Y
        for t, lst_ in enumerate(Bk[r]['rel'], start=1):
            for i in lst_:
                for s in (Y[i], Y[i + t]):
                    need.add(pescert.decode(P, s)[1])
    open(f"{out}/Ci.lean", "w").write("\n".join([f"namespace {ns_}"] +
        [f"noncomputable def ci{k} : Nat := {lit(int(P.c[k]))}" for k in sorted(need)] + [f"end {ns_}"]) + "\n")
    mods.append("Ci")
    def cpair(lo, hi_):
        v0, k0, j0 = pescert.decode(P, lo); v1, k1, j1 = pescert.decode(P, hi_)
        return (k0, k1) if pescert.kind(P, k0, j0) == 'q' else (k1, k0)
    for ci, cc in enumerate(C):
        L = [f"namespace {ns_}", f"noncomputable def c{ci} : Nat := {lit(cc['c'])}"]
        for r in range(R):
            x = 0
            for i, s in enumerate(cc['pieces'][r]):
                x |= s << (i * P.S)
            if x: L.append(f"noncomputable def p{ci}_{r} : Nat := {lit(x)}")
        for r in range(R):
            x = 0
            for i, s in enumerate(cc['over'][r]):
                x |= s << (i * P.S)
            if x: L.append(f"noncomputable def o{ci}_{r} : Nat := {lit(x)}")
        L.append(f"end {ns_}")
        open(f"{out}/D{ci}.lean", "w").write("\n".join(L) + "\n")
        mods.append(f"D{ci}")
    hdr = lambda imps: "\n".join(["import PES"] + [f"import {m}" for m in imps]) + \
        f"\nnamespace {ns_}\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nset_option Elab.async false\n"
    common = f"{N} {B} {w} {e} {P.W} {P.JB} {P.TB} {P.S} {b} {rr}"
    for ci, cc in enumerate(C):
        ps = lst([f"p{ci}_{r}" if cc['pieces'][r] else "0" for r in range(R)])
        ns = lst([len(cc['pieces'][r]) for r in range(R)])
        hits = "[" + ", ".join(lst([v for l0 in h for v in [l0] + exps(pescert.side_candidate(P, k, l0))])
                               for k, h in zip(range(cc['ka'], cc['ka'] + cc['cnt']), cc['hits'])) + "]"
        t = hdr([f"D{ci}"]) + f"""theorem pass1_{ci} : PES.pass1 {common} {int(P.i3)} {d1} {cc['nmax']} {cc['ka']} c{ci}
    {lst(cc['fms'])}
    {hits}
    {ps}
    {ns} = true := by decide +kernel
end {ns_}
"""
        open(f"{out}/P1_{ci}.lean", "w").write(t)
        mods.append(f"P1_{ci}")
    dmods = [f"D{ci}" for ci in range(len(C))] + ["Ci"]
    TP = int(os.environ.get("PES_TP", "96"))          # offsets per pass-2 theorem
    thms = []
    for r in range(R):
        rm = (r - 1) % R
        ps = lst([f"p{ci}_{r}" if C[ci]['pieces'][r] else "0" for ci in range(len(C))])
        ns = lst([len(cc['pieces'][r]) for cc in C])
        os_ = lst([f"o{ci}_{r}" if C[ci]['over'][r] else "0" for ci in range(len(C))])
        ms = lst([len(cc['over'][r]) for cc in C])
        ips = lst([f"o{ci}_{rm}" if C[ci]['over'][rm] else "0" for ci in range(len(C))])
        ims = lst([len(cc['over'][rm]) for cc in C])
        assert Bk[r]['cnt'] <= 1 << d2, (r, Bk[r]['cnt'])
        Y = Y_all[r]
        css_all = []
        for tt, lst_ in enumerate(Bk[r]['rel'], start=1):
            cs = []
            for i in lst_:
                kq, kf = cpair(Y[i], Y[i + tt])
                cs += [f"ci{kq}", f"ci{kf}"]
            css_all.append(lst(cs))
        T = Bk[r]['T']
        starts = list(range(1, T + 1, TP)) or [1]
        for pi, t1 in enumerate(starts):
            last = (pi == len(starts) - 1)
            rel = "[" + ", ".join(lst(x) for x in Bk[r]['rel'][t1 - 1:t1 - 1 + TP]) + "]"
            css = "[" + ", ".join(css_all[t1 - 1:t1 - 1 + TP]) + "]"
            thms.append(f"""theorem pass2_{r}_{pi} : PES.pass2 {common} {d2} {r} {t1} {'true' if last else 'false'}
    {ps} {ns}
    {os_} {ms}
    {ips} {ims}
    {rel}
    {css} = true := by decide +kernel
""")
    for g0 in range(0, len(thms), group):
        t = hdr(dmods) + "".join(thms[g0:g0 + group]) + f"end {ns_}\n"
        open(f"{out}/P2_{g0 // group}.lean", "w").write(t)
        mods.append(f"P2_{g0 // group}")
    open(f"{out}/Top.lean", "w").write(hdr([]) + f"theorem top : PES.top {N} {B} = true := by decide +kernel\nend {ns_}\n")
    mods.append("Top")
    open(f"{out}/manifest.txt", "w").write("\n".join(mods) + "\n")
    print(N, B, w, 'S', P.S, 'chunks', len(C), 'E', sum(len(p) for cc in C for p in cc['pieces']),
          'rel', sum(len(x) for bk in Bk for x in bk['rel']), 'Tmax', max(bk['T'] for bk in Bk),
          'maxcnt', max(bk['cnt'] for bk in Bk))

main()
