import Cycles.BlockChristoffelLong

/-!
# Low factor complexity excludes cycles, without hypotheses (T0039)

`cplx x₀ k L` is the number of distinct factors of length `L` of the cyclic parity word of a cycle
of `T` of length `k`, read at the `k` positions `0, …, k-1`.

* `cplx_eq_of_long`: by `unique_long_parity_factor` (T0036), `cplx x₀ k L = k` as soon as
  `k + ⌊log₂ x⌋ + ⌊x/2^79⌋ + 200 ≤ L + x` (`x` odd steps), with no hypothesis at all.
* `no_linear_complexity_cycle_33`: with the kernel-checked `hX33` (T0034), a nontrivial cycle has no
  parity word with `p(L) ≤ c L + C` for all `L`, when
  `216 c + C < 190537 (c − (c−1)(1.58496250073 + 2^-33) − c/2^16 − c/2^79)`.
  Instances: `(c, C) = (1, 190000), (2, 78500), (5/2, 22500), (27/10, 400)`.
  The limit of the method is `c < 1/(1 − log 2/log 3) ≈ 2.7095`.

This is the hypothesis-free formal version of the linear-complexity corollary of the manuscript
(Cor. HA, there with Rhin's measure).

Test `3x+d`: `d` enters only through Lemma M (`3 x_min Λ ≤ d x`) and through `hX33`, which is a
computation with `T = T_1`. For `d = 2^k − 3^x` every word is the parity word of a cycle of `3x+d`,
and words of complexity `p(L) ≤ L + 1` (Christoffel words) occur among them.
-/

namespace Cycles.BlockChristoffel

open Collatz Cycles.Repeats Finset

/-- The factor of length `L` of the parity word at position `p`. -/
def fac (x₀ p L : ℕ) : List ℕ := (List.range L).map (fun t => par x₀ (p + t))

/-- Number of distinct factors of length `L` read at the positions `0, …, k-1`. -/
def cplx (x₀ k L : ℕ) : ℕ := ((range k).image (fun p => fac x₀ p L)).card

theorem fac_eq {x₀ p q L : ℕ} (h : fac x₀ p L = fac x₀ q L) :
    ∀ t < L, par x₀ (p + t) = par x₀ (q + t) := by
  intro t ht
  have := congrArg (fun l => l[t]?) h
  simpa [fac, ht] using this

theorem cplx_le (x₀ k L : ℕ) : cplx x₀ k L ≤ k := by
  unfold cplx
  exact card_image_le.trans (by simp)

/-- **Long factors are pairwise distinct (no hypothesis).** -/
theorem cplx_eq_of_long {x₀ k L : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀)
    (hL : k + Nat.log 2 (ones x₀ 0 k) + ones x₀ 0 k / 2 ^ 79 + 200 ≤ L + ones x₀ 0 k) :
    cplx x₀ k L = k := by
  apply le_antisymm (cplx_le x₀ k L)
  by_contra hlt
  push Not at hlt
  have hcard : ((range k).image (fun p => fac x₀ p L)).card < (range k).card := by
    simpa [cplx] using hlt
  obtain ⟨p, hp, q, hq, hpq, he⟩ :=
    exists_ne_map_eq_of_card_lt_of_maps_to hcard (f := fun p => fac x₀ p L)
      (fun a ha => mem_image_of_mem _ ha)
  exact hpq (unique_long_parity_factor hc hx₀ (mem_range.mp hp) (mem_range.mp hq)
    (fac_eq he) hL)

/-- `⌊log₂ u⌋ ≤ u/2^e + e`, in the form `(⌊log₂ u⌋ − e) · 2^e ≤ u`. -/
theorem nat_log_le (u e : ℕ) : (Nat.log 2 u - e) * 2 ^ e ≤ u := by
  rcases Nat.lt_or_ge e (Nat.log 2 u) with h | h
  · have hu : u ≠ 0 := by
      intro hu; rw [hu, Nat.log_zero_right] at h; omega
    have h1 : Nat.log 2 u - e < 2 ^ (Nat.log 2 u - e) := Nat.lt_two_pow_self
    have h2 : 2 ^ (Nat.log 2 u - e) * 2 ^ e = 2 ^ Nat.log 2 u := by
      rw [← pow_add]; congr 1; omega
    have h3 := Nat.pow_log_le_self 2 hu
    calc (Nat.log 2 u - e) * 2 ^ e ≤ 2 ^ (Nat.log 2 u - e) * 2 ^ e :=
          Nat.mul_le_mul_right _ h1.le
      _ = 2 ^ Nat.log 2 u := h2
      _ ≤ u := h3
  · simp [Nat.sub_eq_zero_of_le h]

/-- **Linear factor complexity excludes cycles, without any hypothesis** (uses `hX33`). -/
theorem no_linear_complexity_cycle_33 {x₀ k : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀) (h1 : x₀ ≠ 1)
    (h2 : x₀ ≠ 2) (c C : ℝ) (hc1 : 1 ≤ c) (hC : 0 ≤ C)
    (hcond : 216 * c + C <
      190537 * (c - (c - 1) * (158496250073 / 10 ^ 11 + 1 / 2 ^ 33) - c / 2 ^ 16 - c / 2 ^ 79))
    (hcx : ∀ L, (cplx x₀ k L : ℝ) ≤ c * L + C) : False := by
  have hbig : ∀ j, 2 ^ 33 + 1 ≤ T^[j] x₀ := by
    intro j
    by_contra hle
    push Not at hle
    exact cycle_not_reaches_one hc.pos hc.per h1 h2 j
      (MinBound33.hX33 _ (iter_pos hx₀ j) (by omega))
  set x := ones x₀ 0 k with hxdef
  have hΛ := lam_pos hc hx₀
  set Λ := (k : ℝ) * Real.log 2 - (x : ℝ) * Real.log 3 with hΛdef
  have hM := lemmaM_real hc hx₀ (b := 2 ^ 33 + 1) (by positivity) hbig
  push_cast at hM
  have hxk : x ≤ k := ones_le _ _ _
  have hx0 : 0 < x := by
    have : (0 : ℝ) < x := by nlinarith
    exact_mod_cast this
  -- the frame: `x ≥ 190 537`
  have hx190 : 190537 ≤ x := by
    by_contra hsmall
    push Not at hsmall
    obtain ⟨_, _, _, _, _, hlam, _⟩ := Shift.frameOK_spec NoHX33.frameOK33
    have hF := Shift.farey_gen NoHX33.frameOK33 k x hx0 (by omega) hΛ
    set L := ((Shift.lamS 125743 79335 : ℚ) : ℝ) with hLdef
    have hlamR : 1 < L * (3 * 2 ^ 33) := by rw [hLdef]; exact_mod_cast hlam
    have hxR : (0 : ℝ) < x := by exact_mod_cast hx0
    have hL0 : 0 < L := by nlinarith
    have hmul : (3 * (2 ^ 33 + 1) : ℝ) * (L * x) ≤ 3 * (2 ^ 33 + 1) * Λ :=
      mul_le_mul_of_nonneg_left hF (by positivity)
    nlinarith
  -- the complexity at `L0 = k − x + ⌊log₂ x⌋ + ⌊x/2^79⌋ + 200` is `k`
  set N := Nat.log 2 x with hNdef
  set q' := x / 2 ^ 79 with hqdef
  have hEq := cplx_eq_of_long (L := k - x + N + q' + 200) hc hx₀ (by rw [← hxdef]; omega)
  have hk := hcx (k - x + N + q' + 200)
  rw [hEq] at hk
  have hcast : ((k - x + N + q' + 200 : ℕ) : ℝ) = (k : ℝ) - x + N + q' + 200 := by
    rw [Nat.cast_add, Nat.cast_add, Nat.cast_add, Nat.cast_sub hxk]; norm_num
  rw [hcast] at hk
  -- `k ≤ x (δ⁺ + 2^-33)`
  have hl2 := Real.log_two_gt_d9
  have hl2p : (0 : ℝ) < Real.log 2 := by linarith
  have hδ : Real.logb 2 3 < ((deltaHi80 : ℚ) : ℝ) := logb_lt_deltaHi80
  have hδq : deltaHi80 ≤ (158496250073 / 10 ^ 11 : ℚ) := by
    unfold deltaHi80; norm_num
  have hδR : ((deltaHi80 : ℚ) : ℝ) ≤ 158496250073 / 10 ^ 11 := by
    have := (Rat.cast_le (K := ℝ)).mpr hδq
    push_cast at this
    exact this
  have hl3 : Real.log 3 ≤ 158496250073 / 10 ^ 11 * Real.log 2 := by
    have : Real.log 3 / Real.log 2 < 158496250073 / 10 ^ 11 := by
      rw [Real.log_div_log]; linarith
    rw [div_lt_iff₀ hl2p] at this
    linarith
  have hxR : (190537 : ℝ) ≤ x := by exact_mod_cast hx190
  have hk1 : (k : ℝ) * Real.log 2 ≤ x * Real.log 3 + x / (3 * (2 ^ 33 + 1)) := by
    have hM' : 3 * (2 ^ 33 + 1) * ((k : ℝ) * Real.log 2 - x * Real.log 3) ≤ x := by
      rw [hxdef]; norm_num at hM ⊢; linarith
    have h3 : (0 : ℝ) < 3 * (2 ^ 33 + 1) := by positivity
    have : ((k : ℝ) * Real.log 2 - x * Real.log 3) ≤ x / (3 * (2 ^ 33 + 1)) := by
      rw [le_div_iff₀' h3]; exact hM'
    linarith
  have hk2 : (x : ℝ) * Real.log 3 ≤ x * (158496250073 / 10 ^ 11 * Real.log 2) :=
    mul_le_mul_of_nonneg_left hl3 (by linarith)
  have hk3 : (x : ℝ) / (3 * (2 ^ 33 + 1)) ≤ (x / 2 ^ 33) * Real.log 2 := by
    rw [div_le_iff₀ (by positivity)]
    have : (x : ℝ) / 2 ^ 33 * Real.log 2 * (3 * (2 ^ 33 + 1)) =
        x * Real.log 2 * (3 * (2 ^ 33 + 1) / 2 ^ 33) := by ring
    rw [this]
    have h4 : (1 : ℝ) ≤ Real.log 2 * (3 * (2 ^ 33 + 1) / 2 ^ 33) := by
      have : (1 : ℝ) ≤ 0.6931471803 * (3 * (2 ^ 33 + 1) / 2 ^ 33) := by norm_num
      nlinarith
    nlinarith
  have hkx : (k : ℝ) ≤ x * (158496250073 / 10 ^ 11 + 1 / 2 ^ 33) := by
    by_contra hcon
    push Not at hcon
    have : (x : ℝ) * (158496250073 / 10 ^ 11 + 1 / 2 ^ 33) * Real.log 2 < k * Real.log 2 :=
      mul_lt_mul_of_pos_right hcon hl2p
    nlinarith
  -- `N ≤ x/2^16 + 16`, `q' ≤ x/2^79`
  have hN1 : ((N - 16 : ℕ) : ℝ) * 2 ^ 16 ≤ x := by exact_mod_cast nat_log_le x 16
  have hN2 : (N : ℝ) ≤ ((N - 16 : ℕ) : ℝ) + 16 := by
    have : N ≤ (N - 16) + 16 := by omega
    exact_mod_cast this
  have hN : (N : ℝ) ≤ x / 2 ^ 16 + 16 := by
    have : ((N - 16 : ℕ) : ℝ) ≤ x / 2 ^ 16 := by rw [le_div_iff₀ (by positivity)]; exact hN1
    linarith
  have hq1 : (q' : ℝ) * 2 ^ 79 ≤ x := by exact_mod_cast Nat.div_mul_le_self x (2 ^ 79)
  have hq : (q' : ℝ) ≤ x / 2 ^ 79 := by rw [le_div_iff₀ (by positivity)]; exact hq1
  -- combine
  set co := c - (c - 1) * (158496250073 / 10 ^ 11 + 1 / 2 ^ 33) - c / 2 ^ 16 - c / 2 ^ 79
    with hcodef
  have hc0 : (0 : ℝ) ≤ c - 1 := by linarith
  have e1 := mul_le_mul_of_nonneg_left hkx hc0
  have e2 := mul_le_mul_of_nonneg_left hN (by linarith : (0 : ℝ) ≤ c)
  have e3 := mul_le_mul_of_nonneg_left hq (by linarith : (0 : ℝ) ≤ c)
  have hx_co : (x : ℝ) * co ≤ 216 * c + C := by
    rw [hcodef]
    have : (x : ℝ) * (c - (c - 1) * (158496250073 / 10 ^ 11 + 1 / 2 ^ 33) - c / 2 ^ 16 -
        c / 2 ^ 79) = c * x - (c - 1) * (x * (158496250073 / 10 ^ 11 + 1 / 2 ^ 33)) -
        c * (x / 2 ^ 16) - c * (x / 2 ^ 79) := by ring
    rw [this]
    nlinarith
  have hco : 0 < co := by
    have : 0 < 216 * c + C := by linarith
    nlinarith
  have := mul_le_mul_of_nonneg_right hxR hco.le
  linarith

theorem no_cycle_cplx_le_1 {x₀ k : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀) (h1 : x₀ ≠ 1) (h2 : x₀ ≠ 2)
    (hcx : ∀ L, cplx x₀ k L ≤ L + 190000) : False :=
  no_linear_complexity_cycle_33 hc hx₀ h1 h2 1 190000 le_rfl (by norm_num) (by norm_num)
    (fun L => by have := hcx L; exact_mod_cast (by simpa using this))

theorem no_cycle_cplx_le_2 {x₀ k : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀) (h1 : x₀ ≠ 1) (h2 : x₀ ≠ 2)
    (hcx : ∀ L, cplx x₀ k L ≤ 2 * L + 78500) : False :=
  no_linear_complexity_cycle_33 hc hx₀ h1 h2 2 78500 (by norm_num) (by norm_num) (by norm_num)
    (fun L => by have := hcx L; exact_mod_cast this)

theorem no_cycle_cplx_le_5_2 {x₀ k : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀) (h1 : x₀ ≠ 1)
    (h2 : x₀ ≠ 2) (hcx : ∀ L, 2 * cplx x₀ k L ≤ 5 * L + 45000) : False :=
  no_linear_complexity_cycle_33 hc hx₀ h1 h2 (5 / 2) 22500 (by norm_num) (by norm_num)
    (by norm_num) (fun L => by
      have h : ((2 * cplx x₀ k L : ℕ) : ℝ) ≤ ((5 * L + 45000 : ℕ) : ℝ) := by exact_mod_cast hcx L
      push_cast at h
      linarith)

theorem no_cycle_cplx_le_27_10 {x₀ k : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀) (h1 : x₀ ≠ 1)
    (h2 : x₀ ≠ 2) (hcx : ∀ L, 10 * cplx x₀ k L ≤ 27 * L + 4000) : False :=
  no_linear_complexity_cycle_33 hc hx₀ h1 h2 (27 / 10) 400 (by norm_num) (by norm_num)
    (by norm_num) (fun L => by
      have h : ((10 * cplx x₀ k L : ℕ) : ℝ) ≤ ((27 * L + 4000 : ℕ) : ℝ) := by
        exact_mod_cast hcx L
      push_cast at h
      linarith)

end Cycles.BlockChristoffel
