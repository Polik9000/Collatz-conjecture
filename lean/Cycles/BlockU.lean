import Cycles.BlockA
import Cycles.BlockUCore

/-!
# No cycle made of few height-controlled blocks (T0033): one theorem for several classes

`SHyp.coverU` (`BlockUCore`) bounds the letters `1` of a cover by `m` blocks whose stretches agree
with a copy at most `Dn` bits higher (any distance) and whose gaps contain at most `Q` letters `1`
(any number of letters `≥ 2`). With `(2 − α) u log 2 ≤ #ones log 2 + Λ` (`SHyp.ones_bound`), Lemma M,
Bařina's `x₀ > 2⁷¹` (`hX`) and `u ≥ 6 586 818 670` (`cycle_frame`) the kernel-checked inequality
`unifOK Dn Q N` gives `N ≤ m + 1`.

Special cases (all assuming only `hX`):
* `no_block_cycle_U`: the covers of `BlockA` (short shifts `≤ H`, gaps of `≤ Q` letters), with
  `Dn = H` (`cover_toU`); this contains T0019's `a^p b^q`, T0029, T0030 and T0031 qualitatively;
* `no_runs_syr_cycle_U`: words `1^{k₀} D₀ ⋯ 1^{k_{r−1}} D_{r−1}` (`D_i` made of letters `≥ 2`) have
  `r ≥ 33` (T0022's class; T0022 itself proves the sharper `r ≥ 81`);
* `no_near_square_syr_cycle`: **no cycle has an exponent word `S T S U`** (cyclically) with
  `|T|, |U| ≥ 1`, at most `10⁸` letters `1` in `T` and in `U` beyond their first letter, and height
  drifts `σ(ST), σ(SU) ≤ 10⁸` bits. Here `|S|` is arbitrary and the shift `|ST|` is long, so this
  class is outside the short-shift classes;
* `no_repeat_syr_cycle`: **no factor `F` of the cyclic word occurs at two different positions while
  the rest of the word has at most `5·10⁸` letters `1`** (no height condition at all). This contains
  the block-Christoffel class `φ(C)` of T0028 for blocks `|X|, |Y| ≤ 2.5·10⁸` (paper argument in
  `results/T0033.md`; T0028 proves `|X|, |Y| ≤ 10⁴` formally).
-/

namespace Cycles.Shift

open Finset Collatz Cycles.RunsOne

/-- The kernel-checked inequality: copies `≤ Dn` bits higher, `≤ Q` letters `1` per gap,
`N - 1` blocks. -/
def unifOK (Dn Q N : ℕ) : Bool :=
  decide (slope * gsum (158497 / 100000) N + 1 / 2 ^ 72 < 41503 / 100000 * l2Lo ∧
    (193 + Dn + Q) * l2Hi * gsum (158497 / 100000) N <
      6586818670 * (41503 / 100000 * l2Lo - slope * gsum (158497 / 100000) N - 1 / 2 ^ 72))

/-- The numerical step: `ψ g + Λ < 0.41503 u log 2` for `u ≥ 6 586 818 670`. -/
theorem unif_numeric {Dn Q N : ℕ} (hok : unifOK Dn Q N = true) {u ψ g Λ : ℝ} (hu : 6586818670 ≤ u)
    (hψ0 : 0 ≤ ψ) (hg0 : 0 ≤ g) (hg : g ≤ ((gsum (158497 / 100000) N : ℚ) : ℝ))
    (hψ : ψ ≤ (193 + Dn + Q) * Real.log 2 + ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ 70) * u)
    (hΛ : Λ ≤ u / 2 ^ 72) :
    ψ * g + Λ < 41503 / 100000 * u * Real.log 2 := by
  simp only [unifOK, decide_eq_true_eq] at hok
  obtain ⟨hsl, hmain⟩ := hok
  set q := ((gsum (158497 / 100000) N : ℚ) : ℝ) with hq
  have hslR : ((slope : ℚ) : ℝ) * q + 1 / 2 ^ 72 < 41503 / 100000 * ((l2Lo : ℚ) : ℝ) := by
    have := (Rat.cast_lt (K := ℝ)).mpr hsl
    rw [hq]; push_cast at this ⊢; linarith
  have hmainR : ((193 : ℝ) + Dn + Q) * ((l2Hi : ℚ) : ℝ) * q <
      6586818670 * (41503 / 100000 * ((l2Lo : ℚ) : ℝ) - ((slope : ℚ) : ℝ) * q - 1 / 2 ^ 72) := by
    have := (Rat.cast_lt (K := ℝ)).mpr hmain
    rw [hq]
    push_cast at this ⊢
    linarith
  rw [slope_eq] at hslR hmainR
  have hl2Lo := l2Lo_le
  have hl2Hi := l2Hi_ge
  set c := (193 : ℝ) + Dn + Q
  set s1 := (1 : ℝ) / 2 ^ 30 + 1 / 2 ^ 70
  have hc0 : 0 ≤ c := by positivity
  have hq0 : 0 ≤ q := le_trans hg0 hg
  have k1 : ψ * g ≤ (c * Real.log 2 + s1 * u) * q := by
    calc ψ * g ≤ ψ * q := mul_le_mul_of_nonneg_left hg hψ0
      _ ≤ (c * Real.log 2 + s1 * u) * q := mul_le_mul_of_nonneg_right hψ hq0
  have k2 : c * Real.log 2 * q ≤ c * ((l2Hi : ℚ) : ℝ) * q :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hl2Hi hc0) hq0
  have k3 : 6586818670 * (41503 / 100000 * ((l2Lo : ℚ) : ℝ) - s1 * q - 1 / 2 ^ 72) ≤
      u * (41503 / 100000 * ((l2Lo : ℚ) : ℝ) - s1 * q - 1 / 2 ^ 72) :=
    mul_le_mul_of_nonneg_right hu (by linarith)
  have k4 : u * ((l2Lo : ℚ) : ℝ) ≤ u * Real.log 2 :=
    mul_le_mul_of_nonneg_left hl2Lo (by linarith)
  have e72 : u / 2 ^ 72 = u * (1 / 2 ^ 72) := by ring
  have k5 : ψ * g ≤ c * ((l2Hi : ℚ) : ℝ) * q + s1 * u * q := by
    have : (c * Real.log 2 + s1 * u) * q = c * Real.log 2 * q + s1 * u * q := by ring
    linarith
  have k6 : c * ((l2Hi : ℚ) : ℝ) * q + s1 * u * q <
      u * (41503 / 100000 * ((l2Lo : ℚ) : ℝ)) - u * (1 / 2 ^ 72) := by
    have : u * (41503 / 100000 * ((l2Lo : ℚ) : ℝ) - s1 * q - 1 / 2 ^ 72) =
        u * (41503 / 100000 * ((l2Lo : ℚ) : ℝ)) - s1 * u * q - u * (1 / 2 ^ 72) := by ring
    linarith
  have k7 : u * (41503 / 100000 * ((l2Lo : ℚ) : ℝ)) ≤ 41503 / 100000 * u * Real.log 2 := by
    have : u * (41503 / 100000 * ((l2Lo : ℚ) : ℝ)) = 41503 / 100000 * (u * ((l2Lo : ℚ) : ℝ)) := by
      ring
    rw [this, mul_assoc]
    exact mul_le_mul_of_nonneg_left k4 (by norm_num)
  have hΛ' : Λ ≤ u * (1 / 2 ^ 72) := by rw [← e72]; exact hΛ
  clear_value c s1 q
  linarith [k5, k6, k7, hΛ']

/-- **No cycle made of few height-controlled blocks** (abstract form). -/
theorem no_unif_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1)
    (hdist : ∀ i j, i < u → j < u → x i = x j → i = j)
    {Dn Q N : ℕ} (hok : unifOK Dn Q N = true) (bs : List Blk) {q : ℕ} (hc : CoverU a u Dn Q q bs)
    (hl : blen bs = u) :
    N ≤ bs.length + 1 := by
  obtain ⟨hpa, hU, i0, hi0, HS, hφ⟩ := cycle_frame hX x a u hu hrec hper hodd hnt hdist
  obtain ⟨bs', hc', hl', hlen'⟩ := coverU_rotate' hpa hc hl hi0
  have hc'' : CoverU (fun j => a (i0 + j)) u Dn Q 0 bs' :=
    (coverU_shift a u Dn Q i0 bs' 0).mpr (by simpa using hc')
  have hmain := HS.coverU hc'' hl'
  have hones := HS.ones_bound
  by_contra hlt
  push Not at hlt
  have hG : G bs'.length ≤ ((gsum (158497 / 100000) N : ℚ) : ℝ) :=
    le_trans (G_mono (by omega)) (G_le_gsum N)
  have hG0 : 0 ≤ G bs'.length := G_nonneg _
  obtain ⟨hφ0, hφ1, hΛ⟩ := hφ 0
  have hl2 : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  have hphiU : phiU (fun j => x (i0 + j)) (fun j => a (i0 + j)) u Dn 0 =
      phi (fun j => x (i0 + j)) (fun j => a (i0 + j)) u 0 0 + Dn * Real.log 2 := by
    have := HS.hyp.x0_pos; have := tau_pos (fun j => a (i0 + j)) u
    unfold phiU phi KU Kc
    rw [pow_zero, mul_one, Real.log_mul (by positivity) (by positivity), Real.log_pow]
    push_cast; ring
  have hQ0 : (0 : ℝ) ≤ Q * Real.log 2 := by positivity
  have hD0 : (0 : ℝ) ≤ Dn * Real.log 2 := by positivity
  have hψ : phiU (fun j => x (i0 + j)) (fun j => a (i0 + j)) u Dn 0 + Q * Real.log 2 ≤
      (193 + Dn + Q) * Real.log 2 + ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ 70) * u := by
    rw [hphiU]; push_cast at hφ1; linarith
  have huR : (6586818670 : ℝ) ≤ u := by exact_mod_cast hU
  have hΛ' : Real.log (tau (fun j => a (i0 + j)) u) ≤ u / 2 ^ 72 := by
    have : (u : ℝ) / 2 ^ 72 = (u : ℝ) / 2 ^ 71 / 2 := by ring
    linarith
  have hfin := unif_numeric hok huR (by rw [hphiU]; linarith) hG0 hG hψ hΛ'
  have hα := alpha_lt
  have hu0 : (0 : ℝ) ≤ u * Real.log 2 := by positivity
  have k : 41503 / 100000 * (u : ℝ) * Real.log 2 ≤ (2 - alpha) * u * Real.log 2 := by
    have : (41503 / 100000 : ℝ) ≤ 2 - alpha := by linarith
    nlinarith
  linarith

