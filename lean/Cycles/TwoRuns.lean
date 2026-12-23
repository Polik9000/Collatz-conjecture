import Collatz.Defs
import Cycles.TwoRunsCore
import Cycles.TwoRunsSize
import Cycles.TwoRunsLam

/-!
# No Syracuse cycle with exponent word `a^p b^q`, `a ≠ b` (T0019)

`no_two_run_cycle`: no sequence of positive integers `y₀, …, y_{p+q} = y₀` with
`3 y_i + 1 = 2^a y_{i+1}` for `i < p` and `3 y_i + 1 = 2^b y_{i+1}` for `p ≤ i < p + q`
(`a ≠ b`, `a, b, p, q ≥ 1`). `no_two_run_syr_cycle` states it for Marshall's Syracuse map `syr`.

Proof (unconditional; no Rhin-type hypothesis):
1. Each run gives `A y₀ − 1 = 2^{ap} s`, `A y_p − 1 = 3^p s` (`A = 2^a − 3`), and similarly for `b`,
   with integers `s, t`; eliminating `y₀, y_p`: `A N t = (A − B)(3^p − 2^{ap})`,
   `B N s = (A − B)(2^{bq} − 3^q)`, `N = 2^{ap+bq} − 3^{p+q}` (`TwoRunsCore`).
2. By symmetry `a > b`. Then `s ≥ 1`, `N > 0`, `t ≤ −1`. For `b ≥ 2` the two inequalities
   contradict each other (`big_b`). For `b = 1`: `N² 2^{p+q} < 32 · 9^{p+q}` (`b_one`), so
   `Λ = (ap + q) log 2 − (p + q) log 3 ∈ (0, N/3^{p+q}]` has `Λ² 2^{p+q} < 32`.
