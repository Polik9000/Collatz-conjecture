import Collatz.ThreeRiseSplit
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Three-rise bounds by a packed join (Phase 5.42)

Marshall's checker `Collatz.ThreeRise.lRangeOK3` runs the triple test `tOK` for every triple
`(k₀, ℓ₀, k₁)`, about `N³/6` of them. Here only the triples that survive a cheap necessary test are
given to `tOK`; all others are refuted at once by one bit-parallel comparison per pair `(k₀, ℓ₀)`.

**The necessary test.** Let `A = N − k₀`, `P = A − 1`, `w ≤ B + 3 − N`, `1 ≤ k₁ ≤ P`,
`K = k₀ + k₁`, `pos = N − K − 1`, `L = pos + w`, `c₀ = 3^{−k₀}`, `c = 3^{−K}` (mod `2^W`). If three
rises from `a < 2^A` give `k₀ + k₁ + k₂ > B`, then with `a = lo + 2^{ℓ₀} â`, `c₀ = lo + 2^{ℓ₀} ĥ`
(`dvd3`): `â ≡ (ĥ − c₀) + 2^{k₁} · c (2^{ℓ₁} − 1)   (mod 2^{P + w})`, `â < 2^P`, so the `w`-bit
window at `P` of `u = (ĥ − c₀) mod 2^{P+w}` (the *query key* `hq`) equals the window at `pos` of
`c (2^{ℓ₁} − 1) mod 2^L` (the *field* `yf`, with `ℓ₁` replaced by `min ℓ₁ L`), or that window plus one
(`window_borrow_gen`). The query key depends on `(k₀, ℓ₀)` only, the field on `(K, ℓ₁)` only.

**The join.** All fields, for `K = 2, …, N − 1` and `ℓ₁ = 1, …, L(K)`, are packed into one number
`YS` (`w + 1` bits per field, the top bit of each field zero; validated once by `yOK`). For a query
the kernel compares the query key with every field of the blocks `K > k₀` at once:
`((Y ^^^ h·1⃗) + (2^w − 1)·1⃗) &&& 2^w·1⃗` has the guard bit of a field set iff the field differs from
`h` (`zf`). A certificate lists the blocks `K` that contain a hit; the kernel checks that the hit
bits lie inside those blocks and runs `tOK` on the listed triples (or dismisses them when `k₁`
exceeds the cap of `lBody`). Triples with `k₁ ≥ A` go to Marshall's `k1Loop` as before.

Soundness: `chunk_sound` gives Marshall's `LRange3`, which `tripleCond_of_lRange` turns into
`TripleCond`; the rest of Marshall's chain is unchanged.
-/

namespace MCycles.Join3

open Collatz.TwoRise Collatz.ThreeRise

/-! ## Packed fields -/

/-- `ones f n = Σ_{i<n} 2^{f i}`. -/
def ones (f : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => 2 ^ f * ones f n + 1

/-- Field `i` (width `f`) of `X`. -/
def fld (f X i : Nat) : Nat := (X >>> (f * i)) % 2 ^ f

theorem ones_spec (f : Nat) : ∀ n, (2 ^ f - 1) * ones f n + 1 = 2 ^ (f * n) := by
  intro n
  induction n with
  | zero => simp [ones]
  | succ n ih =>
    obtain ⟨Q, hQ⟩ : ∃ Q, 2 ^ f = Q + 1 :=
      ⟨2 ^ f - 1, by have := Nat.one_le_two_pow (n := f); omega⟩
    rw [ones, show f * (n + 1) = f * n + f by ring, Nat.pow_add, ← ih, hQ, Nat.add_sub_cancel]
    ring

theorem ones_eq_div {f n : Nat} (hf : 1 ≤ f) : (2 ^ (f * n) - 1) / (2 ^ f - 1) = ones f n := by
  have h := ones_spec f n
  have h2 : 2 ≤ 2 ^ f := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf
  have hpos : 0 < 2 ^ f - 1 := by omega
  rw [← h, Nat.add_sub_cancel, Nat.mul_div_cancel_left _ hpos]

theorem tb_split {f a : Nat} (b : Nat) (ha : a < 2 ^ f) (j : Nat) :
    (2 ^ f * b + a).testBit j = if j < f then a.testBit j else b.testBit (j - f) :=
  Nat.testBit_two_pow_mul_add b ha j

theorem split_xor {f a b c d : Nat} (ha : a < 2 ^ f) (hc : c < 2 ^ f) :
    (2 ^ f * b + a) ^^^ (2 ^ f * d + c) = 2 ^ f * (b ^^^ d) + (a ^^^ c) := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_xor, tb_split b ha, tb_split d hc, tb_split _ (Nat.xor_lt_two_pow ha hc)]
  by_cases hj : j < f <;> simp [hj]

theorem split_and {f a b c d : Nat} (ha : a < 2 ^ f) (hc : c < 2 ^ f) :
    (2 ^ f * b + a) &&& (2 ^ f * d + c) = 2 ^ f * (b &&& d) + (a &&& c) := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_and, tb_split b ha, tb_split d hc, tb_split _ (Nat.and_lt_two_pow a hc)]
  by_cases hj : j < f <;> simp [hj]

theorem div_split {f a b : Nat} (ha : a < 2 ^ f) : (2 ^ f * b + a) / 2 ^ f = b := by
  rw [Nat.mul_add_div (Nat.two_pow_pos f), Nat.div_eq_of_lt ha, Nat.add_zero]

theorem fld_zero_split {f a b : Nat} (ha : a < 2 ^ f) : fld f (2 ^ f * b + a) 0 = a := by
  rw [fld, Nat.mul_zero, Nat.shiftRight_zero, Nat.mul_add_mod, Nat.mod_eq_of_lt ha]

theorem fld_succ_split {f a b : Nat} (ha : a < 2 ^ f) (i : Nat) :
    fld f (2 ^ f * b + a) (i + 1) = fld f b i := by
  unfold fld
  rw [show f * (i + 1) = f + f * i by ring, Nat.shiftRight_add,
    Nat.shiftRight_eq_div_pow (2 ^ f * b + a) f, div_split ha]

theorem fld_shift (f X s i : Nat) : fld f (X >>> (f * s)) i = fld f X (s + i) := by
  unfold fld
  rw [← Nat.shiftRight_add, Nat.mul_add]

theorem fld_mod {f X m j : Nat} (hj : j < m) : fld f (X % 2 ^ (f * m)) j = fld f X j := by
  unfold fld
  apply Nat.eq_of_testBit_eq
  intro b
  simp only [Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]
  by_cases hb : b < f
  · have h1 : f * (j + 1) ≤ f * m := Nat.mul_le_mul_left _ hj
    have h2 : f * j + b < f * m := by rw [Nat.mul_add, Nat.mul_one] at h1; omega
    simp [hb, h2]
  · simp [hb]

/-- `s + (2^w − 1)` has bit `w` set iff `s ≠ 0` (for `s < 2^w`). -/
theorem tb_guard {w s : Nat} (hs : s < 2 ^ w) : (s + (2 ^ w - 1)).testBit w = decide (s ≠ 0) := by
  rcases Nat.eq_zero_or_pos s with h0 | hpos
  · subst h0
    have hlt : 2 ^ w - 1 < 2 ^ w := by have := Nat.two_pow_pos w; omega
    rw [Nat.zero_add, Nat.testBit_lt_two_pow hlt]
    simp
  · have e : s + (2 ^ w - 1) = 2 ^ w * 1 + (s - 1) := by have := Nat.two_pow_pos w; omega
    have hs0 : s ≠ 0 := by omega
    have hb : s - 1 < 2 ^ w := by omega
    rw [e, Nat.testBit_two_pow_mul_add 1 hb]
    simp [hs0]