/-- **No cycle made of few height-controlled blocks** (Syracuse form). -/
theorem no_unif_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {Dn Q N : ℕ} (hok : unifOK Dn Q N = true) (bs : List Blk) {q : ℕ}
    (hc : CoverU (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) u Dn Q q bs)
    (hl : blen bs = u) :
    N ≤ bs.length + 1 := by
  obtain ⟨h1, h2, h3, h4⟩ := syr_cycle_hyps hx hcyc hmin
  exact no_unif_cycle hX (fun k => Collatz.syr^[k] x) _ u hu h1 h2 h3 (by simpa using hx1) h4
    hok bs hc hl

theorem letters_pos {x a : ℕ → ℕ} (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hodd : ∀ k, x k % 2 = 1) (k : ℕ) : 1 ≤ a k := by
  by_contra h0
  have e := hrec k
  rw [show a k = 0 by omega, pow_zero, one_mul] at e
  have := hodd k; have := hodd (k + 1); omega

/-- The short-shift covers of `BlockA` are a special case (`Dn = H`). -/
theorem no_block_cycle_U (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1)
    (hdist : ∀ i j, i < u → j < u → x i = x j → i = j)
    {H Q N : ℕ} (hok : unifOK H Q N = true) (hH : H < 6586818670) (bs : List Blk)
    (hc : Cover a H Q 0 bs) (hl : blen bs = u) :
    N ≤ bs.length + 1 := by
  obtain ⟨_, hU, _⟩ := cycle_frame hX x a u hu hrec hper hodd hnt hdist
  exact no_unif_cycle hX x a u hu hrec hper hodd hnt hdist hok bs
    (cover_toU (letters_pos hrec hodd) (by omega) bs 0 hc) hl

