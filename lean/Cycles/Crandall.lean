import Cycles.Korec

/-!
# T0048: many integers reach `1` (a weak Crandall-type bound)

Marshall's library states `Collatz.KrasikovLagariasTheorem`: eventually at least `x^0.84` of the
integers `n ≤ x` reach `1` under `C`. This file proves the same statement with exponent `1/5`:

`crandall : ∀ᶠ x : ℕ in atTop, (x : ℝ) ^ (1/5 : ℝ) ≤ #{n ≤ x | Reaches C n 1}`.

This is a formalisation of a known weak result (Crandall 1978 proved `x^c` for some `c > 0`;
Krasikov and Lagarias have `0.84`), not new mathematics.

Proof. A binary tree of predecessors. For odd `m` with `3 ∤ m` the numbers `2^j m`, `1 ≤ j ≤ 6`,
run through all units mod `9` (`2` generates `(ℤ/9)^×`); exactly two of them are `≡ 4, 7 (mod 9)`.
For those `j` the child `c = (2^j m − 1)/3` is odd, `3 ∤ c`, `C c = 2^j m`, so `c` reaches `1` if
`m` does, and `c ≤ 22 m`. A child determines its parent (the odd part of `3c + 1`), so the `k`-th
level of the tree from `1` has `2^k` distinct elements, all `≤ 22^k`. Finally `22^{k+1} ≤ 32^k`
for `k ≥ 9`.

Test `3x+d`: the tree uses `d = 1` (the parent is the odd part of `3c + 1`); for `3x + d` the same
construction with `(2^j m − d)/3` works whenever `3 ∤ d`, so the bound says nothing specific about
`d = 1` beyond the root `1`.
-/

namespace Cycles.Crandall

open Collatz Finset Filter

/-- Halving: `C^[j] (2^j y) = y`. -/
theorem C_halve (y : ℕ) : ∀ j, C^[j] (2 ^ j * y) = y := by
  intro j
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Function.iterate_succ_apply, pow_succ, mul_comm (2 ^ j) 2, mul_assoc,
      C_even (by omega), Nat.mul_div_cancel_left _ (by norm_num), ih]

/-- The two exponents `j ∈ [1, 6]` with `2^j m ≡ 4, 7 (mod 9)`, by the residue of `m` mod `9`. -/
def jA (r : ℕ) : ℕ :=
  if r = 1 then 2 else if r = 2 then 1 else if r = 4 then 2 else if r = 5 then 3
  else if r = 7 then 4 else 1

def jB (r : ℕ) : ℕ :=
  if r = 1 then 4 else if r = 2 then 3 else if r = 4 then 6 else if r = 5 then 5
  else if r = 7 then 6 else 5

/-- The child of `m` with exponent `j`. -/
def kid (m j : ℕ) : ℕ := (2 ^ j * m - 1) / 3

/-- The two children of `m`. -/
def kids (m : ℕ) : Finset ℕ := {kid m (jA (m % 9)), kid m (jB (m % 9))}

/-- A live node: odd, prime to `3`, reaches `1`. -/
def Live (m : ℕ) : Prop := m % 2 = 1 ∧ m % 3 ≠ 0 ∧ Reaches C m 1

theorem residue_A (m : ℕ) (h2 : m % 2 = 1) (h3 : m % 3 ≠ 0) :
    1 ≤ jA (m % 9) ∧ jA (m % 9) ≤ 6 ∧
      ((2 ^ jA (m % 9) * m) % 9 = 4 ∨ (2 ^ jA (m % 9) * m) % 9 = 7) := by
  have hr : m % 9 < 9 := Nat.mod_lt _ (by norm_num)
  have hm : (2 ^ jA (m % 9) * m) % 9 = (2 ^ jA (m % 9) % 9 * (m % 9)) % 9 := Nat.mul_mod _ _ _
  rw [hm]
  have h3' : m % 9 % 3 ≠ 0 := by omega
  generalize m % 9 = r at hr h3' ⊢
  interval_cases r <;> simp_all [jA]

