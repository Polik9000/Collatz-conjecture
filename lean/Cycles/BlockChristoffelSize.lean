import Cycles.BlockChristoffelCore

/-!
# Block-Christoffel words `φ(C)` (T0028): sizes and Theorem B

`k = P m` (length of `φ(C)`), `x = ones x₀ 0 k` (odd steps), `Λ = k log 2 − x log 3 > 0`.

* exact walk (Lemma V, multiplicative): `X_{s+i} 2^i 3^x ≤ X_s 3^{ones s i} 2^k`;
* Lemma O (block form): over `J` whole blocks the walk `o log 3 − i log 2` is at most
  `λ log 3` (balance `|na·m − J·A| ≤ m` of the mechanical word and `A L_X + (m − A) L_Y = −Λ ≤ 0`);
* Lemma M: `3 b Λ ≤ x` for every lower bound `b ≥ 1` of the cycle;
* **Theorem B.** For `m ≥ 3`: `(m − 2) μ log 2 + log (3Λ) ≤ log x + λ log 6 + Λ`.
-/

namespace Cycles.BlockChristoffel

open Collatz Cycles.Repeats Finset

variable {A m r lx ly : ℕ}

/-- Exact walk over `i ≤ k` steps. -/
theorem walk_exact {x₀ k : ℕ} (hc : Cyc x₀ k) (s i : ℕ) (hi : i ≤ k) :
    T^[s + i] x₀ * 2 ^ i * 3 ^ ones x₀ 0 k ≤ T^[s] x₀ * 3 ^ ones x₀ s i * 2 ^ k := by
  have hl := lower_chain x₀ (s + i) (k - i)
  rw [show s + i + (k - i) = s + k by omega, hc.iter_per s] at hl
  have hw : ones x₀ s i + ones x₀ (s + i) (k - i) = ones x₀ 0 k := by
    rw [← ones_add, show i + (k - i) = k by omega, hc.ones_window]
  rw [← hw, pow_add]
  calc T^[s + i] x₀ * 2 ^ i * (3 ^ ones x₀ s i * 3 ^ ones x₀ (s + i) (k - i))
      = (T^[s + i] x₀ * 3 ^ ones x₀ (s + i) (k - i)) * (2 ^ i * 3 ^ ones x₀ s i) := by ring
    _ ≤ (T^[s] x₀ * 2 ^ (k - i)) * (2 ^ i * 3 ^ ones x₀ s i) := Nat.mul_le_mul_right _ hl
    _ = T^[s] x₀ * 3 ^ ones x₀ s i * (2 ^ (k - i) * 2 ^ i) := by ring
    _ = T^[s] x₀ * 3 ^ ones x₀ s i * 2 ^ k := by rw [← pow_add, show k - i + i = k by omega]

/-- Letters `a` among `J` letters from `j`. -/
def na (A m r j J : ℕ) : ℕ := ∑ i ∈ range J, cl A m r (j + i)

/-- Letters `b` among `J` letters from `j`. -/
def nb (A m r j J : ℕ) : ℕ := ∑ i ∈ range J, (1 - cl A m r (j + i))

/-- Number of `1`s in a block. -/
def ones1 (l : ℕ) (w : ℕ → ℕ) : ℕ := ((range l).filter (fun o => w o = 1)).card

theorem na_add_nb (hm : 0 < m) (hA : A ≤ m) (j J : ℕ) : na A m r j J + nb A m r j J = J := by
  unfold na nb
  rw [← sum_add_distrib]
  have : ∀ i ∈ range J, cl A m r (j + i) + (1 - cl A m r (j + i)) = 1 := by
    intro i _; have := cl_le_one (r := r) hm hA (j + i); omega
  rw [sum_congr rfl this]; simp

theorem na_eq (j : ℕ) : ∀ J, Nm A m r (j + J) = Nm A m r j + na A m r j J := by
  intro J
  induction J with
  | zero => simp [na]
  | succ J ih =>
    unfold na; rw [sum_range_succ]; unfold na at ih
    have := Nm_le_succ (A := A) (m := m) (r := r) (j + J)
    have hcl : cl A m r (j + J) = Nm A m r (j + J + 1) - Nm A m r (j + J) := rfl
    rw [show j + (J + 1) = j + J + 1 by omega]
    omega

