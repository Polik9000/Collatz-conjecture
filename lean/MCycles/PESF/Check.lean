import MCycles.Join3

/-!
# PESF: the packed sort join in a provable form (T0006)

Same architecture as the PES prototype (T0002): pass 1 per chunk of first rises `k` generates all
entries, sorts them (bitonic network on packed slots) and checks that the sorted array is the
concatenation of certified pieces, one per value bucket; pass 2 per bucket concatenates the pieces of
all chunks plus overlaps (prefixes of the next bucket), sorts, and inspects all pairs at offsets
`t ≤ T` (no close pair beyond `T`, checked).  Differences to PES, all for the proof:

* entries are computed one by one by the exact formulas of Join3 (`hqE`, `yfE`, the windows of
  `hq`/`yf` widened by `e` bits), so the necessary condition is Join3's `key` (and its widened form);
* a candidate pair is refuted by Marshall's `tOK` (proved sound), the side branch `k₁ ≥ A` by
  Marshall's `k1Loop`, exactly as in Join3's `qCore`;
* the compare-exchange is only trusted to *permute* slots (any mask); sortedness is checked.

Slot (`S` bits, low to high): `ℓ` (`LB`) | `k` (`KB`) | field bit | strict bit (loose query `00`, field `01`,
strict query `10`, pad `11`) |
value `V` (`w + e + 1` bits; the top bit only for the wrapped overlap of the last bucket) | guard.
`TB = LB + KB + 2`, `S = TB + w + e + 2`.
-/

namespace MCycles.PESF

open Collatz.TwoRise Collatz.ThreeRise MCycles.Join3

/-! ## Entries -/

/-- Query value of `(k₀, ℓ₀)`, `A = N − k₀`: bits `[A − 1 − e, A − 1 + w)` (zero fill) of
`u = ((c₀ ≫ ℓ₀) − c₀) mod 2^{A−1+w}`; its top `w` bits are Join3's `hq`. -/
def hqE (w e A c0 l0 : Nat) : Nat :=
  Nat.shiftRight (Nat.shiftLeft (Nat.mod (Nat.sub (Nat.add (Nat.pow 2 (Nat.add (Nat.sub A 1) w))
      (Nat.mod (Nat.shiftRight c0 l0) (Nat.pow 2 (Nat.add (Nat.sub A 1) w))))
      (Nat.mod c0 (Nat.pow 2 (Nat.add (Nat.sub A 1) w)))) (Nat.pow 2 (Nat.add (Nat.sub A 1) w))) e)
    (Nat.sub A 1)

/-- Field value of `(K, ℓ₁)`: bits `[N − K − 1 − e, N − K − 1 + w)` (zero fill) of
`c (2^{ℓ₁} − 1) mod 2^{L}`, `L = N + w − 1 − K`; its top `w` bits are Join3's `yf`. -/
def yfE (N w e c K l1 : Nat) : Nat :=
  Nat.shiftRight (Nat.shiftLeft (Nat.mod (Nat.mul c (Nat.sub (Nat.pow 2 l1) 1)) (Nat.pow 2 (bL N w K))) e)
    (Nat.sub (Nat.sub N K) 1)

/-- Query slot: loose queries (`ℓ₀ ≤ e`) carry the lower end `((hq − 1) mod 2^w) 2^e` of their
interval of fields and tag `00`; strict ones carry `hqE` and tag `10` (bits `TB − 1, TB − 2`). -/
def qSlot (LB KB w e V k0 l0 : Nat) : Nat :=
  cond (Nat.ble l0 e)
    (Nat.add (Nat.shiftLeft (Nat.shiftLeft (Nat.mod (Nat.sub (Nat.add (Nat.shiftRight V e) (Nat.pow 2 w)) 1)
        (Nat.pow 2 w)) e) (Nat.add (Nat.add LB KB) 2)) (Nat.add (Nat.shiftLeft k0 LB) l0))
    (Nat.add (Nat.shiftLeft V (Nat.add (Nat.add LB KB) 2))
      (Nat.add (Nat.pow 2 (Nat.add (Nat.add LB KB) 1)) (Nat.add (Nat.shiftLeft k0 LB) l0)))

