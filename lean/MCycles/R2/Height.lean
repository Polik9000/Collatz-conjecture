import Collatz.MCycleSteps3

/-!
# Round 2 · K · the height recursion of E/X and its soundness

The recursion of the peer review E (`CYCLES.md` §1) in the integer form of the synthesis X
(`E-CHECK.md`, E2, and `cycles.py`, function `arc`): for a start below `2^b`,

* `S₀ = 0`;
* `H_j = 10⁶ (b − j) + j + 584963 S_j` (scaled height bound for `log₂(n_j + 1)`);
* `S_j = min` of `S_{j−1} + ⌊H_{j−1} / 10⁶⌋` and of `S_{j−r} + B` for every row `(r, N, B)` of the
  grid with `r ≤ j` and `H_{j−r} ≤ 10⁶ N`.

Here `H` uses truncated subtraction of natural numbers. Truncation can only make `H` larger,
so the soundness proof covers it; for the data used here `H` never becomes negative (checked in
`round2-lean/cuts.py`), so the values agree with `cycles.py`.

`S_sound`: for an odd `n₀ < 2^b` whose chain of next minima stays above `2²¹`, the sum of the
first `j` rises is at most `S_j`, for every `j`. The rows enter only through `RiseBound r N B`
("the first `r` rises from every odd `n < 2^N` have total length at most `B`"), which is
Marshall's `TwoRiseBound` for `r = 2` and `ThreeRiseBound` for `r = 3`.
-/

namespace MCycles.R2

open Collatz Finset

/-- A grid row: the first `r` rises from every odd `n < 2^N` have total length at most `B`. -/
def RiseBound (r N B : ℕ) : Prop :=
  ∀ n, n % 2 = 1 → n < 2 ^ N → ∑ i ∈ range r, orun (nextMin^[i] n) ≤ B

theorem riseBound_two {N B : ℕ} (h : TwoRiseBound N B) : RiseBound 2 N B := by
  intro n hn hN
  simpa [sum_range_succ] using h n hn hN

theorem riseBound_three {N B : ℕ} (h : ThreeRiseBound N B) : RiseBound 3 N B := by
  intro n hn hN
  have := h n hn hN
  simp only [sum_range_succ, sum_range_zero, Function.iterate_zero, id, zero_add,
    Function.iterate_one]
  rw [show nextMin^[2] n = nextMin (nextMin n) from rfl]
  omega

/-! ### The recursion -/

/-- Scaled height bound `10⁶ (b − j) + j + 584963 S` (truncated subtraction). -/
def hgt (b j S : ℕ) : ℕ := 10 ^ 6 * b + j + 584963 * S - 10 ^ 6 * j

/-- One grid row inside the minimum: `prev = [S_{j−1}, …, S_0]`. -/
def rowStep (b j : ℕ) (prev : List ℕ) (acc : ℕ) (row : ℕ × ℕ × ℕ) : ℕ :=
  if 1 ≤ row.1 ∧ row.1 ≤ j ∧ hgt b (j - row.1) (prev.getD (row.1 - 1) 0) ≤ 10 ^ 6 * row.2.1 then
    min acc (prev.getD (row.1 - 1) 0 + row.2.2)
  else acc

/-- `S_j` from `prev = [S_{j−1}, …, S_0]` (`j = prev.length`). -/
def nextS (b : ℕ) (grid : List (ℕ × ℕ × ℕ)) (prev : List ℕ) : ℕ :=
  grid.foldl (rowStep b prev.length prev)
    (prev.headD 0 + hgt b (prev.length - 1) (prev.headD 0) / 10 ^ 6)

/-- `[S_n, S_{n−1}, …, S_0]`. -/
def Svals (b : ℕ) (grid : List (ℕ × ℕ × ℕ)) : ℕ → List ℕ
  | 0 => [0]
  | n + 1 => nextS b grid (Svals b grid n) :: Svals b grid n

/-- `S_n`. -/
def Sat (b : ℕ) (grid : List (ℕ × ℕ × ℕ)) (n : ℕ) : ℕ := (Svals b grid n).headD 0

theorem Svals_length (b : ℕ) (grid : List (ℕ × ℕ × ℕ)) (n : ℕ) :
    (Svals b grid n).length = n + 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [Svals, ih]

