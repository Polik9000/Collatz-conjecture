"""Emit Lean modules for AllTriples N B via MCycles.Join3 (packed join) from genjoin.gen output."""
import sys, os, time
from genjoin import gen, fB, bL

PIECE = 16384

def hexlist(x, ind='    '):
    ps = []
    while True:
        ps.append(x % 2**PIECE); x >>= PIECE
        if x == 0: break
    lines = []
    for p in ps:
        lines.append(ind + '0x' + format(p, 'x'))
    return '[\n' + ',\n'.join(lines) + ']'

def i3e(W): return '((2 ^ (%d + 1) + 1) / 3)' % W
def c0e(W, k): return '(Collatz.TwoRise.powMod (2 ^ %d) 64 %s %d 1)' % (W, i3e(W), k)

HEADER = """import MCycles.Join3

set_option Elab.async false
set_option maxRecDepth 100000
"""

GROUP = 32

def grouped(name, tag, x):
    """`def name : Nat` for x, in two levels: groups of GROUP pieces (`pk`), then the groups
    (`pkG`). A flat `pk` over n pieces makes the kernel build n partial sums of up to n pieces
    each (quadratic memory: about 2 GB for the 1,350 pieces of YS at N = 1371, run 48181952781)."""
    ps = []
    while True:
        ps.append(x % 2**PIECE); x >>= PIECE
        if x == 0: break
    gs = [ps[i:i + GROUP] for i in range(0, len(ps), GROUP)]
    out = []
    for j, g in enumerate(gs):
        out.append(f"def {name}_{j} : Nat := pk{tag} [\n" + ',\n'.join('    0x' + format(p, 'x') for p in g) + ']\n')
    out.append(f"def {name} : Nat := pkG{tag} [" + ', '.join(f'{name}_{j}' for j in range(len(gs))) + ']\n')
    return '\n'.join(out)

def data_text(N, B, r, tag):
    return (f"""
namespace MCycles.Join3

/-- Little-endian pieces of {PIECE} bits. -/
def pk{tag} : List Nat → Nat :=
  List.rec (motive := fun _ => Nat) 0 (fun p _ ih => Nat.add p (Nat.shiftLeft ih {PIECE}))

/-- Little-endian groups of {GROUP} pieces ({GROUP * PIECE} bits). -/
def pkG{tag} : List Nat → Nat :=
  List.rec (motive := fun _ => Nat) 0 (fun p _ ih => Nat.add p (Nat.shiftLeft ih {GROUP * PIECE}))

/-! The packed fields for `N = {N}`, `w = {r['w']}`: `ys{tag}`. -/

{grouped('ys' + tag, tag, r['YS'])}
/-! `3^(-K) mod 2^{r['W']}` for `K = 0, …, {N}` ({r['W']} bits each): `cs{tag}`. -/

{grouped('cs' + tag, tag, r['CS'])}
end MCycles.Join3
""")

def y_text(N, B, r, tag, parts=4):
    W, w = r['W'], r['w']
    Ks = list(range(2, N))
    if not Ks:
        return ''
    step = (len(Ks) + parts - 1) // parts
    out = ['\nnamespace MCycles.Join3\n']
    names = []
    for j in range(0, len(Ks), step):
        K = Ks[j]; cnt = min(step, len(Ks) - j)
        nm = f'yr{tag}_{j // step}'
        out.append(f"""theorem {nm} : YRange {N} {w} {W} ys{tag} {K} {K + cnt} :=
  yOK_sound (N := {N}) (w := {w}) (W := {W}) (YS := ys{tag}) (K := {K}) (cnt := {cnt}) (i3 := {i3e(W)}) (c := {c0e(W, K - 1)}) (by decide +kernel)
""")
        names.append((nm, K, K + cnt))
    acc = names[0][0]; lo = names[0][1]
    for nm, a, b in names[1:]:
        acc = f'({acc}).trans {nm}'
    out.append(f"""theorem yr{tag} : YRange {N} {w} {W} ys{tag} 2 {N} := {acc}
""")
    out.append('\nend MCycles.Join3\n')
    return '\n'.join(out)

def lst(certs):
    return '[' + ', '.join('[' + ', '.join(map(str, ks)) + ']' for ks in certs) + ']'