theorem residue_B (m : ℕ) (h2 : m % 2 = 1) (h3 : m % 3 ≠ 0) :
    1 ≤ jB (m % 9) ∧ jB (m % 9) ≤ 6 ∧
      ((2 ^ jB (m % 9) * m) % 9 = 4 ∨ (2 ^ jB (m % 9) * m) % 9 = 7) := by
  have hr : m % 9 < 9 := Nat.mod_lt _ (by norm_num)
  have hm : (2 ^ jB (m % 9) * m) % 9 = (2 ^ jB (m % 9) % 9 * (m % 9)) % 9 := Nat.mul_mod _ _ _
  rw [hm]
  have h3' : m % 9 % 3 ≠ 0 := by omega
  generalize m % 9 = r at hr h3' ⊢
  interval_cases r <;> simp_all [jB]

theorem jA_ne_jB (r : ℕ) (hr : r < 9) : jA r ≠ jB r := by
  interval_cases r <;> simp [jA, jB]

/-- Properties of a child. -/
theorem kid_props {m j : ℕ} (hm : Live m) (hj1 : 1 ≤ j) (hj6 : j ≤ 6)
    (h9 : (2 ^ j * m) % 9 = 4 ∨ (2 ^ j * m) % 9 = 7) :
    Live (kid m j) ∧ 3 * kid m j + 1 = 2 ^ j * m ∧ kid m j ≤ 22 * m ∧ 0 < kid m j := by
  obtain ⟨h2, h3, ⟨k, hk⟩⟩ := hm
  set x := 2 ^ j * m with hx
  have hxe : x % 2 = 0 := by
    rw [hx, show j = (j - 1) + 1 by omega, pow_succ]
    rw [show 2 ^ (j - 1) * 2 * m = 2 * (2 ^ (j - 1) * m) by ring]
    exact Nat.mul_mod_right 2 _
  have hx64 : x ≤ 64 * m := by
    rw [hx]
    exact Nat.mul_le_mul_right m (le_trans (Nat.pow_le_pow_right (by norm_num) hj6) (by norm_num))
  have e3 : 3 * kid m j + 1 = x := by unfold kid; rw [← hx]; omega
  have hodd : kid m j % 2 = 1 := by unfold kid; rw [← hx]; omega
  have h3c : kid m j % 3 ≠ 0 := by unfold kid; rw [← hx]; omega
  refine ⟨⟨hodd, h3c, ⟨k + j + 1, ?_⟩⟩, e3, by unfold kid; rw [← hx]; omega,
    by unfold kid; rw [← hx]; omega⟩
  rw [add_assoc, Function.iterate_add_apply, Function.iterate_add_apply, Function.iterate_one,
    C_odd hodd, e3, hx, C_halve, hk]

theorem kids_live {m : ℕ} (hm : Live m) : ∀ c ∈ kids m, Live c ∧ c ≤ 22 * m ∧ 0 < c := by
  intro c hc
  simp only [kids, mem_insert, mem_singleton] at hc
  obtain ⟨a1, a6, a9⟩ := residue_A m hm.1 hm.2.1
  obtain ⟨b1, b6, b9⟩ := residue_B m hm.1 hm.2.1
  rcases hc with rfl | rfl
  · obtain ⟨h1, -, h2, h3⟩ := kid_props hm a1 a6 a9; exact ⟨h1, h2, h3⟩
  · obtain ⟨h1, -, h2, h3⟩ := kid_props hm b1 b6 b9; exact ⟨h1, h2, h3⟩

