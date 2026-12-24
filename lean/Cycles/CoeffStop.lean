import Cycles.KappaSigma

/-!
# T0049: Terras's coefficient stopping time conjecture for `κ(n) ≤ 3646`

Marshall's `Collatz.CoefficientStoppingTimeConjecture` (open) says `σ(n) = κ(n)` for `n ≥ 2`:
`∀ n k, 2 ≤ n → IsFirst T (· < n) n k → IsFirstCoeff n k`. This file proves

* `rho_bound`: if `κ(n) ≥ j` (no coefficient drop before `j`), then `3 ρ_j ≤ a_j 3^{a_j}`, because
  the `m`-th odd step happens at a time `t` with `2^t ≤ 3^{m-1}`;
* `descent_of_large`: if `κ(n) = j`, `a = a_j` and `a 3^a < 3 n (2^j − 3^a)`, then `T^j(n) < n`,
  so `σ(n) = κ(n)`. Hence the conjecture can fail only for `n ≤ a 3^{a−1}/(2^j − 3^a)`;
* `coeff_stop_3646` and `coeff_stop_kappa_3646`: the conjecture for every `n ≥ 2` with stopping
  time `σ(n) ≤ 3646`, and in Terras's form `κ(n) ≤ 3646 ⇒ σ(n) = κ(n)`. The bound
  `a 3^{a−1}/(2^j − 3^a) < 583015` for all `j ≤ 3646` (with `2^{j−1} ≤ 3^a < 2^j`, i.e.
  `j = log₂(3^a) + 1`, `a ≤ 2300`) and the conjecture for `2 ≤ n ≤ 583014` (59 blocks) are kernel
  computations. The next record of the bound is at `j = 3647` (`≈ 860 180`).

**Known result.** Terras (1976) proved the conjecture for `κ(n) ≤ 2593` and Garner (1981) for
`κ(n) < 105 000`, by the same method (bound on `β`, continued fraction of `log₂ 3`); see Lagarias,
*The 3x+1 problem: an annotated bibliography (1963–1999)*, arXiv:math/0309224, items 71 and 164.
This file is a formalisation of that type of result: stronger than Terras's bound, much weaker than
Garner's. Not new mathematics.

Test `3x+d`: `rho_bound` and `descent_of_large` hold for `3x+d` with `ρ` replaced by `d ρ`; `d = 1`
enters only through the finite check of small `n`.
-/

namespace Cycles.CoeffStop

open Collatz

/-- **`ρ` bound.** With no coefficient drop before `j`, `3 ρ_j ≤ a_j 3^{a_j}`. -/
theorem rho_bound (n : ℕ) : ∀ j, (∀ i < j, ¬ 3 ^ oddCount T n i < 2 ^ i) →
    3 * rho (fun i => T^[i] n % 2) j ≤ oddCount T n j * 3 ^ oddCount T n j := by
  intro j
  induction j with
  | zero => intro _; simp [rho, oddCount]
  | succ j ih =>
    intro h
    have ih' := ih (fun i hi => h i (by omega))
    have hj : 2 ^ j ≤ 3 ^ oddCount T n j := by have := h j (by omega); omega
    rw [rho, oddCount_succ]
    rcases Nat.mod_two_eq_zero_or_one (T^[j] n) with hp | hp
    · rw [if_neg (by omega), hp, Nat.add_zero]; exact ih'
    · rw [if_pos hp, hp, pow_succ]
      set P := 3 ^ oddCount T n j
      set a := oddCount T n j
      set r := rho (fun i => T^[i] n % 2) j
      nlinarith

