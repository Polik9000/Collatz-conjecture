import Cycles.Shift

/-!
# No cycle whose exponent word is a product of few powers of short words (T0030-self)

A word of length `u = Σ_{i<r} ℓ_i e_i` is the product `w₀^{e₀} ⋯ w_{r-1}^{e_{r-1}}` with `|w_i| = ℓ_i`
iff on every block `[P_i, P_{i+1})`, `P_i = Σ_{j<i} ℓ_j e_j`, it is `ℓ_i`-periodic. With the shift
function `hs = ℓ_i` on block `i`, only the last `ℓ_i` positions of each block can break, so the word
has at most `Σ ℓ_i` breaks (`brkc_le`). The piecewise shift theorem (`Shift.lean`) then excludes the
cycle as soon as `Σ ℓ_i < N` for `shiftOK H N`, `ℓ_i ≤ H`.

The word is read from the starting point `x` of the cycle; since every point of the cycle is a
valid starting point, this covers every rotation (cyclic word) of such a product.
-/

namespace Cycles.Shift

open Finset Collatz

/-- Block starts `P_i = Σ_{j<i} ℓ_j e_j`. -/
def bP (ℓ e : ℕ → ℕ) (i : ℕ) : ℕ := ∑ j ∈ range i, ℓ j * e j

/-- The index of the block containing `k`: the number of blocks `i < r` that end at or before `k`. -/
def bIdx (ℓ e : ℕ → ℕ) (r k : ℕ) : ℕ := ((range r).filter (fun i => bP ℓ e (i + 1) ≤ k)).card

variable {ℓ e : ℕ → ℕ}

theorem bP_succ (i : ℕ) : bP ℓ e (i + 1) = bP ℓ e i + ℓ i * e i := sum_range_succ _ _

theorem bP_mono {i j : ℕ} (h : i ≤ j) : bP ℓ e i ≤ bP ℓ e j :=
  sum_le_sum_of_subset_of_nonneg (range_mono h) (fun _ _ _ => Nat.zero_le _)

theorem bIdx_eq {r i k : ℕ} (hi : i < r) (h1 : bP ℓ e i ≤ k) (h2 : k < bP ℓ e (i + 1)) :
    bIdx ℓ e r k = i := by
  unfold bIdx
  have : (range r).filter (fun j => bP ℓ e (j + 1) ≤ k) = range i := by
    ext j
    simp only [mem_filter, mem_range]
    constructor
    · rintro ⟨_, hj⟩
      by_contra hji
      have := bP_mono (ℓ := ℓ) (e := e) (show i + 1 ≤ j + 1 by omega)
      omega
    · intro hj
      exact ⟨by omega, le_trans (bP_mono (by omega)) h1⟩
  rw [this, card_range]

theorem exists_block {r k : ℕ} (hk : k < bP ℓ e r) :
    ∃ i < r, bP ℓ e i ≤ k ∧ k < bP ℓ e (i + 1) := by
  induction r with
  | zero => simp [bP] at hk
  | succ r ih =>
    by_cases h : k < bP ℓ e r
    · obtain ⟨i, hi, h1, h2⟩ := ih h
      exact ⟨i, by omega, h1, h2⟩
    · exact ⟨r, by omega, by omega, hk⟩

/-- The shift function: `ℓ_i` on block `i`, extended `u`-periodically. -/
def bShift (ℓ e : ℕ → ℕ) (r u k : ℕ) : ℕ := ℓ (bIdx ℓ e r (k % u))

/-- **Counting.** A `u`-periodic word that is `ℓ_i`-periodic on each block has at most `Σ ℓ_i`
breaks for `bShift`. -/
theorem brkc_le {a : ℕ → ℕ} {r u : ℕ} (hu : bP ℓ e r = u) (hℓ1 : ∀ i < r, 1 ≤ ℓ i)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i → a (bP ℓ e i + t) = a (bP ℓ e i + t + ℓ i)) :
    brkc a (bShift ℓ e r u) u ≤ ∑ i ∈ range r, ℓ i := by
  unfold brkc
  have hsub : (range u).filter (fun k => ¬ (a k = a (k + bShift ℓ e r u k) ∧
      bShift ℓ e r u (k + 1) = bShift ℓ e r u k)) ⊆
      (range r).biUnion (fun i => Ico (bP ℓ e (i + 1) - ℓ i) (bP ℓ e (i + 1))) := by
    intro k hk
    simp only [mem_filter, mem_range] at hk
    obtain ⟨hku, hbr⟩ := hk
    obtain ⟨i, hi, h1, h2⟩ := exists_block (ℓ := ℓ) (e := e) (r := r) (k := k) (by omega)
    simp only [mem_biUnion, mem_range, mem_Ico]
    refine ⟨i, hi, ?_, h2⟩
    by_contra hlt
    push Not at hlt
    -- `k + ℓ_i < P_{i+1}`: no break at `k`
    have hk' : k + ℓ i < bP ℓ e (i + 1) := by omega
    apply hbr
    have hP := bP_succ (ℓ := ℓ) (e := e) i
    have hl1 := hℓ1 i hi
    have hs0 : bShift ℓ e r u k = ℓ i := by
      unfold bShift; rw [Nat.mod_eq_of_lt hku, bIdx_eq hi h1 h2]
    have hs1 : bShift ℓ e r u (k + 1) = ℓ i := by
      have hk1 : k + 1 < u := by
        have := bP_mono (ℓ := ℓ) (e := e) (show i + 1 ≤ r by omega); omega
      unfold bShift; rw [Nat.mod_eq_of_lt hk1, bIdx_eq hi (by omega) (by omega)]
    rw [hs0, hs1]
    refine ⟨?_, rfl⟩
    have := hword i hi (k - bP ℓ e i) (by omega)
    rwa [show bP ℓ e i + (k - bP ℓ e i) = k by omega] at this
  calc ((range u).filter _).card
      ≤ ((range r).biUnion (fun i => Ico (bP ℓ e (i + 1) - ℓ i) (bP ℓ e (i + 1)))).card :=
        card_le_card hsub
    _ ≤ ∑ i ∈ range r, (Ico (bP ℓ e (i + 1) - ℓ i) (bP ℓ e (i + 1))).card := card_biUnion_le
    _ ≤ ∑ i ∈ range r, ℓ i := sum_le_sum (fun i _ => by rw [Nat.card_Ico]; omega)