3. `lam_big`: `Λ² 2^u ≥ 32` for `u ≥ 12` (Farey pairs below `10³⁶`, Marshall's `EffMeasure` above).
4. `u = p + q < 12`: a kernel check of the divisibility `A N ∣ (A + 1)(2^{ap} − 3^p)`.
-/

namespace Cycles.TwoRuns

set_option synthInstance.maxSize 4096 in
/-- The finite part: `p + q < 12`, `2 ≤ a < 15`. -/
theorem small_check : ∀ p < 12, ∀ q < 12, ∀ a < 15,
    1 ≤ p → 1 ≤ q → p + q < 12 → 2 ≤ a → (3 : ℤ) ^ p * 3 ^ q < 2 ^ (a * p) * 2 ^ q →
      ((2 ^ a - 2) * (2 ^ (a * p) - 3 ^ p)) % ((2 ^ a - 3) * (2 ^ (a * p) * 2 ^ q - 3 ^ p * 3 ^ q))
        ≠ (0 : ℤ) := by
  decide +kernel

/-- `N² < 8 M²`, hence `N < 3M`. -/
theorem lt_three_mul {N M E : ℤ} (hN : 0 < N) (hM : 0 < M) (hE : 4 ≤ E) (h : N ^ 2 * E < 32 * M ^ 2) :
    N < 3 * M := by
  by_contra hc; push Not at hc
  have h1 : 9 * M ^ 2 ≤ N ^ 2 := by nlinarith
  have h2 : N ^ 2 * 4 ≤ N ^ 2 * E := mul_le_mul_of_nonneg_left hE (by positivity)
  have h3 : 0 < M ^ 2 := by positivity
  linarith

set_option maxHeartbeats 1000000 in
/-- The case `b = 1 < a`. -/
theorem core_b1 {a p q : ℕ} {N t : ℤ} (ha : 2 ≤ a) (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hN : N = 2 ^ (a * p) * 2 ^ q - 3 ^ p * 3 ^ q) (hN0 : 0 < N)
    (hT : (2 ^ a - 3) * N * t = (2 ^ a - 2) * (3 ^ p - 2 ^ (a * p)))
    (hT' : (2 ^ a - 3) * N ≤ (2 ^ a - 2) * (2 ^ (a * p) - 3 ^ p))
    (hS' : N ≤ (2 ^ a - 2) * (3 ^ q - 2 ^ q)) : False := by
  have hb := b_one ha hp hq hN hN0 hT' hS'
  set M : ℤ := 3 ^ p * 3 ^ q with hM
  have hM0 : (0 : ℤ) < M := by positivity
  have hPQ : (2 : ℤ) ^ (a * p) * 2 ^ q = M + N := by rw [hN]; ring
  rcases Nat.lt_or_ge (p + q) 12 with hu | hu
  · -- the finite part
    have h4 : (4 : ℤ) ≤ 2 ^ p * 2 ^ q := by
      have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) (show 2 ≤ p + q by omega)
      rw [pow_add] at this; norm_num at this ⊢; linarith
    have hNM3 := lt_three_mul hN0 hM0 h4 hb
    have h44 : M ≤ 4 ^ p * 4 ^ q :=
      mul_le_mul (pow_le_pow_left₀ (by norm_num) (by norm_num) p)
        (pow_le_pow_left₀ (by norm_num) (by norm_num) q) (by positivity) (by positivity)
    have hlt : (2 : ℤ) ^ (a * p + q) < 2 ^ (2 * p + 2 * q + 2) := by
      have e : (2 : ℤ) ^ (2 * p + 2 * q + 2) = 4 * (4 ^ p * 4 ^ q) := by
        rw [pow_add, pow_add, pow_mul, pow_mul]; norm_num; ring
      rw [pow_add, hPQ, e]; linarith
    have hexp := (pow_lt_pow_iff_right₀ (by norm_num : (1 : ℤ) < 2)).mp hlt
    have ha15 : a < 15 := by
      by_contra hc; push Not at hc
      have : 15 * p ≤ a * p := Nat.mul_le_mul_right p hc
      omega
    have hMN : M < 2 ^ (a * p) * 2 ^ q := by linarith
    apply small_check p (by omega) q (by omega) a ha15 hp hq hu ha hMN
    apply Int.emod_eq_zero_of_dvd
    refine ⟨-t, ?_⟩
    rw [← hN]
    linear_combination hT
  · -- the analytic part
    have hNR : (0 : ℝ) < N := by exact_mod_cast hN0
    have hMR : (0 : ℝ) < M := by exact_mod_cast hM0
    have hPQR : (2 : ℝ) ^ (a * p + q) = (M : ℝ) + N := by
      have : ((2 ^ (a * p) * 2 ^ q : ℤ) : ℝ) = ((M + N : ℤ) : ℝ) := by rw [hPQ]
      push_cast at this; rw [pow_add]; exact this
    have hMR' : (3 : ℝ) ^ (p + q) = M := by rw [hM]; push_cast; rw [pow_add]
    have hΛ : ((a * p + q : ℕ) : ℝ) * Real.log 2 - ((p + q : ℕ) : ℝ) * Real.log 3 =
        Real.log (((M : ℝ) + N) / M) := by
      rw [Real.log_div (by positivity) hMR.ne', ← hPQR, ← hMR', Real.log_pow, Real.log_pow]
    have hpos : 0 < Real.log (((M : ℝ) + N) / M) := by
      apply Real.log_pos; rw [lt_div_iff₀ hMR]; linarith
    have hle : Real.log (((M : ℝ) + N) / M) ≤ (N : ℝ) / M := by
      have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < ((M : ℝ) + N) / M by positivity)
      have e : ((M : ℝ) + N) / M - 1 = (N : ℝ) / M := by field_simp; ring
      linarith
    have hbig := lam_big (a * p + q) (p + q) hu (by rw [hΛ]; exact hpos)
    rw [hΛ] at hbig
    have hbR : (N : ℝ) ^ 2 * 2 ^ (p + q) < 32 * (M : ℝ) ^ 2 := by
      have : ((N ^ 2 * (2 ^ p * 2 ^ q) : ℤ) : ℝ) < ((32 * M ^ 2 : ℤ) : ℝ) := by exact_mod_cast hb
      push_cast at this; rw [pow_add]; exact this
    have hsq : Real.log (((M : ℝ) + N) / M) ^ 2 ≤ ((N : ℝ) / M) ^ 2 :=
      pow_le_pow_left₀ hpos.le hle 2
    have h2u : (0 : ℝ) < 2 ^ (p + q) := by positivity
    have h3 : ((N : ℝ) / M) ^ 2 * 2 ^ (p + q) < 32 := by
      rw [div_pow, div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]; exact hbR
    have h4 : Real.log (((M : ℝ) + N) / M) ^ 2 * 2 ^ (p + q) ≤ ((N : ℝ) / M) ^ 2 * 2 ^ (p + q) :=
      mul_le_mul_of_nonneg_right hsq h2u.le
    linarith

set_option maxHeartbeats 1000000 in
/-- The core: `a > b ≥ 1`. -/
theorem core {a b p q : ℕ} {y0 yp s t : ℤ} (hy0 : 1 ≤ y0) (hba : b < a) (hb : 1 ≤ b)
    (hp : 1 ≤ p) (hq : 1 ≤ q)
    (e1 : (2 ^ a - 3) * y0 - 1 = 2 ^ (a * p) * s) (e2 : (2 ^ a - 3) * yp - 1 = 3 ^ p * s)
    (e3 : (2 ^ b - 3) * yp - 1 = 2 ^ (b * q) * t) (e4 : (2 ^ b - 3) * y0 - 1 = 3 ^ q * t) :
    False := by
  obtain ⟨hT, hS⟩ := elim e1 e2 e3 e4
  have ha : 2 ≤ a := by omega
  have hW4 : (4 : ℤ) ≤ 2 ^ a := by
    have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) ha; norm_num at this ⊢; linarith
  have hVW : (2 : ℤ) ^ b < 2 ^ a := pow_lt_pow_right₀ (by norm_num) hba
  have hRP : (3 : ℤ) ^ p < 2 ^ (a * p) := by
    rw [pow_mul]
    calc (3 : ℤ) ^ p < 4 ^ p := pow_lt_pow_left₀ (by norm_num) (by norm_num) (by omega)
      _ ≤ (2 ^ a) ^ p := pow_le_pow_left₀ (by norm_num) hW4 p
  have hQS : (2 : ℤ) ^ (b * q) ≠ 3 ^ q := two_pow_ne_three_pow (Nat.one_le_iff_ne_zero.mpr
    (Nat.mul_ne_zero (by omega) (by omega)))
  have hP0 : (0 : ℤ) < 2 ^ (a * p) := by positivity
  have hAB : (0 : ℤ) < 2 ^ a - 3 - (2 ^ b - 3) := by linarith
  -- `s ≥ 1`
  have hs0 : 0 ≤ s := by
    by_contra h; push Not at h
    have h1 : 2 ^ (a * p) * s < 0 := mul_neg_of_pos_of_neg hP0 h
    have h2 : (0 : ℤ) ≤ (2 ^ a - 3) * y0 - 1 := by nlinarith
    linarith
  have hs1 : 1 ≤ s := by
    rcases (show s = 0 ∨ 1 ≤ s by omega) with h | h
    · rw [h, mul_zero] at hS
      rcases mul_eq_zero.mp hS.symm with h1 | h1
      · linarith
      · exact absurd (sub_eq_zero.mp h1) hQS
    · exact h
  -- `B (Q − S) > 0`
  have hBQS : (0 : ℤ) < (2 ^ b - 3) * (2 ^ (b * q) - 3 ^ q) := by
    rcases (show b = 1 ∨ 2 ≤ b by omega) with h | h
    · subst h
      have h23 : (2 : ℤ) ^ q < 3 ^ q := pow_lt_pow_left₀ (by norm_num) (by norm_num) (by omega)
      have e : ((2 : ℤ) ^ 1 - 3) * (2 ^ (1 * q) - 3 ^ q) = 3 ^ q - 2 ^ q := by ring
      rw [e]; exact sub_pos.mpr h23
    · have hV4 : (4 : ℤ) ≤ 2 ^ b := by
        have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) h; norm_num at this ⊢; linarith
      have h43 : (3 : ℤ) ^ q < 2 ^ (b * q) := by
        rw [pow_mul]
        calc (3 : ℤ) ^ q < 4 ^ q := pow_lt_pow_left₀ (by norm_num) (by norm_num) (by omega)
          _ ≤ (2 ^ b) ^ q := pow_le_pow_left₀ (by norm_num) hV4 q
      exact mul_pos (sub_pos.mpr (lt_of_lt_of_le (by norm_num) hV4)) (sub_pos.mpr h43)
  set N : ℤ := 2 ^ (a * p) * 2 ^ (b * q) - 3 ^ p * 3 ^ q with hN
  -- `N > 0`
  have hN0 : 0 < N := by
    have h1 : 0 < ((2 ^ b - 3) ^ 2 * s) * N := by
      have e : ((2 ^ b - 3) ^ 2 * s) * N =
          (2 ^ a - 3 - (2 ^ b - 3)) * ((2 ^ b - 3) * (2 ^ (b * q) - 3 ^ q)) := by
        linear_combination (2 ^ b - 3) * hS
      rw [e]; exact mul_pos hAB hBQS
    by_contra hn; push Not at hn
    have : ((2 ^ b - 3) ^ 2 * s) * N ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) hn
    linarith
  have hAN : 0 < (2 ^ a - 3) * N := mul_pos (by linarith) hN0
  -- `t ≤ −1`
  have ht : t ≤ -1 := by
    have hR : (2 ^ a - 3 - (2 ^ b - 3)) * (3 ^ p - 2 ^ (a * p)) < (0 : ℤ) :=
      mul_neg_of_pos_of_neg hAB (by linarith)
    by_contra h; push Not at h
    have : 0 ≤ (2 ^ a - 3) * N * t := mul_nonneg hAN.le (by omega)
    linarith
  have hT' : (2 ^ a - 3) * N ≤ (2 ^ a - 2 ^ b) * (2 ^ (a * p) - 3 ^ p) := by
    have e : (2 ^ a - 3 - (2 ^ b - 3)) * (3 ^ p - 2 ^ (a * p)) =
        -((2 ^ a - 2 ^ b) * (2 ^ (a * p) - 3 ^ p)) := by ring
    rw [e] at hT
    have : (2 ^ a - 3) * N * 1 ≤ (2 ^ a - 3) * N * (-t) := mul_le_mul_of_nonneg_left (by omega) hAN.le
    linarith
  have hS1 : (2 ^ b - 3) * N * 1 ≤ (2 ^ b - 3) * N * s ∨ 2 ^ b - 3 < (0 : ℤ) := by
    rcases le_or_gt 0 ((2 : ℤ) ^ b - 3) with h | h
    · exact Or.inl (mul_le_mul_of_nonneg_left hs1 (mul_nonneg h hN0.le))
    · exact Or.inr h
  rcases (show b = 1 ∨ 2 ≤ b by omega) with hb1 | hb2
  · subst hb1
    have hS' : N ≤ (2 ^ a - 2) * (3 ^ q - 2 ^ q) := by
      have e : ((2 : ℤ) ^ 1 - 3) * N * s = -(N * s) := by ring
      have e' : ((2 : ℤ) ^ a - 3 - (2 ^ 1 - 3)) * (2 ^ (1 * q) - 3 ^ q) =
          -((2 ^ a - 2) * (3 ^ q - 2 ^ q)) := by ring
      rw [e, e'] at hS
      have : N * 1 ≤ N * s := mul_le_mul_of_nonneg_left hs1 hN0.le
      linarith
    have hN' : N = 2 ^ (a * p) * 2 ^ q - 3 ^ p * 3 ^ q := by rw [hN, one_mul]
    have hT1 : (2 ^ a - 3) * N * t = (2 ^ a - 2) * (3 ^ p - 2 ^ (a * p)) := by
      rw [hT]; ring
    have hT1' : (2 ^ a - 3) * N ≤ (2 ^ a - 2) * (2 ^ (a * p) - 3 ^ p) := by
      have e : ((2 : ℤ) ^ a - 2 ^ 1) = 2 ^ a - 2 := by ring
      rw [e] at hT'; exact hT'
    exact core_b1 ha hp hq hN' hN0 hT1 hT1' hS'
  · have hB0 : (0 : ℤ) ≤ 2 ^ b - 3 := by
      have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) hb2; norm_num at this ⊢; linarith
    have hS' : (2 ^ b - 3) * N ≤ (2 ^ a - 2 ^ b) * (2 ^ (b * q) - 3 ^ q) := by
      rcases hS1 with h | h
      · have e : ((2 : ℤ) ^ a - 3 - (2 ^ b - 3)) = 2 ^ a - 2 ^ b := by ring
        rw [e] at hS; linarith
      · linarith
    exact big_b hb2 hba hp hq hN hT' hS'