/-- Field slot: tag `01`. -/
def fSlot (LB KB V K : Nat) : Nat :=
  Nat.add (Nat.shiftLeft V (Nat.add (Nat.add LB KB) 2)) (Nat.add (Nat.pow 2 (Nat.add LB KB)) (Nat.shiftLeft K LB))

/-- Entry `j` of the block of `k` (`c = 3^{−k}`): queries `ℓ₀ = j + 1 ≤ nq`, then fields
`ℓ₁ = j + 1 − nq ≤ nf`, then the pad `P`. -/
def entK (N w e LB KB c k A nq nf P j : Nat) : Nat :=
  cond (Nat.blt j nq) (qSlot LB KB w e (hqE w e A c (Nat.add j 1)) k (Nat.add j 1))
    (cond (Nat.blt j (Nat.add nq nf)) (fSlot LB KB (yfE N w e c k (Nat.sub (Nat.add j 1) nq)) k) P)

/-! ## Packed arrays -/

def slotK (S X i : Nat) : Nat := Nat.mod (Nat.shiftRight X (Nat.mul S i)) (Nat.pow 2 S)

/-- `Σ_{i<n} 2^{S i}` -/
def onesK (S n : Nat) : Nat := Nat.div (Nat.sub (Nat.pow 2 (Nat.mul S n)) 1) (Nat.sub (Nat.pow 2 S) 1)

/-- `2^d` slots, slot `j` = `g (lo + j)`. -/
def build (S : Nat) (g : Nat → Nat) : Nat → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat) g
    (fun d ih lo => Nat.lor (ih lo) (Nat.shiftLeft (ih (Nat.add lo (Nat.pow 2 d))) (Nat.mul S (Nat.pow 2 d))))

/-- `cnt` groups of `2^g` slots, slot `j` = `F (lo + j)`. -/
def grpCat (S g : Nat) (F : Nat → Nat) : Nat → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat) (fun _ => 0)
    (fun _ ih lo => Nat.lor (build S F g lo)
      (Nat.shiftLeft (ih (Nat.add lo (Nat.pow 2 g))) (Nat.mul S (Nat.pow 2 g))))

/-- Concatenation of pieces `ps` with slot counts `ns`: (value, total count, every piece fits). -/
def catL (S : Nat) : List Nat → List Nat → Nat × Nat × Bool :=
  List.rec (motive := fun _ => List Nat → Nat × Nat × Bool) (fun ns => (0, 0, Nat.beq ns.length 0))
    (fun p _ ih ns => List.rec (motive := fun _ => Nat × Nat × Bool) (0, 0, false)
      (fun n ns' _ => (fun r => (Nat.lor p (Nat.shiftLeft r.1 (Nat.mul S n)), Nat.add n r.2.1,
          Nat.blt p (Nat.pow 2 (Nat.mul S n)) && r.2.2)) (ih ns')) ns)

/-! ## Bitonic network (only trusted to permute slots) -/

def mlo (S n j : Nat) : Nat :=
  Nat.mod (Nat.mul (onesK (Nat.mul S (Nat.pow 2 (Nat.add j 1))) (Nat.add (Nat.div n (Nat.pow 2 (Nat.add j 1))) 1))
    (Nat.sub (Nat.pow 2 (Nat.mul S (Nat.pow 2 j))) 1)) (Nat.pow 2 (Nat.mul S n))

def guards (S n : Nat) : Nat := Nat.mul (Nat.pow 2 (Nat.sub S 1)) (onesK S n)

def descMask (S n k : Nat) : Nat :=
  Nat.land (Nat.xor (Nat.sub (Nat.pow 2 (Nat.mul S n)) 1) (mlo S n (Nat.add k 1))) (guards S n)

/-- Compare-exchange of slot pairs `(i, i + 2^j)` selected by `Ml`; the swap mask is any slot-uniform
mask derived from the guard bits `Hl`. -/
def cx (S j X Ml Hl Dd : Nat) : Nat :=
  (fun A Bv =>
    (fun T => Nat.lor (Nat.xor A T) (Nat.shiftLeft (Nat.xor Bv T) (Nat.mul S (Nat.pow 2 j))))
      (Nat.land (Nat.xor A Bv)
        (Nat.mul (Nat.shiftRight
          (Nat.land (Nat.xor (Nat.xor Hl (Nat.land (Nat.sub (Nat.lor Bv Hl) A) Hl)) Dd) Hl) (Nat.sub S 1))
          (Nat.sub (Nat.pow 2 S) 1))))
    (Nat.land X Ml) (Nat.land (Nat.shiftRight X (Nat.mul S (Nat.pow 2 j))) Ml)

def jloop (S n k : Nat) : Nat → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat) (fun X => X)
    (fun m ih X => ih (cx S m X (mlo S n m) (Nat.land (guards S n) (mlo S n m))
      (Nat.land (descMask S n k) (mlo S n m))))

