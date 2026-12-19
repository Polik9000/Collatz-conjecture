import MCycles.R2.Ceil
import MCycles.R2.Gelfond200

/-!
# Round 2 · K · the ceiling for larger `m`: segments to `10¹⁰⁰` and the tail `exp(−K/2²⁰⁰)`

The same check and proof as `Ceil.lean` (Marshall's, with a free cap), with three changes made by
text replacement only: the enclosure of `δ` is Marshall's 215-digit one (`deltaLo215`, `deltaHi215`),
the segments are `fareySegs ++ midSegs` (Marshall's convergents up to `10³⁶` and from `10³⁶` past
`10¹⁰⁰`), and the tail starts at `10¹⁰⁰` with `Gelfond.effMeasure100_200`
(`|p log 2 − K log 3| > exp(−K/2²⁰⁰)`, `Gelfond200.lean`) in place of `EffMeasure`. With `2²⁰⁰` the
tail inequality `2m ≤ V (0.6931471803 − G_m/2²⁰⁰)` holds far beyond `m = 135`, where `2⁸⁰` fails
from `m = 119` on (`G₁₁₉ > 0.89 · 2⁸⁰`).
-/

namespace Collatz

open Finset

/-- One segment `[L, b + d)`: the Farey pair is valid against the 80-digit enclosure, and
`0.6931471803 · L (c/d − δ⁺) · 2^V > 2m` with `V = min(⌊L/G⌋, cap)`. -/
def segOK2 (cap m Gc L : ℕ) (s : FSeg) : Bool :=
  decide (0 < s.b ∧ 0 < s.d ∧ s.c * s.b - s.a * s.d = 1 ∧ (s.a : ℚ) / s.b ≤ deltaLo215 ∧
    deltaHi215 < (s.c : ℚ) / s.d ∧ 1 ≤ min (L / Gc) cap ∧
    (2 * m : ℚ) < 6931471803 / 10 ^ 10 * L * ((s.c : ℚ) / s.d - deltaHi215) *
      2 ^ (min (L / Gc) cap))

/-- The tail `K ≥ L ≥ 10¹⁰⁰` against `EffMeasure`: `V (0.6931471803 − G/2²⁰⁰) ≥ 2m`. -/
def tailOK2 (cap m Gc L : ℕ) : Bool :=
  decide (10 ^ 100 ≤ L ∧ 1 ≤ min (L / Gc) cap ∧
    (2 * m : ℚ) ≤ ((min (L / Gc) cap : ℕ) : ℚ) * (6931471803 / 10 ^ 10 - (Gc : ℚ) / 2 ^ 200))

/-- The segments from `K ≥ L` on (segments ending at or below `L` are skipped), then the tail. -/
def ceilChain2 (cap m Gc : ℕ) : ℕ → List FSeg → Bool
  | L, [] => tailOK2 cap m Gc L
  | L, s :: rest =>
    if s.b + s.d ≤ L then ceilChain2 cap m Gc L rest
    else segOK2 cap m Gc L s && ceilChain2 cap m Gc (s.b + s.d) rest

/-- **The ceiling check for `m` minima above `K ≥ Kf`.** -/
def ceilOK2 (cap m Kf : ℕ) : Bool :=
  ceilChain2 cap m (ratCeil (geomQ deltaUp m)) Kf (fareySegs ++ midSegs)

/-- `V = min(⌊L/Gc⌋, cap) ≤ v` when `L ≤ K = v G` and `G ≤ Gc`. -/
theorem V_le_v2 {cap L Gc K : ℕ} {v G : ℝ} (hLK : L ≤ K) (hG : 0 < G) (hGc : G ≤ (Gc : ℝ))
    (hvK : v * G = K) : ((min (L / Gc) cap : ℕ) : ℝ) ≤ v := by
  have h1 : (min (L / Gc) cap) * Gc ≤ L :=
    le_trans (Nat.mul_le_mul_right _ (min_le_left _ _)) (Nat.div_mul_le_self L Gc)
  have h1R : ((min (L / Gc) cap : ℕ) : ℝ) * (Gc : ℝ) ≤ (K : ℝ) := by
    have : ((min (L / Gc) cap * Gc : ℕ) : ℝ) ≤ (K : ℝ) := by exact_mod_cast le_trans h1 hLK
    rwa [Nat.cast_mul] at this
  have hV0 : (0 : ℝ) ≤ ((min (L / Gc) cap : ℕ) : ℝ) := Nat.cast_nonneg _
  have h2 : ((min (L / Gc) cap : ℕ) : ℝ) * G ≤ v * G := by
    rw [hvK]
    have := mul_le_mul_of_nonneg_left hGc hV0
    linarith
  exact le_of_mul_le_mul_right h2 hG

/-- **Soundness of the segments and the tail.** -/
theorem ceilChain2_sound (cap : ℕ) (hE : Gelfond.EffMeasure100_200) {x p : ℕ} (hx : 0 < x) (hp : 0 < p)
    (hcyc : T^[p] x = x) {m : ℕ} (hm : numLocalMin x p = m) (hm1 : 1 ≤ m) :
    ∀ (segs : List FSeg) (L : ℕ), L ≤ oddCount T x p →
      ceilChain2 cap m (ratCeil (geomQ deltaUp m)) L segs = true → False := by
  obtain ⟨v, G, hG, hGc, hvK, hlam⟩ := cycle_ctx hx hp hcyc hm hm1
  generalize ratCeil (geomQ deltaUp m) = Gc at hGc ⊢
  have hmR : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
  have hl2 := log_two_gt_q
  have hl2pos : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  -- `δ < p/K` once `K > 0`
  have hratio : 0 < oddCount T x p → Real.logb 2 3 < (p : ℝ) / oddCount T x p :=
    fun hK0 => logb_lt_ratio hx hp hcyc hK0
  intro segs
  induction segs with
  | nil =>
    intro L hLK h
    obtain ⟨V, hV⟩ : ∃ V, V = min (L / Gc) cap := ⟨_, rfl⟩
    simp only [ceilChain2, tailOK2, ← hV, decide_eq_true_eq] at h
    obtain ⟨hL0, hV1, hineq⟩ := h
    have hVv : (V : ℝ) ≤ v := hV ▸ V_le_v2 hLK hG hGc hvK
    have hV1R : (1 : ℝ) ≤ V := by exact_mod_cast hV1
    have hv1 : 1 ≤ v := le_trans hV1R hVv
    have hΛ := hlam hv1
    have hK0 : 10 ^ 100 ≤ oddCount T x p := le_trans hL0 hLK
    have hKpos : 0 < oddCount T x p := lt_of_lt_of_le (by positivity) hK0
    have hKR : (0 : ℝ) < oddCount T x p := by exact_mod_cast hKpos
    have hEK := hE p (oddCount T x p) hK0
    have hineqR : 2 * (m : ℝ) ≤ (V : ℝ) * (6931471803 / 10 ^ 10 - (Gc : ℝ) / 2 ^ 200) := by
      have := (Rat.cast_le (K := ℝ)).mpr hineq
      push_cast at this
      exact this
    -- `Λ > 0`
    have hr := hratio hKpos
    have hpK : (oddCount T x p : ℝ) * Real.logb 2 3 < p := by
      rwa [lt_div_iff₀ hKR, mul_comm] at hr
    have hpos : 0 < (p : ℝ) * Real.log 2 - (oddCount T x p : ℝ) * Real.log 3 := by
      rw [lambda_eq]
      exact mul_pos hl2pos (by linarith)
    rw [abs_of_pos hpos] at hEK
    -- `exp(−K/2²⁰⁰) · 2^v < 2m`
    have h2v : (2 : ℝ) ^ v = Real.exp (Real.log 2 * v) := Real.rpow_def_of_pos (by norm_num) v
    have h2vpos : (0 : ℝ) < (2 : ℝ) ^ v := by positivity
    have hlt : Real.exp (-((oddCount T x p : ℝ) / 2 ^ 200)) * (2 : ℝ) ^ v < 2 * m := by
      have := lt_trans hEK hΛ
      rwa [lt_div_iff₀ h2vpos] at this
    rw [h2v, ← Real.exp_add] at hlt
    have hexp := Real.add_one_le_exp (-((oddCount T x p : ℝ) / 2 ^ 200) + Real.log 2 * v)
    -- `K = v G ≤ v Gc`
    have hv0 : (0 : ℝ) ≤ v := by linarith
    have hKle : (oddCount T x p : ℝ) ≤ v * Gc := by
      rw [← hvK]; exact mul_le_mul_of_nonneg_left hGc hv0
    have hKdiv : (oddCount T x p : ℝ) / 2 ^ 200 ≤ v * Gc / 2 ^ 200 :=
      div_le_div_of_nonneg_right hKle (by positivity)
    have hlv : 6931471803 / 10 ^ 10 * v ≤ Real.log 2 * v := mul_le_mul_of_nonneg_right hl2.le hv0
    -- `α = 0.6931471803 − Gc/2²⁰⁰ > 0` and `v α ≥ V α ≥ 2m`
    have hVnn : (0 : ℝ) ≤ V := by linarith
    have hα : 0 < (6931471803 / 10 ^ 10 - (Gc : ℝ) / 2 ^ 200) := by
      by_contra hα
      push Not at hα
      have := mul_nonpos_of_nonneg_of_nonpos hVnn hα
      linarith
    have hvα := mul_le_mul_of_nonneg_right hVv hα.le
    have e : v * Gc / 2 ^ 200 = v * ((Gc : ℝ) / 2 ^ 200) := by ring
    nlinarith
  | cons s rest ih =>
    intro L hLK h
    simp only [ceilChain2] at h
    split_ifs at h with hs
    · exact ih L hLK h
    rw [Bool.and_eq_true] at h
    by_cases hK : s.b + s.d ≤ oddCount T x p
    · exact ih _ hK h.2
    push Not at hK
    have hseg := h.1
    obtain ⟨V, hV⟩ : ∃ V, V = min (L / Gc) cap := ⟨_, rfl⟩
    simp only [segOK2, ← hV, decide_eq_true_eq] at hseg
    obtain ⟨hb, hd, hF, ha, hc, hV1, hineq⟩ := hseg
    have hVv : (V : ℝ) ≤ v := hV ▸ V_le_v2 hLK hG hGc hvK
    have hV1R : (1 : ℝ) ≤ V := by exact_mod_cast hV1
    have hv1 : 1 ≤ v := le_trans hV1R hVv
    have hΛ := hlam hv1
    -- `L ≥ 1`, so `K > 0`
    have hL1 : 1 ≤ L := by
      have := Nat.div_le_self L Gc
      have := min_le_left (L / Gc) cap
      omega
    have hKpos : 0 < oddCount T x p := lt_of_lt_of_le hL1 hLK
    have hKR : (0 : ℝ) < oddCount T x p := by exact_mod_cast hKpos
    have hr := hratio hKpos
    -- `p/K ≥ c/d`
    have hcd : (s.c : ℝ) / s.d ≤ (p : ℝ) / oddCount T x p := by
      by_contra hlt
      push Not at hlt
      have hlo : (s.a : ℝ) / s.b < (p : ℝ) / oddCount T x p := by
        have h1 : (s.a : ℝ) / s.b ≤ (deltaLo215 : ℝ) := by exact_mod_cast ha
        linarith [deltaLo215_lt_logb]
      have hloQ : (s.a : ℚ) / s.b < (p : ℚ) / oddCount T x p := by
        have : (((s.a : ℚ) / s.b : ℚ) : ℝ) < (((p : ℚ) / oddCount T x p : ℚ) : ℝ) := by
          push_cast; exact hlo
        exact Rat.cast_lt.mp this
      have hhiQ : (p : ℚ) / oddCount T x p < (s.c : ℚ) / s.d := by
        have : (((p : ℚ) / oddCount T x p : ℚ) : ℝ) < (((s.c : ℚ) / s.d : ℚ) : ℝ) := by
          push_cast; exact hlt
        exact Rat.cast_lt.mp this
      have := farey_den_bound_div hKpos hb hd hF hloQ hhiQ
      omega
    -- `p − K δ ≥ K (c/d − δ⁺) ≥ L g`
    have hgap : (deltaHi215 : ℝ) < (s.c : ℝ) / s.d := by exact_mod_cast hc
    set g : ℝ := (s.c : ℝ) / s.d - (deltaHi215 : ℝ) with hg
    have hg0 : 0 < g := by rw [hg]; linarith
    have hδhi := logb_lt_deltaHi215
    have hpK : (oddCount T x p : ℝ) * ((s.c : ℝ) / s.d) ≤ p := by
      rwa [le_div_iff₀ hKR, mul_comm] at hcd
    have hLR : (L : ℝ) ≤ oddCount T x p := by exact_mod_cast hLK
    have hdiff : (L : ℝ) * g ≤ (p : ℝ) - oddCount T x p * Real.logb 2 3 := by
      have h1 : (L : ℝ) * g ≤ (oddCount T x p : ℝ) * g := mul_le_mul_of_nonneg_right hLR hg0.le
      have h2 : (oddCount T x p : ℝ) * g ≤
          (oddCount T x p : ℝ) * ((s.c : ℝ) / s.d - Real.logb 2 3) :=
        mul_le_mul_of_nonneg_left (by rw [hg]; linarith) hKR.le
      nlinarith
    have hLg0 : (0 : ℝ) ≤ L * g := mul_nonneg (Nat.cast_nonneg _) hg0.le
    have hΛlow : 6931471803 / 10 ^ 10 * (L * g) ≤
        (p : ℝ) * Real.log 2 - (oddCount T x p : ℝ) * Real.log 3 := by
      rw [lambda_eq]
      have h1 := mul_le_mul_of_nonneg_right hl2.le hLg0
      have h2 := mul_le_mul_of_nonneg_left hdiff hl2pos.le
      nlinarith
    -- `2^V ≤ 2^v`
    have h2V : (2 : ℝ) ^ V ≤ (2 : ℝ) ^ v := by
      rw [← Real.rpow_natCast]
      exact Real.rpow_le_rpow_of_exponent_le (by norm_num) hVv
    have h2Vpos : (0 : ℝ) < (2 : ℝ) ^ V := by positivity
    have hΛV : (p : ℝ) * Real.log 2 - (oddCount T x p : ℝ) * Real.log 3 < 2 * m / (2 : ℝ) ^ V :=
      lt_of_lt_of_le hΛ (div_le_div_of_nonneg_left (by positivity) h2Vpos h2V)
    have hineqR : 2 * (m : ℝ) < 6931471803 / 10 ^ 10 * L * g * (2 : ℝ) ^ V := by
      have := (Rat.cast_lt (K := ℝ)).mpr hineq
      push_cast at this
      rw [hg]
      exact this
    have hfin : 2 * (m : ℝ) / (2 : ℝ) ^ V < 6931471803 / 10 ^ 10 * (L * g) := by
      rw [div_lt_iff₀ h2Vpos]
      linarith
    linarith

/-- **The ceiling from `EffMeasure`.** A nontrivial cycle with `m` local minima has `K < Kf`
whenever `ceilOK2 m Kf`. Same conclusion as `K_lt_of_rhinOK`, without `RhinBound`. -/
theorem K_lt_of_ceilOK2 (cap : ℕ) (hE : Gelfond.EffMeasure100_200) {x p : ℕ} (hx : 0 < x) (hp : 0 < p)
    (hcyc : T^[p] x = x) {m Kf : ℕ} (hm : numLocalMin x p = m)
    (hok : ceilOK2 cap m Kf = true) : oddCount T x p < Kf := by
  have hm1 : 1 ≤ m := by rw [← hm]; exact numLocalMin_pos hx hp hcyc
  by_contra hge
  push Not at hge
  exact ceilChain2_sound cap hE hx hp hcyc hm hm1 (fareySegs ++ midSegs) Kf hge hok

end Collatz
