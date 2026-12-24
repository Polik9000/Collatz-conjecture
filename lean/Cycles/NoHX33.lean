import Cycles.RunsOneGen
import Cycles.FrameK
import Cycles.MinBound33.Main

/-!
# Cycle theorems without Bařina's bound, with the kernel-checked `2³³` (T0034)

`MinBound33.hX33` is a kernel-checked proof that every `1 ≤ n ≤ 2³³` reaches `1` under `T`. It
replaces the external hypothesis `hX` (Bařina's `2⁷¹`). The statements below depend only on
Mathlib and the `collatz` package (axioms `propext`, `Classical.choice`, `Quot.sound`).

* `no_cycle_le_29_runs`: every nontrivial cycle has at least `30` runs of the exponent `1`
  (`RunsOneGen`, Farey chain `gen_segs22.py … 29 33`); in particular no `m`-cycle with `m ≤ 29`
  (paper remark: the number of runs of `1` is at most `m`).
* `frame33`: the cycle frame with `u ≥ 190 537` (Lemma M and the Farey pair
  `176251/111202 < log₂ 3 < 125743/79335`) and slope `2⁻³⁰ + 2⁻³²`.
* `no_long_repeat_syr_cycle_33`: T0016's Theorem H with the same constants as under `hX`:
  a factor occurring at two different positions has letter sum `< 192 + D + u / 2²⁹`.
* `no_11_powers_syr_cycle_33`: no cycle is a product of at most `11` powers of words of
  length `≤ 10` (`hX` gives `34`).
* `no_repeat_syr_cycle_33`: no factor occurs twice while the rest of the word has at most
  `15000` letters `1` (`hX` gives `5·10⁸`).
* `no_near_square_syr_cycle_33`: no exponent word `S T S U` with at most `4000` extra letters `1`
  in `T`, `U` and height drifts `≤ 4000` bits (`hX` gives `10⁸`).
-/

namespace Cycles.NoHX33

open Collatz Cycles.RunsOne Cycles.Shift Finset

/-! ## Runs of `1` -/

/-- Farey pairs for `≤ 29` runs and `x₀ > 2³³` (`gen_segs22.py LogTwoThreeBounds80.lean 29 33`). -/
def segs33 : List (FSeg × ℕ) := [
  (⟨1054, 665, 22619, 14271⟩, 0),
  (⟨176251, 111202, 125743, 79335⟩, 0),
  (⟨16785921, 10590737, 301994, 190537⟩, 0),
  (⟨85137581, 53715833, 17087915, 10781274⟩, 0),
  (⟨85137581, 53715833, 102225496, 64497107⟩, 0),
  (⟨9809721694, 6189245291, 630138897, 397573379⟩, 41),
  (⟨10836329678541128070260110436700978507, 6836962813701024519375233692672084963,
    12358405776284461678041210482150501395, 7797285910967231555816016771572875912⟩, 221)]

theorem cert29 : runsCert 33 29 1080131 59 segs33 = true := by decide +kernel

/-- **No `3x + 1` cycle with at most 29 runs of 1** (no external hypothesis). -/
theorem no_cycle_le_29_runs (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u)
    (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1) :
    30 ≤ runsOfOne a u :=
  no_cycle_le_runs_gen cert29 MinBound33.hX33 x a u hu hrec hper hodd hnt

/-- **No `3x + 1` cycle with at most 29 runs of 1** (Syracuse form, no external hypothesis). -/
theorem no_syr_cycle_le_29_runs {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u)
    (hcyc : Collatz.syr^[u] x = x) :
    30 ≤ runsOfOne (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) u :=
  no_syr_cycle_le_runs_gen cert29 MinBound33.hX33 hx hx1 hu hcyc

/-! ## The frame -/

theorem frameOK33 : frameOK 33 176251 111202 125743 79335 = true := by decide +kernel

/-- The cycle frame for `x₀ > 2³³`: `u ≥ 190 537`, slope `2⁻³⁰ + 2⁻³²`. -/
theorem frame33 : Frame 190537 ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ (33 - 1)) 33 :=
  frame_of frameOK33 MinBound33.hX33

def sl33 : ℚ := 1 / 2 ^ 30 + 1 / 2 ^ 32

theorem sl33_eq : ((sl33 : ℚ) : ℝ) = (1 : ℝ) / 2 ^ 30 + 1 / 2 ^ (33 - 1) := by
  unfold sl33; push_cast; norm_num

theorem slope33_le : ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ (33 - 1)) ≤ Real.log 2 * (1 / 2 ^ 29) := by
  have hl2 : (0.6931 : ℝ) < Real.log 2 := by
    have := Real.log_two_gt_d9; linarith
  norm_num; nlinarith

/-! ## Repeated factors (Theorem H) -/