theorem xor_eq_zero_iff' {a b : Nat} : a ^^^ b = 0 ↔ a = b := by
  constructor
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    have := congrArg (fun z => z.testBit i) h
    simp only [Nat.testBit_xor, Nat.zero_testBit] at this
    revert this
    cases a.testBit i <;> cases b.testBit i <;> simp
  · rintro rfl
    exact Nat.xor_self a

theorem pow_succ_two (w : Nat) : 2 ^ (w + 1) = 2 ^ w * 2 := by rw [Nat.pow_succ]

/-- **Zero fields.** Bit `f i + w` of `((X ^^^ h·1⃗) + (2^w − 1)·1⃗) &&& 2^w·1⃗` says whether field `i`
of `X` differs from `h` (fields of width `f = w + 1` whose top bit is zero). -/
theorem zf {w : Nat} (h : Nat) (hh : h < 2 ^ w) : ∀ n X, X < 2 ^ ((w + 1) * n) →
    X &&& (2 ^ w * ones (w + 1) n) = 0 → ∀ i, i < n →
    ((((X ^^^ h * ones (w + 1) n) + (2 ^ w - 1) * ones (w + 1) n) &&& (2 ^ w * ones (w + 1) n)).testBit
      ((w + 1) * i + w) = decide (fld (w + 1) X i ≠ h)) := by
  intro n
  induction n with
  | zero => intro X _ _ i hi; omega
  | succ n ih =>
    intro X hX hG i hi
    have hff : 2 ^ (w + 1) = 2 ^ w * 2 := pow_succ_two w
    have hfpos : 2 ^ w < 2 ^ (w + 1) := by have := Nat.two_pow_pos w; omega
    obtain ⟨x0, X1, hx0, rfl⟩ : ∃ x0 X1, x0 < 2 ^ (w + 1) ∧ X = 2 ^ (w + 1) * X1 + x0 :=
      ⟨X % 2 ^ (w + 1), X / 2 ^ (w + 1), Nat.mod_lt _ (Nat.two_pow_pos _),
        (Nat.div_add_mod X (2 ^ (w + 1))).symm⟩
    have hO : ones (w + 1) (n + 1) = 2 ^ (w + 1) * ones (w + 1) n + 1 := rfl
    have hH : h * ones (w + 1) (n + 1) = 2 ^ (w + 1) * (h * ones (w + 1) n) + h := by
      rw [hO, Nat.mul_add, Nat.mul_one, Nat.mul_left_comm]
    have hA : (2 ^ w - 1) * ones (w + 1) (n + 1) =
        2 ^ (w + 1) * ((2 ^ w - 1) * ones (w + 1) n) + (2 ^ w - 1) := by
      rw [hO, Nat.mul_add, Nat.mul_one, Nat.mul_left_comm]
    have hGs : 2 ^ w * ones (w + 1) (n + 1) = 2 ^ (w + 1) * (2 ^ w * ones (w + 1) n) + 2 ^ w := by
      rw [hO, Nat.mul_add, Nat.mul_one, Nat.mul_left_comm]
    have hhf : h < 2 ^ (w + 1) := Nat.lt_trans hh hfpos
    rw [hGs, split_and hx0 hfpos] at hG
    obtain ⟨hG1, hG0⟩ : X1 &&& (2 ^ w * ones (w + 1) n) = 0 ∧ x0 &&& 2 ^ w = 0 := by
      have hp := Nat.two_pow_pos (w + 1)
      have e1 : 2 ^ (w + 1) * (X1 &&& (2 ^ w * ones (w + 1) n)) = 0 := by omega
      have e2 : x0 &&& 2 ^ w = 0 := by omega
      rcases Nat.mul_eq_zero.mp e1 with e3 | e3
      · omega
      · exact ⟨e3, e2⟩
    have hx0w : x0 < 2 ^ w := by
      apply Nat.lt_pow_two_of_testBit x0
      intro j hj
      rcases Nat.eq_or_lt_of_le hj with e | hlt
      · rw [← e]
        have := congrArg (fun z => z.testBit w) hG0
        simpa [Nat.testBit_and, Nat.testBit_two_pow_self] using this
      · exact Nat.testBit_lt_two_pow
          (Nat.lt_of_lt_of_le hx0 (Nat.pow_le_pow_right (by norm_num) (by omega)))
    have hX1 : X1 < 2 ^ ((w + 1) * n) := by
      have e : 2 ^ ((w + 1) * (n + 1)) = 2 ^ (w + 1) * 2 ^ ((w + 1) * n) := by
        rw [← Nat.pow_add]; congr 1; ring
      rw [e] at hX
      exact Nat.lt_of_mul_lt_mul_left (Nat.lt_of_le_of_lt (Nat.le_add_right _ _) hX)
    have hs0 : x0 ^^^ h < 2 ^ w := Nat.xor_lt_two_pow hx0w hh
    have ht0 : (x0 ^^^ h) + (2 ^ w - 1) < 2 ^ (w + 1) := by omega
    rw [hH, hA, hGs, split_xor hx0 hhf]
    have e1 : 2 ^ (w + 1) * (X1 ^^^ h * ones (w + 1) n) + (x0 ^^^ h) +
        (2 ^ (w + 1) * ((2 ^ w - 1) * ones (w + 1) n) + (2 ^ w - 1)) =
        2 ^ (w + 1) * ((X1 ^^^ h * ones (w + 1) n) + (2 ^ w - 1) * ones (w + 1) n) +
          ((x0 ^^^ h) + (2 ^ w - 1)) := by
      rw [Nat.mul_add]; omega
    rw [e1, split_and ht0 hfpos, tb_split _ (Nat.and_lt_two_pow _ hfpos)]
    rcases i with _ | i
    · have hwf : w < w + 1 := by omega
      rw [show (w + 1) * 0 + w = w by simp, if_pos hwf, Nat.testBit_and, Nat.testBit_two_pow_self,
        Bool.and_true, tb_guard hs0, fld_zero_split hx0]
      by_cases hx : x0 = h
      · subst hx; simp [Nat.xor_self]
      · have : x0 ^^^ h ≠ 0 := fun e => hx (xor_eq_zero_iff'.mp e)
        simp [this, hx]
    · have hlt : ¬ ((w + 1) * (i + 1) + w < w + 1) := by rw [Nat.mul_add, Nat.mul_one]; omega
      have he : (w + 1) * (i + 1) + w - (w + 1) = (w + 1) * i + w := by
        rw [Nat.mul_add, Nat.mul_one]; omega
      rw [if_neg hlt, he, fld_succ_split hx0]
      exact ih X1 hX1 hG1 i (by omega)

/-- The guard bits of `2^w·1⃗` are set. -/
theorem gbit {w : Nat} : ∀ n i, i < n → (2 ^ w * ones (w + 1) n).testBit ((w + 1) * i + w) = true := by
  intro n
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    intro i hi
    have hfpos : 2 ^ w < 2 ^ (w + 1) := by have := Nat.two_pow_pos w; rw [pow_succ_two]; omega
    have hGs : 2 ^ w * ones (w + 1) (n + 1) = 2 ^ (w + 1) * (2 ^ w * ones (w + 1) n) + 2 ^ w := by
      show 2 ^ w * (2 ^ (w + 1) * ones (w + 1) n + 1) = _
      rw [Nat.mul_add, Nat.mul_one, Nat.mul_left_comm]
    rw [hGs, tb_split _ hfpos]
    rcases i with _ | i
    · rw [show (w + 1) * 0 + w = w by simp, if_pos (show w < w + 1 by omega), Nat.testBit_two_pow_self]
    · have hlt : ¬ ((w + 1) * (i + 1) + w < w + 1) := by rw [Nat.mul_add, Nat.mul_one]; omega
      have he : (w + 1) * (i + 1) + w - (w + 1) = (w + 1) * i + w := by
        rw [Nat.mul_add, Nat.mul_one]; omega
      rw [if_neg hlt, he]
      exact ih i (by omega)

/-! ## Block layout -/

/-- Fields of block `K`: `ℓ₁ = 1, …, L(K)`, `L(K) = N + w − 1 − K`. -/
def bL (N w K : Nat) : Nat := Nat.sub (Nat.sub (Nat.add N w) 1) K

/-- `tri m = m (m + 1) / 2`. -/
def tri (m : Nat) : Nat := Nat.div (Nat.mul m (Nat.add m 1)) 2

/-- Fields before block `K` (blocks `2, …, K − 1`). -/
def fB (N w K : Nat) : Nat := Nat.sub (tri (bL N w 2)) (tri (bL N w K))

theorem bL_eq (N w K : Nat) : bL N w K = N + w - 1 - K := rfl

theorem tri_eq (m : Nat) : tri m = m * (m + 1) / 2 := rfl

theorem fB_eq (N w K : Nat) : fB N w K = tri (bL N w 2) - tri (bL N w K) := rfl

theorem tri_succ (m : Nat) : tri (m + 1) = tri m + (m + 1) := by
  rw [tri_eq, tri_eq, show (m + 1) * (m + 1 + 1) = m * (m + 1) + 2 * (m + 1) by rw [Nat.mul_comm]; exact Nat.add_mul m 2 (m + 1),
    Nat.add_mul_div_left _ _ (by norm_num)]

theorem tri_mono {a b : Nat} (h : a ≤ b) : tri a ≤ tri b := by
  rw [tri_eq, tri_eq]
  exact Nat.div_le_div_right (Nat.mul_le_mul h (by omega))

theorem fB_succ {N w K : Nat} (h2 : 2 ≤ K) (hK : K + 1 ≤ N) (hw : 1 ≤ w) :
    fB N w (K + 1) = fB N w K + bL N w K := by
  have hb : bL N w K = bL N w (K + 1) + 1 := by rw [bL_eq, bL_eq]; omega
  have e : tri (bL N w K) = tri (bL N w (K + 1)) + bL N w K := by rw [hb, tri_succ]
  have m : tri (bL N w K) ≤ tri (bL N w 2) := tri_mono (by rw [bL_eq, bL_eq]; omega)
  rw [fB_eq, fB_eq]
  omega

theorem fB_mono {N w K K' : Nat} (h : K ≤ K') : fB N w K ≤ fB N w K' := by
  have m : tri (bL N w K') ≤ tri (bL N w K) := tri_mono (by rw [bL_eq, bL_eq]; omega)
  rw [fB_eq, fB_eq]
  omega

theorem fB_blk {N w K K' : Nat} (h2 : 2 ≤ K) (hK : K < K') (hK' : K' ≤ N) (hw : 1 ≤ w) :
    fB N w K + bL N w K ≤ fB N w K' := by
  rw [← fB_succ h2 (by omega) hw]
  exact fB_mono hK

/-! ## The fields and the query key -/

/-- The field of block `K` (`c = 3^{−K}` mod `2^W`) for descent `ℓ₁`: the `w`-bit window at
`N − K − 1` of `c (2^{ℓ₁} − 1) mod 2^{L(K)}`. -/
def yf (N w c K l1 : Nat) : Nat :=
  Nat.mod (Nat.shiftRight (Nat.mod (Nat.mul c (Nat.sub (Nat.pow 2 l1) 1)) (Nat.pow 2 (bL N w K)))
    (Nat.sub (Nat.sub N K) 1)) (Nat.pow 2 w)

theorem yf_eq (N w c K l1 : Nat) :
    yf N w c K l1 = (((c * (2 ^ l1 - 1)) % 2 ^ (N + w - 1 - K)) >>> (N - K - 1)) % 2 ^ w := rfl

/-- The query key of `(k₀, ℓ₀)`, `A = N − k₀`: the `w`-bit window at `A − 1` of
`(c₀ >>> ℓ₀) − c₀ mod 2^{A − 1 + w}`. -/
def hq (w A c0 l0 : Nat) : Nat :=
  Nat.mod (Nat.shiftRight (Nat.mod (Nat.sub (Nat.add (Nat.pow 2 (Nat.add (Nat.sub A 1) w))
      (Nat.mod (Nat.shiftRight c0 l0) (Nat.pow 2 (Nat.add (Nat.sub A 1) w))))
      (Nat.mod c0 (Nat.pow 2 (Nat.add (Nat.sub A 1) w)))) (Nat.pow 2 (Nat.add (Nat.sub A 1) w)))
    (Nat.sub A 1)) (Nat.pow 2 w)

theorem hq_eq (w A c0 l0 : Nat) :
    hq w A c0 l0 = (((2 ^ (A - 1 + w) + (c0 >>> l0) % 2 ^ (A - 1 + w) - c0 % 2 ^ (A - 1 + w)) %
      2 ^ (A - 1 + w)) >>> (A - 1)) % 2 ^ w := rfl

theorem dvd_mod_sub (x m : Nat) : (m : Int) ∣ ((x % m : Nat) : Int) - (x : Int) := by
  have e := Nat.div_add_mod x m
  generalize x / m = q at e
  generalize x % m = r at e ⊢
  refine ⟨-(q : Int), ?_⟩
  have e' : ((m * q + r : Nat) : Int) = (x : Int) := by rw [e]
  push_cast at e'
  linear_combination e'

theorem mod_sub_dvd (m x y : Nat) (hm : 0 < m) :
    (m : Int) ∣ (((m + x % m - y % m) % m : Nat) : Int) - ((x : Int) - (y : Int)) := by
  have h1 := dvd_mod_sub (m + x % m - y % m) m
  have h2 := dvd_mod_sub x m
  have h3 := dvd_mod_sub y m
  have hy : y % m < m := Nat.mod_lt _ hm
  have hcast : ((m + x % m - y % m : Nat) : Int) =
      (m : Int) + ((x % m : Nat) : Int) - ((y % m : Nat) : Int) := by
    rw [Nat.cast_sub (by omega), Nat.cast_add]
  rw [hcast] at h1
  obtain ⟨a1, ha1⟩ := h1
  obtain ⟨a2, ha2⟩ := h2
  obtain ⟨a3, ha3⟩ := h3
  refine ⟨a1 + 1 + a2 - a3, ?_⟩
  linear_combination ha1 + ha2 - ha3

/-- **The necessary condition.** A violation of the three-rise bound with `1 ≤ k₁ < A` makes the
field of `(k₀ + k₁, min ℓ₁ L)` equal to the query key of `(k₀, ℓ₀)` or one less. -/
theorem key {N B w W k0 l0 k1 l1 k2 a a1 a2 c0 c : Nat}
    (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hc : 3 ^ (k0 + k1) * c % 2 ^ W = 1)
    (h0 : 3 ^ k0 * a + 2 ^ l0 = 2 ^ (l0 + k1) * a1 + 1)
    (h1 : 3 ^ k1 * a1 + 2 ^ l1 = 2 ^ (l1 + k2) * a2 + 1)
    (ha : a < 2 ^ (N - k0)) (hl0 : 1 ≤ l0) (hk1 : 1 ≤ k1) (hk1A : k0 + k1 + 1 ≤ N) (hl1 : 1 ≤ l1)
    (hjW : l0 + (N - k0 - 1 + w) ≤ W) (hw : w + N ≤ B + 3) (hbad : B < k0 + k1 + k2) :
    yf N w c (k0 + k1) (min l1 (N + w - 1 - (k0 + k1))) = hq w (N - k0) c0 l0 ∨
      (yf N w c (k0 + k1) (min l1 (N + w - 1 - (k0 + k1))) + 1) % 2 ^ w = hq w (N - k0) c0 l0 := by
  obtain ⟨P, hP⟩ : ∃ P, P = N - k0 - 1 := ⟨_, rfl⟩
  obtain ⟨L, hL⟩ : ∃ L, L = N + w - 1 - (k0 + k1) := ⟨_, rfl⟩
  have hPk : k1 ≤ P := by omega
  have hML : P + w = k1 + L := by omega
  have hj1 : l0 + (P + w) ≤ W := by omega
  have hj2 : l0 + (P + w) ≤ l0 + k1 + l1 + k2 := by omega
  obtain ⟨e, he⟩ := dvd3 hc0 hc h0 h1 hj1 hj2
  -- split `a` and `c₀` at bit `ℓ₀`
  have ea := Nat.div_add_mod a (2 ^ l0)
  have ec := Nat.div_add_mod c0 (2 ^ l0)
  have hlo : a % 2 ^ l0 = c0 % 2 ^ l0 := by
    apply nat_mod_eq_of_int_dvd
    refine ⟨2 ^ (P + w) * e - c0 + c * 2 ^ k1 * (1 - 2 ^ l1), ?_⟩
    push_cast [pow_add] at he ⊢
    linear_combination he
  obtain ⟨ahi, hahi⟩ : ∃ x, x = a / 2 ^ l0 := ⟨_, rfl⟩
  obtain ⟨hi, hhi⟩ : ∃ x, x = c0 / 2 ^ l0 := ⟨_, rfl⟩
  obtain ⟨lo, hlo'⟩ : ∃ x, x = c0 % 2 ^ l0 := ⟨_, rfl⟩
  rw [← hahi, hlo, ← hlo'] at ea
  rw [← hhi, ← hlo'] at ec
  have ea' : ((2 ^ l0 * ahi + lo : Nat) : Int) = (a : Int) := by rw [ea]
  have ec' : ((2 ^ l0 * hi + lo : Nat) : Int) = (c0 : Int) := by rw [ec]
  push_cast at ea' ec'
  have hX : (ahi : Int) - hi + c0 - c * 2 ^ k1 * (1 - 2 ^ l1) = 2 ^ (P + w) * e := by
    have h2 : (2 : Int) ^ l0 ≠ 0 := pow_ne_zero _ (by norm_num)
    apply mul_left_cancel₀ h2
    push_cast [pow_add] at he ⊢
    linear_combination he + ea' - ec'
  have hahiP : ahi < 2 ^ P := by
    have h2 : 2 ≤ 2 ^ l0 := by
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ l0 := Nat.pow_le_pow_right (by norm_num) hl0
    have hNP : N - k0 = P + 1 := by omega
    rw [hNP, Nat.pow_succ] at ha
    have : 2 * ahi ≤ 2 ^ l0 * ahi := Nat.mul_le_mul_right _ h2
    omega
  -- the query side
  obtain ⟨u, hu⟩ : ∃ u, u = (2 ^ (P + w) + hi % 2 ^ (P + w) - c0 % 2 ^ (P + w)) % 2 ^ (P + w) :=
    ⟨_, rfl⟩
  have hud : ((2 ^ (P + w) : Nat) : Int) ∣ (u : Int) - ((hi : Int) - (c0 : Int)) := by
    rw [hu]; exact mod_sub_dvd _ hi c0 (Nat.two_pow_pos _)
  -- the field side
  obtain ⟨l1s, hl1s⟩ : ∃ x, x = min l1 L := ⟨_, rfl⟩
  obtain ⟨Y', hY'⟩ : ∃ x, x = (c * (2 ^ l1s - 1)) % 2 ^ L := ⟨_, rfl⟩
  have hYd : ((2 ^ L : Nat) : Int) ∣ (Y' : Int) - (c : Int) * (2 ^ l1 - 1) := by
    have hd := dvd_mod_sub (c * (2 ^ l1s - 1)) (2 ^ L)
    rw [← hY'] at hd
    have h1s : 1 ≤ 2 ^ l1s := Nat.one_le_two_pow
    have hcast : ((c * (2 ^ l1s - 1) : Nat) : Int) = (c : Int) * (2 ^ l1s - 1) := by
      rw [Nat.cast_mul, Nat.cast_sub h1s]
      norm_num
    rw [hcast] at hd
    obtain ⟨s, hs⟩ := hd
    rcases (Nat.lt_or_ge L l1).symm with hle | hlt
    · have : l1s = l1 := by rw [hl1s]; exact min_eq_left hle
      rw [this] at hs
      exact ⟨s, hs⟩
    · have : l1s = L := by rw [hl1s]; exact min_eq_right hlt.le
      rw [this] at hs
      have hp : (2 : Int) ^ l1 = 2 ^ L * 2 ^ (l1 - L) := by
        rw [← pow_add]; congr 1; omega
      refine ⟨s - (c : Int) * (2 ^ (l1 - L) - 1), ?_⟩
      push_cast at hs ⊢
      linear_combination hs - (c : Int) * hp
  obtain ⟨s1, hs1⟩ := hud
  obtain ⟨s2, hs2⟩ := hYd
  have hpow : (2 : Int) ^ (P + w) = 2 ^ k1 * 2 ^ L := by rw [hML, pow_add]
  have hm : u % 2 ^ (P + w) = (ahi + Y' * 2 ^ k1) % 2 ^ (P + w) := by
    apply nat_mod_eq_of_int_dvd
    refine ⟨s1 - e - s2, ?_⟩
    push_cast at hs1 hs2 ⊢
    linear_combination hs1 - hX - 2 ^ k1 * hs2 + s2 * hpow
  have hwb := window_borrow_gen hm hPk hahiP
  have e1 : yf N w c (k0 + k1) (min l1 (N + w - 1 - (k0 + k1))) = (Y' >>> (P - k1)) % 2 ^ w := by
    rw [yf_eq, ← hL, ← hl1s, ← hY', show N - (k0 + k1) - 1 = P - k1 by omega]
  have e2 : hq w (N - k0) c0 l0 = (u >>> P) % 2 ^ w := by
    rw [hq_eq, show N - k0 - 1 = P by omega, hu, hhi, Nat.shiftRight_eq_div_pow c0 l0]
  rw [e1, e2]
  exact hwb

theorem pred_mod {y h m : Nat} (hy : y < m) (e : (y + 1) % m = h) : y = (h + m - 1) % m := by
  rcases Nat.lt_or_ge (y + 1) m with hlt | hge
  · rw [Nat.mod_eq_of_lt hlt] at e
    subst e
    rw [show y + 1 + m - 1 = y + m by omega, Nat.add_mod_right, Nat.mod_eq_of_lt hy]
  · have hm : y + 1 = m := by omega
    rw [hm, Nat.mod_self] at e
    subst e
    rw [Nat.mod_eq_of_lt (show 0 + m - 1 < m by omega)]
    omega

/-! ## The checker -/

/-- Block `K` as `w + 1`-bit fields `yf … ℓ₁`, `ℓ₁ = l, …, l + cnt − 1` (lowest first). -/
def blkFrom (N w c K : Nat) : Nat → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat) (fun _ => 0)
    (fun _ ih l1 => Nat.add (Nat.mul (Nat.pow 2 (Nat.add w 1)) (ih (Nat.add l1 1))) (yf N w c K l1))

/-- Validation of the packed fields for `K, …, K + cnt − 1`; on entry `c = 3^{−(K−1)}`. -/
def yLoop (N w W i3 YS : Nat) : Nat → Nat → Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Nat → Bool) (fun _ _ => true)
    (fun _ ih K c =>
      let c' := Nat.mod (Nat.mul c i3) (Nat.pow 2 W)
      Nat.beq (Nat.mod (Nat.shiftRight YS (Nat.mul (Nat.add w 1) (fB N w K)))
          (Nat.pow 2 (Nat.mul (Nat.add w 1) (bL N w K))))
        (blkFrom N w c' K (bL N w K) 1) && ih (Nat.add K 1) c')

def yOK (N w W i3 YS K c cnt : Nat) : Bool :=
  Nat.ble 1 K && Nat.beq (Nat.mod (Nat.mul 3 i3) (Nat.pow 2 W)) 1 &&
    Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 (Nat.sub K 1)) c) (Nat.pow 2 W)) 1 &&
    yLoop N w W i3 YS cnt K c

/-- The packed fields of the blocks `K ∈ [lo, hi)` are correct. -/
def YRange (N w W YS lo hi : Nat) : Prop :=
  ∀ K, lo ≤ K → K < hi → ∃ c, 3 ^ K * c % 2 ^ W = 1 ∧
    ∀ j, j < bL N w K → fld (w + 1) YS (fB N w K + j) = yf N w c K (j + 1)

/-- `c_K` from the packed table `CS` (width `W`; checked where used). -/
def cOf (W CS K : Nat) : Nat := Nat.mod (Nat.shiftRight CS (Nat.mul W K)) (Nat.pow 2 W)

/-- The guard-bit mask of block `K` relative to block `s₀`'s start. -/
def bmask (N w s0 K : Nat) : Nat :=
  Nat.shiftLeft (Nat.sub (Nat.pow 2 (Nat.mul (Nat.add w 1) (bL N w K))) 1)
    (Nat.mul (Nat.add w 1) (Nat.sub (fB N w K) s0))

def msk (N w s0 : Nat) : List Nat → Nat :=
  List.rec (motive := fun _ => Nat) 0 (fun K _ ih => Nat.lor (bmask N w s0 K) ih)

/-- The listed blocks: in range, and each either beyond the cap or checked by `tOK`. -/
def hitsOK (N B E1 W CS A k0 x l0 cap : Nat) : List Nat → Bool :=
  List.rec (motive := fun _ => Bool) true (fun K _ ih =>
    (Nat.blt k0 K && Nat.blt K N &&
      cond (Nat.blt cap (Nat.sub K k0)) true
        (Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 K) (cOf W CS K)) (Nat.pow 2 W)) 1 &&
          tOK B E1 W A (Nat.pow 2 A) (Nat.pow 2 W) k0 x l0 (Nat.sub K k0) (cOf W CS K))) && ih)

/-- Guard bits of the fields of `Y` that differ from `h`. -/
def zOf (w Y O G h : Nat) : Nat :=
  Nat.land (Nat.add (Nat.xor Y (Nat.mul h O)) (Nat.mul (Nat.sub (Nat.pow 2 w) 1) O)) G

/-- One query `(k₀, ℓ₀)` with `x = c₀ (1 − 2^{ℓ₀})`, `t` (claimed) a set bit of `x >>> A`. -/
def qCore (N B E1 W w i3 CS k0 c0 A Y O G s0 l0 x t : Nat) (ks : List Nat) : Bool :=
  Nat.beq (Nat.land (Nat.shiftRight (Nat.shiftRight x A) t) 1) 1 && Nat.ble l0 (Nat.add A t) &&
    Nat.ble (Nat.add l0 (Nat.add (Nat.sub A 1) w)) W &&
    cond (Nat.ble A (Nat.sub (Nat.add A t) l0))
      (Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 (Nat.sub N 1)) (cOf W CS (Nat.sub N 1))) (Nat.pow 2 W)) 1 &&
        k1Loop B E1 W i3 A (Nat.pow 2 A) (Nat.pow 2 W) k0 x l0
          (Nat.sub (Nat.add (Nat.sub (Nat.add A t) l0) 1) A) A (cOf W CS (Nat.sub N 1)))
      true &&
    Nat.beq (Nat.land (Nat.xor G (Nat.land (zOf w Y O G (hq w A c0 l0))
        (zOf w Y O G (Nat.mod (Nat.sub (Nat.add (hq w A c0 l0) (Nat.pow 2 w)) 1) (Nat.pow 2 w)))))
        (msk N w s0 ks))
      (Nat.xor G (Nat.land (zOf w Y O G (hq w A c0 l0))
        (zOf w Y O G (Nat.mod (Nat.sub (Nat.add (hq w A c0 l0) (Nat.pow 2 w)) 1) (Nat.pow 2 w))))) &&
    hitsOK N B E1 W CS A k0 x l0 (Nat.sub (Nat.add A t) l0) ks

