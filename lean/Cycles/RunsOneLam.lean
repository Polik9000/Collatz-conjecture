import Collatz.FareyCertificate
import Collatz.LogTwoThreeBounds80
import Collatz.EffMeasure
import Collatz.MidRange
import MCycles.Gelfond100

/-!
# The numerical exclusion behind "no cycle with at most 80 runs of 1" (T0022)

Input (from Theorem L, `RunsOneCore`): `E = 2^n / 3^u > 1`, `X = x_min > 2^71`,
`X (E − 1) ≤ 160 E` (L1 with `N ≤ 80`), `u (2 log 2 − log 3) ≤ log (X E + 1) · G + log E`
(L3) with `0 ≤ G ≤ GHi` (`G = Σ_{j<N} α^j`, `N ≤ 80`). Output: `False`.

`Λ = log E = n log 2 − u log 3` is small (`< Λ⁺ = 160/(2^71 − 160)`) and `X E + 1 ≤ 161/Λ`.
For `u < 10³⁶`: seven Farey pairs `a/b < log₂ 3 < c/d` (Stern–Brocot path,
`research/loop/T0022-lean-L/gen_segs22.py`) give `Λ ≥ λ = 0.6931471803 · L (c/d − δ⁺)` on
`[L, b + d)`; the kernel checks either `λ ≥ Λ⁺` or `2^k λ ≥ 161` and
`k · 0.6931471808 · GHi + Λ⁺ < L · γ⁻`. For `u ≥ 10³⁶`: Marshall's unconditional `EffMeasure`.
-/

namespace Cycles.RunsOne

open Collatz Finset

/-- `Λ⁺ = 160/(2^71 − 160)`. -/
def lamMax : ℚ := 160 / (2 ^ 71 - 160)

/-- Upper bound for `Σ_{j<80} α^j` (checked in `gsum_le`). -/
def GHi : ℚ := 17161297389175164

/-- `γ⁻ = 0.6931471803 (2 − δ⁺) ≤ 2 log 2 − log 3`. -/
def gamLo : ℚ := 6931471803 / 10 ^ 10 * (2 - deltaHi80)

/-- `l₂⁺ = 0.6931471808 > log 2`. -/
def l2Hi : ℚ := 6931471808 / 10 ^ 10

/-- The lower bound for `Λ` on a segment starting at `L`. -/
def segLam (L : ℕ) (s : FSeg) : ℚ := 6931471803 / 10 ^ 10 * L * ((s.c : ℚ) / s.d - deltaHi80)

/-- One segment `[L, b + d)` with exponent `k`. -/
def segOK (L : ℕ) (s : FSeg) (k : ℕ) : Bool :=
  decide (0 < s.b ∧ 0 < s.d ∧ s.c * s.b - s.a * s.d = 1 ∧ (s.a : ℚ) / s.b < deltaLo80 ∧
    deltaHi80 < (s.c : ℚ) / s.d ∧ 0 < L ∧
    (lamMax ≤ segLam L s ∨ (161 ≤ 2 ^ k * segLam L s ∧ k * l2Hi * GHi + lamMax < L * gamLo)))

/-- The chain of segments from `L` on, ending at or above `10³⁶`. -/
def chain : ℕ → List (FSeg × ℕ) → Bool
  | L, [] => decide (10 ^ 36 ≤ L)
  | L, (s, k) :: rest =>
    if s.b + s.d ≤ L then chain L rest
    else segOK L s k && chain (s.b + s.d) rest

/-- Farey pairs along the Stern–Brocot path of `log₂ 3`, with exponents `k`
(`research/loop/T0022-lean-L/segs22.txt`). -/
def segs : List (FSeg × ℕ) := [
  (⟨9809721694, 6189245291, 630138897, 397573379⟩, 0),
  (⟨83130157078217, 52449289519716, 517121682660006, 326267455807135⟩, 0),
  (⟨9881527843552324, 6234549927241963, 167219461186494851, 105503733438747088⟩, 0),
  (⟨423372672964960618, 267118416222671843, 206745572560704147, 130441933147714940⟩, 0),
  (⟨6724555128221608268, 4242721909926539673, 630118245525664765, 397560349370386783⟩, 0),
  (⟨5504938256213345873657899, 3473229337418774934657366, 35806785217924377206061734,
    22591566173731132194707657⟩, 112),
  (⟨10836329678541128070260110436700978507, 6836962813701024519375233692672084963,
    12358405776284461678041210482150501395, 7797285910967231555816016771572875912⟩, 170)]

