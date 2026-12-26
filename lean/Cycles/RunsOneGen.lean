import Cycles.RunsOne

/-!
# Runs of the letter 1 for a general minimum bound `x₀ > 2^K` (T0034)

`RunsOne.no_cycle_le_80_runs` uses Bařina's bound `x₀ > 2⁷¹` and `≤ 80` runs. Here the minimum
bound `2^K`, the number of runs `C` and the chain of Farey segments are parameters, and the
kernel checks one Boolean certificate (`runsCert`). With the kernel-checked `hX30` of
`MinBound30` (every `n ≤ 2³⁰` reaches `1`) this gives a statement without external hypotheses
(`NoHX30.no_cycle_le_24_runs`).

Proof as in `RunsOneLam.exclusion`: L1 gives `Λ < Λ⁺ = 2C/(2^K − 2C)` and
`(x₀ E + 1) Λ ≤ B` with `B ≥ 2C (1 + Λ⁺)² + Λ⁺`; on each Farey segment either `Λ ≥ Λ⁺`
(impossible) or `2^k Λ ≥ B`, so `log (x₀ E + 1) ≤ k log 2`, and L3 fails. For `u ≥ 10³⁶`:
Marshall's unconditional `EffMeasure`.
-/

namespace Cycles.RunsOne

open Collatz Finset

/-- `Λ⁺ = 2C/(2^K − 2C)`. -/
def lamMaxG (K C : ℕ) : ℚ := 2 * C / (2 ^ K - 2 * C)

/-- One segment `[L, b + d)` with exponent `k`, for the threshold `lm`, the bound `GH ≥ G(C)`
and `B ≥ (x₀ E + 1) Λ`. -/
def segOKG (lm GH : ℚ) (B : ℕ) (L : ℕ) (s : FSeg) (k : ℕ) : Bool :=
  decide (0 < s.b ∧ 0 < s.d ∧ s.c * s.b - s.a * s.d = 1 ∧ (s.a : ℚ) / s.b < deltaLo80 ∧
    deltaHi80 < (s.c : ℚ) / s.d ∧ 0 < L ∧
    (lm ≤ segLam L s ∨ ((B : ℚ) ≤ 2 ^ k * segLam L s ∧ k * l2Hi * GH + lm < L * gamLo)))

/-- The chain of segments from `L` on, ending at or above `10³⁶`. -/
def chainG (lm GH : ℚ) (B : ℕ) : ℕ → List (FSeg × ℕ) → Bool
  | L, [] => decide (10 ^ 36 ≤ L)
  | L, (s, k) :: rest =>
    if s.b + s.d ≤ L then chainG lm GH B L rest
    else segOKG lm GH B L s k && chainG lm GH B (s.b + s.d) rest