def sortP (S n X : Nat) : Nat → Nat :=
  Nat.rec (motive := fun _ => Nat) X (fun k ih => jloop S n k (Nat.add k 1) ih)

/-- slot `i` ≤ slot `i + 1` for all `i < n − 1` (slots below `2^{S−1}`) -/
def sortedP (S n X : Nat) : Bool :=
  Nat.beq (Nat.land (Nat.sub (Nat.lor (Nat.shiftRight X S) (guards S (Nat.sub n 1)))
      (Nat.mod X (Nat.pow 2 (Nat.mul S (Nat.sub n 1))))) (guards S (Nat.sub n 1)))
    (guards S (Nat.sub n 1))

/-- guard bit of slot `i`: `x_i ≥ y_i` -/
def geP (G x y : Nat) : Nat := Nat.land (Nat.sub (Nat.lor x G) y) G

/-- guard bits of the listed slots -/
def maskOf (S : Nat) : List Nat → Nat :=
  List.rec (motive := fun _ => Nat) 0
    (fun i _ ih => Nat.lor (Nat.shiftLeft (Nat.pow 2 (Nat.sub S 1)) (Nat.mul S i)) ih)

/-! ## Scalar tests -/

/-- The side branch `k₁ ≥ A` of query `(k₀, ℓ₀)` (as in Join3's `qCore`): `x = c₀ (1 − 2^{ℓ₀})`,
`t` (claimed) the lowest set bit of `x ≫ A`; `cN = 3^{−(N−1)}`. -/
def sideOK (B E1 W i3 A k0 x l0 t cN : Nat) : Bool :=
  Nat.beq (Nat.land (Nat.shiftRight (Nat.shiftRight x A) t) 1) 1 && Nat.ble l0 (Nat.add A t) &&
    cond (Nat.ble A (Nat.sub (Nat.add A t) l0))
      (k1Loop B E1 W i3 A (Nat.pow 2 A) (Nat.pow 2 W) k0 x l0
        (Nat.sub (Nat.add (Nat.sub (Nat.add A t) l0) 1) A) A cN)
      true

def sideBody (B E1 W i3 A k0 c0 l0 cN : Nat) : Bool :=
  (fun x => sideOK B E1 W i3 A k0 x l0 (lowScan (Nat.shiftRight x A) W 0) cN)
    (Nat.mod (Nat.mul c0 (Nat.sub (Nat.add (Nat.pow 2 W) 1) (Nat.pow 2 l0))) (Nat.pow 2 W))

/-- `ℓ₀ = l, …, l + cnt − 1` -/
def sideLoop (B E1 W i3 A k0 c0 cN : Nat) : Nat → Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun _ ih l0 => sideBody B E1 W i3 A k0 c0 l0 cN && ih (Nat.add l0 1))

/-- `3^{−k} mod 2^W` -/
def invK (W i3 k : Nat) : Nat := powMod (Nat.pow 2 W) 64 i3 k 1

