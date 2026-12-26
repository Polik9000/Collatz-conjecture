import Cycles.RepeatsSize

/-!
# Block-Christoffel words `φ(C)` (T0028): the combinatorial core

`C` is a rotated lower mechanical word of slope `A/m`: its letter `j` is
`cl j = ⌊(j + r + 1) A / m⌋ − ⌊(j + r) A / m⌋ ∈ {0, 1}` (`1` = letter `a`, `0` = letter `b`).
For `gcd(A, m) = 1` these are exactly the conjugates of the Christoffel word of slope `A/m`
(the primitive balanced cyclic words); other `A, m` give powers of such words.
`φ(a) = X` (length `lx`), `φ(b) = Y` (length `ly`), block `j` of `φ(C)` starts at `P j`.

**Lemma K (block form).** If two block starts `j, j'` carry the same factor of `C` of length
`M + 1`, the parity words read from `P j` and `P j'` agree for at least `(M + 1) μ` steps
(`μ ≤ lx, ly`). The factor of length `M + 1` of a mechanical word is a function of one number
`inv M j ∈ [base M, base M + M + 1]` (monotone floor-threshold counting), so there are at most
`M + 2` of them. With Theorem H (Terras) this gives `blocks_le`: if every block-start value is
below `2^{(M+1) μ}`, then `m ≤ M + 2`.
-/

namespace Cycles.BlockChristoffel

open Collatz Cycles.Repeats Finset

/-- `⌊(j + r) A / m⌋`. -/
def Nm (A m r j : ℕ) : ℕ := (j + r) * A / m

/-- Letter `j` of the rotated mechanical word `C`: `1` (block `X`) or `0` (block `Y`). -/
def cl (A m r j : ℕ) : ℕ := Nm A m r (j + 1) - Nm A m r j

/-- Length of block `j` of `φ(C)`. -/
def blen (A m r lx ly j : ℕ) : ℕ := if cl A m r j = 1 then lx else ly

/-- Start of block `j` of `φ(C)`. -/
def P (A m r lx ly : ℕ) : ℕ → ℕ
  | 0 => 0
  | j + 1 => P A m r lx ly j + blen A m r lx ly j

/-- The parity word of the cycle through `x₀`, read from `x₀`, is `φ(C)`: block `j` (`j < m`) is
`X = wX 0 … wX (lx−1)` if `cl j = 1` and `Y = wY 0 … wY (ly−1)` otherwise. -/
def IsWord (A m r lx ly x₀ : ℕ) (wX wY : ℕ → ℕ) : Prop :=
  ∀ j < m, ∀ o < blen A m r lx ly j,
    par x₀ (P A m r lx ly j + o) = if cl A m r j = 1 then wX o else wY o

variable {A m r lx ly : ℕ}

theorem Nm_le_succ (j : ℕ) : Nm A m r j ≤ Nm A m r (j + 1) :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ (by omega))

theorem Nm_succ_le (hm : 0 < m) (hA : A ≤ m) (j : ℕ) : Nm A m r (j + 1) ≤ Nm A m r j + 1 := by
  unfold Nm
  calc (j + 1 + r) * A / m ≤ ((j + r) * A + m) / m :=
        Nat.div_le_div_right (by rw [show (j + 1 + r) * A = (j + r) * A + A by ring]; omega)
    _ = (j + r) * A / m + 1 := Nat.add_div_right _ hm

theorem cl_le_one (hm : 0 < m) (hA : A ≤ m) (j : ℕ) : cl A m r j ≤ 1 := by
  have := Nm_succ_le (r := r) hm hA j
  unfold cl; omega

theorem Nm_add_m (hm : 0 < m) (j : ℕ) : Nm A m r (j + m) = Nm A m r j + A := by
  unfold Nm
  rw [show (j + m + r) * A = (j + r) * A + A * m by ring, Nat.add_mul_div_right _ _ hm]

theorem cl_per (hm : 0 < m) (j : ℕ) : cl A m r (j + m) = cl A m r j := by
  unfold cl
  rw [show j + m + 1 = (j + 1) + m by omega, Nm_add_m hm, Nm_add_m hm]
  omega

theorem blen_per (hm : 0 < m) (j : ℕ) : blen A m r lx ly (j + m) = blen A m r lx ly j := by
  unfold blen; rw [cl_per hm]