def chunks_for(N, r, budget):
    """split l0 ranges of each k0 into chunks with sum of suffix fields <= budget"""
    w = r['w']; res = []
    for k0, (c0, certs, hi) in sorted(r['out'].items()):
        n = fB(N, w, N) - fB(N, w, k0 + 1)
        per = max(1, budget // max(1, n))
        l = 1
        while l < hi:
            cnt = min(per, hi - l)
            res.append((k0, l, cnt))
            l += cnt
    return res

def chunk_text(N, B, r, tag, items, E1=16):
    W, w = r['W'], r['w']
    out = ['\nnamespace MCycles.Join3\n', 'open Collatz.ThreeRise\n']
    for (k0, l, cnt) in items:
        c0, certs, hi = r['out'][k0]
        cs = certs[l - 1:l - 1 + cnt]
        out.append(f"""theorem ch{tag}_{k0}_{l} : chunkOK {N} {B} {E1} {W} {w} {i3e(W)} ys{tag} cs{tag} {k0}
    {c0e(W, k0)} {l}
    {lst(cs)} = true := by
  decide +kernel

theorem lr{tag}_{k0}_{l} : LRange3 {N} {B} {k0} {l} {l + cnt} :=
  chunk_sound ch{tag}_{k0}_{l} (yr{tag}.mono (by decide) le_rfl)
""")
    out.append('\nend MCycles.Join3\n')
    return '\n'.join(out)

def assemble_text(N, B, r, tag, allchunks, E1=16):
    W, w = r['W'], r['w']
    out = ['\nnamespace MCycles.Join3\n', 'open Collatz.ThreeRise\n']
    byk = {}
    for (k0, l, cnt) in allchunks: byk.setdefault(k0, []).append((l, cnt))
    prev = None
    for k0 in range(1, N):
        c0, certs, hi = r['out'][k0]
        ps = byk[k0]
        acc = f'lr{tag}_{k0}_{ps[0][0]}'
        for (l, cnt) in ps[1:]:
            acc = f'({acc}).trans lr{tag}_{k0}_{l}'
        out.append(f"""theorem tc{tag}_{k0} : TripleCond {N} {B} {k0} :=
  tripleCond_of_lRange (W := {W}) (c0 := {c0e(W, k0)}) (by decide +kernel)
    ({acc})
""")
        if prev is None:
            out.append(f'theorem rt{tag}_{k0} : RangeCond3 {N} {B} 1 {k0 + 1} := rangeCond3_single tc{tag}_{k0}\n')
        else:
            out.append(f'theorem rt{tag}_{k0} : RangeCond3 {N} {B} 1 {k0 + 1} :=\n  (rt{tag}_{prev}).trans (rangeCond3_single tc{tag}_{k0})\n')
        prev = k0
    out.append(f"""theorem rtN{tag} : RangeCond3 {N} {B} {N} {N + 1} :=
  rangeOK3_sound (N := {N}) (B := {B}) (E1 := {E1}) (W := {W}) (i3 := {i3e(W)}) (k := {N})
    (c0 := {c0e(W, N - 1)}) (cnt := 1) (by decide +kernel)

/-- **The three-rise bound `B3({N}) ≤ {B}`**, checked by the packed join. -/
theorem allTriples_{N}_{B} : AllTriples {N} {B} :=
  allTriples_of_range ((rt{tag}_{N - 1}).trans rtN{tag})
""")
    out.append('\nend MCycles.Join3\n')
    return '\n'.join(out)

def single_file(N, B, budget, path, extra=''):
    t = time.time()
    r = gen(N, B, run_tok=True)
    ch = chunks_for(N, r, budget)
    txt = HEADER + data_text(N, B, r, f'{N}') + y_text(N, B, r, f'{N}') + chunk_text(N, B, r, f'{N}', ch) + \
        assemble_text(N, B, r, f'{N}', ch) + extra
    open(path, 'w').write(txt)
    print('wrote', path, len(txt), 'bytes', len(ch), 'chunks', round(time.time() - t, 1), 's')

if __name__ == '__main__':
    N, B, budget, path = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
    single_file(N, B, budget, path, extra=f'\n#print axioms MCycles.Join3.allTriples_{N}_{B}\n')