/-- The triple `(k₀, ℓ₀, k₁ = K − k₀)` of a listed pair: refuted beyond the cap, else by `tOK`. -/
def tripTest (N B E1 W i3 k0 l0 K : Nat) : Bool :=
  (fun c0 cK A =>
    (fun x =>
      (fun t =>
        Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 k0) c0) (Nat.pow 2 W)) 1 &&
        Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 K) cK) (Nat.pow 2 W)) 1 &&
        Nat.beq (Nat.land (Nat.shiftRight (Nat.shiftRight x A) t) 1) 1 && Nat.ble l0 (Nat.add A t) &&
        Nat.ble l0 W &&
        cond (Nat.ble (Nat.sub K k0) (Nat.sub (Nat.add A t) l0))
          (tOK B E1 W A (Nat.pow 2 A) (Nat.pow 2 W) k0 x l0 (Nat.sub K k0) cK) true)
      (lowScan (Nat.shiftRight x A) W 0))
    (Nat.mod (Nat.mul c0 (Nat.sub (Nat.add (Nat.pow 2 W) 1) (Nat.pow 2 l0))) (Nat.pow 2 W)))
  (invK W i3 k0) (invK W i3 K) (Nat.sub N k0)

def tripCond (N B E1 W i3 k0 l0 K : Nat) : Bool :=
  cond (Nat.ble 1 k0 && Nat.blt k0 K && Nat.blt K N && Nat.ble 1 l0) (tripTest N B E1 W i3 k0 l0 K) true

/-- A listed pair of slots: if one is a field (tag `01`) and the other a query (field bit `0`),
test the triple. -/
def pairOK (N B E1 W i3 LB KB a b : Nat) : Bool :=
  (fun fa fb sa sb =>
    cond (fa && !sa && !fb)
      (tripCond N B E1 W i3 (Nat.mod (Nat.shiftRight b LB) (Nat.pow 2 KB)) (Nat.mod b (Nat.pow 2 LB))
        (Nat.mod (Nat.shiftRight a LB) (Nat.pow 2 KB)))
      (cond (fb && !sb && !fa)
        (tripCond N B E1 W i3 (Nat.mod (Nat.shiftRight a LB) (Nat.pow 2 KB)) (Nat.mod a (Nat.pow 2 LB))
          (Nat.mod (Nat.shiftRight b LB) (Nat.pow 2 KB))) true))
  (Nat.beq (Nat.land (Nat.shiftRight a (Nat.add LB KB)) 1) 1)
  (Nat.beq (Nat.land (Nat.shiftRight b (Nat.add LB KB)) 1) 1)
  (Nat.beq (Nat.land (Nat.shiftRight a (Nat.add (Nat.add LB KB) 1)) 1) 1)
  (Nat.beq (Nat.land (Nat.shiftRight b (Nat.add (Nat.add LB KB) 1)) 1) 1)

def pairsOK (N B E1 W i3 LB KB S Y t : Nat) : List Nat → Bool :=
  List.rec (motive := fun _ => Bool) true
    (fun i _ ih => pairOK N B E1 W i3 LB KB (slotK S Y i) (slotK S Y (Nat.add i t)) && ih)

/-! ## Parameters -/

/-- `N B w e W E1 LB KB S g b` -/
structure Prm where
  N : Nat
  B : Nat
  w : Nat
  e : Nat
  W : Nat
  E1 : Nat
  LB : Nat
  KB : Nat
  g : Nat
  b : Nat

def Prm.TB (p : Prm) : Nat := Nat.add (Nat.add p.LB p.KB) 2
def Prm.S (p : Prm) : Nat := Nat.add (Nat.add p.TB (Nat.add p.w p.e)) 2
def Prm.i3 (p : Prm) : Nat := Nat.div (Nat.add (Nat.pow 2 (Nat.add p.W 1)) 1) 3
/-- the pad slot (largest value) -/
def Prm.P (p : Prm) : Nat := Nat.sub (Nat.pow 2 (Nat.sub p.S 1)) 1

def Prm.ok (p : Prm) : Bool :=
  Nat.ble 1 p.w && Nat.ble (Nat.add p.w p.N) (Nat.add p.B 3) && Nat.ble 2 p.N &&
    Nat.blt p.N (Nat.pow 2 p.KB) && Nat.ble (Nat.add p.N p.W) (Nat.pow 2 p.LB) &&
    Nat.ble (Nat.add (Nat.add p.e 2) p.b) (Nat.add p.w p.e) && Nat.ble 1 p.b &&
    Nat.ble (Nat.add (Nat.mul 2 p.N) p.w) p.W && Nat.beq (Nat.mod (Nat.mul 3 p.i3) (Nat.pow 2 p.W)) 1