theorem P_add_m (hm : 0 < m) : ∀ j, P A m r lx ly (j + m) = P A m r lx ly j + P A m r lx ly m := by
  intro j
  induction j with
  | zero => simp [P]
  | succ j ih =>
    rw [show j + 1 + m = (j + m) + 1 by omega]
    simp only [P]
    rw [ih, blen_per hm]; ring

theorem blen_pos (hlx : 1 ≤ lx) (hly : 1 ≤ ly) (j : ℕ) : 1 ≤ blen A m r lx ly j := by
  unfold blen; split_ifs <;> omega

theorem blen_ge {μ : ℕ} (hx : μ ≤ lx) (hy : μ ≤ ly) (j : ℕ) : μ ≤ blen A m r lx ly j := by
  unfold blen; split_ifs <;> omega

theorem blen_le {lam : ℕ} (hx : lx ≤ lam) (hy : ly ≤ lam) (j : ℕ) : blen A m r lx ly j ≤ lam := by
  unfold blen; split_ifs <;> omega

theorem P_strictMono (hlx : 1 ≤ lx) (hly : 1 ≤ ly) : StrictMono (P A m r lx ly) := by
  apply strictMono_nat_of_lt_succ
  intro j
  have := blen_pos (A := A) (m := m) (r := r) hlx hly j
  simp only [P]; omega

theorem P_add_ge {μ : ℕ} (hx : μ ≤ lx) (hy : μ ≤ ly) (j : ℕ) :
    ∀ n, P A m r lx ly j + n * μ ≤ P A m r lx ly (j + n) := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    have := blen_ge (A := A) (m := m) (r := r) hx hy (j + n)
    rw [show j + (n + 1) = (j + n) + 1 by omega]
    simp only [P]
    nlinarith

theorem P_le {lam : ℕ} (hx : lx ≤ lam) (hy : ly ≤ lam) : ∀ j, P A m r lx ly j ≤ j * lam := by
  intro j
  induction j with
  | zero => simp [P]
  | succ j ih =>
    have := blen_le (A := A) (m := m) (r := r) hx hy j
    simp only [P]; nlinarith

/-- The word hypothesis holds for every block, not only for `j < m`. -/
theorem word_all {x₀ : ℕ} {wX wY : ℕ → ℕ} (hm : 0 < m) (hc : Cyc x₀ (P A m r lx ly m))
    (hw : IsWord A m r lx ly x₀ wX wY) :
    ∀ j o, o < blen A m r lx ly j →
      par x₀ (P A m r lx ly j + o) = if cl A m r j = 1 then wX o else wY o := by
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    intro o ho
    rcases Nat.lt_or_ge j m with hj | hj
    · exact hw j hj o ho
    · obtain ⟨i, rfl⟩ : ∃ i, j = i + m := ⟨j - m, by omega⟩
      rw [blen_per hm] at ho
      rw [P_add_m hm, cl_per hm, show P A m r lx ly i + P A m r lx ly m + o =
        (P A m r lx ly i + o) + P A m r lx ly m by ring, hc.par_per]
      exact ih i (by omega) o ho