def qBody (N B E1 W w i3 CS k0 c0 A Y O G s0 l0 : Nat) (ks : List Nat) : Bool :=
  qCore N B E1 W w i3 CS k0 c0 A Y O G s0 l0
    (Nat.mod (Nat.mul c0 (Nat.sub (Nat.add (Nat.pow 2 W) 1) (Nat.pow 2 l0))) (Nat.pow 2 W))
    (lowScan (Nat.shiftRight (Nat.mod (Nat.mul c0 (Nat.sub (Nat.add (Nat.pow 2 W) 1) (Nat.pow 2 l0)))
      (Nat.pow 2 W)) A) W 0) ks

/-- The queries `ℓ₀ = l, l + 1, …`, one certificate (list of blocks) each. -/
def qLoop (N B E1 W w i3 CS k0 c0 A Y O G s0 : Nat) : List (List Nat) → Nat → Bool :=
  List.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun ks _ ih l0 => qBody N B E1 W w i3 CS k0 c0 A Y O G s0 l0 ks && ih (Nat.add l0 1))

/-- The checker for first rise `k₀ < N` and `ℓ₀ ∈ [l, l + cs.length)`. -/
def chunkOK (N B E1 W w i3 YS CS k0 c0 l : Nat) (cs : List (List Nat)) : Bool :=
  Nat.ble 1 k0 && Nat.blt k0 N && Nat.ble 1 l && Nat.ble 1 w && Nat.ble (Nat.add w N) (Nat.add B 3) &&
    Nat.ble (Nat.add l cs.length) (Nat.add W 1) &&
    Nat.beq (Nat.mod (Nat.mul 3 i3) (Nat.pow 2 W)) 1 &&
    Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 k0) c0) (Nat.pow 2 W)) 1 &&
    Nat.blt (Nat.shiftRight YS (Nat.mul (Nat.add w 1) (fB N w (Nat.add k0 1))))
      (Nat.pow 2 (Nat.mul (Nat.add w 1) (Nat.sub (fB N w N) (fB N w (Nat.add k0 1))))) &&
    Nat.beq (Nat.land (Nat.shiftRight YS (Nat.mul (Nat.add w 1) (fB N w (Nat.add k0 1))))
      (Nat.mul (Nat.pow 2 w) (Nat.div (Nat.sub (Nat.pow 2 (Nat.mul (Nat.add w 1)
        (Nat.sub (fB N w N) (fB N w (Nat.add k0 1))))) 1) (Nat.sub (Nat.pow 2 (Nat.add w 1)) 1)))) 0 &&
    qLoop N B E1 W w i3 CS k0 c0 (Nat.sub N k0)
      (Nat.shiftRight YS (Nat.mul (Nat.add w 1) (fB N w (Nat.add k0 1))))
      (Nat.div (Nat.sub (Nat.pow 2 (Nat.mul (Nat.add w 1) (Nat.sub (fB N w N) (fB N w (Nat.add k0 1)))))
        1) (Nat.sub (Nat.pow 2 (Nat.add w 1)) 1))
      (Nat.mul (Nat.pow 2 w) (Nat.div (Nat.sub (Nat.pow 2 (Nat.mul (Nat.add w 1)
        (Nat.sub (fB N w N) (fB N w (Nat.add k0 1))))) 1) (Nat.sub (Nat.pow 2 (Nat.add w 1)) 1)))
      (fB N w (Nat.add k0 1)) cs l