/-! ## Pass 1 -/

/-- Lemma S: a violation with field `(K, ℓ₁)` has `2^{B+1+ℓ₁} ≤ 3^K 2^{N−1} + 2·3^{K−1} + 2^{K+ℓ₁}`. -/
def keepS (N B K l1 : Nat) : Bool :=
  Nat.ble (Nat.pow 2 (Nat.add (Nat.add B 1) l1))
    (Nat.add (Nat.add (Nat.mul (Nat.pow 3 K) (Nat.pow 2 (Nat.sub N 1))) (Nat.mul 2 (Nat.pow 3 (Nat.sub K 1))))
      (Nat.pow 2 (Nat.add K l1)))

/-- the number of fields of block `K` (a guess; `fmOK` checks it is the largest `ℓ₁ ≤ L` kept) -/
def fmOf (N B w K : Nat) : Nat :=
  (fun L X D => cond (Nat.ble (Nat.add B 1) K) L
      (cond (Nat.blt X D) 0 (Nat.min L (Nat.log2 (Nat.div X D)))))
    (bL N w K) (Nat.add (Nat.mul (Nat.pow 3 K) (Nat.pow 2 (Nat.sub N 1))) (Nat.mul 2 (Nat.pow 3 (Nat.sub K 1))))
    (Nat.sub (Nat.pow 2 (Nat.add B 1)) (Nat.pow 2 K))

def fmOK (N B w K nf : Nat) : Bool :=
  Nat.ble nf (bL N w K) && (Nat.beq nf 0 || keepS N B K nf) &&
    (Nat.beq nf (bL N w K) || !keepS N B K (Nat.add nf 1))

/-- One `k`: block (value, slot count) and checks; `c = 3^{−k}`, `cN = 3^{−(N−1)}`. -/
def blockK (p : Prm) (cN k c : Nat) : Nat × Nat × Bool :=
  (fun A =>
    (fun t0 =>
      (fun nq nf =>
        (fun ng =>
          (grpCat p.S p.g (entK p.N p.w p.e p.LB p.KB c k A nq nf p.P) ng 0, Nat.mul ng (Nat.pow 2 p.g),
            Nat.ble 1 k && Nat.blt k p.N && Nat.blt c (Nat.pow 2 p.W) &&
            Nat.beq (Nat.land (Nat.shiftRight (Nat.shiftRight c A) t0) 1) 1 &&
            Nat.ble (Nat.add (Nat.add A (Nat.add A t0)) p.w) p.W &&
            (Nat.blt k 2 || fmOK p.N p.B p.w k nf) && sideLoop p.B p.E1 p.W p.i3 A k c cN (Nat.min p.e nq) 1))
        (Nat.div (Nat.sub (Nat.add (Nat.add nq nf) (Nat.pow 2 p.g)) 1) (Nat.pow 2 p.g)))
      (Nat.add A t0) (cond (Nat.ble 2 k) (fmOf p.N p.B p.w k) 0))
    (lowScan (Nat.shiftRight c A) p.W 0))
  (Nat.sub p.N k)

/-- `k = k, …, k + cnt − 1`; on entry `c = 3^{−(k−1)}`; accumulates (array, slots, ok). -/
def p1Loop (p : Prm) (cN : Nat) : Nat → Nat → Nat → Nat × Nat × Bool :=
  Nat.rec (motive := fun _ => Nat → Nat → Nat × Nat × Bool) (fun _ _ => (0, 0, true))
    (fun _ ih k c =>
      (fun c' =>
        (fun bk r => (Nat.lor bk.1 (Nat.shiftLeft r.1 (Nat.mul p.S bk.2.1)), Nat.add bk.2.1 r.2.1,
            bk.2.2 && r.2.2))
          (blockK p cN k c') (ih (Nat.add k 1) c'))
      (Nat.mod (Nat.mul c p.i3) (Nat.pow 2 p.W)))