/-- The short-shift covers with the sharp drift `Dn` (`3^H ≤ 2^{H + Dn}`). -/
theorem no_block_cycle_U' (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1)
    (hdist : ∀ i j, i < u → j < u → x i = x j → i = j)
    {H Dn Q N : ℕ} (hok : unifOK Dn Q N = true) (hH : H < 6586818670)
    (hD : 3 ^ H ≤ 2 ^ (H + Dn)) (bs : List Blk) (hc : Cover a H Q 0 bs) (hl : blen bs = u) :
    N ≤ bs.length + 1 := by
  obtain ⟨_, hU, _⟩ := cycle_frame hX x a u hu hrec hper hodd hnt hdist
  exact no_unif_cycle hX x a u hu hrec hper hodd hnt hdist hok bs
    (cover_toU' (letters_pos hrec hodd) (by omega) hD bs 0 hc) hl

/-! ## One long repetition -/

/-- **No long repetition** (abstract form). If a factor `F` of length `L < u` of the cyclic exponent
word occurs at two different positions `P` and `P + h` (`1 ≤ h < u`, overlaps allowed), then the
letters outside `F` contain more than `Q` letters `1` whenever `unifOK 0 Q 3`. No height condition:
of the two directions `P → P + h` and `P + h → P + u` one has drift `≤ 0`, because their drifts add
up to `−Λ < 0` (`cyc_three_pow_lt`). -/
theorem no_repeat_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1)
    (hdist : ∀ i j, i < u → j < u → x i = x j → i = j)
    {Q : ℕ} (hok : unifOK 0 Q 3 = true) {P h L : ℕ} (hh1 : 1 ≤ h) (hhu : h < u) (hL : L < u)
    (hag : ∀ j < L, a (P + j) = a (P + j + h)) (hQ : onesc a P u ≤ onesc a P L + Q) : False := by
  obtain ⟨hpa, _⟩ := cycle_frame hX x a u hu hrec hper hodd hnt hdist
  have hpos : ∀ k, 0 < x k := fun k => by have := hodd k; omega
  have hlt := cyc_three_pow_lt hu hrec hper hpos P
  have hsplit : ∑ j ∈ range u, a (P + j) =
      ∑ j ∈ range h, a (P + j) + ∑ j ∈ range (u - h), a (P + h + j) := by
    rw [show u = h + (u - h) by omega, sum_range_add]
    simp only [add_assoc, show h + (u - h) - h = u - h by omega]
  have hblen : blen [(⟨L, u - L - 1, h⟩ : Blk)] = u := by simp only [blen, Blk.len]; omega
  have hblen' : blen [(⟨L, u - L - 1, u - h⟩ : Blk)] = u := by simp only [blen, Blk.len]; omega
  -- the gap after `F` from `P`
  have hg1 : onesc a (P + L + 1) (u - L - 1) ≤ Q := by
    have e := onesc_add a P (L + 1) (u - L - 1)
    rw [show L + 1 + (u - L - 1) = u by omega, show P + (L + 1) = P + L + 1 by omega] at e
    have := onesc_mono a P (show L ≤ L + 1 by omega)
    omega
  have hcop : ∀ j < L, a (P + h + j) = a (P + j) := fun j hj => by
    rw [hag j hj]; congr 1; omega
  have hg2 : onesc a (P + h + L + 1) (u - L - 1) ≤ Q := by
    have e := onesc_add a (P + h) (L + 1) (u - L - 1)
    rw [show L + 1 + (u - L - 1) = u by omega, show P + h + (L + 1) = P + h + L + 1 by omega] at e
    have := onesc_mono a (P + h) (show L ≤ L + 1 by omega)
    have hf := onesc_full hpa P h
    have hc := onesc_congr (p := P + h) (q := P) hcop
    omega
  by_cases hd : 3 ^ h ≤ 2 ^ (∑ j ∈ range h, a (P + j))
  · have hc : CoverU a u 0 Q P [⟨L, u - L - 1, h⟩] := by
      simp only [CoverU, and_true]
      exact ⟨fun _ => ⟨hh1, hhu, by unfold HtOK; simpa using hd⟩, hg1, hag⟩
    have := no_unif_cycle hX x a u hu hrec hper hodd hnt hdist hok _ hc hblen
    simp at this
  · have hd2 : 3 ^ (u - h) ≤ 2 ^ (∑ j ∈ range (u - h), a (P + h + j)) := by
      by_contra hd2
      push Not at hd hd2
      have := Nat.mul_lt_mul'' hd hd2
      rw [← pow_add, ← pow_add, show h + (u - h) = u by omega, ← hsplit] at this
      omega
    have hc : CoverU a u 0 Q (P + h) [⟨L, u - L - 1, u - h⟩] := by
      simp only [CoverU, and_true]
      refine ⟨fun _ => ⟨by omega, by omega, by unfold HtOK; simpa using hd2⟩, hg2, fun j hj => ?_⟩
      rw [show P + h + j + (u - h) = (P + j) + u by omega, hpa]
      exact hcop j hj
    have := no_unif_cycle hX x a u hu hrec hper hodd hnt hdist hok _ hc hblen'
    simp at this