/-- **Equal letters, equal parities.** If `C` agrees at `j + i` and `j' + i` for `i < n`, then
the blocks have the same total length and the parity words read from `P j`, `P j'` agree on it. -/
theorem factor_agree {x₀ : ℕ} {wX wY : ℕ → ℕ} (hm : 0 < m) (hc : Cyc x₀ (P A m r lx ly m))
    (hw : IsWord A m r lx ly x₀ wX wY) (j j' : ℕ) :
    ∀ n, (∀ i < n, cl A m r (j + i) = cl A m r (j' + i)) →
      P A m r lx ly (j + n) + P A m r lx ly j' = P A m r lx ly (j' + n) + P A m r lx ly j ∧
      ∀ t, P A m r lx ly j + t < P A m r lx ly (j + n) →
        par x₀ (P A m r lx ly j + t) = par x₀ (P A m r lx ly j' + t) := by
  intro n
  induction n with
  | zero =>
    intro _
    refine ⟨by simp only [add_zero]; omega, fun t ht => ?_⟩
    simp at ht
  | succ n ih =>
    intro hagree
    obtain ⟨hlen, hpar⟩ := ih (fun i hi => hagree i (by omega))
    have hcn := hagree n (by omega)
    have hb : blen A m r lx ly (j + n) = blen A m r lx ly (j' + n) := by unfold blen; rw [hcn]
    have hw' := word_all hm hc hw
    refine ⟨?_, ?_⟩
    · rw [show j + (n + 1) = (j + n) + 1 by omega, show j' + (n + 1) = (j' + n) + 1 by omega]
      simp only [P]; rw [hb]; omega
    · intro t ht
      rw [show j + (n + 1) = (j + n) + 1 by omega] at ht
      simp only [P] at ht
      by_cases h1 : P A m r lx ly j + t < P A m r lx ly (j + n)
      · exact hpar t h1
      · push Not at h1
        set o := P A m r lx ly j + t - P A m r lx ly (j + n) with ho
        have ho' : o < blen A m r lx ly (j + n) := by omega
        have e1 : P A m r lx ly j + t = P A m r lx ly (j + n) + o := by omega
        have e2 : P A m r lx ly j' + t = P A m r lx ly (j' + n) + o := by omega
        rw [e1, e2, hw' (j + n) o ho', hw' (j' + n) o (by rw [← hb]; exact ho'), hcn]

/-! ### The factor of length `M + 1` is a function of one bounded number -/

/-- `(j + r) A mod m`. -/
def sres (A m r j : ℕ) : ℕ := (j + r) * A % m

/-- `V j i = ⌊(sres j + i A)/m⌋ = Nm (j + i) − Nm j`. -/
def V (A m r j i : ℕ) : ℕ := (sres A m r j + i * A) / m

theorem Nm_add (hm : 0 < m) (j i : ℕ) : Nm A m r (j + i) = Nm A m r j + V A m r j i := by
  unfold Nm V sres
  have h := Nat.div_add_mod ((j + r) * A) m
  rw [show (j + i + r) * A = ((j + r) * A % m + i * A) + m * ((j + r) * A / m) by
    rw [show (j + i + r) * A = (j + r) * A + i * A by ring]; omega]
  rw [Nat.add_mul_div_left _ _ hm]; ring

theorem cl_eq_V (hm : 0 < m) (j i : ℕ) : cl A m r (j + i) = V A m r j (i + 1) - V A m r j i := by
  unfold cl
  rw [show j + i + 1 = j + (i + 1) by ring, Nm_add hm, Nm_add hm]; omega

theorem V_zero (hm : 0 < m) (j : ℕ) : V A m r j 0 = 0 := by
  unfold V sres; simp only [zero_mul, add_zero]
  exact Nat.div_eq_of_lt (Nat.mod_lt _ hm)

theorem V_mono {j j' : ℕ} (h : sres A m r j ≤ sres A m r j') (i : ℕ) :
    V A m r j i ≤ V A m r j' i :=
  Nat.div_le_div_right (by omega)

/-- The invariant of the factor of length `M + 1` at block `j`. -/
def inv (A m r M j : ℕ) : ℕ := ∑ i ∈ range (M + 1), V A m r j (i + 1)

def base (A m M : ℕ) : ℕ := ∑ i ∈ range (M + 1), (i + 1) * A / m

theorem base_le_inv (M j : ℕ) : base A m M ≤ inv A m r M j := by
  unfold base inv
  apply sum_le_sum
  intro i _
  unfold V
  exact Nat.div_le_div_right (by omega)

theorem inv_le (hm : 0 < m) (M j : ℕ) : inv A m r M j ≤ base A m M + (M + 1) := by
  unfold base inv
  have : ∀ i ∈ range (M + 1), V A m r j (i + 1) ≤ (i + 1) * A / m + 1 := by
    intro i _
    unfold V
    have hs : sres A m r j < m := Nat.mod_lt _ hm
    calc (sres A m r j + (i + 1) * A) / m ≤ ((i + 1) * A + m) / m :=
          Nat.div_le_div_right (by omega)
      _ = (i + 1) * A / m + 1 := Nat.add_div_right _ hm
  calc ∑ i ∈ range (M + 1), V A m r j (i + 1) ≤ ∑ i ∈ range (M + 1), ((i + 1) * A / m + 1) :=
        sum_le_sum this
    _ = ∑ i ∈ range (M + 1), (i + 1) * A / m + (M + 1) := by
        rw [sum_add_distrib, sum_const, card_range, smul_eq_mul, mul_one]

/-- Equal invariants, equal factors of length `M + 1`. -/
theorem inv_eq (hm : 0 < m) {M j j' : ℕ} (h : inv A m r M j = inv A m r M j') :
    ∀ i < M + 1, cl A m r (j + i) = cl A m r (j' + i) := by
  have key : ∀ {a b : ℕ}, sres A m r a ≤ sres A m r b → inv A m r M a = inv A m r M b →
      ∀ i ≤ M + 1, V A m r a i = V A m r b i := by
    intro a b hab he i hi
    rcases Nat.eq_zero_or_pos i with h0 | h0
    · rw [h0, V_zero hm, V_zero hm]
    · have hle : ∀ t ∈ range (M + 1), V A m r a (t + 1) ≤ V A m r b (t + 1) :=
        fun t _ => V_mono hab _
      have := (sum_eq_sum_iff_of_le hle).mp he (i - 1) (mem_range.mpr (by omega))
      rwa [show i - 1 + 1 = i by omega] at this
  have hV : ∀ i ≤ M + 1, V A m r j i = V A m r j' i := by
    rcases le_total (sres A m r j) (sres A m r j') with h1 | h1
    · exact key h1 h
    · intro i hi; exact (key h1 h.symm i hi).symm
  intro i hi
  rw [cl_eq_V hm, cl_eq_V hm, hV i (by omega), hV (i + 1) (by omega)]

/-! ### Lemma K + Theorem H at block starts -/

/-- **Block counting.** If all block-start values of the cycle are below `2^{(M+1) μ}`, then the
cyclic word `C` has length `m ≤ M + 2`. -/
theorem blocks_le {x₀ μ : ℕ} {wX wY : ℕ → ℕ} (hm : 0 < m) (hlx : 1 ≤ lx)
    (hly : 1 ≤ ly) (hμx : μ ≤ lx) (hμy : μ ≤ ly) (hc : Cyc x₀ (P A m r lx ly m))
    (hw : IsWord A m r lx ly x₀ wX wY) (M : ℕ)
    (hZ : ∀ j < m, T^[P A m r lx ly j] x₀ < 2 ^ ((M + 1) * μ)) : m ≤ M + 2 := by
  have hmono := P_strictMono (A := A) (m := m) (r := r) hlx hly
  have hinj : Set.InjOn (fun j => inv A m r M j - base A m M) (range m : Set ℕ) := by
    intro j hj j' hj' he
    simp only [coe_range, Set.mem_Iio] at hj hj'
    simp only at he
    have h1 := base_le_inv (r := r) (A := A) (m := m) M j
    have h2 := base_le_inv (r := r) (A := A) (m := m) M j'
    have hinv : inv A m r M j = inv A m r M j' := by omega
    obtain ⟨_, hpar⟩ := factor_agree hm hc hw j j' (M + 1) (inv_eq hm hinv)
    have hge := P_add_ge (A := A) (m := m) (r := r) hμx hμy j (M + 1)
    have hdiv : (2 : ℤ) ^ ((M + 1) * μ) ∣
        ((T^[P A m r lx ly j] x₀ : ℕ) : ℤ) - (T^[P A m r lx ly j'] x₀ : ℕ) := by
      apply terras
      intro t ht
      rw [← par_add, ← par_add]
      exact hpar t (by nlinarith)
    have heq : T^[P A m r lx ly j] x₀ = T^[P A m r lx ly j'] x₀ := by
      have a1 := hZ j hj
      have a2 := hZ j' hj'
      exact eq_of_dvd_of_close (lo := 0) (hi := 2 ^ ((M + 1) * μ) - 1) (Nat.zero_le _)
        (by omega) (Nat.zero_le _) (by omega) (by omega) hdiv
    have hPj : P A m r lx ly j < P A m r lx ly m := hmono hj
    have hPj' : P A m r lx ly j' < P A m r lx ly m := hmono hj'
    exact hmono.injective (hc.inj _ _ hPj hPj' heq)
  have hmaps : ∀ j ∈ range m, (fun j => inv A m r M j - base A m M) j ∈ range (M + 2) := by
    intro j _
    simp only [mem_range]
    have := inv_le (r := r) (A := A) hm M j
    omega
  have := card_le_card_of_injOn _ hmaps hinj
  simpa using this

end Cycles.BlockChristoffel