/-- piece `r` lies in value bucket `r` (top `b` bits of the `w + e`-bit value) and is sorted
(it is a block of the sorted array): checked on its first and last slot -/
def rangesOK (p : Prm) : List Nat → List Nat → Nat → Bool :=
  List.rec (motive := fun _ => List Nat → Nat → Bool) (fun ns _ => Nat.beq ns.length 0)
    (fun x _ ih ns r => List.rec (motive := fun _ => Bool) false
      (fun n ns' _ => (Nat.beq n 0 ||
          (Nat.ble (Nat.shiftLeft r (Nat.sub (Nat.sub p.S 2) p.b)) (slotK p.S x 0) &&
            Nat.blt (slotK p.S x (Nat.sub n 1)) (Nat.shiftLeft (Nat.add r 1) (Nat.sub (Nat.sub p.S 2) p.b))))
        && ih ns' (Nat.add r 1)) ns)

/-- guard bits of the strict queries (tag `10`) whose low `e + 1` value bits are zero: only these can
have a side-branch violation (`k₁ ≥ A`) -/
def candMask (p : Prm) (X n : Nat) : Nat :=
  (fun O G =>
    Nat.land (Nat.xor G (geP G (Nat.land (Nat.shiftRight X p.TB) (Nat.mul (Nat.sub (Nat.pow 2 (Nat.add p.e 1)) 1) O)) O))
      (Nat.shiftLeft (Nat.land (Nat.land (Nat.shiftRight X (Nat.sub p.TB 1)) (Nat.xor (Nat.shiftRight X (Nat.sub p.TB 2)) O)) O)
        (Nat.sub p.S 1)))
    (onesK p.S n) (guards p.S n)

/-- the side branch of the query in slot `i` of `X` (listed candidates) -/
def sideCands (p : Prm) (cN X : Nat) : List Nat → Bool :=
  List.rec (motive := fun _ => Bool) true
    (fun i _ ih =>
      (fun a =>
        (fun k0 l0 =>
          (fun c0 =>
            Nat.ble 1 k0 && Nat.blt k0 p.N && Nat.ble 1 l0 && Nat.ble l0 p.W &&
            Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 k0) c0) (Nat.pow 2 p.W)) 1 &&
            sideBody p.B p.E1 p.W p.i3 (Nat.sub p.N k0) k0 c0 l0 cN && ih)
          (invK p.W p.i3 k0))
        (Nat.mod (Nat.shiftRight a p.LB) (Nat.pow 2 p.KB)) (Nat.mod a (Nat.pow 2 p.LB)))
      (slotK p.S X i))

/-- Pass 1 for `k ∈ [k, k + cnt)`, sort size `2^d`, pieces `ps` (counts `ns`), one per bucket;
side-branch candidates `sc` (slot indices of the unsorted chunk array). -/
def pass1 (p : Prm) (k cnt d : Nat) (ps ns sc : List Nat) : Bool :=
  (fun cN cs =>
    (fun r cat =>
      (fun Xs =>
        p.ok && Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 (Nat.sub p.N 1)) cN) (Nat.pow 2 p.W)) 1 &&
        Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 (Nat.sub k 1)) cs) (Nat.pow 2 p.W)) 1 && Nat.ble 1 k &&
        r.2.2 && Nat.ble r.2.1 (Nat.pow 2 d) &&
        Nat.beq ps.length (Nat.pow 2 p.b) && cat.2.2 && Nat.ble cat.2.1 (Nat.pow 2 d) &&
        Nat.beq Xs (Nat.lor cat.1 (Nat.shiftLeft (Nat.mul p.P (onesK p.S (Nat.sub (Nat.pow 2 d) cat.2.1)))
          (Nat.mul p.S cat.2.1))) &&
        Nat.beq (Nat.land Xs (guards p.S (Nat.pow 2 d))) 0 &&
        sortedP p.S (Nat.pow 2 d) Xs && rangesOK p ps ns 0 &&
        (fun cm => Nat.beq (Nat.land cm (maskOf p.S sc)) cm) (candMask p r.1 r.2.1) &&
        sideCands p cN r.1 sc)
      (sortP p.S (Nat.pow 2 d)
        (Nat.lor r.1 (Nat.shiftLeft (Nat.mul p.P (onesK p.S (Nat.sub (Nat.pow 2 d) r.2.1)))
          (Nat.mul p.S r.2.1))) d))
    (p1Loop p cN cnt k cs) (catL p.S ps ns))
  (invK p.W p.i3 (Nat.sub p.N 1)) (invK p.W p.i3 (Nat.sub k 1))