/-- `Q = 5·10⁸` letters `1` outside a repeated factor are still too few. -/
theorem unifOK_repeat : unifOK 0 500000000 3 = true := by decide +kernel

/-- **No long repetition** (Syracuse form). If the Syracuse orbit of an odd `x ≠ 1` has minimal
period `u`, then no factor `F` (`|F| < u`) of its exponent word, read from `x` and cyclically,
occurs at two different positions `P`, `P + h` (`1 ≤ h < u`) with at most `5·10⁸` letters `1`
of the word outside `F` (i.e. `#ones(w) ≤ #ones(F) + 5·10⁸`). -/
theorem no_repeat_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x) {P h L : ℕ} (hh1 : 1 ≤ h) (hhu : h < u)
    (hL : L < u)
    (hag : ∀ j < L, padicValNat 2 (3 * Collatz.syr^[P + j] x + 1) =
      padicValNat 2 (3 * Collatz.syr^[P + j + h] x + 1))
    (hQ : onesc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) P u ≤
      onesc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) P L + 500000000) : False := by
  obtain ⟨h1, h2, h3, h4⟩ := syr_cycle_hyps hx hcyc hmin
  exact no_repeat_cycle hX (fun k => Collatz.syr^[k] x) _ u hu h1 h2 h3 (by simpa using hx1) h4
    unifOK_repeat hh1 hhu hL hag hQ