/-- **No cycle with exponent word `a^p b^q`, `a ≠ b`.** -/
theorem no_two_run_cycle {a b p q : ℕ} (y : ℕ → ℕ) (hy0 : 0 < y 0) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hab : a ≠ b) (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hA : ∀ i < p, 3 * y i + 1 = 2 ^ a * y (i + 1))
    (hB : ∀ i < q, 3 * y (p + i) + 1 = 2 ^ b * y (p + i + 1))
    (hcyc : y (p + q) = y 0) : False := by
  have rA := run_identity a p (fun i => (y i : ℤ)) (fun i hi => by
    have h' : ((3 * y i + 1 : ℕ) : ℤ) = ((2 ^ a * y (i + 1) : ℕ) : ℤ) := by rw [hA i hi]
    push_cast at h'; linarith)
  have rB := run_identity b q (fun i => (y (p + i) : ℤ)) (fun i hi => by
    have h' : ((3 * y (p + i) + 1 : ℕ) : ℤ) = ((2 ^ b * y (p + i + 1) : ℕ) : ℤ) := by rw [hB i hi]
    push_cast at h'; simp only [Nat.add_assoc] at h' ⊢; linarith)
  simp only [Nat.add_zero, hcyc] at rB
  obtain ⟨s, e1, e2⟩ := run_dvd (a * p) p _ _ rA
  obtain ⟨t, e3, e4⟩ := run_dvd (b * q) q _ _ rB
  have hyp : 1 ≤ (y p : ℤ) := by
    have := hA (p - 1) (by omega)
    rw [show p - 1 + 1 = p by omega] at this
    have : 0 < y p := by
      by_contra h; push Not at h
      have : y p = 0 := by omega
      simp_all
    exact_mod_cast this
  have hy0' : 1 ≤ (y 0 : ℤ) := by exact_mod_cast hy0
  rcases Nat.lt_or_gt_of_ne hab with h | h
  · exact core hyp h ha hq hp e3 e4 e1 e2
  · exact core hy0' h hb hp hq e1 e2 e3 e4

/-- **The Syracuse form.** If the Syracuse orbit of `x > 0` returns to `x` after `p + q` steps and the
exponents `ν₂(3y + 1)` along it are `a` (`p` times) then `b` (`q` times), then `a = b`. -/
theorem no_two_run_syr_cycle {x a b p q : ℕ} (hx : 0 < x) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hw : ∀ i < p + q, 3 * Collatz.syr^[i] x + 1 =
      2 ^ (if i < p then a else b) * Collatz.syr^[i + 1] x)
    (hcyc : Collatz.syr^[p + q] x = x) : a = b := by
  by_contra hab
  refine no_two_run_cycle (fun i => Collatz.syr^[i] x) hx ha hb hab hp hq
    (fun i hi => by simpa [hi] using hw i (by omega))
    (fun i hi => by
      have := hw (p + i) (by omega)
      simp only [show ¬ (p + i < p) by omega, ite_false] at this
      simpa [Nat.add_assoc] using this)
    (by simpa using hcyc)