/-! ## Certificate matrices -/

/-- entry `i` of a list (default `0`) -/
def nth : List Nat → Nat → Nat :=
  List.rec (motive := fun _ => Nat → Nat) (fun _ => 0)
    (fun x _ ih i => Nat.rec (motive := fun _ => Nat) x (fun j _ => ih j) i)

/-- row `i` of a matrix (default `[]`) -/
def nthL : List (List Nat) → Nat → List Nat :=
  List.rec (motive := fun _ => Nat → List Nat) (fun _ => [])
    (fun x _ ih i => Nat.rec (motive := fun _ => List Nat) x (fun j _ => ih j) i)

/-- column `r` of a matrix -/
def col (r : Nat) : List (List Nat) → List Nat :=
  List.rec (motive := fun _ => List Nat) [] (fun l _ ih => nth l r :: ih)

/-! ## Pass 2 -/

/-- the overlap of bucket `r`: prefixes (`ms` slots) of the next bucket's pieces `qs` (counts `nqs`)
contain every slot below `thr` -/
def prefL (S : Nat) (thr : Nat) : List Nat → List Nat → List Nat → List Nat × Bool :=
  List.rec (motive := fun _ => List Nat → List Nat → List Nat × Bool)
    (fun ns ms => ([], Nat.beq ns.length 0 && Nat.beq ms.length 0))
    (fun q _ ih ns ms => List.rec (motive := fun _ => List Nat × Bool) ([], false)
      (fun n ns' _ => List.rec (motive := fun _ => List Nat × Bool) ([], false)
        (fun m ms' _ => (fun r => (Nat.mod q (Nat.pow 2 (Nat.mul S m)) :: r.1,
            Nat.ble m n && (Nat.beq m n || Nat.ble thr (slotK S q m)) && r.2)) (ih ns' ms')) ms) ns)

/-- offsets `t = 1 … T`: the pair mask must equal the listed slots, every listed pair passes
`pairOK`.  `Vs` = values in place; `Fd`, `Sq`, `Lq` = guard bits of fields, strict and loose queries.
A pair `(i, i + t)` is listed iff (field, strict query, `ΔV ≤ 1`) or (loose query, field, `ΔV < 2^{e+1}`). -/
def offLoop (p : Prm) (n Ys Vs Fd Sq Lq : Nat) : List (List Nat) → Nat → Bool :=
  List.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun is _ ih t =>
      (fun Gt Ot =>
        (fun Vl Vh =>
          Nat.beq (Nat.land Gt
              (Nat.lor (Nat.land (Nat.land Fd (Nat.shiftRight Sq (Nat.mul p.S t)))
                  (Nat.xor Gt (geP Gt Vh (Nat.add Vl (Nat.mul (Nat.pow 2 (Nat.add p.TB 1)) Ot)))))
                (Nat.land (Nat.land Lq (Nat.shiftRight Fd (Nat.mul p.S t)))
                  (Nat.xor Gt (geP Gt Vh (Nat.add Vl (Nat.mul (Nat.pow 2 (Nat.add (Nat.add p.e 1) p.TB)) Ot)))))))
            (maskOf p.S is) &&
          pairsOK p.N p.B p.E1 p.W p.i3 p.LB p.KB p.S Ys t is && ih (Nat.add t 1))
        (Nat.mod Vs (Nat.pow 2 (Nat.mul p.S (Nat.sub n t)))) (Nat.shiftRight Vs (Nat.mul p.S t)))
      (guards p.S (Nat.sub n t)) (onesK p.S (Nat.sub n t)))