/-- What the chain controls. -/
def GoodG (lm GH : ℚ) (B : ℕ) (n u : ℕ) : Prop :=
  (lm : ℝ) ≤ (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 ∨
    ∃ k : ℕ, (B : ℝ) ≤ 2 ^ k * ((n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) ∧
      ((k : ℝ) * l2Hi * GH + lm : ℝ) < u * (2 * Real.log 2 - Real.log 3)

/-- **Soundness of the chain.** -/
theorem chainG_sound (lm GH : ℚ) (B : ℕ) : ∀ (sg : List (FSeg × ℕ)) (L : ℕ),
    chainG lm GH B L sg = true →
    ∀ n u : ℕ, L ≤ u → u < 10 ^ 36 → 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 →
      GoodG lm GH B n u := by
  intro sg
  induction sg with
  | nil =>
    intro L h n u hLu hu _
    simp only [chainG, decide_eq_true_eq] at h
    omega
  | cons sk rest ih =>
    obtain ⟨s, k⟩ := sk
    intro L h n u hLu hu hΛ
    simp only [chainG] at h
    split_ifs at h with hs
    · exact ih L h n u hLu hu hΛ
    rw [Bool.and_eq_true] at h
    by_cases hbd : s.b + s.d ≤ u
    · exact ih _ h.2 n u hbd hu hΛ
    push Not at hbd
    have hseg := h.1
    simp only [segOKG, decide_eq_true_eq] at hseg
    obtain ⟨hb, hd, hF, ha, hc, hL0, hor⟩ := hseg
    have hu0 : 0 < u := by omega
    have hlow := seg_lower s L n u hb hd hF ha hc hLu hbd hu0 hΛ
    rcases hor with h1 | ⟨h2, h3⟩
    · left
      have : ((lm : ℚ) : ℝ) ≤ ((segLam L s : ℚ) : ℝ) := by exact_mod_cast h1
      linarith
    · right
      refine ⟨k, ?_, ?_⟩
      · have h2R : (B : ℝ) ≤ 2 ^ k * ((segLam L s : ℚ) : ℝ) := by exact_mod_cast h2
        have : (2 : ℝ) ^ k * ((segLam L s : ℚ) : ℝ) ≤
            2 ^ k * ((n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) :=
          mul_le_mul_of_nonneg_left hlow (by positivity)
        linarith
      · have h3R : ((k : ℝ) * l2Hi * GH + lm : ℝ) < (L : ℝ) * gamLo := by exact_mod_cast h3
        have hγ := gamLo_le
        have hγ0 : (0 : ℝ) ≤ gamLo := by
          have : (0 : ℚ) ≤ gamLo := by decide +kernel
          exact_mod_cast this
        have hLR : (L : ℝ) ≤ u := by exact_mod_cast hLu
        have : (L : ℝ) * gamLo ≤ u * (2 * Real.log 2 - Real.log 3) :=
          mul_le_mul hLR hγ hγ0 (by positivity)
        linarith

/-- The certificate for `≤ C` runs with `x₀ > 2^K`: the side conditions and the chain. -/
def runsCert (K C : ℕ) (GH : ℚ) (B : ℕ) (sg : List (FSeg × ℕ)) : Bool :=
  decide (1 ≤ C ∧ 2 * C < 2 ^ K ∧ gsum (158497 / 100000) C ≤ GH ∧ GH ≤ 10 ^ 20 ∧
      B ≤ 10 ^ 7 ∧ 2 * C * (1 + lamMaxG K C) ^ 2 + lamMaxG K C ≤ B ∧ lamMaxG K C < 1) &&
    chainG (lamMaxG K C) GH B 1 sg

theorem runsCert_side {K C : ℕ} {GH : ℚ} {B : ℕ} {sg : List (FSeg × ℕ)}
    (h : runsCert K C GH B sg = true) :
    (1 ≤ C ∧ 2 * C < 2 ^ K ∧ gsum (158497 / 100000) C ≤ GH ∧ GH ≤ 10 ^ 20 ∧
      B ≤ 10 ^ 7 ∧ 2 * C * (1 + lamMaxG K C) ^ 2 + lamMaxG K C ≤ B ∧ lamMaxG K C < 1) ∧
    chainG (lamMaxG K C) GH B 1 sg = true := by
  unfold runsCert at h
  rw [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

/-- **The numerical exclusion** for `x₀ > 2^K` and `≤ C` runs. -/
theorem exclusionG {K C : ℕ} {GH : ℚ} {B : ℕ} {sg : List (FSeg × ℕ)}
    (hcert : runsCert K C GH B sg = true)
    (n u : ℕ) (hu : 0 < u) (X G : ℝ) (hX : (2 : ℝ) ^ K < X)
    (hG0 : 0 ≤ G) (hG : G ≤ GH) (hE1 : 1 < (2 : ℝ) ^ n / 3 ^ u)
    (hL1 : X * ((2 : ℝ) ^ n / 3 ^ u - 1) ≤ 2 * C * ((2 : ℝ) ^ n / 3 ^ u))
    (hL3 : (u : ℝ) * (2 * Real.log 2 - Real.log 3) ≤
      Real.log (X * ((2 : ℝ) ^ n / 3 ^ u) + 1) * G + Real.log ((2 : ℝ) ^ n / 3 ^ u)) : False := by
  obtain ⟨⟨hC1, hCK, _, hGH20, hB7, hBq, hlm1⟩, hchain⟩ := runsCert_side hcert
  set lm := lamMaxG K C with hlmdef
  set E := (2 : ℝ) ^ n / 3 ^ u with hEdef
  set Λ := Real.log E with hΛdef
  have hΛn : Λ = (n : ℝ) * Real.log 2 - u * Real.log 3 := log_E n u
  have hΛ0 : 0 < Λ := Real.log_pos hE1
  have hΛE : Λ ≤ E - 1 := Real.log_le_sub_one_of_pos (by linarith)
  have hX0 : (0 : ℝ) < X := lt_trans (by positivity) hX
  have hCKR : (2 : ℝ) * C < 2 ^ K := by exact_mod_cast hCK
  have hLm : ((lm : ℚ) : ℝ) = 2 * C / (2 ^ K - 2 * C) := by
    rw [hlmdef]; unfold lamMaxG
    have : ((2 : ℚ) ^ K - 2 * C) ≠ 0 := by
      have : (2 * C : ℚ) < 2 ^ K := by exact_mod_cast hCK
      linarith
    push_cast; ring
  have hlm1R : ((lm : ℚ) : ℝ) < 1 := by exact_mod_cast hlm1
  -- `E − 1 < Λ⁺`
  have hE1m : E - 1 < ((lm : ℚ) : ℝ) := by
    rw [hLm, lt_div_iff₀ (by linarith)]
    have : (2 : ℝ) ^ K * (E - 1) < X * (E - 1) := mul_lt_mul_of_pos_right hX (by linarith)
    nlinarith
  have hΛm : Λ < ((lm : ℚ) : ℝ) := by linarith
  -- `(X E + 1) Λ ≤ B`
  have hXE : (X * E + 1) * Λ ≤ B := by
    have hBR : (2 : ℝ) * C * (1 + ((lm : ℚ) : ℝ)) ^ 2 + ((lm : ℚ) : ℝ) ≤ B := by
      exact_mod_cast hBq
    have h1 : X * E * Λ ≤ X * E * (E - 1) := mul_le_mul_of_nonneg_left hΛE (by positivity)
    have h2 : X * E * (E - 1) ≤ 2 * C * E * E := by nlinarith
    have h3 : E < 1 + ((lm : ℚ) : ℝ) := by linarith
    have h4 : E * E < (1 + ((lm : ℚ) : ℝ)) * (1 + ((lm : ℚ) : ℝ)) :=
      mul_self_lt_mul_self (by linarith) h3
    have hC0 : (0 : ℝ) ≤ 2 * C := by positivity
    have h5 : 2 * C * (E * E) ≤ 2 * C * ((1 + ((lm : ℚ) : ℝ)) * (1 + ((lm : ℚ) : ℝ))) :=
      mul_le_mul_of_nonneg_left h4.le hC0
    nlinarith
  have hB0 : (0 : ℝ) < B := by
    have : (0 : ℝ) < (X * E + 1) * Λ := by positivity
    linarith
  have hℓ : Real.log (X * E + 1) ≤ Real.log B - Real.log Λ := by
    rw [← Real.log_div hB0.ne' hΛ0.ne']
    exact Real.log_le_log (by positivity) (by rw [le_div_iff₀ hΛ0]; exact hXE)
  have hℓ0 : 0 ≤ Real.log (X * E + 1) := Real.log_nonneg (by nlinarith)
  have hGR : G ≤ ((GH : ℚ) : ℝ) := hG
  have hGH0 : (0 : ℝ) ≤ ((GH : ℚ) : ℝ) := le_trans hG0 hGR
  have hl2 : Real.log 2 < ((l2Hi : ℚ) : ℝ) := by
    have := Real.log_two_lt_d9; unfold l2Hi; push_cast; norm_num at this ⊢; linarith
  have hl2p : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  rcases Nat.lt_or_ge u (10 ^ 36) with hu36 | hu36
  · rcases chainG_sound lm GH B sg 1 hchain n u hu hu36 (by rw [← hΛn]; exact hΛ0) with
      h1 | ⟨k, hk1, hk2⟩
    · rw [← hΛn] at h1; linarith
    · rw [← hΛn] at hk1
      have hℓk : Real.log (X * E + 1) ≤ k * Real.log 2 := by
        have : X * E + 1 ≤ 2 ^ k := by
          have h' : (X * E + 1) * Λ ≤ 2 ^ k * Λ := by linarith
          exact le_of_mul_le_mul_right h' hΛ0
        have := Real.log_le_log (by positivity) this
        rwa [Real.log_pow] at this
      have hA : Real.log (X * E + 1) * G ≤ (k : ℝ) * l2Hi * GH := by
        have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
        calc Real.log (X * E + 1) * G ≤ (k * Real.log 2) * G := mul_le_mul_of_nonneg_right hℓk hG0
          _ ≤ (k * Real.log 2) * GH := mul_le_mul_of_nonneg_left hGR (by positivity)
          _ ≤ (k * l2Hi) * GH := mul_le_mul_of_nonneg_right
              (mul_le_mul_of_nonneg_left hl2.le hk0) hGH0
      linarith
  · -- the tail: Marshall's `EffMeasure`
    have hE := effMeasure_of_100 Gelfond.effMeasure100
    have h := hE n u hu36
    rw [← hΛn, abs_of_pos hΛ0] at h
    have hlogΛ : -((u : ℝ) / 2 ^ 80) < Real.log Λ := by
      have := Real.log_lt_log (Real.exp_pos _) h
      rwa [Real.log_exp] at this
    have hBR7 : (B : ℝ) ≤ 10 ^ 7 := by exact_mod_cast hB7
    have hlogB : Real.log B ≤ 10 ^ 7 := by
      have := Real.log_le_sub_one_of_pos hB0; linarith
    have hℓu : Real.log (X * E + 1) ≤ 10 ^ 7 + u / 2 ^ 80 := by linarith
    have hGH20R : ((GH : ℚ) : ℝ) ≤ 10 ^ 20 := by exact_mod_cast hGH20
    have hA : Real.log (X * E + 1) * G ≤ (10 ^ 7 + u / 2 ^ 80) * 10 ^ 20 := by
      calc Real.log (X * E + 1) * G ≤ (10 ^ 7 + u / 2 ^ 80) * G :=
            mul_le_mul_of_nonneg_right hℓu hG0
        _ ≤ (10 ^ 7 + u / 2 ^ 80) * 10 ^ 20 :=
            mul_le_mul_of_nonneg_left (le_trans hGR hGH20R) (by positivity)
    have hγ := gamLo_le
    have hγq : (28 / 100 : ℝ) ≤ ((gamLo : ℚ) : ℝ) := by
      have : (28 / 100 : ℚ) ≤ gamLo := by decide +kernel
      have h' := (Rat.cast_le (K := ℝ)).mpr this
      push_cast at h'
      linarith
    have huR : (10 : ℝ) ^ 36 ≤ u := by exact_mod_cast hu36
    have hΛ1 : Λ < 1 := by linarith
    nlinarith

theorem G_le_gen {N C : ℕ} {GH : ℚ} (hN : N ≤ C) (hGH : gsum (158497 / 100000) C ≤ GH) :
    G N ≤ ((GH : ℚ) : ℝ) := by
  have h0 : (0 : ℝ) ≤ alpha := by linarith [one_le_alpha]
  have h1 : G N ≤ G C := by
    unfold G
    exact sum_le_sum_of_subset_of_nonneg (range_mono hN) (fun j _ _ => pow_nonneg h0 j)
  have h2 : G C ≤ ∑ j ∈ range C, (((158497 / 100000 : ℚ)) : ℝ) ^ j := by
    unfold G
    refine sum_le_sum (fun j _ => pow_le_pow_left₀ h0 ?_ j)
    push_cast; linarith [alpha_lt]
  have h3 := gsum_cast (158497 / 100000) C
  have h4 : ((gsum (158497 / 100000) C : ℚ) : ℝ) ≤ ((GH : ℚ) : ℝ) := by exact_mod_cast hGH
  linarith

/-- **No `3x + 1` cycle with at most `C` runs of 1**, for a minimum bound `2^K` (`hX`) and a
kernel-checked certificate `runsCert K C GH B sg`. -/
theorem no_cycle_le_runs_gen {K C : ℕ} {GH : ℚ} {B : ℕ} {sg : List (FSeg × ℕ)}
    (hcert : runsCert K C GH B sg = true)
    (hX : ∀ n, 0 < n → n ≤ 2 ^ K → Reaches T n 1)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1) :
    C + 1 ≤ runsOfOne a u := by
  have hGH := (runsCert_side hcert).1.2.2.1
  have hxpos : ∀ k, 0 < x k := fun k => by have := hodd k; omega
  have ha1 : ∀ k, 1 ≤ a k := by
    intro k
    by_contra h0
    have e := hrec k
    rw [show a k = 0 by omega, pow_zero, one_mul] at e
    have := hodd k; have := hodd (k + 1); omega
  have hpa : ∀ k, a (k + u) = a k := by
    intro k
    have e1 := hrec (k + u)
    rw [hper k, show k + u + 1 = (k + 1) + u by omega, hper (k + 1), hrec k] at e1
    have e2 : 2 ^ a (k + u) = 2 ^ a k :=
      (Nat.eq_of_mul_eq_mul_right (hxpos (k + 1)) e1).symm
    exact Nat.pow_right_injective le_rfl e2
  have hP : Function.Periodic x u := hper
  obtain ⟨i0, hi0, hmin⟩ := exists_min_image (range u) x (nonempty_range_iff.mpr hu.ne')
  rw [mem_range] at hi0
  set x' : ℕ → ℕ := fun j => x (i0 + j) with hx'
  set a' : ℕ → ℕ := fun j => a (i0 + j) with ha'
  have hrec' : ∀ k, 3 * x' k + 1 = 2 ^ a' k * x' (k + 1) := fun k => by
    simp only [hx', ha']; rw [hrec (i0 + k)]; rfl
  have hodd' : ∀ k, x' k % 2 = 1 := fun k => hodd _
  have ha1' : ∀ k, 1 ≤ a' k := fun k => ha1 _
  have hmin' : ∀ k, x' 0 ≤ x' k := by
    intro k
    simp only [hx', Nat.add_zero]
    rw [← hP.map_mod_nat (i0 + k)]
    exact hmin _ (mem_range.mpr (Nat.mod_lt _ hu))
  have hcyc' : x' u = x' 0 := by simp only [hx', Nat.add_zero]; exact hper i0
  have hne1 : x' 0 ≠ 1 := by
    intro h1
    have hall : ∀ k, x' k = 1 := by
      intro k
      induction k with
      | zero => exact h1
      | succ k ih =>
        have e := hrec' k
        rw [ih] at e
        exact odd_dvd_four (hodd' (k + 1)) (by simpa using e)
    have := hall (u - i0)
    simp only [hx', show i0 + (u - i0) = 0 + u by omega, hper 0] at this
    exact hnt this
  -- the minimum is `> 2^K`
  have hbig : 2 ^ K < x' 0 := by
    by_contra hle
    push Not at hle
    have hT := iterate_A hrec' hodd' ha1' u
    rw [hcyc'] at hT
    have hA := A_ge a' u (fun j _ => ha1' j)
    have hreach := hX (x' 0) (hxpos _) hle
    have hx2 : x' 0 ≠ 2 := by have := hodd' 0; omega
    exact cycle_not_reaches_one (by omega) hT hne1 hx2 0 (by simpa using hreach)
  have hH : Hyp x' a' u :=
    { pos := hu
      step := fun k _ => hrec' k
      cyc := hcyc'
      odd := fun k _ => hodd' k
      min := fun k _ => hmin' k
      big := lt_of_le_of_lt Nat.one_le_two_pow hbig }
  have hL1 := hH.L1
  have hL3 := hH.L3
  have hE1 := hH.one_lt_E
  have hpa' : ∀ j, a' (j + u) = a' j := fun j => by
    simp only [ha', show i0 + (j + u) = (i0 + j) + u by omega, hpa]
  have hN : runs a' (u - 1) ≤ runsOfOne a u := by
    have h1 := runs_le hpa' hH.a_last (u - 1) (by omega)
    rw [show u - 1 + 1 = u by omega, ← card_filter] at h1
    have h1' : runs a' (u - 1) ≤ runsOfOne a' u := h1
    have h2 : runsOfOne a' u = runsOfOne a u := runsOfOne_rotate hpa hu i0
    omega
  by_contra hlt
  push Not at hlt
  have hNC : runs a' (u - 1) ≤ C := by omega
  have hNR : (runs a' (u - 1) : ℝ) ≤ C := by exact_mod_cast hNC
  have hE0 : (0 : ℝ) < tau a' u := tau_pos a' u
  have hL1' : (x' 0 : ℝ) * (tau a' u - 1) ≤ 2 * C * tau a' u := by nlinarith
  have hXR : (2 : ℝ) ^ K < x' 0 := by exact_mod_cast hbig
  exact exclusionG hcert (A a' u) u hu (x' 0) (G (runs a' (u - 1))) hXR (G_nonneg _)
    (G_le_gen hNC hGH) hE1 hL1' hL3

/-- **The Syracuse form** of `no_cycle_le_runs_gen`. -/
theorem no_syr_cycle_le_runs_gen {K C : ℕ} {GH : ℚ} {B : ℕ} {sg : List (FSeg × ℕ)}
    (hcert : runsCert K C GH B sg = true)
    (hX : ∀ n, 0 < n → n ≤ 2 ^ K → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x) :
    C + 1 ≤ runsOfOne (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) u := by
  refine no_cycle_le_runs_gen hcert hX (fun k => Collatz.syr^[k] x) _ u hu (fun k => ?_)
    (fun k => ?_) (fun k => ?_) (by simpa using hx1)
  · show 3 * Collatz.syr^[k] x + 1 =
      2 ^ padicValNat 2 (3 * Collatz.syr^[k] x + 1) * Collatz.syr^[k + 1] x
    rw [Function.iterate_succ_apply']
    exact three_mul_add_one_eq _
  · show Collatz.syr^[k + u] x = Collatz.syr^[k] x
    rw [Function.iterate_add_apply, hcyc]
  · show Collatz.syr^[k] x % 2 = 1
    rcases k with _ | k
    · simpa using hx
    · rw [Function.iterate_succ_apply']
      exact Cycles.TwoRuns.syr_odd _

end Cycles.RunsOne