/-- **Descent for large `n`.** If `κ(n) = j` and `a 3^a < 3 n (2^j − 3^a)`, then `T^j(n) < n`. -/
theorem descent_of_large {n j : ℕ} (hj : IsFirstCoeff n j)
    (hbig : oddCount T n j * 3 ^ oddCount T n j < 3 * n * (2 ^ j - 3 ^ oddCount T n j)) :
    T^[j] n < n := by
  have hr := rho_bound n j hj.2
  have haff := affine_form n j
  have hlt := hj.1
  set P := 3 ^ oddCount T n j
  set a := oddCount T n j
  set r := rho (fun i => T^[i] n % 2) j
  set Q := 2 ^ j with hQ
  obtain ⟨D, hD⟩ : ∃ D, Q = P + D := ⟨Q - P, by omega⟩
  rw [hD, Nat.add_sub_cancel_left] at hbig
  have hQ0 : 0 < Q := by rw [hQ]; positivity
  by_contra hge
  push Not at hge
  have : Q * n ≤ Q * T^[j] n := Nat.mul_le_mul_left Q hge
  rw [haff, hD] at this
  nlinarith

/-- **Terras's conjecture fails only for small `n`.** If `κ(n) = j` and
`a_j 3^{a_j} < 3 n (2^j − 3^{a_j})`, then the stopping time is `j`. -/
theorem stopping_of_large {n j : ℕ} (hj : IsFirstCoeff n j)
    (hbig : oddCount T n j * 3 ^ oddCount T n j < 3 * n * (2 ^ j - 3 ^ oddCount T n j)) :
    IsFirst T (· < n) n j := by
  refine ⟨descent_of_large hj hbig, fun i hi hlt => ?_⟩
  have h1 := three_pow_mul_le n i
  have h2 : 2 ^ i * T^[i] n < 2 ^ i * n := Nat.mul_lt_mul_of_pos_left hlt (by positivity)
  have hn : 0 < n := by simp only at hlt; omega
  exact hj.2 i hi (Nat.lt_of_mul_lt_mul_right (a := n) (by linarith))

/-! ### The finite checks -/

/-- Scan from index `j` (value `x = T^j n`, odd count `a`) to the coefficient stopping time and
test the drop there. -/
def scan : ℕ → ℕ → ℕ → ℕ → ℕ → Bool
  | 0, _, _, _, _ => false
  | f + 1, x, a, j, n => if 3 ^ a < 2 ^ j then decide (x < n) else scan f (T x) (a + x % 2) (j + 1) n