theorem Svals_getD (b : ℕ) (grid : List (ℕ × ℕ × ℕ)) :
    ∀ n i, i ≤ n → (Svals b grid n).getD i 0 = Sat b grid (n - i) := by
  intro n
  induction n with
  | zero => intro i hi; rw [Nat.le_zero.mp hi]; rfl
  | succ n ih =>
    intro i hi
    rcases i with _ | i
    · rfl
    · rw [show n + 1 - (i + 1) = n - i by omega, ← ih i (by omega)]
      rfl

theorem Sat_succ (b : ℕ) (grid : List (ℕ × ℕ × ℕ)) (n : ℕ) :
    Sat b grid (n + 1) = nextS b grid (Svals b grid n) := rfl

/-- A lower bound for a fold of `rowStep`. -/
theorem le_foldl_rowStep {b j : ℕ} {prev : List ℕ} {x : ℕ} :
    ∀ (grid : List (ℕ × ℕ × ℕ)) (acc : ℕ), x ≤ acc →
      (∀ row ∈ grid, 1 ≤ row.1 → row.1 ≤ j →
        hgt b (j - row.1) (prev.getD (row.1 - 1) 0) ≤ 10 ^ 6 * row.2.1 →
        x ≤ prev.getD (row.1 - 1) 0 + row.2.2) →
      x ≤ grid.foldl (rowStep b j prev) acc := by
  intro grid
  induction grid with
  | nil => intro acc h _; exact h
  | cons row rest ih =>
    intro acc hacc hrows
    rw [List.foldl_cons]
    apply ih
    · unfold rowStep
      split_ifs with hc
      · exact le_min hacc (hrows row (List.mem_cons_self ..) hc.1 hc.2.1 hc.2.2)
      · exact hacc
    · exact fun r hr => hrows r (List.mem_cons_of_mem _ hr)

/-! ### One step of the chain of minima -/