/-- no field has a strict query at offset `T + 1` with `ΔV ≤ 1`, no loose query a field at
offset `T + 1` with `ΔV < 2^{e+1}` (`ΔV` is monotone in the offset: the array is sorted) -/
def gapOK (p : Prm) (n Vs Fd Lq T : Nat) : Bool :=
  (fun Gt Ot =>
    (fun Vl Vh =>
      Nat.beq (Nat.land Gt
          (Nat.lor (Nat.land Fd (Nat.xor Gt (geP Gt Vh (Nat.add Vl (Nat.mul (Nat.pow 2 (Nat.add p.TB 1)) Ot)))))
            (Nat.land Lq (Nat.xor Gt (geP Gt Vh
              (Nat.add Vl (Nat.mul (Nat.pow 2 (Nat.add (Nat.add p.e 1) p.TB)) Ot)))))))
        0)
      (Nat.mod Vs (Nat.pow 2 (Nat.mul p.S (Nat.sub n T)))) (Nat.shiftRight Vs (Nat.mul p.S T)))
    (guards p.S (Nat.sub n T)) (onesK p.S (Nat.sub n T))

/-- Pass 2 for bucket `r`: pieces `ps` (counts `ns`) of all chunks, next-bucket pieces `qs`
(counts `nqs`) with overlap lengths `ms`; sort size `2^d`; pair lists for `t = 1, …, T`. -/
def pass2 (p : Prm) (r d : Nat) (ps ns qs nqs ms : List Nat) (lists : List (List Nat)) : Bool :=
  (fun R wv =>
    (fun thr shv =>
      (fun c1 pr =>
        (fun c2 =>
          (fun cnt =>
            (fun Ys =>
              (fun n O G =>
                (fun Vs Fb Sb =>
                  (fun FS =>
                    p.ok && Nat.blt r R && c1.2.2 && pr.2 && c2.2.2 && Nat.ble cnt n &&
                    Nat.beq (Nat.land Ys G) 0 && sortedP p.S n Ys &&
                    gapOK p n Vs (Nat.xor Fb FS) (Nat.xor G (Nat.lor Fb Sb)) (Nat.add lists.length 1) &&
                    offLoop p n Ys Vs (Nat.xor Fb FS) (Nat.xor Sb FS) (Nat.xor G (Nat.lor Fb Sb)) lists 1)
                  (Nat.land Fb Sb))
                (Nat.land Ys (Nat.mul (Nat.shiftLeft (Nat.sub (Nat.pow 2 (Nat.add wv 1)) 1) p.TB) O))
                (Nat.shiftLeft (Nat.land (Nat.shiftRight Ys (Nat.sub p.TB 2)) O) (Nat.sub p.S 1))
                (Nat.shiftLeft (Nat.land (Nat.shiftRight Ys (Nat.sub p.TB 1)) O) (Nat.sub p.S 1)))
              (Nat.pow 2 d) (onesK p.S (Nat.pow 2 d)) (guards p.S (Nat.pow 2 d)))
            (sortP p.S (Nat.pow 2 d)
              (Nat.lor (Nat.lor c1.1 (Nat.shiftLeft (Nat.add c2.1 (Nat.mul shv (onesK p.S c2.2.1))) (Nat.mul p.S c1.2.1)))
                (Nat.shiftLeft (Nat.mul p.P (onesK p.S (Nat.sub (Nat.pow 2 d) cnt))) (Nat.mul p.S cnt))) d))
          (Nat.add c1.2.1 c2.2.1))
        (catL p.S pr.1 ms))
      (catL p.S ps ns) (prefL p.S thr qs nqs ms))
    (Nat.shiftLeft (Nat.add (Nat.shiftLeft (Nat.mod (Nat.add r 1) R) (Nat.sub wv p.b)) (Nat.pow 2 (Nat.add p.e 1))) p.TB)
    (cond (Nat.beq (Nat.add r 1) R) (Nat.pow 2 (Nat.sub p.S 2)) 0))
  (Nat.pow 2 p.b) (Nat.add p.w p.e)

end MCycles.PESF