/-! ## Soundness -/

theorem shl_eq'' (a b : Nat) : Nat.shiftLeft a b = a <<< b := rfl

theorem blkFrom_succ (N w c K cnt l1 : Nat) :
    blkFrom N w c K (cnt + 1) l1 = 2 ^ (w + 1) * blkFrom N w c K cnt (l1 + 1) + yf N w c K l1 := rfl

theorem yf_lt (N w c K l1 : Nat) : yf N w c K l1 < 2 ^ w := Nat.mod_lt _ (Nat.two_pow_pos w)

theorem blk_fld (N w c K : Nat) : ∀ cnt l1 j, j < cnt →
    fld (w + 1) (blkFrom N w c K cnt l1) j = yf N w c K (l1 + j) := by
  intro cnt
  induction cnt with
  | zero => intro l1 j hj; omega
  | succ cnt ih =>
    intro l1 j hj
    have hy : yf N w c K l1 < 2 ^ (w + 1) := by
      have := yf_lt N w c K l1; rw [pow_succ_two]; omega
    rw [blkFrom_succ]
    rcases j with _ | j
    · rw [fld_zero_split hy, Nat.add_zero]
    · rw [fld_succ_split hy, ih (l1 + 1) j (by omega), show l1 + 1 + j = l1 + (j + 1) by omega]