/-! ## Runs of the letter `1` -/

/-- Block starts `P_i = Σ_{j<i} (k_j + d_j)` of `1^{k₀} D₀ ⋯`. -/
def rP (k d : ℕ → ℕ) (i : ℕ) : ℕ := ∑ j ∈ range i, (k j + d j)

/-- The blocks `1^{k_i} D_i`: stretch `1^{k_i − 1}` with shift `1`, the last `1`, the gap `D_i`. -/
def runBlocks (k d : ℕ → ℕ) (r : ℕ) : List Blk :=
  (List.range r).map (fun i => (⟨k i - 1, d i, 1⟩ : Blk))

theorem runBlocks_succ (k d : ℕ → ℕ) (r : ℕ) :
    runBlocks k d (r + 1) = runBlocks k d r ++ [⟨k r - 1, d r, 1⟩] := by
  simp [runBlocks, List.range_succ]

theorem runBlocks_len (k d : ℕ → ℕ) (r : ℕ) : (runBlocks k d r).length = r := by
  simp [runBlocks]

theorem runBlocks_cover {a : ℕ → ℕ} {k d : ℕ → ℕ} {u : ℕ} (hu : 1 < u) (r : ℕ)
    (hk : ∀ i < r, 1 ≤ k i) (hone : ∀ i < r, ∀ t < k i, a (rP k d i + t) = 1)
    (hdesc : ∀ i < r, ∀ t < d i, a (rP k d i + k i + t) ≠ 1) :
    CoverU a u 1 0 0 (runBlocks k d r) ∧ blen (runBlocks k d r) = rP k d r := by
  induction r with
  | zero => exact ⟨trivial, by simp [runBlocks, blen, rP]⟩
  | succ r ih =>
    obtain ⟨c1, l1⟩ := ih (fun i hi => hk i (by omega)) (fun i hi => hone i (by omega))
      (fun i hi => hdesc i (by omega))
    have hkr := hk r (by omega)
    have hlen : (⟨k r - 1, d r, 1⟩ : Blk).len = k r + d r := by simp only [Blk.len]; omega
    rw [runBlocks_succ]
    refine ⟨(coverU_append a u 1 0 _ _ 0).mpr ⟨c1, ?_⟩, ?_⟩
    · rw [l1, zero_add]
      simp only [CoverU, and_true]
      refine ⟨fun hL => ⟨le_rfl, hu, ?_⟩, ?_, fun j hj => ?_⟩
      · unfold HtOK
        simp only [range_one, sum_singleton, add_zero]
        rw [show a (rP k d r) = 1 by simpa using hone r (by omega) 0 (by omega)]
        norm_num
      · unfold onesc
        rw [Nat.le_zero, card_eq_zero, filter_eq_empty_iff]
        intro t ht
        rw [mem_range] at ht
        rw [show rP k d r + (k r - 1) + 1 + t = rP k d r + k r + t by omega]
        exact hdesc r (by omega) t ht
      · rw [hone r (by omega) j (by omega), show rP k d r + j + 1 = rP k d r + (j + 1) by omega,
          hone r (by omega) (j + 1) (by omega)]
    · rw [blen_append, l1]
      simp only [blen, add_zero, hlen, rP, sum_range_succ]