theorem chain_ok : chain 1 segs = true := by decide +kernel

/-- `Σ_{j<k} q^j`, computably. -/
def gsum (q : ℚ) : ℕ → ℚ
  | 0 => 0
  | k + 1 => gsum q k + q ^ k

theorem gsum_le : gsum (158497 / 100000) 80 ≤ GHi := by decide +kernel

theorem deltaHi80_lt : deltaHi80 < 158497 / 100000 := by decide +kernel

/-- The quantity the chain controls: `Λ ≥ Λ⁺`, or some `k` with `2^k Λ ≥ 161` and
`k l₂⁺ GHi + Λ⁺ < u γ`. -/
def Good (n u : ℕ) : Prop :=
  (lamMax : ℝ) ≤ (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 ∨
    ∃ k : ℕ, (161 : ℝ) ≤ 2 ^ k * ((n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) ∧
      ((k : ℝ) * l2Hi * GHi + lamMax : ℝ) < u * (2 * Real.log 2 - Real.log 3)

theorem gamLo_le : ((gamLo : ℚ) : ℝ) ≤ 2 * Real.log 2 - Real.log 3 := by
  obtain ⟨_, hhi⟩ := logb_two_three_bounds80
  have hl2 := log_two_gt_q
  have hl2p : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  have e : 2 * Real.log 2 - Real.log 3 = Real.log 2 * (2 - Real.logb 2 3) := by
    rw [Real.logb]; field_simp
  have hd : (deltaHi80 : ℝ) < 2 := by
    have : deltaHi80 < 2 := by decide +kernel
    exact_mod_cast this
  rw [e]
  unfold gamLo; push_cast
  have h1 : (0 : ℝ) ≤ 2 - (deltaHi80 : ℝ) := by linarith
  have h2 : (2 - (deltaHi80 : ℝ)) ≤ 2 - Real.logb 2 3 := by linarith
  calc 6931471803 / 10 ^ 10 * (2 - (deltaHi80 : ℝ)) ≤ Real.log 2 * (2 - (deltaHi80 : ℝ)) :=
        mul_le_mul_of_nonneg_right hl2.le h1
    _ ≤ Real.log 2 * (2 - Real.logb 2 3) := mul_le_mul_of_nonneg_left h2 hl2p.le

/-- The Farey lower bound on one segment. -/
theorem seg_lower (s : FSeg) (L n u : ℕ) (hb : 0 < s.b) (hd : 0 < s.d)
    (hF : s.c * s.b - s.a * s.d = 1) (ha : (s.a : ℚ) / s.b < deltaLo80)
    (hc : deltaHi80 < (s.c : ℚ) / s.d) (hLu : L ≤ u) (hub : u < s.b + s.d) (hu0 : 0 < u)
    (hΛ : 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) :
    ((segLam L s : ℚ) : ℝ) ≤ (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 := by
  have huR : (0 : ℝ) < u := by exact_mod_cast hu0
  have hl2pos : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  obtain ⟨hlo, hhi⟩ := logb_two_three_bounds80
  rw [lambda_eq] at hΛ ⊢
  have hδ : (u : ℝ) * Real.logb 2 3 < n := by
    have := (mul_pos_iff_of_pos_left hl2pos).mp hΛ; linarith
  have hab : (s.a : ℚ) / s.b < (n : ℚ) / u := by
    have h1 : ((deltaLo80 : ℚ) : ℝ) < (n : ℝ) / u := by
      rw [lt_div_iff₀ huR]; nlinarith
    have h2 : (deltaLo80 : ℚ) < (n : ℚ) / u := by
      have h1' : ((deltaLo80 : ℚ) : ℝ) < (((n : ℚ) / u : ℚ) : ℝ) := by push_cast; exact h1
      exact (Rat.cast_lt (K := ℝ)).mp h1'
    exact lt_trans ha h2
  have hcd : (s.c : ℚ) / s.d ≤ (n : ℚ) / u := by
    by_contra hcon; push Not at hcon
    have := farey_den_bound_div hu0 hb hd hF hab hcon
    omega
  have hcdR : (s.c : ℝ) / s.d ≤ (n : ℝ) / u := by
    have := (Rat.cast_le (K := ℝ)).mpr hcd
    push_cast at this
    exact this
  have hn : (u : ℝ) * ((s.c : ℝ) / s.d) ≤ n := by rwa [le_div_iff₀ huR, mul_comm] at hcdR
  set g : ℚ := (s.c : ℚ) / s.d - deltaHi80 with hg
  have hgpos : (0 : ℚ) < g := by rw [hg]; linarith
  have hgR : (g : ℝ) ≤ (s.c : ℝ) / s.d - Real.logb 2 3 := by
    have : (g : ℝ) = (s.c : ℝ) / s.d - (deltaHi80 : ℝ) := by rw [hg]; push_cast; ring
    rw [this]; linarith
  have hLR : (L : ℝ) ≤ u := by exact_mod_cast hLu
  have hgR0 : (0 : ℝ) < g := by exact_mod_cast hgpos
  have hdist : (L : ℝ) * g ≤ (n : ℝ) - u * Real.logb 2 3 := by
    have h1 : (L : ℝ) * g ≤ u * g := mul_le_mul_of_nonneg_right hLR hgR0.le
    have h2 : (u : ℝ) * g ≤ u * ((s.c : ℝ) / s.d - Real.logb 2 3) :=
      mul_le_mul_of_nonneg_left hgR huR.le
    nlinarith
  have hl2 := log_two_gt_q
  have e : ((segLam L s : ℚ) : ℝ) = 6931471803 / 10 ^ 10 * ((L : ℝ) * g) := by
    unfold segLam; rw [hg]; push_cast; ring
  rw [e]
  have hLg : (0 : ℝ) ≤ L * g := by positivity
  calc 6931471803 / 10 ^ 10 * ((L : ℝ) * g) ≤ Real.log 2 * ((L : ℝ) * g) :=
        mul_le_mul_of_nonneg_right hl2.le hLg
    _ ≤ Real.log 2 * ((n : ℝ) - u * Real.logb 2 3) := mul_le_mul_of_nonneg_left hdist hl2pos.le

/-- **Soundness of the chain.** -/
theorem chain_sound : ∀ (sg : List (FSeg × ℕ)) (L : ℕ), chain L sg = true →
    ∀ n u : ℕ, L ≤ u → u < 10 ^ 36 → 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 →
      Good n u := by
  intro sg
  induction sg with
  | nil =>
    intro L h n u hLu hu _
    simp only [chain, decide_eq_true_eq] at h
    omega
  | cons sk rest ih =>
    obtain ⟨s, k⟩ := sk
    intro L h n u hLu hu hΛ
    simp only [chain] at h
    split_ifs at h with hs
    · exact ih L h n u hLu hu hΛ
    rw [Bool.and_eq_true] at h
    by_cases hbd : s.b + s.d ≤ u
    · exact ih _ h.2 n u hbd hu hΛ
    push Not at hbd
    have hseg := h.1
    simp only [segOK, decide_eq_true_eq] at hseg
    obtain ⟨hb, hd, hF, ha, hc, hL0, hor⟩ := hseg
    have hu0 : 0 < u := by omega
    have hlow := seg_lower s L n u hb hd hF ha hc hLu hbd hu0 hΛ
    rcases hor with h1 | ⟨h2, h3⟩
    · left
      have : ((lamMax : ℚ) : ℝ) ≤ ((segLam L s : ℚ) : ℝ) := by exact_mod_cast h1
      linarith
    · right
      refine ⟨k, ?_, ?_⟩
      · have h2R : (161 : ℝ) ≤ 2 ^ k * ((segLam L s : ℚ) : ℝ) := by exact_mod_cast h2
        have : (2 : ℝ) ^ k * ((segLam L s : ℚ) : ℝ) ≤
            2 ^ k * ((n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) :=
          mul_le_mul_of_nonneg_left hlow (by positivity)
        linarith
      · have h3R : ((k : ℝ) * l2Hi * GHi + lamMax : ℝ) < (L : ℝ) * gamLo := by exact_mod_cast h3
        have hγ := gamLo_le
        have hγ0 : (0 : ℝ) ≤ gamLo := by
          have : (0 : ℚ) ≤ gamLo := by decide +kernel
          exact_mod_cast this
        have hLR : (L : ℝ) ≤ u := by exact_mod_cast hLu
        have : (L : ℝ) * gamLo ≤ u * (2 * Real.log 2 - Real.log 3) :=
          mul_le_mul hLR hγ hγ0 (by positivity)
        linarith

/-- `Λ = log (2^n / 3^u)`. -/
theorem log_E (n u : ℕ) : Real.log ((2 : ℝ) ^ n / 3 ^ u) = (n : ℝ) * Real.log 2 - u * Real.log 3 := by
  rw [Real.log_div (by positivity) (by positivity), Real.log_pow, Real.log_pow]

/-- **The numerical exclusion.** -/
theorem exclusion (n u : ℕ) (hu : 0 < u) (X G : ℝ) (hX : (2 : ℝ) ^ 71 < X)
    (hG0 : 0 ≤ G) (hG : G ≤ GHi) (hE1 : 1 < (2 : ℝ) ^ n / 3 ^ u)
    (hL1 : X * ((2 : ℝ) ^ n / 3 ^ u - 1) ≤ 160 * ((2 : ℝ) ^ n / 3 ^ u))
    (hL3 : (u : ℝ) * (2 * Real.log 2 - Real.log 3) ≤
      Real.log (X * ((2 : ℝ) ^ n / 3 ^ u) + 1) * G + Real.log ((2 : ℝ) ^ n / 3 ^ u)) : False := by
  set E := (2 : ℝ) ^ n / 3 ^ u with hEdef
  set Λ := Real.log E with hΛdef
  have hΛn : Λ = (n : ℝ) * Real.log 2 - u * Real.log 3 := log_E n u
  have hΛ0 : 0 < Λ := Real.log_pos hE1
  have hΛE : Λ ≤ E - 1 := Real.log_le_sub_one_of_pos (by linarith)
  have hX0 : (0 : ℝ) < X := lt_trans (by positivity) hX
  have hLm : ((lamMax : ℚ) : ℝ) = 160 / (2 ^ 71 - 160) := by unfold lamMax; push_cast; ring
  -- `E − 1 < Λ⁺`
  have hE1m : E - 1 < 160 / (2 ^ 71 - 160) := by
    rw [lt_div_iff₀ (by norm_num)]
    have : (2 : ℝ) ^ 71 * (E - 1) < X * (E - 1) := mul_lt_mul_of_pos_right hX (by linarith)
    nlinarith
  have hΛm : Λ < ((lamMax : ℚ) : ℝ) := by rw [hLm]; linarith
  -- `X E + 1 ≤ 161 / Λ`
  have hXE : (X * E + 1) * Λ ≤ 161 := by
    have h1 : X * E * Λ ≤ X * E * (E - 1) := mul_le_mul_of_nonneg_left hΛE (by positivity)
    have h2 : X * E * (E - 1) ≤ 160 * E * E := by nlinarith
    have h3 : E < 1 + 160 / (2 ^ 71 - 160) := by linarith
    have h4 : E * E < (1 + 160 / (2 ^ 71 - 160)) * (1 + 160 / (2 ^ 71 - 160)) :=
      mul_self_lt_mul_self (by linarith) h3
    have h5 : 160 * ((1 + 160 / (2 ^ 71 - 160)) * (1 + 160 / (2 ^ 71 - 160)) : ℝ) +
        160 / (2 ^ 71 - 160) ≤ 161 := by norm_num
    nlinarith
  have hℓ : Real.log (X * E + 1) ≤ Real.log 161 - Real.log Λ := by
    rw [← Real.log_div (by norm_num) hΛ0.ne']
    exact Real.log_le_log (by positivity) (by rw [le_div_iff₀ hΛ0]; exact hXE)
  have hℓ0 : 0 ≤ Real.log (X * E + 1) := Real.log_nonneg (by nlinarith)
  have hGR : G ≤ ((GHi : ℚ) : ℝ) := hG
  have hGHi0 : (0 : ℝ) ≤ ((GHi : ℚ) : ℝ) := by unfold GHi; norm_num
  have hl2 : Real.log 2 < ((l2Hi : ℚ) : ℝ) := by
    have := Real.log_two_lt_d9; unfold l2Hi; push_cast; norm_num at this ⊢; linarith
  have hl2p : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  rcases Nat.lt_or_ge u (10 ^ 36) with hu36 | hu36
  · rcases chain_sound segs 1 chain_ok n u hu hu36 (by rw [← hΛn]; exact hΛ0) with h1 | ⟨k, hk1, hk2⟩
    · rw [← hΛn] at h1; linarith
    · rw [← hΛn] at hk1
      -- `ℓ ≤ k log 2`
      have hℓk : Real.log (X * E + 1) ≤ k * Real.log 2 := by
        have : X * E + 1 ≤ 2 ^ k := by
          have h' : (X * E + 1) * Λ ≤ 2 ^ k * Λ := by linarith
          exact le_of_mul_le_mul_right h' hΛ0
        have := Real.log_le_log (by positivity) this
        rwa [Real.log_pow] at this
      have hA : Real.log (X * E + 1) * G ≤ (k : ℝ) * l2Hi * GHi := by
        have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
        calc Real.log (X * E + 1) * G ≤ (k * Real.log 2) * G := mul_le_mul_of_nonneg_right hℓk hG0
          _ ≤ (k * Real.log 2) * GHi := mul_le_mul_of_nonneg_left hGR (by positivity)
          _ ≤ (k * l2Hi) * GHi := mul_le_mul_of_nonneg_right
              (mul_le_mul_of_nonneg_left hl2.le hk0) hGHi0
      linarith
  · -- the tail: Marshall's `EffMeasure`
    have hE := effMeasure_of_100 Gelfond.effMeasure100
    have h := hE n u hu36
    rw [← hΛn, abs_of_pos hΛ0] at h
    have hlogΛ : -((u : ℝ) / 2 ^ 80) < Real.log Λ := by
      have := Real.log_lt_log (Real.exp_pos _) h
      rwa [Real.log_exp] at this
    have h161 : Real.log 161 ≤ 160 := by
      have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 161 by norm_num); linarith
    have hℓu : Real.log (X * E + 1) ≤ 160 + u / 2 ^ 80 := by linarith
    have hA : Real.log (X * E + 1) * G ≤ (160 + u / 2 ^ 80) * GHi := by
      calc Real.log (X * E + 1) * G ≤ (160 + u / 2 ^ 80) * G := mul_le_mul_of_nonneg_right hℓu hG0
        _ ≤ (160 + u / 2 ^ 80) * GHi := mul_le_mul_of_nonneg_left hGR (by positivity)
    have hγ := gamLo_le
    have hγq : (28 / 100 : ℝ) ≤ ((gamLo : ℚ) : ℝ) := by
      have : (28 / 100 : ℚ) ≤ gamLo := by decide +kernel
      have h' := (Rat.cast_le (K := ℝ)).mpr this
      push_cast at h'
      linarith
    have huR : (10 : ℝ) ^ 36 ≤ u := by exact_mod_cast hu36
    have hGv : ((GHi : ℚ) : ℝ) = 17161297389175164 := by unfold GHi; norm_num
    rw [hGv] at hA
    have hΛ1 : Λ < 1 := by rw [hLm] at hΛm; linarith [show (160 : ℝ) / (2 ^ 71 - 160) < 1 by norm_num]
    nlinarith

end Cycles.RunsOne