theorem yLoop_succ (N w W i3 YS cnt K c : Nat) : yLoop N w W i3 YS (cnt + 1) K c =
    (Nat.beq (Nat.mod (Nat.shiftRight YS (Nat.mul (Nat.add w 1) (fB N w K)))
        (Nat.pow 2 (Nat.mul (Nat.add w 1) (bL N w K))))
      (blkFrom N w (Nat.mod (Nat.mul c i3) (Nat.pow 2 W)) K (bL N w K) 1) &&
      yLoop N w W i3 YS cnt (Nat.add K 1) (Nat.mod (Nat.mul c i3) (Nat.pow 2 W))) := rfl

theorem yLoop_sound {N w W i3 YS : Nat} (hi : 3 * i3 % 2 ^ W = 1) : ∀ cnt K c,
    yLoop N w W i3 YS cnt K c = true → 3 ^ (K - 1) * c % 2 ^ W = 1 → 1 ≤ K →
      YRange N w W YS K (K + cnt) := by
  intro cnt
  induction cnt with
  | zero => intro K c _ _ _ K' h1 h2; omega
  | succ cnt ih =>
    intro K c h hc hK K' h1 h2
    rw [yLoop_succ, Bool.and_eq_true] at h
    have hc' := inv_step hc hi hK
    rcases Nat.eq_or_lt_of_le h1 with he | hlt
    · subst he
      refine ⟨c * i3 % 2 ^ W, hc', fun j hj => ?_⟩
      have hb := Nat.eq_of_beq_eq_true h.1
      simp only [Nat.add_eq, Nat.mul_eq, mod_eq', shiftRight_eq', pow_eq'] at hb
      rw [← fld_shift, ← fld_mod (m := bL N w K) hj, hb, blk_fld _ _ _ _ _ _ _ hj,
        Nat.add_comm 1 j]
    · exact ih (K + 1) _ h.2 (by rw [Nat.add_sub_cancel]; exact hc') (by omega) K' hlt (by omega)

theorem yOK_sound {N w W i3 YS K c cnt : Nat} (h : yOK N w W i3 YS K c cnt = true) :
    YRange N w W YS K (K + cnt) := by
  simp only [yOK, Bool.and_eq_true, Nat.ble_eq, Nat.beq_eq] at h
  obtain ⟨⟨⟨hK, hi⟩, hc⟩, hl⟩ := h
  exact yLoop_sound hi cnt K c hl hc hK

theorem YRange.trans {N w W YS a b c : Nat} (h1 : YRange N w W YS a b) (h2 : YRange N w W YS b c) :
    YRange N w W YS a c := by
  intro K ha hc
  rcases Nat.lt_or_ge K b with hb | hb
  · exact h1 K ha hb
  · exact h2 K hb hc

theorem YRange.mono {N w W YS a b a' b' : Nat} (h : YRange N w W YS a b) (ha : a ≤ a') (hb : b' ≤ b) :
    YRange N w W YS a' b' :=
  fun K h1 h2 => h K (by omega) (by omega)

theorem testBit_bmask {N w s0 K p : Nat} (h : (bmask N w s0 K).testBit p = true) :
    (w + 1) * (fB N w K - s0) ≤ p ∧ p < (w + 1) * (fB N w K - s0) + (w + 1) * bL N w K := by
  simp only [bmask, Nat.add_eq, Nat.mul_eq, Nat.sub_eq, pow_eq', shl_eq'',
    Nat.testBit_shiftLeft, Nat.testBit_two_pow_sub_one, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

theorem testBit_msk {N w s0 p : Nat} : ∀ ks : List Nat, (msk N w s0 ks).testBit p = true →
    ∃ K, K ∈ ks ∧ (bmask N w s0 K).testBit p = true := by
  intro ks
  induction ks with
  | nil =>
    intro h
    have e : msk N w s0 [] = 0 := rfl
    rw [e, Nat.zero_testBit] at h
    exact absurd h (by decide)
  | cons K ks ih =>
    intro h
    have e : msk N w s0 (K :: ks) = Nat.lor (bmask N w s0 K) (msk N w s0 ks) := rfl
    rw [e, Nat.lor_eq, Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with h | h
    · exact ⟨K, List.mem_cons.mpr (Or.inl rfl), h⟩
    · obtain ⟨K', hK', hb⟩ := ih h
      exact ⟨K', List.mem_cons.mpr (Or.inr hK'), hb⟩

theorem hitsOK_mem {N B E1 W CS A k0 x l0 cap : Nat} : ∀ ks : List Nat,
    hitsOK N B E1 W CS A k0 x l0 cap ks = true → ∀ K, K ∈ ks →
      k0 < K ∧ K < N ∧ (cap < K - k0 ∨
        (3 ^ K * cOf W CS K % 2 ^ W = 1 ∧
          tOK B E1 W A (2 ^ A) (2 ^ W) k0 x l0 (K - k0) (cOf W CS K) = true)) := by
  intro ks
  induction ks with
  | nil => intro _ K hK; simp at hK
  | cons K0 ks ih =>
    intro h K hK
    have e : hitsOK N B E1 W CS A k0 x l0 cap (K0 :: ks) =
      ((Nat.blt k0 K0 && Nat.blt K0 N &&
        cond (Nat.blt cap (Nat.sub K0 k0)) true
          (Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 K0) (cOf W CS K0)) (Nat.pow 2 W)) 1 &&
            tOK B E1 W A (Nat.pow 2 A) (Nat.pow 2 W) k0 x l0 (Nat.sub K0 k0) (cOf W CS K0))) &&
        hitsOK N B E1 W CS A k0 x l0 cap ks) := rfl
    rw [e, Bool.and_eq_true] at h
    rcases List.mem_cons.mp hK with hKe | hK'
    · rw [hKe]
      have h1 := h.1
      simp only [Bool.and_eq_true, Nat.blt_eq] at h1
      obtain ⟨⟨hk, hKN⟩, hc⟩ := h1
      refine ⟨hk, hKN, ?_⟩
      by_cases hcap : cap < K0 - k0
      · exact Or.inl hcap
      · right
        have hb : Nat.blt cap (Nat.sub K0 k0) = false := by
          rw [Bool.eq_false_iff]; intro h'; rw [Nat.blt_eq] at h'; exact hcap h'
        rw [hb, Bool.cond_false, Bool.and_eq_true, Nat.beq_eq] at hc
        exact ⟨hc.1, hc.2⟩
    · exact ih h.2 K hK'