/-- **Balance** of the mechanical word: `|na · m − J · A| ≤ m`. -/
theorem balance (hm : 0 < m) (j J : ℕ) :
    na A m r j J * m ≤ J * A + m ∧ J * A ≤ na A m r j J * m + m := by
  have e : na A m r j J = V A m r j J := by
    have h1 := na_eq (A := A) (m := m) (r := r) j J
    have h2 := Nm_add (A := A) (r := r) hm j J
    omega
  rw [e]
  unfold V
  have hs : sres A m r j < m := Nat.mod_lt _ hm
  have h1 := Nat.div_mul_le_self (sres A m r j + J * A) m
  have h2 := Nat.lt_div_mul_add (a := sres A m r j + J * A) hm
  constructor <;> omega

theorem block_ones {x₀ : ℕ} {wX wY : ℕ → ℕ} (hm : 0 < m) (hc : Cyc x₀ (P A m r lx ly m))
    (hw : IsWord A m r lx ly x₀ wX wY) (j : ℕ) :
    ones x₀ (P A m r lx ly j) (blen A m r lx ly j) =
      if cl A m r j = 1 then ones1 lx wX else ones1 ly wY := by
  have hw' := word_all hm hc hw j
  unfold ones ones1
  by_cases h : cl A m r j = 1
  · have hb : blen A m r lx ly j = lx := by unfold blen; rw [ite_eq_left h]
    rw [ite_eq_left h, hb]
    congr 1
    apply filter_congr
    intro o ho
    rw [hw' o (by rw [hb]; exact mem_range.mp ho), ite_eq_left h]
  · have hb : blen A m r lx ly j = ly := by unfold blen; rw [ite_eq_right h]
    rw [ite_eq_right h, hb]
    congr 1
    apply filter_congr
    intro o ho
    rw [hw' o (by rw [hb]; exact mem_range.mp ho), ite_eq_right h]

/-- **Windows of whole blocks.** -/
theorem window {x₀ : ℕ} {wX wY : ℕ → ℕ} (hm : 0 < m) (hA : A ≤ m) (hc : Cyc x₀ (P A m r lx ly m))
    (hw : IsWord A m r lx ly x₀ wX wY) (j : ℕ) :
    ∀ J, P A m r lx ly (j + J) = P A m r lx ly j + (na A m r j J * lx + nb A m r j J * ly) ∧
      ones x₀ (P A m r lx ly j) (na A m r j J * lx + nb A m r j J * ly) =
        na A m r j J * ones1 lx wX + nb A m r j J * ones1 ly wY := by
  intro J
  induction J with
  | zero => simp [na, nb, ones_zero]
  | succ J ih =>
    obtain ⟨h1, h2⟩ := ih
    have hcl := cl_le_one (r := r) hm hA (j + J)
    have hna : na A m r j (J + 1) = na A m r j J + cl A m r (j + J) := by
      unfold na; rw [sum_range_succ]
    have hnb : nb A m r j (J + 1) = nb A m r j J + (1 - cl A m r (j + J)) := by
      unfold nb; rw [sum_range_succ]
    have hb := block_ones hm hc hw (j + J)
    rw [show j + (J + 1) = (j + J) + 1 by omega]
    simp only [P]
    rw [hna, hnb]
    set a := na A m r j J
    set b := nb A m r j J
    rcases Nat.lt_or_ge (cl A m r (j + J)) 1 with h0 | h0
    · have hc0 : cl A m r (j + J) = 0 := by omega
      have hbl : blen A m r lx ly (j + J) = ly := by unfold blen; rw [hc0]; simp
      rw [hbl, hc0, ite_eq_right (by norm_num)] at hb
      rw [hbl, hc0]
      refine ⟨by rw [h1]; ring, ?_⟩
      rw [show (a + 0) * lx + (b + (1 - 0)) * ly = (a * lx + b * ly) + ly by ring, ones_add,
        ← h1, hb, h2]
      ring
    · have hc1 : cl A m r (j + J) = 1 := by omega
      have hbl : blen A m r lx ly (j + J) = lx := by unfold blen; rw [hc1]; simp
      rw [hbl, hc1, ite_eq_left rfl] at hb
      rw [hbl, hc1]
      refine ⟨by rw [h1]; ring, ?_⟩
      rw [show (a + 1) * lx + (b + (1 - 1)) * ly = (a * lx + b * ly) + lx by ring, ones_add,
        ← h1, hb, h2]
      ring

/-- Whole cycle: `na 0 m = A`. -/
theorem na_full (hm : 0 < m) : na A m r 0 m = A := by
  have h1 := na_eq (A := A) (m := m) (r := r) 0 m
  have h2 := Nm_add_m (A := A) (r := r) hm 0
  rw [zero_add] at h1 h2
  omega

theorem T_pos {y : ℕ} (hy : 0 < y) : 0 < T y := by
  unfold T; split_ifs <;> omega

theorem iter_pos {y : ℕ} (hy : 0 < y) : ∀ n, 0 < T^[n] y := by
  intro n
  induction n with
  | zero => exact hy
  | succ n ih => rw [Function.iterate_succ_apply']; exact T_pos ih

/-- `3^x < 2^k`. -/
theorem three_pow_lt {x₀ k : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀) :
    3 ^ ones x₀ 0 k < 2 ^ k := by
  have h := hc.three_pow_le hx₀
  have hne : 3 ^ ones x₀ 0 k ≠ 2 ^ k := by
    intro he
    have h3 : Odd (3 ^ ones x₀ 0 k) := Odd.pow (by decide)
    have h2 : Even (2 ^ k) := (Nat.even_pow' hc.pos.ne').mpr even_two
    rw [he] at h3
    exact (Nat.not_even_iff_odd.mpr h3) h2
  omega

/-- `Λ > 0`. -/
theorem lam_pos {x₀ k : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀) :
    0 < (k : ℝ) * Real.log 2 - (ones x₀ 0 k : ℝ) * Real.log 3 := by
  have h := three_pow_lt hc hx₀
  have hR : ((3 : ℝ) ^ ones x₀ 0 k) < (2 : ℝ) ^ k := by exact_mod_cast h
  have := Real.log_lt_log (by positivity) hR
  rw [Real.log_pow, Real.log_pow] at this
  linarith

/-- **Lemma M (real form):** `3 b Λ ≤ x` for every lower bound `b ≥ 1` of the cycle. -/
theorem lemmaM_real {x₀ k b : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀) (hb0 : 0 < b)
    (hb : ∀ j, b ≤ T^[j] x₀) :
    3 * (b : ℝ) * ((k : ℝ) * Real.log 2 - (ones x₀ 0 k : ℝ) * Real.log 3) ≤ ones x₀ 0 k := by
  have h := hc.lemmaM hx₀ hb
  set x := ones x₀ 0 k
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb0
  have hR : ((2 : ℝ) ^ k * (b : ℝ) ^ x) ≤ (3 * (b : ℝ) + 1) ^ x := by exact_mod_cast h
  have hl := Real.log_le_log (by positivity) hR
  rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow, Real.log_pow] at hl
  -- `log (3b+1) − log 3 − log b = log (1 + 1/(3b)) ≤ 1/(3b)`
  have hq : Real.log (3 * b + 1) - Real.log 3 - Real.log b ≤ 1 / (3 * b) := by
    have e : Real.log (3 * b + 1) - Real.log 3 - Real.log b = Real.log ((3 * b + 1) / (3 * b)) := by
      rw [Real.log_div (by positivity) (by positivity), Real.log_mul (by norm_num) hbR.ne']
      ring
    rw [e]
    have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < (3 * b + 1) / (3 * b) by positivity)
    have e2 : (3 * (b : ℝ) + 1) / (3 * b) - 1 = 1 / (3 * b) := by field_simp; ring
    linarith
  have hx0 : (0 : ℝ) ≤ x := by positivity
  have h1 : (k : ℝ) * Real.log 2 - x * Real.log 3 ≤ x * (1 / (3 * b)) := by nlinarith
  have h2 : x * (1 / (3 * (b : ℝ))) * (3 * b) = x := by field_simp
  have h3 : 3 * (b : ℝ) * ((k : ℝ) * Real.log 2 - x * Real.log 3) ≤
      3 * b * (x * (1 / (3 * b))) := mul_le_mul_of_nonneg_left h1 (by positivity)
  linarith

/-- **Lemma O (block form).** The walk over `J ≤ m` whole blocks from `j0` is at most `λ log 3`. -/
theorem walk_blocks (hm : 0 < m) (hA : A ≤ m) {lam : ℕ} (hlx : lx ≤ lam) (hly : ly ≤ lam)
    {xX xY : ℕ} (hxX : xX ≤ lx) (hxY : xY ≤ ly) (j0 J : ℕ) (Λ : ℝ) (hΛ : 0 ≤ Λ)
    (hfull : (A : ℝ) * (xX * Real.log 3 - lx * Real.log 2) +
      ((m : ℝ) - A) * (xY * Real.log 3 - ly * Real.log 2) = -Λ) :
    (na A m r j0 J : ℝ) * (xX * Real.log 3 - lx * Real.log 2) +
      (nb A m r j0 J : ℝ) * (xY * Real.log 3 - ly * Real.log 2) ≤ lam * Real.log 3 := by
  obtain ⟨b1, b2⟩ := balance (A := A) (r := r) hm j0 J
  have hsum := na_add_nb (r := r) hm hA j0 J
  set a := na A m r j0 J
  set b := nb A m r j0 J
  set LX := (xX : ℝ) * Real.log 3 - lx * Real.log 2
  set LY := (xY : ℝ) * Real.log 3 - ly * Real.log 2
  have hl2 : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  have hl23 : Real.log 2 < Real.log 3 := Real.log_lt_log (by norm_num) (by norm_num)
  have hbR : (b : ℝ) = J - a := by
    have : ((a + b : ℕ) : ℝ) = J := by rw [hsum]
    push_cast at this; linarith
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm
  have e : (m : ℝ) * (a * LX + b * LY) = J * (A * LX + (m - A) * LY) + (a * m - J * A) * (LX - LY) := by
    rw [hbR]; ring
  have hb1 : (a : ℝ) * m ≤ J * A + m := by exact_mod_cast b1
  have hb2 : (J : ℝ) * A ≤ a * m + m := by exact_mod_cast b2
  have hD : |(a : ℝ) * m - J * A| ≤ m := by rw [abs_le]; constructor <;> linarith
  have hxXR : (xX : ℝ) ≤ lx := by exact_mod_cast hxX
  have hxYR : (xY : ℝ) ≤ ly := by exact_mod_cast hxY
  have hlxR : (lx : ℝ) ≤ lam := by exact_mod_cast hlx
  have hlyR : (ly : ℝ) ≤ lam := by exact_mod_cast hly
  have hxX0 : (0 : ℝ) ≤ xX := by positivity
  have hxY0 : (0 : ℝ) ≤ xY := by positivity
  have hL : |LX - LY| ≤ lam * Real.log 3 := by
    rw [abs_le]; constructor
    · -- LY − LX ≤ ly log 3 − ly log 2 + lx log 2
      have h1 : (xY : ℝ) * Real.log 3 ≤ ly * Real.log 3 :=
        mul_le_mul_of_nonneg_right hxYR (by linarith)
      have h2 : (0 : ℝ) ≤ xX * Real.log 3 := by positivity
      have h3 : (ly : ℝ) * (Real.log 3 - Real.log 2) ≤ lam * (Real.log 3 - Real.log 2) :=
        mul_le_mul_of_nonneg_right hlyR (by linarith)
      have h4 : (lx : ℝ) * Real.log 2 ≤ lam * Real.log 2 := mul_le_mul_of_nonneg_right hlxR hl2.le
      simp only [LX, LY]; nlinarith
    · have h1 : (xX : ℝ) * Real.log 3 ≤ lx * Real.log 3 :=
        mul_le_mul_of_nonneg_right hxXR (by linarith)
      have h2 : (0 : ℝ) ≤ xY * Real.log 3 := by positivity
      have h3 : (lx : ℝ) * (Real.log 3 - Real.log 2) ≤ lam * (Real.log 3 - Real.log 2) :=
        mul_le_mul_of_nonneg_right hlxR (by linarith)
      have h4 : (ly : ℝ) * Real.log 2 ≤ lam * Real.log 2 := mul_le_mul_of_nonneg_right hlyR hl2.le
      simp only [LX, LY]; nlinarith
  have hprod : ((a : ℝ) * m - J * A) * (LX - LY) ≤ m * (lam * Real.log 3) := by
    calc ((a : ℝ) * m - J * A) * (LX - LY) ≤ |((a : ℝ) * m - J * A) * (LX - LY)| := le_abs_self _
      _ = |(a : ℝ) * m - J * A| * |LX - LY| := abs_mul _ _
      _ ≤ m * (lam * Real.log 3) := mul_le_mul hD hL (abs_nonneg _) hmR.le
  have hJ : (0 : ℝ) ≤ J := by positivity
  have hfull' : (A : ℝ) * LX + ((m : ℝ) - A) * LY = -Λ := hfull
  have h5 : (m : ℝ) * (a * LX + b * LY) ≤ m * (lam * Real.log 3) := by
    rw [e, hfull']; nlinarith
  exact le_of_mul_le_mul_left h5 hmR

theorem ones1_le (l : ℕ) (w : ℕ → ℕ) : ones1 l w ≤ l := by
  unfold ones1
  calc ((range l).filter (fun o => w o = 1)).card ≤ (range l).card := card_filter_le _ _
    _ = l := card_range l

/-- **Theorem B (T0016 Corollary B, formal block form).** If the parity word of a cycle of `T`
through `x₀ > 0` is `φ(C)` (`C` a rotated mechanical word of length `m ≥ 3`, `1 ≤ μ ≤ |X|, |Y| ≤ λ`),
then with `k = |φ(C)|`, `x` odd steps and `Λ = k log 2 − x log 3 > 0`:
`(m − 2) μ log 2 + log (3Λ) ≤ log x + λ log 6 + Λ`. -/
theorem thmB {x₀ μ lam : ℕ} {wX wY : ℕ → ℕ} (hm3 : 3 ≤ m) (hA : A ≤ m) (hlx : 1 ≤ lx)
    (hly : 1 ≤ ly) (hμx : μ ≤ lx) (hμy : μ ≤ ly) (hlamx : lx ≤ lam) (hlamy : ly ≤ lam)
    (hc : Cyc x₀ (P A m r lx ly m)) (hw : IsWord A m r lx ly x₀ wX wY) (hx₀ : 0 < x₀) :
    ((m : ℝ) - 2) * μ * Real.log 2 +
        Real.log (3 * ((P A m r lx ly m : ℝ) * Real.log 2 -
          (ones x₀ 0 (P A m r lx ly m) : ℝ) * Real.log 3)) ≤
      Real.log (ones x₀ 0 (P A m r lx ly m)) + lam * Real.log 6 +
        ((P A m r lx ly m : ℝ) * Real.log 2 - (ones x₀ 0 (P A m r lx ly m) : ℝ) * Real.log 3) := by
  have hm : 0 < m := by omega
  set k := P A m r lx ly m with hkdef
  set x := ones x₀ 0 k with hxdef
  set Λ := (k : ℝ) * Real.log 2 - (x : ℝ) * Real.log 3 with hΛdef
  have hΛ : 0 < Λ := lam_pos hc hx₀
  have hmono := P_strictMono (A := A) (m := m) (r := r) hlx hly
  -- the minimum
  obtain ⟨i0, hi0, hmin⟩ := exists_min_image (range k) (fun i => T^[i] x₀)
    (nonempty_range_iff.mpr hc.pos.ne')
  set Xmin := T^[i0] x₀ with hXmindef
  have hminall : ∀ j, Xmin ≤ T^[j] x₀ := fun j => by
    rw [hc.iter_mod j]; exact hmin _ (mem_range.mpr (Nat.mod_lt _ hc.pos))
  have hXmin0 : 0 < Xmin := iter_pos hx₀ i0
  have hM := lemmaM_real hc hx₀ hXmin0 hminall
  -- the block containing the minimum
  have hi0k : i0 < k := mem_range.mp hi0
  have hex : ∃ j, i0 < P A m r lx ly (j + 1) := ⟨m - 1, by rw [show m - 1 + 1 = m by omega]; exact hi0k⟩
  classical
  set j0 := Nat.find hex with hj0def
  have hj0 : i0 < P A m r lx ly (j0 + 1) := Nat.find_spec hex
  have hj0le : j0 ≤ m - 1 := Nat.find_min' hex (by rw [show m - 1 + 1 = m by omega]; exact hi0k)
  have hPj0 : P A m r lx ly j0 ≤ i0 := by
    rcases Nat.eq_zero_or_pos j0 with h | h
    · rw [h]; simp [P]
    · have := Nat.find_min hex (show j0 - 1 < j0 by omega)
      push Not at this
      rwa [show j0 - 1 + 1 = j0 by omega] at this
  have hZ0 : T^[P A m r lx ly j0] x₀ ≤ Xmin * 2 ^ lam := by
    have hl := lower_chain x₀ (P A m r lx ly j0) (i0 - P A m r lx ly j0)
    rw [show P A m r lx ly j0 + (i0 - P A m r lx ly j0) = i0 by omega] at hl
    have hbl := blen_le (A := A) (m := m) (r := r) hlamx hlamy j0
    have hlt : i0 - P A m r lx ly j0 ≤ lam := by
      simp only [P] at hj0; omega
    calc T^[P A m r lx ly j0] x₀ ≤ T^[P A m r lx ly j0] x₀ * 3 ^ ones x₀ (P A m r lx ly j0)
          (i0 - P A m r lx ly j0) := Nat.le_mul_of_pos_right _ (by positivity)
      _ ≤ T^[i0] x₀ * 2 ^ (i0 - P A m r lx ly j0) := hl
      _ ≤ Xmin * 2 ^ lam := Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) hlt)
  -- whole cycle counts
  have hfullw := window hm hA hc hw 0 m
  rw [zero_add, na_full hm] at hfullw
  have hnb : nb A m r 0 m = m - A := by
    have := na_add_nb (r := r) hm hA 0 m; rw [na_full hm] at this; omega
  rw [hnb] at hfullw
  obtain ⟨hk, hx⟩ := hfullw
  simp only [P, zero_add] at hk hx
  rw [← hk] at hx
  set xX := ones1 lx wX
  set xY := ones1 ly wY
  have hxX : xX ≤ lx := ones1_le lx wX
  have hxY : xY ≤ ly := ones1_le ly wY
  have hmA : ((m - A : ℕ) : ℝ) = (m : ℝ) - A := by rw [Nat.cast_sub hA]
  have hfull : (A : ℝ) * (xX * Real.log 3 - lx * Real.log 2) +
      ((m : ℝ) - A) * (xY * Real.log 3 - ly * Real.log 2) = -Λ := by
    have hkR : (k : ℝ) = A * lx + ((m : ℝ) - A) * ly := by
      rw [← hmA]; exact_mod_cast hk
    have hxR : (x : ℝ) = A * xX + ((m : ℝ) - A) * xY := by
      rw [← hmA]; exact_mod_cast hx
    rw [hΛdef, hkR, hxR]; ring
  -- every block start is at most `Z_{j0} e^Λ 3^λ`
  have hZ0pos : 0 < T^[P A m r lx ly j0] x₀ := iter_pos hx₀ _
  have hZj : ∀ j < m, Real.log (T^[P A m r lx ly j] x₀) ≤
      Real.log (T^[P A m r lx ly j0] x₀) + Λ + lam * Real.log 3 := by
    intro j hj
    obtain ⟨J, hJm, hZeq⟩ : ∃ J, J ≤ m ∧ T^[P A m r lx ly (j0 + J)] x₀ = T^[P A m r lx ly j] x₀ := by
      by_cases h : j0 ≤ j
      · exact ⟨j - j0, by omega, by rw [show j0 + (j - j0) = j by omega]⟩
      · refine ⟨j + m - j0, by omega, ?_⟩
        rw [show j0 + (j + m - j0) = j + m by omega, P_add_m hm, hc.iter_per]
    obtain ⟨hPJ, honesJ⟩ := window hm hA hc hw j0 J
    set a := na A m r j0 J
    set b := nb A m r j0 J
    have hik : a * lx + b * ly ≤ k := by
      have h1 : P A m r lx ly (j0 + J) ≤ P A m r lx ly (j0 + m) := hmono.monotone (by omega)
      rw [P_add_m hm] at h1
      omega
    have hwalk := walk_exact hc (P A m r lx ly j0) (a * lx + b * ly) hik
    rw [← hPJ, hZeq, honesJ] at hwalk
    have hZjpos : 0 < T^[P A m r lx ly j] x₀ := iter_pos hx₀ _
    have hR : ((T^[P A m r lx ly j] x₀ : ℕ) : ℝ) * 2 ^ (a * lx + b * ly) * 3 ^ x ≤
        ((T^[P A m r lx ly j0] x₀ : ℕ) : ℝ) * 3 ^ (a * xX + b * xY) * 2 ^ k := by
      exact_mod_cast hwalk
    have hl := Real.log_le_log (by positivity) hR
    rw [Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
      Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
      Real.log_pow, Real.log_pow, Real.log_pow, Real.log_pow] at hl
    have hWB := walk_blocks (r := r) hm hA hlamx hlamy hxX hxY j0 J Λ hΛ.le hfull
    push_cast at hl
    rw [hΛdef]
    nlinarith
  -- Theorem H + Lemma K: some block start is at least `2^{(m−2) μ}`
  have hbig : ∃ j < m, 2 ^ ((m - 2) * μ) ≤ T^[P A m r lx ly j] x₀ := by
    by_contra hcon
    push Not at hcon
    have := blocks_le hm hlx hly hμx hμy hc hw (m - 3)
      (by intro j hj; rw [show m - 3 + 1 = m - 2 by omega]; exact hcon j hj)
    omega
  obtain ⟨j, hj, hjbig⟩ := hbig
  have h1 : (((m - 2) * μ : ℕ) : ℝ) * Real.log 2 ≤ Real.log (T^[P A m r lx ly j] x₀) := by
    have : ((2 : ℝ) ^ ((m - 2) * μ)) ≤ (T^[P A m r lx ly j] x₀ : ℝ) := by exact_mod_cast hjbig
    have := Real.log_le_log (by positivity) this
    rwa [Real.log_pow] at this
  have h2 := hZj j hj
  have h3 : Real.log (T^[P A m r lx ly j0] x₀) ≤ Real.log Xmin + lam * Real.log 2 := by
    have : (T^[P A m r lx ly j0] x₀ : ℝ) ≤ (Xmin : ℝ) * 2 ^ lam := by exact_mod_cast hZ0
    have hl := Real.log_le_log (by exact_mod_cast hZ0pos) this
    rwa [Real.log_mul (by exact_mod_cast hXmin0.ne') (by positivity), Real.log_pow] at hl
  have hXR : (0 : ℝ) < Xmin := by exact_mod_cast hXmin0
  have h4 : Real.log Xmin + Real.log (3 * Λ) ≤ Real.log x := by
    rw [← Real.log_mul hXR.ne' (by positivity)]
    exact Real.log_le_log (by positivity) (by linarith)
  have h6 : Real.log 6 = Real.log 2 + Real.log 3 := by
    rw [show (6 : ℝ) = 2 * 3 by norm_num, Real.log_mul (by norm_num) (by norm_num)]
  have hcast : (((m - 2) * μ : ℕ) : ℝ) = ((m : ℝ) - 2) * μ := by
    push_cast [Nat.cast_sub (show 2 ≤ m by omega)]; ring
  rw [hcast] at h1
  rw [h6]
  nlinarith

end Cycles.BlockChristoffel