/-- **Height step.** For an odd `n ≥ 2²¹` with `k = orun n` and the next minimum `n'`:
`10⁶ log₂(n' + 1) ≤ 10⁶ log₂(n + 1) + 584963 k − 10⁶ + 1`. -/
theorem height_step {n : ℕ} (hn : n % 2 = 1) (hbig : 2 ^ 21 ≤ n) :
    10 ^ 6 * Real.logb 2 ((nextMin n : ℝ) + 1) ≤
      10 ^ 6 * Real.logb 2 ((n : ℝ) + 1) + 584963 * (orun n : ℝ) - 10 ^ 6 + 1 := by
  obtain ⟨a, _, hna, h1⟩ := block_eq hn
  have hcore := TwoRise.one_step_core hna h1 (erun_pos n)
  set k := orun n with hk
  set n' := nextMin n with hn'
  -- `2^(k+1) (n' + 1) ≤ 3^k (n + 2)`
  have h23 : 2 ^ k ≤ 3 ^ k := Nat.pow_le_pow_left (by norm_num) k
  have hint : 2 * 2 ^ k * (n' + 1) ≤ 3 ^ k * (n + 2) := by nlinarith
  have hR : (2 : ℝ) * 2 ^ k * ((n' : ℝ) + 1) ≤ (3 : ℝ) ^ k * ((n : ℝ) + 2) := by
    exact_mod_cast hint
  have hpos1 : (0 : ℝ) < (n' : ℝ) + 1 := by positivity
  have hpos2 : (0 : ℝ) < (n : ℝ) + 2 := by positivity
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hlog := Real.logb_le_logb_of_le (b := 2) (by norm_num) (by positivity) hR
  have e1 : Real.logb 2 ((2 : ℝ) * 2 ^ k * ((n' : ℝ) + 1)) =
      1 + k + Real.logb 2 ((n' : ℝ) + 1) := by
    rw [Real.logb_mul (by positivity) hpos1.ne', Real.logb_mul (by norm_num) (by positivity),
      Real.logb_pow, Real.logb_self_eq_one (by norm_num)]
    ring
  have e2 : Real.logb 2 ((3 : ℝ) ^ k * ((n : ℝ) + 2)) =
      k * Real.logb 2 3 + Real.logb 2 ((n : ℝ) + 2) := by
    rw [Real.logb_mul (by positivity) hpos2.ne', Real.logb_pow]
  rw [e1, e2] at hlog
  -- `log₂(n + 2) ≤ log₂(n + 1) + 2/(n + 1)`
  have hq : Real.logb 2 ((n : ℝ) + 2) ≤ Real.logb 2 ((n : ℝ) + 1) + 2 / ((n : ℝ) + 1) := by
    have e : (n : ℝ) + 2 = ((n : ℝ) + 1) * (1 + 1 / ((n : ℝ) + 1)) := by
      field_simp; ring
    rw [e, Real.logb_mul hn1.ne' (by positivity)]
    have := logb_one_add_le (show (0 : ℝ) ≤ 1 / ((n : ℝ) + 1) by positivity)
    have e3 : 2 * (1 / ((n : ℝ) + 1)) = 2 / ((n : ℝ) + 1) := by ring
    linarith
  -- `10⁶ (log₂ 3 − 1) ≤ 584963`
  have hδ : Real.logb 2 3 ≤ (deltaUp : ℝ) := logb_le_deltaUp
  have hδq : (deltaUp : ℝ) = 1584962501 / 10 ^ 9 := by
    rw [deltaUp]; push_cast; ring
  have hkR : (0 : ℝ) ≤ k := Nat.cast_nonneg _
  have hk3 : 10 ^ 6 * ((k : ℝ) * Real.logb 2 3) ≤ 10 ^ 6 * k + 584963 * k := by
    have : (k : ℝ) * Real.logb 2 3 ≤ k * (1584962501 / 10 ^ 9) := by
      rw [← hδq]; exact mul_le_mul_of_nonneg_left hδ hkR
    nlinarith
  -- `2 · 10⁶ / (n + 1) ≤ 1`
  have hsmall : 10 ^ 6 * (2 / ((n : ℝ) + 1)) ≤ 1 := by
    have hbigR : (2 : ℝ) ^ 21 ≤ n := by exact_mod_cast hbig
    rw [← mul_div_assoc, div_le_one hn1]
    have : (2 : ℝ) ^ 21 = 2097152 := by norm_num
    linarith
  nlinarith

/-! ### Soundness of the recursion -/

theorem cast_sub_ge (x y : ℕ) : (x : ℝ) - y ≤ ((x - y : ℕ) : ℝ) := by
  rcases le_total y x with h | h
  · rw [Nat.cast_sub h]
  · rw [Nat.sub_eq_zero_of_le h, Nat.cast_zero]
    have : (x : ℝ) ≤ y := by exact_mod_cast h
    linarith


/-- **Soundness.** For an odd `n₀ < 2^b` whose chain of next minima stays at least `2²¹` and a
grid of valid rows, `∑_{i<j} orun(nextMin^[i] n₀) ≤ S_j` for every `j`. -/
theorem S_sound {b : ℕ} {grid : List (ℕ × ℕ × ℕ)}
    (hgrid : ∀ row ∈ grid, RiseBound row.1 row.2.1 row.2.2) {n₀ : ℕ} (hodd : n₀ % 2 = 1)
    (hlt : n₀ < 2 ^ b) (hbig : ∀ i, 2 ^ 21 ≤ nextMin^[i] n₀) :
    ∀ j, ∑ i ∈ range j, orun (nextMin^[i] n₀) ≤ Sat b grid j := by
  have hpos : 0 < n₀ := by omega
  have hoddi : ∀ i, nextMin^[i] n₀ % 2 = 1 := nextMin_iterate_odd hpos hodd
  set A : ℕ → ℕ := fun j => ∑ i ∈ range j, orun (nextMin^[i] n₀) with hA
  -- the height of the `j`-th minimum, from the true partial sums
  have hheight : ∀ j, 10 ^ 6 * Real.logb 2 ((nextMin^[j] n₀ : ℝ) + 1) ≤
      10 ^ 6 * (b : ℝ) - 10 ^ 6 * j + j + 584963 * (A j : ℝ) := by
    intro j
    induction j with
    | zero =>
      simp only [Function.iterate_zero, id, hA, range_zero, sum_empty, Nat.cast_zero, mul_zero,
        sub_zero, add_zero]
      have h1 : (n₀ : ℝ) + 1 ≤ (2 : ℝ) ^ b := by exact_mod_cast hlt
      have h2 := Real.logb_le_logb_of_le (b := 2) (by norm_num) (by positivity) h1
      rw [Real.logb_pow, Real.logb_self_eq_one (by norm_num), mul_one] at h2
      linarith
    | succ j ih =>
      have hstep := height_step (hoddi j) (hbig j)
      rw [Function.iterate_succ_apply']
      have hAs : (A (j + 1) : ℝ) = A j + orun (nextMin^[j] n₀) := by
        simp only [hA, sum_range_succ]; push_cast; ring
      rw [hAs]; push_cast
      linarith
  -- the true height is below the computed one
  have hH : ∀ j S, A j ≤ S →
      10 ^ 6 * Real.logb 2 ((nextMin^[j] n₀ : ℝ) + 1) ≤ (hgt b j S : ℝ) := by
    intro j S hS
    have h1 := hheight j
    have hSR : (A j : ℝ) ≤ S := by exact_mod_cast hS
    have h2 := cast_sub_ge (10 ^ 6 * b + j + 584963 * S) (10 ^ 6 * j)
    unfold hgt
    push_cast at h2 ⊢
    linarith
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
  rcases j with _ | j
  · simp [Sat, Svals]
  · rw [Sat_succ]
    unfold nextS
    rw [Svals_length]
    apply le_foldl_rowStep
    · -- the first candidate: `S_j + ⌊H_j / 10⁶⌋`
      have hprev : (Svals b grid j).headD 0 = Sat b grid j := rfl
      rw [hprev, show j + 1 - 1 = j by omega]
      have hSj := ih j (by omega)
      have hHj := hH j _ hSj
      have hk := orun_le_logb (nextMin^[j] n₀)
      have hmulR : ((orun (nextMin^[j] n₀) * 10 ^ 6 : ℕ) : ℝ) ≤ (hgt b j (Sat b grid j) : ℝ) := by
        push_cast; linarith
      have hmul : orun (nextMin^[j] n₀) * 10 ^ 6 ≤ hgt b j (Sat b grid j) := by
        exact_mod_cast hmulR
      have hdiv : orun (nextMin^[j] n₀) ≤ hgt b j (Sat b grid j) / 10 ^ 6 :=
        (Nat.le_div_iff_mul_le (by norm_num)).mpr hmul
      rw [sum_range_succ]
      have : ∑ i ∈ range j, orun (nextMin^[i] n₀) ≤ Sat b grid j := hSj
      omega
    · -- a grid row `(r, N, B)`
      intro row hrow h1 h2 h3
      have hget := Svals_getD b grid j (row.1 - 1) (by omega)
      rw [hget, show j - (row.1 - 1) = j + 1 - row.1 by omega] at h3 ⊢
      have hS0 := ih (j + 1 - row.1) (by omega)
      have hHi := hH (j + 1 - row.1) _ hS0
      have h3R : (hgt b (j + 1 - row.1) (Sat b grid (j + 1 - row.1)) : ℝ) ≤ 10 ^ 6 * row.2.1 := by
        exact_mod_cast h3
      have hlogN : Real.logb 2 ((nextMin^[j + 1 - row.1] n₀ : ℝ) + 1) ≤ row.2.1 := by
        linarith
      have hltN : nextMin^[j + 1 - row.1] n₀ < 2 ^ row.2.1 := by
        rw [Real.logb_le_iff_le_rpow (by norm_num) (by positivity), Real.rpow_natCast] at hlogN
        have : ((nextMin^[j + 1 - row.1] n₀ + 1 : ℕ) : ℝ) ≤ ((2 ^ row.2.1 : ℕ) : ℝ) := by
          push_cast; exact hlogN
        have := (Nat.cast_le (α := ℝ)).mp this
        omega
      have hrb := hgrid row hrow (nextMin^[j + 1 - row.1] n₀) (hoddi _) hltN
      have hsplit : ∑ i ∈ range (j + 1), orun (nextMin^[i] n₀) =
          ∑ i ∈ range (j + 1 - row.1), orun (nextMin^[i] n₀) +
            ∑ i ∈ range row.1, orun (nextMin^[i] (nextMin^[j + 1 - row.1] n₀)) := by
        rw [show j + 1 = (j + 1 - row.1) + row.1 by omega, sum_range_add,
          show j + 1 - row.1 + row.1 - row.1 = j + 1 - row.1 by omega]
        congr 1
        refine sum_congr rfl (fun i _ => ?_)
        rw [← Function.iterate_add_apply, Nat.add_comm i]
      rw [hsplit]
      omega

end MCycles.R2
