import MCycles.R2.Arc
import MCycles.R2.Lower
import MCycles.R2.Height
import Collatz.EffMeasure

/-!
# Round 2 · K · the cycle-level theorem for a list of cuts

`no_cycle_of_cuts`: a nontrivial positive `T`-cycle with at most `M` local minima, all elements
above `2⁷¹`, is impossible once

* every row of `grid` is a valid `RiseBound` (hypothesis, to be discharged by the grid lemmas),
* `ceilOK m Kf` holds for `1 ≤ m ≤ M` (Marshall's ceiling `K < Kf` from `EffMeasure`),
* the cuts cover `1 ≤ K < Kf` (`coverOK`), and every cut passes `cutOK` (kernel computation).

A cut is an interval `[lo, hi)` for `K` with Farey neighbours `c/e < log₂ 3 < a/b`, `hi ≤ b + e`,
and rank tests `(b', t)`: "if at least `t` minima were below `2^b'`, then by the longest-arc lemma
and the height recursion `K ≤ A + (t − 1) B < lo`". From the tests, `∑ 1/nᵢ ≤ costBound`, while
`Λ = p log 2 − K log 3 < ∑ 1/nᵢ` (Marshall's Theorem 16 and Remark 7) and `Λ ≥ log 2 (a − b δ)`.
-/

namespace MCycles.R2

open Collatz Finset

/-- A cut: `lo ≤ K < hi`, Farey neighbours `c/e < δ < a/b`, rank tests `(b', t)`. -/
structure Cut where
  lo : ℕ
  hi : ℕ
  a : ℕ
  b : ℕ
  c : ℕ
  e : ℕ
  tests : List (ℕ × ℕ)

/-- `max_{1 ≤ l ≤ L} S_l` (`0` for `L = 0`). -/
def maxSat (b : ℕ) (grid : List (ℕ × ℕ × ℕ)) (L : ℕ) : ℕ :=
  ((List.range L).map (fun i => Sat b grid (i + 1))).foldl max 0

theorem le_foldl_max_of_mem : ∀ (l : List ℕ) (acc x : ℕ), x ∈ l → x ≤ l.foldl max acc
  | [], _, _, h => absurd h List.not_mem_nil
  | y :: l, acc, x, h => by
    rw [List.foldl_cons]
    rcases List.mem_cons.mp h with rfl | h
    · have : ∀ (l : List ℕ) (a : ℕ), a ≤ l.foldl max a := by
        intro l; induction l with
        | nil => intro a; exact le_refl _
        | cons z l ih => intro a; rw [List.foldl_cons]; exact le_trans (le_max_left _ _) (ih _)
      exact le_trans (le_max_right acc x) (this l _)
    · exact le_foldl_max_of_mem l _ x h

theorem Sat_le_maxSat {b : ℕ} {grid : List (ℕ × ℕ × ℕ)} {L l : ℕ} (h1 : 1 ≤ l) (h2 : l ≤ L) :
    Sat b grid l ≤ maxSat b grid L := by
  unfold maxSat
  apply le_foldl_max_of_mem
  rw [List.mem_map]
  exact ⟨l - 1, List.mem_range.mpr (by omega), by rw [Nat.sub_add_cancel h1]⟩

/-- The arc bound of a rank test `(b', t)` for at most `M` minima. -/
def arcBound (M : ℕ) (grid : List (ℕ × ℕ × ℕ)) (bt : ℕ × ℕ) : ℕ :=
  maxSat bt.1 grid (M + 1 - bt.2) + (bt.2 - 1) * maxSat bt.1 grid (M / 2)

def testOK (M lo : ℕ) (grid : List (ℕ × ℕ × ℕ)) (bt : ℕ × ℕ) : Bool :=
  decide (1 ≤ bt.2) && decide (arcBound M grid bt < lo)

/-- The kernel check of one cut. -/
def cutOK (M : ℕ) (grid : List (ℕ × ℕ × ℕ)) (cut : Cut) : Bool :=
  decide ((cut.a : ℤ) * cut.e - cut.b * cut.c = 1) &&
  decide ((cut.b : ℚ) * deltaHi80 < cut.a) &&
  decide ((cut.c : ℚ) < cut.e * deltaLo80) &&
  decide (cut.hi ≤ cut.b + cut.e) &&
  monoFromB 71 cut.tests &&
  cut.tests.all (testOK M cut.lo grid) &&
  decide (costBound M 71 cut.tests ≤ 6931471803 / 10 ^ 10 * ((cut.a : ℚ) - cut.b * deltaHi80))

/-- The cuts cover `lo ≤ K < Kf`. -/
def coverOK : ℕ → ℕ → List Cut → Bool
  | lo, Kf, [] => decide (Kf ≤ lo)
  | lo, Kf, cut :: rest => decide (cut.lo ≤ lo) && coverOK cut.hi Kf rest

theorem coverOK_sound : ∀ (cuts : List Cut) (lo Kf K : ℕ), coverOK lo Kf cuts = true →
    lo ≤ K → K < Kf → ∃ cut ∈ cuts, cut.lo ≤ K ∧ K < cut.hi
  | [], lo, Kf, K, h, h1, h2 => by
    simp only [coverOK, decide_eq_true_eq] at h; omega
  | cut :: rest, lo, Kf, K, h, h1, h2 => by
    simp only [coverOK, Bool.and_eq_true, decide_eq_true_eq] at h
    by_cases hK : K < cut.hi
    · exact ⟨cut, List.mem_cons_self .., by omega, hK⟩
    · obtain ⟨c, hc, hc'⟩ := coverOK_sound rest cut.hi Kf K h.2 (by omega) h2
      exact ⟨c, List.mem_cons_of_mem _ hc, hc'⟩

/-- **The cycle-level theorem**, with the ceiling `K < Kf` as a hypothesis. -/
theorem no_cycle_of_cuts_core {M Kf : ℕ} {grid : List (ℕ × ℕ × ℕ)}
    (hgrid : ∀ row ∈ grid, RiseBound row.1 row.2.1 row.2.2) {cuts : List Cut}
    (hcov : coverOK 1 Kf cuts = true)
    (hcuts : cuts.all (cutOK M grid) = true) {x p : ℕ} (hx : 0 < x) (hp : 0 < p)
    (hcyc : T^[p] x = x) (hm : numLocalMin x p ≤ M) (hlow : ∀ j, 2 ^ 71 < T^[j] x)
    (hKx : oddCount T x p < Kf) : False := by
  -- rotate to a local minimum `y`
  have hpos := numLocalMin_pos hx hp hcyc
  obtain ⟨i, _, hmin⟩ := exists_isMin_rotation hpos
  set y := T^[i] x with hy
  have hy0 : 0 < y := iterate_T_pos hx i
  have hcycy : T^[p] y = y := cycle_rotate hcyc i
  have hmy : numLocalMin y p = numLocalMin x p := numLocalMin_rotate hp hcyc i
  have hKy : oddCount T y p = oddCount T x p := oddCount_rotate hcyc i
  have hlowy : ∀ j, 2 ^ 71 < T^[j] y := fun j => by
    rw [hy, ← Function.iterate_add_apply]; exact hlow _
  set m := numLocalMin y p with hm_def
  have hm1 : 1 ≤ m := by rw [hmy]; exact hpos
  have hmM : m ≤ M := by rw [hmy]; exact hm
  set K := oddCount T y p with hK_def
  -- `1 ≤ K < Kf`
  have hKf : K < Kf := by rw [hKy]; exact hKx
  have hK1 : 1 ≤ K := oddCount_pos_of_numLocalMin_pos (by omega)
  obtain ⟨cut, hcut, hlo, hhi⟩ := coverOK_sound cuts 1 Kf K hcov hK1 hKf
  have hc := List.all_eq_true.mp hcuts cut hcut
  simp only [cutOK, Bool.and_eq_true, decide_eq_true_eq] at hc
  obtain ⟨⟨⟨⟨⟨⟨hdet, hab⟩, hce⟩, hbe⟩, hmono⟩, htests⟩, hcost⟩ := hc
  -- the minima `n r = nextMin^[r] y`
  set n : ℕ → ℕ := fun r => nextMin^[r] y with hn
  have hodd : y % 2 = 1 := hmin.1
  have hn_odd : ∀ r, n r % 2 = 1 := nextMin_iterate_odd hy0 hodd
  have hn_big : ∀ r, 2 ^ 71 < n r := fun r => by
    show 2 ^ 71 < nextMin^[r] y
    rw [← iterate_minPos]; exact hlowy _
  have hn_per : ∀ r, n (r + m) = n r := nextMin_periodic hy0 hp hcycy hmin
  have hKsum : K = ∑ r ∈ range m, orun (n r) := oddCount_eq_sum_orun hy0 hp hcycy hmin
  -- the rank tests: fewer than `t` minima below `2^b'`
  have hcnt : ∀ bt ∈ cut.tests, ((range m).filter (fun r => n r < 2 ^ bt.1)).card ≤ bt.2 - 1 := by
    intro bt hbt
    have ht := List.all_eq_true.mp htests bt hbt
    simp only [testOK, Bool.and_eq_true, decide_eq_true_eq] at ht
    obtain ⟨ht1, harc⟩ := ht
    by_contra hcon
    push Not at hcon
    have hle := arc_sum_le (fun r => orun (n r)) (fun r => by simp only [hn_per])
      (fun r => n r < 2 ^ bt.1) (fun r => by simp only [hn_per]) ht1 (by omega) hmM
      (Sat bt.1 grid) (fun r hr l _ _ => by
        have hs := S_sound (b := bt.1) hgrid (hn_odd r) hr
          (fun i => by
            have : nextMin^[i] (n r) = n (i + r) := by
              simp only [hn]; rw [← Function.iterate_add_apply]
            rw [this]; exact le_of_lt (lt_trans (by norm_num) (hn_big _))) l
        have e : ∀ i, nextMin^[i] (n r) = n (r + i) := fun i => by
          simp only [hn]; rw [← Function.iterate_add_apply, Nat.add_comm i]
        simp only [e] at hs
        exact hs)
      (A := maxSat bt.1 grid (M + 1 - bt.2)) (B := maxSat bt.1 grid (M / 2))
      (fun l h1 h2 => Sat_le_maxSat h1 h2) (fun l h1 h2 => Sat_le_maxSat h1 h2)
    unfold arcBound at harc
    rw [← hKsum] at hle
    omega
  -- upper side: `Λ < ∑ 1/nᵣ ≤ costBound`
  have hΛ3 := theorem16_of_isMin hy0 hp hcycy hmin
  have hrise : ∀ r ∈ range m, riseSum (n r) (orun (n r)) < 3 / (n r : ℝ) := fun r _ =>
    riseSum_lt (by have := hn_big r; omega) (fun t ht => odd_of_lt_orun ht)
  have hsum3 : ∑ r ∈ range m, riseSum (n r) (orun (n r)) < ∑ r ∈ range m, 3 / (n r : ℝ) :=
    sum_lt_sum_of_nonempty ⟨0, mem_range.mpr (by omega)⟩ hrise
  have hΛ : (p : ℝ) * Real.log 2 - (K : ℝ) * Real.log 3 < ∑ r ∈ range m, (1 : ℝ) / n r := by
    have e : ∑ r ∈ range m, 3 / (n r : ℝ) = 3 * ∑ r ∈ range m, (1 : ℝ) / n r := by
      rw [mul_sum]; exact sum_congr rfl (fun r _ => by ring)
    have : 3 * ((p : ℝ) * Real.log 2 - (K : ℝ) * Real.log 3) <
        3 * ∑ r ∈ range m, (1 : ℝ) / n r := by
      have h' := hΛ3
      rw [← hm_def] at h'
      linarith
    linarith
  have hupper : ∑ r ∈ range m, (1 : ℝ) / n r ≤ (costBound M 71 cut.tests : ℝ) :=
    sum_inv_le_costBound (range m) n cut.tests (monoFrom_of_B hmono)
      (by rw [card_range]; exact hmM) (fun r _ => le_of_lt (hn_big r)) hcnt
  -- lower side: `Λ ≥ log 2 (a − b δ) > 0.6931471803 (a − b δ⁺) ≥ costBound`
  have hl2 := log_two_gt_q
  have hl2pos : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  have hKpos : 0 < K := by omega
  have hratio := logb_lt_ratio hy0 hp hcycy hKpos
  have hKR : (0 : ℝ) < K := by exact_mod_cast hKpos
  have hpK : (K : ℝ) * Real.logb 2 3 < p := by
    rw [lt_div_iff₀ hKR] at hratio; linarith
  have hδhi := logb_lt_deltaHi80
  have hδlo := deltaLo80_lt_logb
  have habR : (cut.b : ℝ) * (deltaHi80 : ℝ) < cut.a := by exact_mod_cast hab
  have hceR : (cut.c : ℝ) < cut.e * (deltaLo80 : ℝ) := by exact_mod_cast hce
  have hbR : (0 : ℝ) ≤ cut.b := Nat.cast_nonneg _
  have heR : (0 : ℝ) ≤ cut.e := Nat.cast_nonneg _
  have hab' : (cut.b : ℝ) * Real.logb 2 3 < cut.a :=
    lt_of_le_of_lt (mul_le_mul_of_nonneg_left hδhi.le hbR) habR
  have hce' : (cut.c : ℝ) < cut.e * Real.logb 2 3 :=
    lt_of_lt_of_le hceR (mul_le_mul_of_nonneg_left hδlo.le heR)
  have hfar := farey_lower (p := p) (K := K) hdet hab' hce' hpK (by omega)
  have hcostR : (costBound M 71 cut.tests : ℝ) ≤
      6931471803 / 10 ^ 10 * ((cut.a : ℝ) - cut.b * (deltaHi80 : ℝ)) := by
    have := (Rat.cast_le (K := ℝ)).mpr hcost
    push_cast at this
    exact this
  have hgap : 0 < (cut.a : ℝ) - cut.b * (deltaHi80 : ℝ) := by linarith
  have hgap' : (cut.a : ℝ) - cut.b * (deltaHi80 : ℝ) ≤ (cut.a : ℝ) - cut.b * Real.logb 2 3 := by
    have := mul_le_mul_of_nonneg_left hδhi.le hbR
    linarith
  have hlam : (p : ℝ) * Real.log 2 - (K : ℝ) * Real.log 3 =
      Real.log 2 * ((p : ℝ) - K * Real.logb 2 3) := lambda_eq p K
  have h1 : 6931471803 / 10 ^ 10 * ((cut.a : ℝ) - cut.b * (deltaHi80 : ℝ)) <
      Real.log 2 * ((cut.a : ℝ) - cut.b * (deltaHi80 : ℝ)) :=
    mul_lt_mul_of_pos_right hl2 hgap
  have h2 : Real.log 2 * ((cut.a : ℝ) - cut.b * (deltaHi80 : ℝ)) ≤
      Real.log 2 * ((p : ℝ) - K * Real.logb 2 3) :=
    mul_le_mul_of_nonneg_left (le_trans hgap' hfar) hl2pos.le
  linarith

/-- **The cycle-level theorem** with Marshall's ceiling `ceilOK` (cap 1024). -/
theorem no_cycle_of_cuts (hE : EffMeasure) {M Kf : ℕ} {grid : List (ℕ × ℕ × ℕ)}
    (hgrid : ∀ row ∈ grid, RiseBound row.1 row.2.1 row.2.2) {cuts : List Cut}
    (hceil : ∀ m, 1 ≤ m → m ≤ M → ceilOK m Kf = true) (hcov : coverOK 1 Kf cuts = true)
    (hcuts : cuts.all (cutOK M grid) = true) {x p : ℕ} (hx : 0 < x) (hp : 0 < p)
    (hcyc : T^[p] x = x) (hm : numLocalMin x p ≤ M) (hlow : ∀ j, 2 ^ 71 < T^[j] x) : False :=
  no_cycle_of_cuts_core hgrid hcov hcuts hx hp hcyc hm hlow
    (K_lt_of_ceilOK hE hx hp hcyc rfl (hceil _ (numLocalMin_pos hx hp hcyc) hm))

end MCycles.R2