/-- Positions: a guard bit inside block `K'` determines `K'`. -/
theorem idx_of_pos {f w i a m : Nat} (hw : w < f) (h1 : f * a ≤ f * i + w)
    (h2 : f * i + w < f * a + f * m) : a ≤ i ∧ i < a + m := by
  constructor
  · by_contra h
    have : f * (i + 1) ≤ f * a := Nat.mul_le_mul_left _ (by omega)
    rw [Nat.mul_add, Nat.mul_one] at this
    omega
  · by_contra h
    have : f * (a + m) ≤ f * i := Nat.mul_le_mul_left _ (by omega)
    rw [Nat.mul_add] at this
    omega

theorem aOf_lt {N k0 : Nat} (h : k0 < N) : aOf N k0 = N - k0 := by
  have hb : Nat.blt k0 N = true := by rw [Nat.blt_eq]; exact h
  show cond (Nat.blt k0 N) (Nat.sub N k0) 1 = N - k0
  rw [hb]
  rfl

/-- **Soundness of one query.** -/
theorem qCore_sound {N B E1 W w i3 CS k0 c0 A Y O G s0 l0 x t n YS : Nat} {ks : List Nat}
    (h : qCore N B E1 W w i3 CS k0 c0 A Y O G s0 l0 x t ks = true)
    (hi : 3 * i3 % 2 ^ W = 1) (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hA : A = N - k0) (hk0 : 1 ≤ k0)
    (hkN : k0 < N) (hl0 : 1 ≤ l0) (hl0W : l0 ≤ W) (hw1 : 1 ≤ w) (hw : w + N ≤ B + 3)
    (hx : x = c0 * (2 ^ W + 1 - 2 ^ l0) % 2 ^ W)
    (hs0 : s0 = fB N w (k0 + 1)) (hn : n = fB N w N - s0) (hY : Y = YS >>> ((w + 1) * s0))
    (hO : O = ones (w + 1) n) (hG : G = 2 ^ w * O) (hYlt : Y < 2 ^ ((w + 1) * n))
    (hYG : Y &&& G = 0) (hYS : YRange N w W YS (k0 + 1) N) : LCond B A k0 l0 := by
  simp only [qCore, Bool.and_eq_true, Nat.beq_eq, Nat.ble_eq] at h
  obtain ⟨⟨⟨⟨⟨hbit, hlt⟩, hjW⟩, hloop⟩, hZ⟩, hhits⟩ := h
  simp only [Nat.add_eq, Nat.sub_eq] at hlt hjW hhits
  have hz : x.testBit (A + t) = true := by
    have h1 := testBit_of_land hbit
    rwa [shiftRight_eq', Nat.testBit_shiftRight] at h1
  have hxW : x < 2 ^ W := by rw [hx]; exact Nat.mod_lt _ (Nat.two_pow_pos _)
  have hzW : A + t < W := testBit_lt_of_lt hxW hz
  intro k1 hk1 a a1 l1 k2 a2 ha hl1 hk2 h0 h1
  apply Nat.le_of_not_lt
  intro hbad
  rcases Nat.lt_or_ge k1 (1 + (A + t - l0)) with hk | hk
  swap
  · -- `k₁` beyond the cap: bit `A + t` of `a` would be set
    have hm := mod_eq_of_rel hc0 h0 (j := A + t + 1) (by omega) (by omega) (by omega)
    have hxm := x_mod (c0 := c0) (W := W) (j := A + t + 1) (l0 := l0) (by omega) (by omega)
    rw [← hxm, ← hx] at hm
    have e := congrArg (fun z => Nat.testBit z (A + t)) hm
    simp [Nat.testBit_mod_two_pow, testBit_small ha (Nat.le_add_right A t), hz] at e
  rcases Nat.lt_or_ge k1 A with hkA | hkA
  swap
  · -- `A ≤ k₁ ≤ cap`: Marshall's `k1Loop`
    have hcap : A ≤ A + t - l0 := by omega
    have hb : Nat.ble A (Nat.sub (Nat.add A t) l0) = true := by rw [Nat.ble_eq]; exact hcap
    rw [hb, Bool.cond_true, Bool.and_eq_true, Nat.beq_eq] at hloop
    obtain ⟨hcN, hl⟩ := hloop
    simp only [mod_eq', Nat.mul_eq, pow_eq', Nat.sub_eq, Nat.add_eq] at hcN hl
    have hcN' : 3 ^ (k0 + A - 1) * cOf W CS (N - 1) % 2 ^ W = 1 := by
      rw [show k0 + A - 1 = N - 1 by omega]; exact hcN
    have := k1Loop_sound (B := B) (E1 := E1) (A := A) hi hc0 hx hl0W _ A _ hl hcN' (by omega) k1 hkA
      (by omega)
    have := this a a1 l1 k2 a2 ha hl1 hk2 h0 h1
    omega
  -- `1 ≤ k₁ < A`: the join
  obtain ⟨c, hc, hfields⟩ := hYS (k0 + k1) (by omega) (by omega)
  have hkey := key (N := N) (B := B) (w := w) (W := W) hc0 hc h0 h1 (by rw [← hA]; exact ha) hl0 hk1
    (by omega) hl1 (by omega) hw hbad
  rw [← hA] at hkey
  -- the field position
  obtain ⟨L, hL⟩ : ∃ L, L = N + w - 1 - (k0 + k1) := ⟨_, rfl⟩
  have hLb : L = bL N w (k0 + k1) := by rw [hL, bL_eq]
  obtain ⟨l1s, hl1s⟩ : ∃ x, x = min l1 L := ⟨_, rfl⟩
  rw [← hL, ← hl1s] at hkey
  have hl1s1 : 1 ≤ l1s := by rw [hl1s]; exact Nat.le_min.mpr ⟨hl1, by omega⟩
  have hl1sL : l1s ≤ L := by rw [hl1s]; exact Nat.min_le_right _ _
  have hs0K : s0 ≤ fB N w (k0 + k1) := by rw [hs0]; exact fB_mono (by omega)
  have hKN : fB N w (k0 + k1) + bL N w (k0 + k1) ≤ fB N w N := fB_blk (by omega) (by omega) le_rfl hw1
  obtain ⟨i, hi_def⟩ : ∃ i, i = fB N w (k0 + k1) - s0 + (l1s - 1) := ⟨_, rfl⟩
  have hin : i < n := by rw [hi_def, hn]; omega
  have hfld : fld (w + 1) Y i = yf N w c (k0 + k1) l1s := by
    rw [hY, fld_shift, show s0 + i = fB N w (k0 + k1) + (l1s - 1) by omega,
      hfields (l1s - 1) (by omega), Nat.sub_add_cancel hl1s1]
  -- the two targets
  obtain ⟨hh, hhd⟩ : ∃ h, h = hq w A c0 l0 := ⟨_, rfl⟩
  have hhlt : hh < 2 ^ w := by rw [hhd, hq_eq]; exact Nat.mod_lt _ (Nat.two_pow_pos _)
  obtain ⟨hh2, hh2d⟩ : ∃ h, h = (hh + 2 ^ w - 1) % 2 ^ w := ⟨_, rfl⟩
  have hh2lt : hh2 < 2 ^ w := by rw [hh2d]; exact Nat.mod_lt _ (Nat.two_pow_pos _)
  have hYG' : Y &&& (2 ^ w * ones (w + 1) n) = 0 := by rw [← hO, ← hG]; exact hYG
  have z1 := zf hh hhlt n Y hYlt hYG' i hin
  have z2 := zf hh2 hh2lt n Y hYlt hYG' i hin
  have g1 := gbit (w := w) n i hin
  rw [← hO, ← hG] at z1 z2 g1
  have hmatch : fld (w + 1) Y i = hh ∨ fld (w + 1) Y i = hh2 := by
    rw [hfld, hh2d]
    rcases hkey with e | e
    · left; rw [e, hhd]
    · right; rw [hhd]; exact pred_mod (yf_lt _ _ _ _ _) e
  -- the guard bit of the hit is set in `Z`, hence in the mask
  have hZbit : (Nat.xor G (Nat.land (zOf w Y O G (hq w A c0 l0))
      (zOf w Y O G (Nat.mod (Nat.sub (Nat.add (hq w A c0 l0) (Nat.pow 2 w)) 1)
        (Nat.pow 2 w))))).testBit ((w + 1) * i + w) = true := by
    have ez1 : zOf w Y O G (hq w A c0 l0) = ((Y ^^^ hh * O) + (2 ^ w - 1) * O) &&& G := by
      rw [← hhd]; rfl
    have ez2 : zOf w Y O G (Nat.mod (Nat.sub (Nat.add (hq w A c0 l0) (Nat.pow 2 w)) 1)
        (Nat.pow 2 w)) = ((Y ^^^ hh2 * O) + (2 ^ w - 1) * O) &&& G := by
      rw [hh2d, hhd]; rfl
    rw [ez1, ez2, Nat.xor_eq, Nat.land_eq, Nat.testBit_xor, Nat.testBit_and, z1, z2, g1]
    rcases hmatch with e | e <;> simp [e]
  rw [← hZ, Nat.land_eq, Nat.testBit_and, Bool.and_eq_true] at hZbit
  have hMbit := hZbit
  obtain ⟨K', hK'mem, hK'bit⟩ := testBit_msk ks hMbit.2
  obtain ⟨hk0K', hK'N, hK'c⟩ := hitsOK_mem ks hhits K' hK'mem
  have hpos := testBit_bmask hK'bit
  have hidx := idx_of_pos (by omega : w < w + 1) hpos.1 hpos.2
  -- `K' = k₀ + k₁`
  have hKK : K' = k0 + k1 := by
    have hs0K' : s0 ≤ fB N w K' := by rw [hs0]; exact fB_mono (by omega)
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with hl | hg
    · have := fB_blk (N := N) (w := w) (by omega : 2 ≤ K') hl (by omega) hw1
      omega
    · have := fB_blk (N := N) (w := w) (by omega : 2 ≤ k0 + k1) hg (by omega) hw1
      omega
  subst hKK
  rcases hK'c with hcap | ⟨hcK, htok⟩
  · omega
  · rw [show k0 + k1 - k0 = k1 by omega] at htok
    have := tOK_sound htok hc0 hcK hx hl0W a a1 l1 k2 a2 ha hl1 hk2 h0 h1
    omega

theorem qBody_sound {N B E1 W w i3 CS k0 c0 A Y O G s0 l0 n YS : Nat} {ks : List Nat}
    (h : qBody N B E1 W w i3 CS k0 c0 A Y O G s0 l0 ks = true)
    (hi : 3 * i3 % 2 ^ W = 1) (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hA : A = N - k0) (hk0 : 1 ≤ k0)
    (hkN : k0 < N) (hl0 : 1 ≤ l0) (hl0W : l0 ≤ W) (hw1 : 1 ≤ w) (hw : w + N ≤ B + 3)
    (hs0 : s0 = fB N w (k0 + 1)) (hn : n = fB N w N - s0) (hY : Y = YS >>> ((w + 1) * s0))
    (hO : O = ones (w + 1) n) (hG : G = 2 ^ w * O) (hYlt : Y < 2 ^ ((w + 1) * n))
    (hYG : Y &&& G = 0) (hYS : YRange N w W YS (k0 + 1) N) : LCond B A k0 l0 :=
  qCore_sound h hi hc0 hA hk0 hkN hl0 hl0W hw1 hw rfl hs0 hn hY hO hG hYlt hYG hYS

theorem qLoop_sound {N B E1 W w i3 CS k0 c0 A Y O G s0 n YS : Nat}
    (hi : 3 * i3 % 2 ^ W = 1) (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hA : A = N - k0) (hk0 : 1 ≤ k0)
    (hkN : k0 < N) (hw1 : 1 ≤ w) (hw : w + N ≤ B + 3)
    (hs0 : s0 = fB N w (k0 + 1)) (hn : n = fB N w N - s0) (hY : Y = YS >>> ((w + 1) * s0))
    (hO : O = ones (w + 1) n) (hG : G = 2 ^ w * O) (hYlt : Y < 2 ^ ((w + 1) * n))
    (hYG : Y &&& G = 0) (hYS : YRange N w W YS (k0 + 1) N) : ∀ cs : List (List Nat), ∀ l,
      qLoop N B E1 W w i3 CS k0 c0 A Y O G s0 cs l = true → 1 ≤ l → l + cs.length ≤ W + 1 →
      ∀ l0, l ≤ l0 → l0 < l + cs.length → LCond B A k0 l0 := by
  intro cs
  induction cs with
  | nil => intro l _ _ _ l0 h1 h2; simp at h2; omega
  | cons ks cs ih =>
    intro l h hl hW l0 h1 h2
    have e : qLoop N B E1 W w i3 CS k0 c0 A Y O G s0 (ks :: cs) l =
        (qBody N B E1 W w i3 CS k0 c0 A Y O G s0 l ks &&
          qLoop N B E1 W w i3 CS k0 c0 A Y O G s0 cs (Nat.add l 1)) := rfl
    rw [e, Bool.and_eq_true] at h
    simp only [List.length_cons] at hW h2
    rcases Nat.eq_or_lt_of_le h1 with he | hlt
    · subst he
      exact qBody_sound h.1 hi hc0 hA hk0 hkN hl (by omega) hw1 hw hs0 hn hY hO hG hYlt hYG hYS
    · exact ih (l + 1) h.2 (by omega) (by omega) l0 hlt (by omega)

/-- **Soundness of the chunk checker.** -/
theorem chunk_sound {N B E1 W w i3 YS CS k0 c0 l : Nat} {cs : List (List Nat)}
    (h : chunkOK N B E1 W w i3 YS CS k0 c0 l cs = true) (hYS : YRange N w W YS (k0 + 1) N) :
    LRange3 N B k0 l (l + cs.length) := by
  simp only [chunkOK, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, Nat.beq_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hk0, hkN⟩, hl⟩, hw1⟩, hw⟩, hW⟩, hi⟩, hc0⟩, hYlt⟩, hYG⟩, hq⟩ := h
  simp only [Nat.add_eq, Nat.mul_eq, Nat.sub_eq, div_eq', mod_eq', pow_eq', shiftRight_eq',
    Nat.land_eq] at hw hW hi hc0 hYlt hYG
  have hO := ones_eq_div (f := w + 1) (n := fB N w N - fB N w (k0 + 1)) (by omega)
  intro l0 h1 h2
  rw [aOf_lt hkN]
  exact qLoop_sound (n := fB N w N - fB N w (k0 + 1)) (YS := YS) hi hc0 rfl hk0 hkN hw1 hw rfl rfl
    rfl hO rfl hYlt hYG hYS cs l hq hl hW l0 h1 h2

end MCycles.Join3
