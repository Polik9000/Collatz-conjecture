"""Phase 5.46: generator of the Lean kernel micro-benchmark `lean/dev/SMJ46_*.lean`.

Standard library only (plus `results/phase5.45/smj.py` for the real certificate and pair data).

    python3 results/phase5.46/gen_bench.py            # writes lean/dev/SMJ46_*.lean and results/phase5.46/expected.json
    python3 results/phase5.46/gen_bench.py --check    # only recompute and compare (no files written)

What it does
------------
1. Builds the inputs of every benchmark: kernel-generated tuple lists (sort, merge), real sort-merge-join
   certificates `S` (the field index of Phase 5.45, complete domain, sorted) and real emitted pairs
   (k0, l0, K, l1) of the Phase 5.45 join at the points (325, 340), (845, 866), (1371, 1390).
2. Computes every expected value twice: by a *literal Python transliteration* of the Lean definitions
   (same fuel, same fold order: `mirror_*`) and by independent reference code (`sorted`, `pow`, `smj.validate_S`,
   `smj.range_test`).  The two must agree, otherwise the script stops.
3. Writes the Lean files.  Each theorem is `... = true` (or a negative control `... = false`) proved by
   `decide +kernel`, i.e. checked by the Lean kernel.  No `native_decide`, no `#eval`.

The Lean files are not run here (no Lean in this environment); they run in `.github/workflows/lean-dev.yml`.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "results", "phase5.45"))
import smj  # noqa: E402

M61 = 2 ** 61 - 1
P = 1000003
U64 = 2 ** 64

# ------------------------------------------------------------------ mirrors of the Lean definitions


def lt4(x, y):
    return x < y  # Python tuple order is the lexicographic order of `lt4`


def enc(x):
    return ((x[0] * 268435456 + x[1]) * 4096 + x[2]) * 4096 + x[3]


def step(acc, v):
    return (acc * P + v) % M61


def mix(i):
    h1 = ((i + 1) * 11400714819323198485) % U64
    h2 = ((h1 ^ (h1 >> 31)) * 13787848793156543929) % U64
    return h2 ^ (h2 >> 27)


def elt(i):
    h = mix(i)
    return (h % 10, (h >> 4) % 134217728, 2 + (h >> 31) % 323, 1 + (h >> 40) % 340)


def gen(n):
    """`gen n = [elt (n-1), ..., elt 0]` (Nat.rec builds the list from the top index down)."""
    return [elt(i) for i in range(n - 1, -1, -1)]


def mirror_mrg(fuel, xs, ys):
    out = []
    i = j = 0
    for _ in range(fuel):
        if i == len(xs):
            return out + ys[j:]
        if j == len(ys):
            return out + xs[i:]
        x, y = xs[i], ys[j]
        if lt4(y, x):
            out.append(y); j += 1
        else:
            out.append(x); i += 1
    return out + xs[i:] + ys[j:]          # fuel 0: `List.append xs ys`


def mirror_mpairs(n, fuel, ls):
    out = []
    k = 0
    for _ in range(fuel):
        if len(ls) - k < 2:
            return out + ls[k:]
        out.append(mirror_mrg(n, ls[k], ls[k + 1]))
        k += 2
    return out + ls[k:]


def mirror_msort(n, lev, xs):
    ls = [[x] for x in xs]
    for _ in range(lev):
        ls = mirror_mpairs(n, n, ls)
    return ls[0] if ls else []


def mirror_hash(xs, acc=0):
    for x in xs:
        acc = step(acc, enc(x))
    return acc


def mirror_mcnt(fuel, xs, ys):
    """two-pointer count of equal keys on two descending lists; None = out of fuel"""
    i = j = acc = 0
    for _ in range(fuel):
        if i == len(xs) or j == len(ys):
            return acc
        x, y = xs[i], ys[j]
        if x == y:
            acc += 1; i += 1; j += 1
        elif y < x:
            i += 1
        else:
            j += 1
    return None


def gen_d(f, n):
    return [f * i for i in range(n - 1, -1, -1)]


def wdf(w0, wmax, l1):
    return min(w0 + l1 - 1, wmax)


def yf(N, w, c, K, l1):
    L = (N + w) - (1 + K)
    return (((c * (2 ** l1 - 1)) % 2 ** L) >> (N - (K + 1))) % 2 ** w


def rev(x, n):
    acc, y = 0, x
    for _ in range(n):
        acc, y = acc * 2 + y % 2, y // 2
    return acc


def pow_m(b, e, M, fuel=11):
    r = 1
    for _ in range(fuel):
        if e & 1:
            r = r * b % M
        b = b * b % M
        e >>= 1
    return r


def i3_odd(W):
    assert W % 2 == 1
    return (2 ** W + 1) // 3


def i3_even(W):
    assert W % 2 == 0
    return (2 ** (W + 1) + 1) // 3


def fdom(N, wmax):
    m = N + wmax - 3
    k = wmax - 1
    return m * (m + 1) // 2 - k * (k + 1) // 2


def ent0(N, w0, wmax, x):
    cls, rv, K, l1 = x
    return 2 <= K < N and 1 <= l1 <= (N + wmax) - (1 + K) and cls == wdf(w0, wmax, l1) - w0


def entF(N, w0, wmax, W, c, x):
    cls, rv, K, l1 = x
    w = wdf(w0, wmax, l1)
    return (ent0(N, w0, wmax, x) and pow(3, K) * c % 2 ** W == 1 and rv == rev(yf(N, w, c, K, l1), w))


def mirror_vloop(g, f, xs, r):
    """returns the checksum if every check passes, else None"""
    prev, acc = (0, 0, 0, 0), 0
    for x in xs:
        if not (lt4(prev, x) and g(x) and r > 0):
            return None
        acc = step(acc, f(x))
        prev, r = x, r - 1
    return acc if r == 0 else None


def mirror_tbl(N, W, i3):
    acc, c = 0, 1
    for k in range(N):
        acc += c << (W * k)
        c = c * i3 % 2 ** W
    return acc


def c_of(W, CS, k):
    return (CS >> (W * k)) % 2 ** W


def mirror_rt(N, w0, wmax, W, CS, x):
    k0, l0, K, l1 = x
    A = N - k0
    w = wdf(w0, wmax, l1)
    L = (N + w) - (1 + K)
    M = 2 ** (max(A - 1, 0) + w)
    c0, c = c_of(W, CS, k0), c_of(W, CS, K)
    u = ((c0 >> l0) % M + M - c0 % M) % M
    Y = (c * (2 ** (l1 if l1 <= L else L) - 1)) % 2 ** L
    R = (u + M - (Y << (K - k0)) % M) % M
    return R < 2 ** max(A - l0, 0)


def mirror_rloop(pred, xs):
    acc = 0
    for x in xs:
        if pred(x):
            acc = step(acc, enc(x))
    return acc


# ------------------------------------------------------------------ the benchmark plan

SORT_SIZES = [(100, 7), (1000, 10), (10000, 14)]
MERGE_SIZES = [100, 1000, 10000]
# validation domains: (N, w0, wext) with F = 106, 1078, 9016 fields (complete domains, so V1 is the real count).
# The largest literal stays below the 9,290-element list literal that lean/dev/ShapesSplit.lean elaborates under
# maxRecDepth 400000 (Phase 5.42); 10^4 literal entries were not tried, to keep the single CI run safe.
VDOM = {106: (6, 20, 5), 1078: (30, 20, 5), 9016: (114, 20, 5)}
VW = [325, 845, 1371]
RANGE = {325: (340, [100, 1000, 9000]), 845: (866, [1000]), 1371: (1390, [1000])}


def lit_list(xs, per_line=6):
    rows = []
    for k in range(0, len(xs), per_line):
        rows.append(", ".join("(%d, %d, %d, %d)" % t for t in xs[k:k + per_line]))
    return "[" + ",\n  ".join(rows) + "]"


PRELUDE = r'''set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 4000000
set_option profiler.threshold 0

namespace SMJ46

/-- An index entry: four natural numbers, compared lexicographically. -/
abbrev E := Nat × Nat × Nat × Nat

noncomputable def M61 : Nat := 2305843009213693951

/-- Strict lexicographic order on `E`. -/
noncomputable def lt4 (x y : E) : Bool :=
  Nat.blt x.1 y.1 || (Nat.beq x.1 y.1 && (Nat.blt x.2.1 y.2.1 || (Nat.beq x.2.1 y.2.1 &&
    (Nat.blt x.2.2.1 y.2.2.1 || (Nat.beq x.2.2.1 y.2.2.1 && Nat.blt x.2.2.2 y.2.2.2)))))

noncomputable def enc (x : E) : Nat :=
  Nat.add (Nat.mul (Nat.add (Nat.mul (Nat.add (Nat.mul x.1 268435456) x.2.1) 4096) x.2.2.1) 4096) x.2.2.2

/-- One step of the order-dependent checksum (polynomial hash modulo the prime `2^61 − 1`). -/
noncomputable def step (acc v : Nat) : Nat := Nat.mod (Nat.add (Nat.mul acc 1000003) v) M61

/-- `hchk xs acc t`: the checksum of `xs` (left fold of `step ∘ enc`, from `acc`) equals `t`.  Every new
accumulator is evaluated (`Nat.blt a M61`) before the tail call, so no deep chain of unevaluated terms is built. -/
noncomputable def hchk : List E → Nat → Nat → Bool :=
  List.rec (motive := fun _ => Nat → Nat → Bool) (fun acc t => Nat.beq acc t)
    (fun x _ ih acc t => let a := step acc (enc x); Nat.blt a M61 && ih a t)
'''

SORT_DEFS = r'''
/-- A 64-bit mixing function (splitmix style) of the index. -/
noncomputable def mix (i : Nat) : Nat :=
  let h1 := Nat.mod (Nat.mul (Nat.add i 1) 11400714819323198485) 18446744073709551616
  let h2 := Nat.mod (Nat.mul (Nat.xor h1 (Nat.shiftRight h1 31)) 13787848793156543929) 18446744073709551616
  Nat.xor h2 (Nat.shiftRight h2 27)

/-- Entry `i`: key ranges of a field entry (cls, rv, K, l1) at N = 325: cls < 10, rv < 2^27, K < 325, l1 ≤ 340. -/
noncomputable def elt (i : Nat) : E :=
  let h := mix i
  (Nat.mod h 10, Nat.mod (Nat.shiftRight h 4) 134217728, Nat.add 2 (Nat.mod (Nat.shiftRight h 31) 323),
    Nat.add 1 (Nat.mod (Nat.shiftRight h 40) 340))

/-- `gen n = [elt (n − 1), …, elt 0]`, computed by the kernel. -/
noncomputable def gen : Nat → List E :=
  Nat.rec (motive := fun _ => List E) List.nil (fun i ih => List.cons (elt i) ih)

/-- Stable merge of two lists, with fuel (structural recursion on the fuel). -/
noncomputable def mrg : Nat → List E → List E → List E :=
  Nat.rec (motive := fun _ => List E → List E → List E) (fun xs ys => List.append xs ys)
    (fun _ ih xs ys =>
      List.casesOn (motive := fun _ => List E) xs ys (fun x xs' =>
        List.casesOn (motive := fun _ => List E) ys (List.cons x xs') (fun y ys' =>
          cond (lt4 y x) (List.cons y (ih (List.cons x xs') ys')) (List.cons x (ih xs' (List.cons y ys'))))))

/-- Merge neighbouring runs: `[r0, r1, r2, r3, …] ↦ [r0 ⋈ r1, r2 ⋈ r3, …]`. -/
noncomputable def mpairs (n : Nat) : Nat → List (List E) → List (List E) :=
  Nat.rec (motive := fun _ => List (List E) → List (List E)) (fun ls => ls)
    (fun _ ih ls =>
      List.casesOn (motive := fun _ => List (List E)) ls List.nil (fun a rest =>
        List.casesOn (motive := fun _ => List (List E)) rest (List.cons a List.nil) (fun b rest' =>
          List.cons (mrg n a b) (ih rest'))))

noncomputable def levels (n : Nat) : Nat → List (List E) → List (List E) :=
  Nat.rec (motive := fun _ => List (List E) → List (List E)) (fun ls => ls) (fun _ ih ls => ih (mpairs n n ls))

noncomputable def sngl : List E → List (List E) :=
  List.rec (motive := fun _ => List (List E)) List.nil (fun x _ ih => List.cons (List.cons x List.nil) ih)

/-- Bottom-up merge sort with fuel: `lev` rounds of pairwise merging (`lev ≥ ⌈log₂ n⌉` sorts `n` entries). -/
noncomputable def msort (n lev : Nat) (xs : List E) : List E :=
  List.casesOn (motive := fun _ => List E) (levels n lev (sngl xs)) List.nil (fun l _ => l)
'''

MERGE_DEFS = r'''
/-- `genD f n = [f (n − 1), …, f·1, 0]`: a strictly decreasing list for `f ≥ 1`. -/
noncomputable def genD (f : Nat) : Nat → List Nat :=
  Nat.rec (motive := fun _ => List Nat) List.nil (fun i ih => List.cons (Nat.mul f i) ih)

/-- Two-pointer merge step of the join on two decreasing key lists: counts the equal keys (fuel ≥ total length). -/
noncomputable def mcnt : Nat → List Nat → List Nat → Nat → Nat → Bool :=
  Nat.rec (motive := fun _ => List Nat → List Nat → Nat → Nat → Bool) (fun _ _ _ _ => false)
    (fun _ ih xs ys acc t =>
      List.casesOn (motive := fun _ => Bool) xs (Nat.beq acc t) (fun x xs' =>
        List.casesOn (motive := fun _ => Bool) ys (Nat.beq acc t) (fun y ys' =>
          cond (Nat.beq x y)
            (let a := Nat.add acc 1; Nat.blt acc a && ih xs' ys' a t)
            (cond (Nat.blt y x) (ih xs' (List.cons y ys') acc t) (ih (List.cons x xs') ys' acc t)))))
'''

VALID_DEFS = r'''
/-- Width of the field `(K, l1)`: `min (w0 + l1 − 1) wmax` (Phase 5.45, adaptive width). -/
noncomputable def wdf (w0 wmax l1 : Nat) : Nat :=
  cond (Nat.ble (Nat.sub (Nat.add w0 l1) 1) wmax) (Nat.sub (Nat.add w0 l1) 1) wmax

/-- The field value of Join3.lean / smj.py: bits `[N − K − 1, N − K − 1 + w)` of `c (2^l1 − 1) mod 2^L`. -/
noncomputable def yf (N w c K l1 : Nat) : Nat :=
  Nat.mod (Nat.shiftRight (Nat.mod (Nat.mul c (Nat.sub (Nat.pow 2 l1) 1))
      (Nat.pow 2 (Nat.sub (Nat.add N w) (Nat.add 1 K)))) (Nat.sub N (Nat.add K 1))) (Nat.pow 2 w)

noncomputable def revAux : Nat → Nat → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat → Nat) (fun acc _ => acc)
    (fun _ ih acc y => ih (Nat.add (Nat.mul acc 2) (Nat.mod y 2)) (Nat.div y 2))

/-- Bit reversal of `x` on `n` bits. -/
noncomputable def rev (x n : Nat) : Nat := revAux n 0 x

noncomputable def pmAux (M : Nat) : Nat → Nat → Nat → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat → Nat → Nat) (fun _ _ r => r)
    (fun _ ih b e r => ih (Nat.mod (Nat.mul b b) M) (Nat.shiftRight e 1)
      (cond (Nat.beq (Nat.land e 1) 1) (Nat.mod (Nat.mul r b) M) r))

/-- `b ^ e mod M` by square and multiply, 11 rounds (`e < 2^11`). -/
noncomputable def powM (b e M : Nat) : Nat := pmAux M 11 b e 1

/-- `3⁻¹ mod 2^W` for odd `W`. -/
noncomputable def I3 (W : Nat) : Nat := Nat.div (Nat.add (Nat.pow 2 W) 1) 3

/-- Closed form of the domain size `Σ_{K=2}^{N−1} Lmax(K)`, `Lmax(K) = N + wmax − 1 − K`. -/
noncomputable def fdom (N wmax : Nat) : Nat :=
  Nat.sub (Nat.div (Nat.mul (Nat.sub (Nat.add N wmax) 3) (Nat.sub (Nat.add N wmax) 2)) 2)
    (Nat.div (Nat.mul (Nat.sub wmax 1) wmax) 2)

/-- V3 without payload: domain `2 ≤ K < N`, `1 ≤ l1 ≤ Lmax(K)`, and the width class. -/
noncomputable def ent0 (N w0 wmax : Nat) (x : E) : Bool :=
  Nat.ble 2 x.2.2.1 && Nat.blt x.2.2.1 N && Nat.ble 1 x.2.2.2 &&
    Nat.ble x.2.2.2 (Nat.sub (Nat.add N wmax) (Nat.add 1 x.2.2.1)) &&
    Nat.beq x.1 (Nat.sub (wdf w0 wmax x.2.2.2) w0)

/-- Full V3 with payload `c`: domain, class, `3^K c ≡ 1 (mod 2^W)`, and the bit-reversed field value. -/
noncomputable def entF (N w0 wmax W c : Nat) (x : E) : Bool :=
  ent0 N w0 wmax x &&
    Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 x.2.2.1) c) (Nat.pow 2 W)) 1 &&
    Nat.beq x.2.1 (rev (yf N (wdf w0 wmax x.2.2.2) c x.2.2.1 x.2.2.2) (wdf w0 wmax x.2.2.2))

/-- V1 (count `r`), V2 (strictly increasing from `prev`) and V3 (`g`), with a checksum of `f` over the entries. -/
noncomputable def vloop (g : E → Bool) (f : E → Nat) : List E → E → Nat → Nat → Nat → Bool :=
  List.rec (motive := fun _ => E → Nat → Nat → Nat → Bool)
    (fun _ r acc t => Nat.beq r 0 && Nat.beq acc t)
    (fun x _ ih prev r acc t =>
      let a := step acc (f x)
      lt4 prev x && g x && Nat.blt 0 r && Nat.blt a M61 && ih x (Nat.sub r 1) a t)

/-- Pigeonhole part only (V1, V2, V3 without payload); checksum of the entries. -/
noncomputable def v0 (N w0 wmax : Nat) (xs : List E) (t : Nat) : Bool :=
  vloop (fun x => ent0 N w0 wmax x) (fun x => enc x) xs (0, 0, 0, 0) (fdom N wmax) 0 t

/-- Full validation, payload `c_K = 3^{−K} mod 2^W` by square and multiply; checksum of the payloads. -/
noncomputable def vP (N w0 wmax W : Nat) (xs : List E) (t : Nat) : Bool :=
  Nat.beq (Nat.mod (Nat.mul 3 (I3 W)) (Nat.pow 2 W)) 1 &&
    vloop (fun x => entF N w0 wmax W (powM (I3 W) x.2.2.1 (Nat.pow 2 W)) x)
      (fun x => powM (I3 W) x.2.2.1 (Nat.pow 2 W)) xs (0, 0, 0, 0) (fdom N wmax) 0 t

/-- Full validation, payload by one big power `(3^{−1})^K mod 2^W` (one GMP operation, large intermediate). -/
noncomputable def vG (N w0 wmax W : Nat) (xs : List E) (t : Nat) : Bool :=
  Nat.beq (Nat.mod (Nat.mul 3 (I3 W)) (Nat.pow 2 W)) 1 &&
    vloop (fun x => entF N w0 wmax W (Nat.mod (Nat.pow (I3 W) x.2.2.1) (Nat.pow 2 W)) x)
      (fun x => Nat.mod (Nat.pow (I3 W) x.2.2.1) (Nat.pow 2 W)) xs (0, 0, 0, 0) (fdom N wmax) 0 t
'''

RANGE_DEFS = r'''
/-- Width of the field `(K, l1)`: `min (w0 + l1 − 1) wmax`. -/
noncomputable def wdf (w0 wmax l1 : Nat) : Nat :=
  cond (Nat.ble (Nat.sub (Nat.add w0 l1) 1) wmax) (Nat.sub (Nat.add w0 l1) 1) wmax

/-- `3⁻¹ mod 2^W` for even `W`. -/
noncomputable def I3e (W : Nat) : Nat := Nat.div (Nat.add (Nat.pow 2 (Nat.add W 1)) 1) 3

noncomputable def tblAux (W i3 : Nat) : Nat → Nat → Nat → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat → Nat → Nat) (fun _ _ acc => acc)
    (fun _ ih k c acc =>
      let acc' := Nat.add acc (Nat.shiftLeft c (Nat.mul W k))
      let c' := Nat.mod (Nat.mul c i3) (Nat.pow 2 W)
      cond (Nat.blt acc' (Nat.add acc' 1) && Nat.blt c' (Nat.add c' 1)) (ih (Nat.add k 1) c' acc') 0)

/-- Packed table `Σ_{k<N} c_k 2^{W k}`, `c_k = 3^{−k} mod 2^W` (as `cOf` in Join3.lean). -/
noncomputable def tbl (N W i3 : Nat) : Nat := tblAux W i3 N 0 1 0

noncomputable def cOf (W CS k : Nat) : Nat := Nat.mod (Nat.shiftRight CS (Nat.mul W k)) (Nat.pow 2 W)

/-- Range test of Phase 5.45 (Lemma R) for the pair `(k0, l0, K, l1)`:
`R = (u − 2^{k1} Y′) mod 2^{P+w}` must be `< 2^{max(A − l0, 0)}`. -/
noncomputable def rt (N w0 wmax W CS : Nat) (x : E) : Bool :=
  let A := Nat.sub N x.1
  let w := wdf w0 wmax x.2.2.2
  let L := Nat.sub (Nat.add N w) (Nat.add 1 x.2.2.1)
  let M := Nat.pow 2 (Nat.add (Nat.sub A 1) w)
  let c0 := cOf W CS x.1
  let c := cOf W CS x.2.2.1
  let u := Nat.mod (Nat.sub (Nat.add (Nat.mod (Nat.shiftRight c0 x.2.1) M) M) (Nat.mod c0 M)) M
  let Y := Nat.mod (Nat.mul c (Nat.sub (Nat.pow 2 (cond (Nat.ble x.2.2.2 L) x.2.2.2 L)) 1)) (Nat.pow 2 L)
  let R := Nat.mod (Nat.sub (Nat.add u M) (Nat.mod (Nat.shiftLeft Y (Nat.sub x.2.2.1 x.1)) M)) M
  Nat.blt R (Nat.pow 2 (Nat.sub A x.2.1))

/-- Range test over a pair list; checksum over the pairs that pass; count `r` of the pairs. -/
noncomputable def rloop (p : E → Bool) : List E → Nat → Nat → Nat → Bool :=
  List.rec (motive := fun _ => Nat → Nat → Nat → Bool) (fun r acc t => Nat.beq r 0 && Nat.beq acc t)
    (fun x _ ih r acc t =>
      let a := cond (p x) (step acc (enc x)) acc
      Nat.blt 0 r && Nat.blt a M61 && ih (Nat.sub r 1) a t)

noncomputable def rrun (N w0 wmax W : Nat) (xs : List E) (n t : Nat) : Bool :=
  Nat.beq (Nat.mod (Nat.mul 3 (I3e W)) (Nat.pow 2 W)) 1 &&
    rloop (rt N w0 wmax W (tbl N W (I3e W))) xs n 0 t

/-- Setup alone: the packed table, checked by its residue modulo `2^61 − 1`. -/
noncomputable def tset (N W : Nat) (t : Nat) : Bool :=
  Nat.beq (Nat.mod (Nat.mul 3 (I3e W)) (Nat.pow 2 W)) 1 && Nat.beq (Nat.mod (tbl N W (I3e W)) M61) t
'''

HEADER = '''/-! Phase 5.46 kernel micro-benchmark, part {part} (generated by `results/phase5.46/gen_bench.py`; do not edit).

{desc}

Every theorem below is proved by `decide +kernel`: the Lean kernel evaluates the Boolean check.  Each
check compares an exact result (an order-dependent checksum modulo 2^61 − 1, a count, or `true` for a
complete validation) with the value computed independently in Python; the `_neg` theorems are negative
controls that must evaluate to `false`.  `#print axioms` after each theorem names it in the log.
Timing: `set_option profiler true in` prints the elaboration and kernel time of each theorem (threshold 0);
`lean-dev.yml` adds the wall clock of the whole file. -/
'''


def thm(name, prop):
    return ("set_option profiler true in\ntheorem %s : %s := by\n  decide +kernel\n\n#print axioms %s\n" %
            (name, prop, name))


def litdef(name, xs):
    return "set_option profiler true in\nnoncomputable def %s : List E :=\n  %s\n" % (name, lit_list(xs))


def build():
    exp = {"files": {}, "theorems": []}
    files = {}

    def add(fname, name, prop, kind, **meta):
        exp["theorems"].append(dict(file=fname, name=name, kind=kind, prop=prop if len(prop) < 200 else None, **meta))
        return thm(name, prop)

    # ---------------- 0: import / start-up baseline
    f = "SMJ46_0Import.lean"
    body = add(f, "imp_base", "Nat.beq 1 1 = true", "baseline: start-up, Init only")
    files[f] = (HEADER.format(part=0, desc="Start-up baseline: no import beyond `Init`, one trivial kernel check.")
                + PRELUDE + "\n" + body + "\nend SMJ46\n")

    # ---------------- 1: generation + checksum baselines, 2: sort
    gen_body, sort_body = [], []
    for n, lev in SORT_SIZES:
        xs = gen(n)
        h_gen = mirror_hash(xs)
        srt = mirror_msort(n, lev, xs)
        assert srt == sorted(xs), "merge sort mirror differs from sorted()"
        h_srt = mirror_hash(srt)
        assert h_srt != h_gen
        gen_body.append(add("SMJ46_1Gen.lean", "gen_%d" % n, "hchk (gen %d) 0 %d = true" % (n, h_gen),
                            "baseline: generate n entries + checksum", n=n, expected=h_gen))
        sort_body.append(add("SMJ46_2Sort.lean", "sort_%d" % n, "hchk (msort %d %d (gen %d)) 0 %d = true" % (n, lev, n, h_srt),
                             "sort: generate + merge sort + checksum of sorted list", n=n, lev=lev, expected=h_srt))
        if n == 100:
            bad = mirror_msort(n, lev - 1, xs)
            assert mirror_hash(bad) != h_srt and bad != sorted(xs)
            sort_body.append(add("SMJ46_2Sort.lean", "sort_100_neg_hash",
                                 "hchk (msort 100 7 (gen 100)) 0 %d = false" % ((h_srt + 1) % M61),
                                 "negative control: wrong checksum", n=n))
            sort_body.append(add("SMJ46_2Sort.lean", "sort_100_neg_lev",
                                 "hchk (msort 100 6 (gen 100)) 0 %d = false" % h_srt,
                                 "negative control: one merge level too few (list not sorted)", n=n))
    files["SMJ46_1Gen.lean"] = (HEADER.format(part=1, desc="Baseline for the sort: generate n entries "
                                "(cls, rv, K, l1) in the kernel and take their checksum, no sort.") + PRELUDE + SORT_DEFS +
                                "\n" + "\n".join(gen_body) + "\nend SMJ46\n")
    files["SMJ46_2Sort.lean"] = (HEADER.format(part=2, desc="(a) Structural (fuel-based) bottom-up merge sort of n "
                                 "4-tuples generated in the kernel; checksum of the sorted list.  Sort cost = this - "
                                 "SMJ46_1Gen.") + PRELUDE + SORT_DEFS + "\n" + "\n".join(sort_body) + "\nend SMJ46\n")

    # ---------------- 3: merge step
    mb = []
    for n in MERGE_SIZES:
        xs, ys = gen_d(2, n), gen_d(3, n)
        cnt = mirror_mcnt(2 * n, xs, ys)
        assert cnt == len(set(xs) & set(ys)) == (2 * (n - 1)) // 6 + 1
        mb.append(add("SMJ46_3Merge.lean", "merge_%d" % n, "mcnt %d (genD 2 %d) (genD 3 %d) 0 %d = true" % (2 * n, n, n, cnt),
                      "merge: two-pointer join step over 2 x n keys", n=n, expected=cnt))
        if n == 100:
            mb.append(add("SMJ46_3Merge.lean", "merge_100_neg", "mcnt 200 (genD 2 100) (genD 3 100) 0 %d = false" % (cnt + 1),
                          "negative control: wrong count", n=n))
    files["SMJ46_3Merge.lean"] = (HEADER.format(part=3, desc="(c) Two-pointer merge step of the join on two sorted "
                                  "key lists of length n (keys 2i and 3j, generated in the kernel).") + PRELUDE +
                                  MERGE_DEFS + "\n" + "\n".join(mb) + "\nend SMJ46\n")

    # ---------------- 4-6: validation with inverse payload
    vfiles = [("SMJ46_4Valid106.lean", 106, [("v0", 845), ("vP", 845), ("vG", 845)], True),
              ("SMJ46_5Valid1078a.lean", 1078, [("v0", 845), ("vP", 845), ("vG", 845)], False),
              ("SMJ46_5Valid1078b.lean", 1078, [("vP", 325), ("vG", 325), ("vP", 1371), ("vG", 1371)], False),
              ("SMJ46_6Valid9016.lean", 9016, [("v0", 845), ("vP", 845), ("vG", 845)], False)]
    for fname, F, runs, neg in vfiles:
        N, w0, wext = VDOM[F]
        wmax = w0 + wext
        p = smj.Params(N, N + w0 - 3, wext)
        assert p.nfields() == F == fdom(N, wmax)
        S = smj.build_S(p)
        assert smj.validate_S(p, S)
        cert = [e[:4] for e in S]
        assert len(cert) == F
        body = [litdef("cert", cert)]
        if neg:
            bad = list(cert)
            k = len(bad) // 2
            cls, rv, K, l1 = bad[k]
            bad[k] = (cls, rv ^ 1, K, l1)       # one wrong field value, order and count intact
            assert all(bad[i] < bad[i + 1] for i in range(len(bad) - 1))
            body.append(litdef("certBad", bad))
        for var, W in runs:
            i3 = i3_odd(W)
            assert 3 * i3 % 2 ** W == 1
            if var == "v0":
                t = mirror_vloop(lambda x: ent0(N, w0, wmax, x), enc, cert, F)
                assert t == mirror_hash(cert)
            else:
                t = mirror_vloop(lambda x: entF(N, w0, wmax, W, pow_m(i3, x[2], 2 ** W), x),
                                 lambda x: pow_m(i3, x[2], 2 ** W), cert, F)
                assert t is not None
                ref = 0
                for x in cert:
                    ref = step(ref, pow(3, -x[2], 2 ** W))
                assert t == ref
            name = "%s_%d_W%d" % (var, F, W)
            prop = ("v0 %d %d %d cert %d = true" % (N, w0, wmax, t) if var == "v0" else
                    "%s %d %d %d %d cert %d = true" % (var, N, w0, wmax, W, t))
            body.append(add(fname, name, prop, "validation " + var, n=F, N=N, w0=w0, wext=wext, W=W, expected=t))
            if neg and var == "vP":
                assert mirror_vloop(lambda x: entF(N, w0, wmax, W, pow_m(i3, x[2], 2 ** W), x),
                                    lambda x: pow_m(i3, x[2], 2 ** W), bad, F) is None
                body.append(add(fname, "vP_%d_W%d_neg" % (F, W), "vP %d %d %d %d certBad %d = false" % (N, w0, wmax, W, t),
                                "negative control: one wrong field value", n=F, W=W))
        desc = ("(b) Pigeonhole validation (V1 count against the closed form, V2 strict order, V3 entry) of the "
                "complete field index S of Phase 5.45 for N = %d, w0 = %d, wext = %d (F = %d entries, a literal "
                "certificate built by `smj.build_S`).  `v0` = V1+V2+V3 without payload; `vP` / `vG` = full V3 with the "
                "payload c_K = 3^(-K) mod 2^W computed per entry by square-and-multiply / by one big power, "
                "3^K c = 1 mod 2^W checked, the bit-reversed field value recomputed.  W = operand size in bits."
                % (N, w0, wext, F))
        files[fname] = (HEADER.format(part=fname[6:-5], desc=desc) + PRELUDE + VALID_DEFS + "\n" + "\n".join(body) +
                        "\nend SMJ46\n")

    # ---------------- 7-8: range test
    rbodies = {"SMJ46_7Range325a.lean": [], "SMJ46_7Range325b.lean": [], "SMJ46_8Range845_1371.lean": []}
    rinfo = {}
    for N, (B, sizes) in RANGE.items():
        p = smj.Params(N, B, 0)
        S, R = smj.build_S(p), smj.build_R2(p)
        pairs = sorted(smj.merge_join(p, S, R))
        W = p.W
        assert W % 2 == 0
        i3 = i3_even(W)
        assert i3 == p.i3
        CS = mirror_tbl(N, W, i3)
        assert all(c_of(W, CS, k) == p.cs[k] for k in range(N))
        passing = [q for q in pairs if smj.range_test(p, *q)]
        failing = [q for q in pairs if not smj.range_test(p, *q)]
        rinfo[N] = dict(B=B, W=W, pairs=len(pairs), passing=len(passing))
        fname = "SMJ46_7Range325a.lean" if N == 325 else "SMJ46_8Range845_1371.lean"
        rbodies[fname].append(add(fname, "tbl_%d" % N, "tset %d %d %d = true" % (N, W, CS % M61),
                        "setup: packed table of c_k, k < N", N=N, W=W, expected=CS % M61))
        for n in sizes:
            fname = "SMJ46_7Range325b.lean" if n > 1000 else fname
            body = rbodies[fname]
            m = n - len(passing)
            stride = len(failing) / m
            sub = sorted(passing + [failing[int(i * stride)] for i in range(m)])
            assert len(sub) == n == len(set(sub))
            pred = lambda x, N=N, W=W, CS=CS: mirror_rt(N, p.w0, p.wmax, W, CS, x)  # noqa: E731
            for q in sub:
                assert pred(q) == smj.range_test(p, *q)
            t = mirror_rloop(pred, sub)
            assert t == mirror_hash([q for q in sub if q in set(passing)])
            body.append(litdef("pairs%d_%d" % (N, n), sub))
            body.append(add(fname, "range_%d_%d" % (N, n), "rrun %d %d %d %d pairs%d_%d %d %d = true" %
                            (N, p.w0, p.wmax, W, N, n, n, t), "range test over n pairs (incl. table setup)",
                            N=N, W=W, n=n, passing=len(passing), expected=t))
            if N == 325 and n == 100:
                body.append(add(fname, "range_325_100_neg", "rrun %d %d %d %d pairs325_100 100 %d = false" %
                                (N, p.w0, p.wmax, W, (t + 1) % M61), "negative control: wrong checksum", N=N, n=n))
    for fname, body in rbodies.items():
        pts = ", ".join("N = %d (B = %d, W = %d bits: %d emitted pairs after K > k0, %d pass the range test)" %
                        (N, v["B"], v["W"], v["pairs"], v["passing"]) for N, v in rinfo.items()
                        if (N == 325) == fname.startswith("SMJ46_7"))
        desc = ("(c) Range test (Lemma R of Phase 5.45) on real emitted pairs (k0, l0, K, l1) of the join with "
                "wext = 0 at %s.  Each list holds all passing pairs and evenly spaced non-passing ones; the checksum "
                "is over the passing pairs.  `tbl_N` = setup alone (the packed table of c_k)." % pts)
        files[fname] = (HEADER.format(part=fname[6:-5], desc=desc) + PRELUDE + RANGE_DEFS + "\n" + "\n".join(body) +
                        "\nend SMJ46\n")
    exp["range_points"] = rinfo
    for fname, txt in files.items():
        exp["files"][fname] = dict(bytes=len(txt.encode()))
    return files, exp


FORBIDDEN = ["sorry", "native_decide", "ofReduceBool", "implemented_by", "unsafe", "extern", "skipKernelTC",
             "run_cmd", "addDecl"]


def main():
    files, exp = build()
    import re
    pat = re.compile(r"\bsorry\b|native_decide|ofReduceBool|implemented_by|^\s*(private\s+|noncomputable\s+)?axiom\b|"
                     r"\bunsafe\b|\bextern\b|skipKernelTC|\brun_cmd\b|\baddDecl", re.M)
    for fname, txt in files.items():
        assert not pat.search(txt), (fname, "forbidden construct (lean-dev.yml grep)")
    if "--check" in sys.argv:
        old = json.load(open(os.path.join(HERE, "expected.json")))
        assert old["theorems"] == exp["theorems"], "expected.json is out of date"
        for fname, txt in files.items():
            assert open(os.path.join(ROOT, "lean", "dev", fname)).read() == txt, fname + " is out of date"
        print("gen_bench --check: %d files, %d theorems reproduced" % (len(files), len(exp["theorems"])))
        return
    for fname, txt in files.items():
        with open(os.path.join(ROOT, "lean", "dev", fname), "w") as fh:
            fh.write(txt)
    with open(os.path.join(HERE, "expected.json"), "w") as fh:
        json.dump(exp, fh, indent=1)
    print("wrote %d Lean files, %d theorems" % (len(files), len(exp["theorems"])))


if __name__ == "__main__":
    main()