theorem kids_card {m : ℕ} (hm : Live m) : (kids m).card = 2 := by
  obtain ⟨a1, a6, a9⟩ := residue_A m hm.1 hm.2.1
  obtain ⟨b1, b6, b9⟩ := residue_B m hm.1 hm.2.1
  have eA := (kid_props hm a1 a6 a9).2.1
  have eB := (kid_props hm b1 b6 b9).2.1
  have hne : kid m (jA (m % 9)) ≠ kid m (jB (m % 9)) := by
    intro h
    rw [h] at eA
    have e : 2 ^ jA (m % 9) * m = 2 ^ jB (m % 9) * m := eA.symm.trans eB
    have hm0 : 0 < m := by have := hm.1; omega
    have := Nat.pow_right_injective le_rfl (Nat.eq_of_mul_eq_mul_right hm0 e)
    exact jA_ne_jB _ (Nat.mod_lt _ (by norm_num)) this
  simp [kids, card_insert_of_notMem, hne]

/-- `2^i a = 2^j b` with `a, b` odd forces `a = b`. -/
theorem odd_part_eq {i j a b : ℕ} (ha : a % 2 = 1) (hb : b % 2 = 1)
    (h : 2 ^ i * a = 2 ^ j * b) : a = b := by
  rcases lt_trichotomy i j with hij | rfl | hij
  · have : 2 ^ i * a = 2 ^ i * (2 ^ (j - i) * b) := by
      rw [h, ← mul_assoc, ← pow_add, Nat.add_sub_cancel' hij.le]
    have e := Nat.eq_of_mul_eq_mul_left (by positivity) this
    rw [show j - i = (j - i - 1) + 1 by omega, pow_succ] at e
    rw [e] at ha
    rw [show 2 ^ (j - i - 1) * 2 * b = 2 * (2 ^ (j - i - 1) * b) by ring] at ha
    omega
  · exact Nat.eq_of_mul_eq_mul_left (by positivity) h
  · have : 2 ^ j * b = 2 ^ j * (2 ^ (i - j) * a) := by
      rw [← h, ← mul_assoc, ← pow_add, Nat.add_sub_cancel' hij.le]
    have e := Nat.eq_of_mul_eq_mul_left (by positivity) this
    rw [show i - j = (i - j - 1) + 1 by omega, pow_succ] at e
    rw [e] at hb
    rw [show 2 ^ (i - j - 1) * 2 * a = 2 * (2 ^ (i - j - 1) * a) by ring] at hb
    omega

/-- Children of distinct live nodes are distinct. -/
theorem kids_disjoint {m m' : ℕ} (hm : Live m) (hm' : Live m') (hne : m ≠ m') :
    Disjoint (kids m) (kids m') := by
  rw [Finset.disjoint_left]
  intro c hc hc'
  have parent : ∀ {m : ℕ}, Live m → c ∈ kids m → ∃ j, 3 * c + 1 = 2 ^ j * m := by
    intro m hm hc
    simp only [kids, mem_insert, mem_singleton] at hc
    obtain ⟨a1, a6, a9⟩ := residue_A m hm.1 hm.2.1
    obtain ⟨b1, b6, b9⟩ := residue_B m hm.1 hm.2.1
    rcases hc with rfl | rfl
    · exact ⟨_, (kid_props hm a1 a6 a9).2.1⟩
    · exact ⟨_, (kid_props hm b1 b6 b9).2.1⟩
  obtain ⟨j, hj⟩ := parent hm hc
  obtain ⟨j', hj'⟩ := parent hm' hc'
  exact hne (odd_part_eq hm.1 hm'.1 (hj.symm.trans hj'))

/-- The levels of the tree. -/
def level : ℕ → Finset ℕ
  | 0 => {1}
  | k + 1 => (level k).biUnion kids

theorem level_props : ∀ k, (∀ m ∈ level k, Live m ∧ m ≤ 22 ^ k ∧ 0 < m) ∧ (level k).card = 2 ^ k
  | 0 => by
    refine ⟨?_, by simp [level]⟩
    intro m hm
    simp only [level, mem_singleton] at hm
    subst hm
    exact ⟨⟨rfl, by norm_num, ⟨0, rfl⟩⟩, by norm_num, by norm_num⟩
  | k + 1 => by
    obtain ⟨ih1, ih2⟩ := level_props k
    refine ⟨?_, ?_⟩
    · intro c hc
      simp only [level, mem_biUnion] at hc
      obtain ⟨m, hm, hcm⟩ := hc
      obtain ⟨hl, hle, -⟩ := ih1 m hm
      obtain ⟨h1, h2, h3⟩ := kids_live hl c hcm
      exact ⟨h1, by rw [pow_succ]; nlinarith, h3⟩
    · simp only [level]
      rw [card_biUnion (fun m hm m' hm' hne => kids_disjoint (ih1 m hm).1 (ih1 m' hm').1 hne),
        sum_congr rfl (fun m hm => kids_card (ih1 m hm).1), sum_const, ih2, smul_eq_mul, pow_succ]

open Classical in
/-- `2^k` integers `≤ 22^k` reach `1`. -/
theorem count_ge (k x : ℕ) (hx : 22 ^ k ≤ x) :
    2 ^ k ≤ ((range (x + 1)).filter (fun n => Reaches C n 1)).card := by
  obtain ⟨h1, h2⟩ := level_props k
  rw [← h2]
  apply card_le_card
  intro m hm
  obtain ⟨hl, hle, -⟩ := h1 m hm
  simp only [mem_filter, mem_range]
  exact ⟨by omega, hl.2.2⟩

theorem pow_cmp : ∀ k, 9 ≤ k → 22 ^ (k + 1) ≤ 32 ^ k := by
  intro k hk
  induction k, hk using Nat.le_induction with
  | base => norm_num
  | succ k hk ih =>
    rw [pow_succ, pow_succ 32]
    exact Nat.mul_le_mul_right 22 ih |>.trans (Nat.mul_le_mul_left _ (by norm_num))

open Classical in
/-- **A weak Krasikov–Lagarias bound** (Crandall type): eventually at least `x^{1/5}` of the
integers `n ≤ x` reach `1` under `C`. -/
theorem crandall :
    ∀ᶠ x : ℕ in atTop, (x : ℝ) ^ ((1 : ℝ) / 5) ≤
      ((range (x + 1)).filter (fun n => Reaches C n 1)).card := by
  rw [eventually_atTop]
  refine ⟨22 ^ 9, fun x hx => ?_⟩
  have hx0 : x ≠ 0 := by positivity
  set k := Nat.log 22 x with hk
  have hk9 : 9 ≤ k := Nat.le_log_of_pow_le (by norm_num) hx
  have hlo : 22 ^ k ≤ x := Nat.pow_log_le_self 22 hx0
  have hhi : x < 22 ^ (k + 1) := Nat.lt_pow_succ_log_self (by norm_num) x
  have hx32 : x ≤ (2 ^ k) ^ 5 := by
    have := pow_cmp k hk9
    rw [← pow_mul, mul_comm, pow_mul]
    norm_num
    omega
  have hcount := count_ge k x hlo
  have hR : (x : ℝ) ≤ ((2 : ℝ) ^ k) ^ (5 : ℕ) := by exact_mod_cast hx32
  have hroot : (((2 : ℝ) ^ k) ^ (5 : ℕ)) ^ ((1 : ℝ) / 5) = (2 : ℝ) ^ k := by
    have := Real.pow_rpow_inv_natCast (x := (2 : ℝ) ^ k) (by positivity) (n := 5) (by norm_num)
    rw [show ((1 : ℝ) / 5) = ((5 : ℕ) : ℝ)⁻¹ by norm_num]
    exact this
  calc (x : ℝ) ^ ((1 : ℝ) / 5) ≤ (((2 : ℝ) ^ k) ^ (5 : ℕ)) ^ ((1 : ℝ) / 5) :=
        Real.rpow_le_rpow (by positivity) hR (by norm_num)
    _ = (2 : ℝ) ^ k := hroot
    _ ≤ _ := by exact_mod_cast hcount

end Cycles.Crandall