theorem bShift_range {r u : ℕ} (hu0 : 0 < u) (hu : bP ℓ e r = u) {H : ℕ}
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ H) (k : ℕ) :
    1 ≤ bShift ℓ e r u k ∧ bShift ℓ e r u k ≤ H := by
  obtain ⟨i, hi, h1, h2⟩ := exists_block (ℓ := ℓ) (e := e) (r := r) (k := k % u)
    (by rw [hu]; exact Nat.mod_lt _ hu0)
  unfold bShift
  rw [bIdx_eq hi h1 h2]
  exact ⟨hℓ1 i hi, hℓH i hi⟩

/-- **No cycle with a product of few powers.** If the Syracuse orbit of an odd `x ≠ 1` has minimal
period `u` and its exponent word `ν₂(3 syr^k(x) + 1)`, `k < u`, is `w₀^{e₀} ⋯ w_{r-1}^{e_{r-1}}`
(given as: `ℓ_i`-periodic on the block `[P_i, P_{i+1})`), with `1 ≤ |w_i| = ℓ_i ≤ H` and
`Σ ℓ_i < N`, then `shiftOK H N` is false (assuming `hX`). -/
theorem no_power_product_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {H N r : ℕ} (hok : shiftOK H N = true) (ℓ e : ℕ → ℕ)
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ H) (hlen : bP ℓ e r = u)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i →
      padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t] x + 1) =
        padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t + ℓ i] x + 1))
    (hsum : ∑ i ∈ range r, ℓ i < N) : False := by
  have h1 := no_piecewise_periodic_syr_cycle hX hx hx1 hu hcyc hmin hok (bShift ℓ e r u)
    (fun k => by unfold bShift; rw [Nat.add_mod_right])
    (fun k => (bShift_range hu hlen hℓ1 hℓH k).1) (fun k => (bShift_range hu hlen hℓ1 hℓH k).2)
  have h2 := brkc_le (a := fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) hlen hℓ1 hword
  omega

/-- **Three powers of words of length `≤ 10`.** No nontrivial cycle (assuming `hX`) has an exponent
word `w₀^{e₀} w₁^{e₁} w₂^{e₂}` with `1 ≤ |w_i| ≤ 10` (any exponents; fewer blocks: `r ≤ 3`). -/
theorem no_three_powers_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {r : ℕ} (hr : r ≤ 3) (ℓ e : ℕ → ℕ)
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ 10) (hlen : bP ℓ e r = u)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i →
      padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t] x + 1) =
        padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t + ℓ i] x + 1)) : False := by
  refine no_power_product_syr_cycle hX hx hx1 hu hcyc hmin shiftOK_10 ℓ e hℓ1 hℓH hlen hword ?_
  calc ∑ i ∈ range r, ℓ i ≤ ∑ i ∈ range r, 10 := sum_le_sum (fun i hi => hℓH i (mem_range.mp hi))
    _ = r * 10 := by rw [sum_const, card_range, smul_eq_mul]
    _ < 36 := by omega

/-- **Words of total period length `≤ 28`.** No nontrivial cycle (assuming `hX`) has an exponent
word `w₀^{e₀} ⋯ w_{r-1}^{e_{r-1}}` with `Σ |w_i| ≤ 28` (each `|w_i| ≥ 1`). -/
theorem no_power_product_28_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {r : ℕ} (ℓ e : ℕ → ℕ) (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hlen : bP ℓ e r = u)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i →
      padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t] x + 1) =
        padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t + ℓ i] x + 1))
    (hsum : ∑ i ∈ range r, ℓ i ≤ 28) : False := by
  refine no_power_product_syr_cycle hX hx hx1 hu hcyc hmin shiftOK_10000 ℓ e hℓ1
    (fun i hi => ?_) hlen hword (by omega)
  have := single_le_sum (fun j _ => Nat.zero_le (ℓ j)) (mem_range.mpr hi)
  omega

end Cycles.Shift