theorem scan_sound (n : ℕ) : ∀ f j, scan f (T^[j] n) (oddCount T n j) j n = true →
    ∀ k, IsFirstCoeff n k → j ≤ k → T^[k] n < n := by
  intro f
  induction f with
  | zero => intro j h; simp [scan] at h
  | succ f ih =>
    intro j h k hk hjk
    simp only [scan] at h
    split_ifs at h with hc
    · have : k ≤ j := by
        by_contra hlt
        exact hk.2 j (by omega) hc
      have e : k = j := le_antisymm this hjk
      subst e
      simpa using h
    · have hne : j ≠ k := by rintro rfl; exact hc hk.1
      apply ih (j + 1) _ k hk (by omega)
      rw [Function.iterate_succ_apply', oddCount_succ]
      exact h

/-- All `lo ≤ n < lo + len` pass the scan with fuel `F` (checked in blocks: one large `decide`
grows the kernel's memory far more than linearly). -/
def smallOK (lo len F : ℕ) : Bool := (List.range' lo len).all (fun n => scan F n 0 0 n)

theorem smallOK_sound {lo len F : ℕ} (h : smallOK lo len F = true) :
    ∀ n, lo ≤ n → n < lo + len → scan F n 0 0 n = true := by
  intro n h1 h2
  simp only [smallOK, List.all_eq_true, List.mem_range'] at h
  exact h n ⟨n - lo, by omega, by omega⟩

/-- For all `a ≤ A`, with `j = log₂(3^a) + 1` (so `2^{j−1} ≤ 3^a < 2^j`):
`a 3^a < 3 (N+1) (2^j − 3^a)`. -/
def bigOK (A N : ℕ) : Bool :=
  (List.range (A + 1)).all (fun a =>
    decide (a * 3 ^ a < 3 * (N + 1) * (2 ^ (Nat.log2 (3 ^ a) + 1) - 3 ^ a)))

/-- From the two checks: `κ(n) = j ≤ J` forces `T^j(n) < n`. -/
theorem drop_of_checks {J A N F : ℕ} (hJA : 2 ^ J ≤ 3 ^ (A + 1)) (hbig : bigOK A N = true)
    (hsmall : ∀ n, 2 ≤ n → n ≤ N → scan F n 0 0 n = true) {n j : ℕ} (hn : 2 ≤ n)
    (hj : IsFirstCoeff n j) (hjJ : j ≤ J) : T^[j] n < n := by
  rcases Nat.lt_or_ge N n with hN | hN
  · -- large `n`
    set a := oddCount T n j with ha
    have hj1 : 1 ≤ j := by
      rcases Nat.eq_zero_or_pos j with h0 | h0
      · subst h0; have := hj.1; simp [oddCount] at this
      · exact h0
    have hlo : 2 ^ (j - 1) ≤ 3 ^ a := by
      have h1 := hj.2 (j - 1) (by omega)
      have h2 : oddCount T n (j - 1) ≤ a := oddCount_mono T n (by omega)
      have := Nat.pow_le_pow_right (show 0 < 3 by norm_num) h2
      omega
    have hlt : 3 ^ a < 2 ^ j := hj.1
    have haA : a ≤ A := by
      have h1 : 3 ^ a < 3 ^ (A + 1) :=
        lt_of_lt_of_le hlt (le_trans (Nat.pow_le_pow_right (by norm_num) (by omega)) hJA)
      have := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 3)).mp h1
      omega
    have h3 : 3 ^ a ≠ 0 := by positivity
    have hlog : Nat.log2 (3 ^ a) + 1 = j := by
      have e1 := (Nat.le_log2 h3).mpr hlo
      have e2 := (Nat.log2_lt h3).mpr hlt
      omega
    simp only [bigOK, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hbig
    have hc := hbig a (by omega)
    rw [hlog] at hc
    apply descent_of_large hj
    calc a * 3 ^ a < 3 * (N + 1) * (2 ^ j - 3 ^ a) := hc
      _ ≤ 3 * n * (2 ^ j - 3 ^ a) := by
        apply Nat.mul_le_mul_right; omega
  · -- small `n`
    have hs := hsmall n hn hN
    exact scan_sound n F 0 (by simpa [oddCount] using hs) j hj (Nat.zero_le _)

/-- From the two checks: the conjecture for stopping times `k ≤ J`. -/
theorem coeff_stop_of_checks {J A N F : ℕ} (hJA : 2 ^ J ≤ 3 ^ (A + 1)) (hbig : bigOK A N = true)
    (hsmall : ∀ n, 2 ≤ n → n ≤ N → scan F n 0 0 n = true) :
    ∀ n k, 2 ≤ n → k ≤ J → IsFirst T (· < n) n k → IsFirstCoeff n k := by
  intro n k hn hkJ h
  obtain ⟨j, hjk, hj⟩ := coeff_le_stoppingTime h
  have hdrop : T^[j] n < n := drop_of_checks hJA hbig hsmall hn hj (by omega)
  have hkj : k ≤ j := by
    by_contra hlt
    exact h.2 j (by omega) hdrop
  have e : j = k := le_antisymm hjk hkj
  rw [← e]
  exact hj

theorem pow_3646 : 2 ^ 3646 ≤ 3 ^ (2300 + 1) := by decide +kernel

theorem bigOK_2300 : bigOK 2300 583014 = true := by decide +kernel

theorem small0 : smallOK 2 10000 300 = true := by decide +kernel
theorem small1 : smallOK 10002 10000 300 = true := by decide +kernel
theorem small2 : smallOK 20002 10000 300 = true := by decide +kernel
theorem small3 : smallOK 30002 10000 300 = true := by decide +kernel
theorem small4 : smallOK 40002 10000 300 = true := by decide +kernel
theorem small5 : smallOK 50002 10000 300 = true := by decide +kernel
theorem small6 : smallOK 60002 10000 300 = true := by decide +kernel
theorem small7 : smallOK 70002 10000 300 = true := by decide +kernel
theorem small8 : smallOK 80002 10000 300 = true := by decide +kernel
theorem small9 : smallOK 90002 10000 300 = true := by decide +kernel
theorem small10 : smallOK 100002 10000 300 = true := by decide +kernel
theorem small11 : smallOK 110002 10000 300 = true := by decide +kernel
theorem small12 : smallOK 120002 10000 300 = true := by decide +kernel
theorem small13 : smallOK 130002 10000 300 = true := by decide +kernel
theorem small14 : smallOK 140002 10000 300 = true := by decide +kernel
theorem small15 : smallOK 150002 10000 300 = true := by decide +kernel
theorem small16 : smallOK 160002 10000 300 = true := by decide +kernel
theorem small17 : smallOK 170002 10000 300 = true := by decide +kernel
theorem small18 : smallOK 180002 10000 300 = true := by decide +kernel
theorem small19 : smallOK 190002 10000 300 = true := by decide +kernel
theorem small20 : smallOK 200002 10000 300 = true := by decide +kernel
theorem small21 : smallOK 210002 10000 300 = true := by decide +kernel
theorem small22 : smallOK 220002 10000 300 = true := by decide +kernel
theorem small23 : smallOK 230002 10000 300 = true := by decide +kernel
theorem small24 : smallOK 240002 10000 300 = true := by decide +kernel
theorem small25 : smallOK 250002 10000 300 = true := by decide +kernel
theorem small26 : smallOK 260002 10000 300 = true := by decide +kernel
theorem small27 : smallOK 270002 10000 300 = true := by decide +kernel
theorem small28 : smallOK 280002 10000 300 = true := by decide +kernel
theorem small29 : smallOK 290002 10000 300 = true := by decide +kernel
theorem small30 : smallOK 300002 10000 300 = true := by decide +kernel
theorem small31 : smallOK 310002 10000 300 = true := by decide +kernel
theorem small32 : smallOK 320002 10000 300 = true := by decide +kernel
theorem small33 : smallOK 330002 10000 300 = true := by decide +kernel
theorem small34 : smallOK 340002 10000 300 = true := by decide +kernel
theorem small35 : smallOK 350002 10000 300 = true := by decide +kernel
theorem small36 : smallOK 360002 10000 300 = true := by decide +kernel
theorem small37 : smallOK 370002 10000 300 = true := by decide +kernel
theorem small38 : smallOK 380002 10000 300 = true := by decide +kernel
theorem small39 : smallOK 390002 10000 300 = true := by decide +kernel
theorem small40 : smallOK 400002 10000 300 = true := by decide +kernel
theorem small41 : smallOK 410002 10000 300 = true := by decide +kernel
theorem small42 : smallOK 420002 10000 300 = true := by decide +kernel
theorem small43 : smallOK 430002 10000 300 = true := by decide +kernel
theorem small44 : smallOK 440002 10000 300 = true := by decide +kernel
theorem small45 : smallOK 450002 10000 300 = true := by decide +kernel
theorem small46 : smallOK 460002 10000 300 = true := by decide +kernel
theorem small47 : smallOK 470002 10000 300 = true := by decide +kernel
theorem small48 : smallOK 480002 10000 300 = true := by decide +kernel
theorem small49 : smallOK 490002 10000 300 = true := by decide +kernel
theorem small50 : smallOK 500002 10000 300 = true := by decide +kernel
theorem small51 : smallOK 510002 10000 300 = true := by decide +kernel
theorem small52 : smallOK 520002 10000 300 = true := by decide +kernel
theorem small53 : smallOK 530002 10000 300 = true := by decide +kernel
theorem small54 : smallOK 540002 10000 300 = true := by decide +kernel
theorem small55 : smallOK 550002 10000 300 = true := by decide +kernel
theorem small56 : smallOK 560002 10000 300 = true := by decide +kernel
theorem small57 : smallOK 570002 10000 300 = true := by decide +kernel
theorem small58 : smallOK 580002 10000 300 = true := by decide +kernel

theorem small_all : ∀ n, 2 ≤ n → n ≤ 583014 → scan 300 n 0 0 n = true := by
  intro n h2 hN
  have hb : ∀ i < 59, 2 + 10000 * i ≤ n → n < 2 + 10000 * i + 10000 →
      scan 300 n 0 0 n = true := by
    intro i hi
    interval_cases i
    · exact smallOK_sound small0 n
    · exact smallOK_sound small1 n
    · exact smallOK_sound small2 n
    · exact smallOK_sound small3 n
    · exact smallOK_sound small4 n
    · exact smallOK_sound small5 n
    · exact smallOK_sound small6 n
    · exact smallOK_sound small7 n
    · exact smallOK_sound small8 n
    · exact smallOK_sound small9 n
    · exact smallOK_sound small10 n
    · exact smallOK_sound small11 n
    · exact smallOK_sound small12 n
    · exact smallOK_sound small13 n
    · exact smallOK_sound small14 n
    · exact smallOK_sound small15 n
    · exact smallOK_sound small16 n
    · exact smallOK_sound small17 n
    · exact smallOK_sound small18 n
    · exact smallOK_sound small19 n
    · exact smallOK_sound small20 n
    · exact smallOK_sound small21 n
    · exact smallOK_sound small22 n
    · exact smallOK_sound small23 n
    · exact smallOK_sound small24 n
    · exact smallOK_sound small25 n
    · exact smallOK_sound small26 n
    · exact smallOK_sound small27 n
    · exact smallOK_sound small28 n
    · exact smallOK_sound small29 n
    · exact smallOK_sound small30 n
    · exact smallOK_sound small31 n
    · exact smallOK_sound small32 n
    · exact smallOK_sound small33 n
    · exact smallOK_sound small34 n
    · exact smallOK_sound small35 n
    · exact smallOK_sound small36 n
    · exact smallOK_sound small37 n
    · exact smallOK_sound small38 n
    · exact smallOK_sound small39 n
    · exact smallOK_sound small40 n
    · exact smallOK_sound small41 n
    · exact smallOK_sound small42 n
    · exact smallOK_sound small43 n
    · exact smallOK_sound small44 n
    · exact smallOK_sound small45 n
    · exact smallOK_sound small46 n
    · exact smallOK_sound small47 n
    · exact smallOK_sound small48 n
    · exact smallOK_sound small49 n
    · exact smallOK_sound small50 n
    · exact smallOK_sound small51 n
    · exact smallOK_sound small52 n
    · exact smallOK_sound small53 n
    · exact smallOK_sound small54 n
    · exact smallOK_sound small55 n
    · exact smallOK_sound small56 n
    · exact smallOK_sound small57 n
    · exact smallOK_sound small58 n
  exact hb ((n - 2) / 10000) (by omega) (by omega) (by omega)

/-- **Terras's coefficient stopping time conjecture for stopping times `≤ 3646`** (Marshall's
`CoefficientStoppingTimeConjecture` restricted to `k ≤ 3646`). -/
theorem coeff_stop_3646 :
    ∀ n k, 2 ≤ n → k ≤ 3646 → IsFirst T (· < n) n k → IsFirstCoeff n k :=
  coeff_stop_of_checks pow_3646 bigOK_2300 small_all

/-- **The same in Terras's form: `κ(n) ≤ 3646 ⇒ σ(n) = κ(n)`.** -/
theorem coeff_stop_kappa_3646 :
    ∀ n j, 2 ≤ n → j ≤ 3646 → IsFirstCoeff n j → IsFirst T (· < n) n j := by
  intro n j hn hjJ hj
  refine ⟨drop_of_checks pow_3646 bigOK_2300 small_all hn hj hjJ, fun i hi hlt => ?_⟩
  have h1 := three_pow_mul_le n i
  have h2 : 2 ^ i * T^[i] n < 2 ^ i * n := Nat.mul_lt_mul_of_pos_left hlt (by positivity)
  exact hj.2 i hi (Nat.lt_of_mul_lt_mul_right (a := n) (by linarith))

end Cycles.CoeffStop