/-- **Runs of `1`** (Syracuse form; T0022's class through the unified theorem). If the exponent word
of a nontrivial cycle, read from `x`, is `1^{k₀} D₀ ⋯ 1^{k_{r−1}} D_{r−1}` with `k_i ≥ 1` and words
`D_i` without the letter `1`, then `N ≤ r + 1` whenever `unifOK 1 0 N`. -/
theorem no_runs_syr_cycle_U (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {N : ℕ} (hok : unifOK 1 0 N = true) (r : ℕ) (k d : ℕ → ℕ) (hk : ∀ i < r, 1 ≤ k i)
    (hlen : rP k d r = u)
    (hone : ∀ i < r, ∀ t < k i, padicValNat 2 (3 * Collatz.syr^[rP k d i + t] x + 1) = 1)
    (hdesc : ∀ i < r, ∀ t < d i, padicValNat 2 (3 * Collatz.syr^[rP k d i + k i + t] x + 1) ≠ 1) :
    N ≤ r + 1 := by
  obtain ⟨h1, h2, h3, h4⟩ := syr_cycle_hyps hx hcyc hmin
  have hu1 : 1 < u := by
    obtain ⟨_, hU, _⟩ := cycle_frame hX (fun k => Collatz.syr^[k] x) _ u hu h1 h2 h3
      (by simpa using hx1) h4
    omega
  obtain ⟨hc, hl⟩ := runBlocks_cover (a := fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1))
    hu1 r hk hone hdesc
  have := no_unif_syr_cycle hX hx hx1 hu hcyc hmin hok _ hc (by rw [hl, hlen])
  rwa [runBlocks_len] at this

/-! ## Near-squares `S T S U` -/

/-- **Near-squares** (abstract form). The cyclic exponent word `S T S U` (`|S| = s`, `|T| = t ≥ 1`,
`|U| = v ≥ 1`, read from `x 0`) has at most `Q` letters `1` in `T` and in `U` after their first
letters, and drifts `3^{s+t} ≤ 2^{Σ_{ST} + Dn}`, `3^{s+v} ≤ 2^{Σ_{SU} + Dn}`. Then `N ≤ 3` whenever
`unifOK Dn Q N`. -/
theorem no_near_square_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1)
    (hdist : ∀ i j, i < u → j < u → x i = x j → i = j)
    {Dn Q N : ℕ} (hok : unifOK Dn Q N = true) {s t v : ℕ} (ht : 1 ≤ t) (hv : 1 ≤ v)
    (hlen : 2 * s + t + v = u) (hS : ∀ j < s, a j = a (j + (s + t)))
    (hT : onesc a (s + 1) (t - 1) ≤ Q) (hU : onesc a (2 * s + t + 1) (v - 1) ≤ Q)
    (hST : HtOK a Dn 0 (s + t)) (hSU : HtOK a Dn (s + t) (s + v)) :
    N ≤ 3 := by
  obtain ⟨hpa, _⟩ := cycle_frame hX x a u hu hrec hper hodd hnt hdist
  have hc : CoverU a u Dn Q 0 [⟨s, t - 1, s + t⟩, ⟨s, v - 1, s + v⟩] := by
    simp only [CoverU, Blk.len, and_true]
    refine ⟨⟨fun _ => ⟨by omega, by omega, hST⟩, by simpa using hT, fun j hj => by simpa using hS j hj⟩,
      fun _ => ⟨by omega, by omega, by rwa [show 0 + (s + 1 + (t - 1)) = s + t by omega]⟩, ?_,
      fun j hj => ?_⟩
    · rw [show 0 + (s + 1 + (t - 1)) + s + 1 = 2 * s + t + 1 by omega]; exact hU
    · rw [show 0 + (s + 1 + (t - 1)) + j + (s + v) = j + u by omega, hpa,
        show 0 + (s + 1 + (t - 1)) + j = j + (s + t) by omega]
      exact (hS j hj).symm
  have := no_unif_cycle hX x a u hu hrec hper hodd hnt hdist hok _ hc
    (by simp only [blen, Blk.len]; omega)
  simpa using this