theorem stripTwosAux_odd : ∀ fuel n : ℕ, 0 < n → n < 2 ^ fuel → Collatz.stripTwosAux fuel n % 2 = 1
  | 0, n, h0, h => by simp at h; omega
  | fuel + 1, n, h0, h => by
    simp only [Collatz.stripTwosAux]
    split_ifs with hc
    · exact stripTwosAux_odd fuel (n / 2) (by omega) (by rw [pow_succ] at h; omega)
    · omega

/-- `syr n` is odd. -/
theorem syr_odd (n : ℕ) : Collatz.syr n % 2 = 1 :=
  stripTwosAux_odd (3 * n + 1) (3 * n + 1) (by omega) Nat.lt_two_pow_self

/-- **The Syracuse form, for odd `x`** (the exponents are then automatically `≥ 1`). -/
theorem no_two_run_syr_cycle_odd {x a b p q : ℕ} (hx : x % 2 = 1) (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hw : ∀ i < p + q, 3 * Collatz.syr^[i] x + 1 =
      2 ^ (if i < p then a else b) * Collatz.syr^[i + 1] x)
    (hcyc : Collatz.syr^[p + q] x = x) : a = b := by
  have hodd : ∀ i, 1 ≤ i → Collatz.syr^[i] x % 2 = 1 := by
    intro i hi
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    rw [Function.iterate_succ_apply']
    exact syr_odd _
  have ha : 1 ≤ a := by
    by_contra h0
    have h := hw 0 (by omega)
    rw [if_pos (by omega), show a = 0 by omega, pow_zero, one_mul, Function.iterate_zero, id_eq,
      zero_add, Function.iterate_one] at h
    have := syr_odd x
    omega
  have hb : 1 ≤ b := by
    by_contra h0
    have h := hw p (by omega)
    simp only [lt_irrefl, ite_false, show b = 0 by omega, pow_zero, one_mul] at h
    have h1 := hodd p hp
    have h2 := hodd (p + 1) (by omega)
    omega
  exact no_two_run_syr_cycle (by omega) ha hb hp hq hw hcyc

end Cycles.TwoRuns
