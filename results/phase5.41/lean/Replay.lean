import Collatz

/-!
# Independent restatement (Polik9000/Collatz-conjecture, Phase 5.41 replay)

Our own definitions of the shortcut map, the odd-step count and the local-minimum count,
written without reference to the audited sources. The theorem below states "no m-cycle with
m ≤ 101" in these terms, with both hypotheses written out in full, and derives it from
`Collatz.no_101_cycle_2_71`. `#print axioms` must list only propext, Classical.choice and
Quot.sound.
-/

def ourT (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

def ourOdd (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => ourOdd x k + ourT^[k] x % 2

theorem ourT_eq : ourT = Collatz.T := rfl

theorem ourOdd_eq (x k : ℕ) : ourOdd x k = Collatz.oddCount Collatz.T x k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    show ourOdd x k + ourT^[k] x % 2 = Collatz.oddCount Collatz.T x k + Collatz.T^[k] x % 2
    rw [ih]
    rfl

theorem replay_main
    (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → ∃ k, ourT^[k] n = 1)
    (hR : ∀ x p : ℕ, 0 < x → 0 < p → ourT^[p] x = x → x ≠ 1 → x ≠ 2 → 1 ≤ ourOdd x p →
        Real.exp (-(133 / 10 * (46057 / 100000 + Real.log (ourOdd x p)))) <
          (p : ℝ) * Real.log 2 - (ourOdd x p : ℝ) * Real.log 3) :
    ∀ x p, 0 < x → 0 < p → ourT^[p] x = x → x ≠ 1 → x ≠ 2 →
      102 ≤ ((Finset.range p).filter
        (fun i => ourT^[i] x % 2 = 1 ∧ ourT^[i + p - 1] x % 2 = 0)).card := by
  have hX' : ∀ n, 0 < n → n ≤ 2 ^ 71 → Collatz.Reaches Collatz.T n 1 := by
    intro n hn hle
    obtain ⟨k, hk⟩ := hX n hn hle
    exact (⟨k, hk⟩ : ∃ k, Collatz.T^[k] n = 1)
  have hR' : Collatz.RhinBound := by
    intro x p hx hp hc h1 h2 hK
    have h := hR x p hx hp hc h1 h2 (by rw [ourOdd_eq]; exact hK)
    rw [ourOdd_eq] at h
    exact h
  intro x p hx hp hc h1 h2
  exact Collatz.no_101_cycle_2_71 hX' hR' x p hx hp hc h1 h2

#print axioms replay_main