/-- **No cycle is a near-square** (Syracuse form). If the Syracuse orbit of an odd `x ≠ 1` has
minimal period `u`, its exponent word read from `x` is not `S T S U` with `|T|, |U| ≥ 1`, at most
`10⁸` letters `1` in `T` and in `U` beyond their first letters, and `σ(ST), σ(SU) ≤ 10⁸` bits
(`3^{|ST|} ≤ 2^{Σ_{ST} + 10⁸}`, `3^{|SU|} ≤ 2^{Σ_{SU} + 10⁸}`). `|S|` is arbitrary. -/
theorem no_near_square_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    (hok : unifOK 100000000 100000000 4 = true) {s t v : ℕ} (ht : 1 ≤ t) (hv : 1 ≤ v)
    (hlen : 2 * s + t + v = u)
    (hS : ∀ j < s, padicValNat 2 (3 * Collatz.syr^[j] x + 1) =
      padicValNat 2 (3 * Collatz.syr^[j + (s + t)] x + 1))
    (hT : onesc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) (s + 1) (t - 1) ≤ 100000000)
    (hU : onesc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) (2 * s + t + 1) (v - 1) ≤
      100000000)
    (hST : HtOK (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) 100000000 0 (s + t))
    (hSU : HtOK (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) 100000000 (s + t) (s + v)) :
    False := by
  obtain ⟨h1, h2, h3, h4⟩ := syr_cycle_hyps hx hcyc hmin
  have := no_near_square_cycle hX (fun k => Collatz.syr^[k] x) _ u hu h1 h2 h3 (by simpa using hx1)
    h4 hok ht hv hlen hS hT hU hST hSU
  omega

/-- Heights `≤ 1` bit, no extra `1` in gaps: at least `33` blocks (runs of `1`). -/
theorem unifOK_runs : unifOK 1 0 34 = true := by decide +kernel

/-- Heights and extra `1`s `≤ 10⁸`: at least `3` blocks (near-squares). -/
theorem unifOK_square : unifOK 100000000 100000000 4 = true := by decide +kernel

/-- **Every nontrivial cycle has at least `33` runs of `1`** through the unified theorem (T0022
proves `81` with a sharper potential). -/
theorem no_32_runs_syr_cycle_U (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    (r : ℕ) (hr : r ≤ 32) (k d : ℕ → ℕ) (hk : ∀ i < r, 1 ≤ k i) (hlen : rP k d r = u)
    (hone : ∀ i < r, ∀ t < k i, padicValNat 2 (3 * Collatz.syr^[rP k d i + t] x + 1) = 1)
    (hdesc : ∀ i < r, ∀ t < d i, padicValNat 2 (3 * Collatz.syr^[rP k d i + k i + t] x + 1) ≠ 1) :
    False := by
  have := no_runs_syr_cycle_U hX hx hx1 hu hcyc hmin unifOK_runs r k d hk hlen hone hdesc
  omega

end Cycles.Shift