/-- **Repeated factors are short (T0016's Theorem H) without external hypotheses.** If the
Syracuse orbit of an odd `x ≠ 1` has minimal period `u` and the height span of its exponent word
is at most `D` bits, every factor occurring at two different positions `P`, `P + h`
(`1 ≤ h < u`) has letter sum `< 192 + D + u / 2^29`. -/
theorem no_long_repeat_syr_cycle_33 {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u)
    (hcyc : Collatz.syr^[u] x = x) (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {D P h L : ℕ} (hh1 : 1 ≤ h) (hhu : h < u)
    (hag : ∀ j < L, padicValNat 2 (3 * Collatz.syr^[P + j] x + 1) =
      padicValNat 2 (3 * Collatz.syr^[P + j + h] x + 1))
    (hspan : ∀ p k, k < u → HtOK (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) D p k) :
    ((∑ j ∈ range L, padicValNat 2 (3 * Collatz.syr^[P + j] x + 1) : ℕ) : ℝ) <
      192 + D + u / 2 ^ 29 :=
  no_long_repeat_syr_cycle_F frame33 slope33_le hx hx1 hu hcyc hmin hh1 hhu hag hspan

/-- Theorem H with the span bounded by the letters `1` (`3^{n₁} ≤ 2^{n₁ + D}`), without external
hypotheses. -/
theorem no_long_repeat_ones_syr_cycle_33 {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u)
    (hcyc : Collatz.syr^[u] x = x) (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {D P h L : ℕ} (hh1 : 1 ≤ h) (hhu : h < u)
    (hag : ∀ j < L, padicValNat 2 (3 * Collatz.syr^[P + j] x + 1) =
      padicValNat 2 (3 * Collatz.syr^[P + j + h] x + 1))
    (hD : 3 ^ onesc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) 0 u ≤
      2 ^ (onesc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) 0 u + D)) :
    ((∑ j ∈ range L, padicValNat 2 (3 * Collatz.syr^[P + j] x + 1) : ℕ) : ℝ) <
      192 + D + u / 2 ^ 29 :=
  no_long_repeat_ones_syr_cycle_F frame33 slope33_le hx hx1 hu hcyc hmin hh1 hhu hag hD

theorem unifOK33_repeat : unifOKg 190537 sl33 33 0 15000 3 = true := by decide +kernel

/-- **No factor occurs twice while the rest has at most `15000` letters `1`** (no external
hypothesis). -/
theorem no_repeat_syr_cycle_33 {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u)
    (hcyc : Collatz.syr^[u] x = x) (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {P h L : ℕ} (hh1 : 1 ≤ h) (hhu : h < u) (hL : L < u)
    (hag : ∀ j < L, padicValNat 2 (3 * Collatz.syr^[P + j] x + 1) =
      padicValNat 2 (3 * Collatz.syr^[P + j + h] x + 1))
    (hQ : onesc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) P u ≤
      onesc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) P L + 15000) : False :=
  no_repeat_syr_cycle_F frame33 sl33_eq unifOK33_repeat hx hx1 hu hcyc hmin hh1 hhu hL hag hQ

/-! ## Products of powers -/

theorem blockOK33_10 : blockOKg 190537 sl33 10 9 13 = true := by decide +kernel

/-- **No cycle is a product of at most `11` powers of words of length `≤ 10`** (no external
hypothesis). -/
theorem no_11_powers_syr_cycle_33 {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u)
    (hcyc : Collatz.syr^[u] x = x) (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    (r : ℕ) (hr : r ≤ 11) (ℓ e : ℕ → ℕ)
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ 10) (he : ∀ i < r, 1 ≤ e i)
    (hlen : bP ℓ e r = u)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i →
      padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t] x + 1) =
        padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t + ℓ i] x + 1)) : False := by
  have := no_power_blocks_syr_cycle_F frame33 sl33_eq hx hx1 hu hcyc hmin blockOK33_10 r ℓ e hℓ1
    hℓH he hlen hword
  omega

/-! ## Near-squares -/

theorem unifOK33_square : unifOKg 190537 sl33 33 4000 4000 4 = true := by decide +kernel

/-- **No cycle is a near-square `S T S U`** with at most `4000` letters `1` in `T` and in `U`
beyond their first letters and drifts `σ(ST), σ(SU) ≤ 4000` bits (no external hypothesis). -/
theorem no_near_square_syr_cycle_33 {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u)
    (hcyc : Collatz.syr^[u] x = x) (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {s t v : ℕ} (ht : 1 ≤ t) (hv : 1 ≤ v) (hlen : 2 * s + t + v = u)
    (hS : ∀ j < s, padicValNat 2 (3 * Collatz.syr^[j] x + 1) =
      padicValNat 2 (3 * Collatz.syr^[j + (s + t)] x + 1))
    (hT : onesc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) (s + 1) (t - 1) ≤ 4000)
    (hU : onesc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) (2 * s + t + 1) (v - 1) ≤
      4000)
    (hST : HtOK (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) 4000 0 (s + t))
    (hSU : HtOK (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) 4000 (s + t) (s + v)) :
    False := by
  obtain ⟨h1, h2, h3, h4⟩ := syr_cycle_hyps hx hcyc hmin
  have := no_near_square_cycle_F frame33 sl33_eq (fun k => Collatz.syr^[k] x) _ u hu h1 h2 h3
    (by simpa using hx1) h4 unifOK33_square ht hv hlen hS hT hU hST hSU
  omega

end Cycles.NoHX33
