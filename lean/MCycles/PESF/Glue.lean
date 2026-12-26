import MCycles.PESF.P1
import Collatz.MCycleSteps3

/-!
# PESF soundness: the glue (part 4)

`pesf_sound`: pass 1 for all chunks, pass 2 for all buckets and `TripleCond N B N` give
`AllTriples N B`.  A violation `(k₀, ℓ₀, k₁, ℓ₁, k₂)` with `k₁ < A` has a query of block `k₀` and a field
of block `K = k₀ + k₁` (Lemma S bounds `ℓ₁`) whose values are close (widened `key`), so they meet in the
pass-2 array of the earlier one's bucket (`pair_glue`), where `pairOK` refutes the triple.
-/

namespace MCycles.PESF

open MCycles.Join3 Collatz.TwoRise Collatz.ThreeRise

theorem nth_col (r : Nat) : ∀ (PM : List (List Nat)) c, nth (col r PM) c = nth (nthL PM c) r := by
  intro PM
  induction PM with
  | nil => intro c; cases c <;> rfl
  | cons x PM ih => intro c; cases c with
    | zero => rfl
    | succ c => rw [col_cons, nth_cons_succ, nthL_cons_succ, ih]

theorem inCol_range {p : Prm} {PM NM : List (List Nat)} (hP : ∀ c, c < PM.length → PiecesOK p (nthL PM c) (nthL NM c))
    {r x : Nat} (hr : r < 2 ^ p.b) (h : InCol p.S PM NM r x) :
    r * 2 ^ (p.S - 2 - p.b) ≤ x ∧ x < (r + 1) * 2 ^ (p.S - 2 - p.b) := by
  obtain ⟨c, hc, i, hi, rfl⟩ := h
  exact (hP c hc r hr).2.2 i hi

theorem V_bucket {LB KB V t k l r M : Nat} (ht : t < 4) (hk : k < 2 ^ KB) (hl : l < 2 ^ LB)
    (h1 : r * (M * 2 ^ (LB + KB + 2)) ≤ mkS LB KB V t k l) (h2 : mkS LB KB V t k l < (r + 1) * (M * 2 ^ (LB + KB + 2))) :
    r * M ≤ V ∧ V < (r + 1) * M := by
  have a1 := mkS_ge LB KB V t k l
  have a2 := mkS_lt (V := V) ht hk hl
  rw [← Nat.mul_assoc] at h1 h2
  constructor
  · have : r * M < V + 1 := Nat.lt_of_mul_lt_mul_right (a := 2 ^ (LB + KB + 2)) (by omega)
    omega
  · exact Nat.lt_of_mul_lt_mul_right (a := 2 ^ (LB + KB + 2)) (by omega)

theorem mkS_lt_tag {LB KB V tE tL kE lE kL lL : Nat} (h : tE < tL) (hk : kE < 2 ^ KB) (hl : lE < 2 ^ LB) :
    mkS LB KB V tE kE lE < mkS LB KB V tL kL lL := by
  have h1 : kE * 2 ^ LB + lE < 2 ^ (LB + KB) := by
    rw [Nat.pow_add, Nat.mul_comm (2 ^ LB)]
    calc kE * 2 ^ LB + lE < kE * 2 ^ LB + 2 ^ LB := by omega
      _ = (kE + 1) * 2 ^ LB := by ring
      _ ≤ 2 ^ KB * 2 ^ LB := Nat.mul_le_mul_right _ hk
  have h2 : (tE + 1) * 2 ^ (LB + KB) ≤ tL * 2 ^ (LB + KB) := Nat.mul_le_mul_right _ h
  unfold mkS
  rw [Nat.add_mul] at h2
  omega

theorem beq_bit (a s : Nat) : Nat.beq (Nat.land (Nat.shiftRight a s) 1) 1 = a.testBit s := by
  rw [Nat.land_eq, shiftRight_eq', Nat.and_one_is_mod, Nat.testBit_eq_decide_div_mod_eq, Nat.shiftRight_eq_div_pow]
  rcases Nat.mod_two_eq_zero_or_one (a / 2 ^ s) with h | h <;> simp [h] <;> rfl

theorem tripCond_sound {N B E1 W i3 k0 l0 K : Nat} (h : tripCond N B E1 W i3 k0 l0 K = true) (hk0 : 1 ≤ k0)
    (hK : k0 < K) (hKN : K < N) (hl0 : 1 ≤ l0) : KCond B (N - k0) k0 l0 (K - k0) := by
  have hc : (Nat.ble 1 k0 && Nat.blt k0 K && Nat.blt K N && Nat.ble 1 l0) = true := by
    simp [Nat.ble_eq, Nat.blt_eq, hk0, hK, hKN, hl0]
  unfold tripCond at h
  rw [hc, cond_true] at h
  exact trip_sound h hK

/-- the strict pair (field `E`, strict query `L`) -/
theorem pairOK_strict {p : Prm} {VE VL kE kL lL : Nat} (hkE : kE < 2 ^ p.KB) (hkL : kL < 2 ^ p.KB)
    (hlL : lL < 2 ^ p.LB)
    (h : pairOK p.N p.B p.E1 p.W p.i3 p.LB p.KB (mkS p.LB p.KB VE 1 kE 0) (mkS p.LB p.KB VL 2 kL lL) = true) :
    tripCond p.N p.B p.E1 p.W p.i3 kL lL kE = true := by
  unfold pairOK at h
  beta_reduce at h
  rw [beq_bit, beq_bit, beq_bit, beq_bit] at h
  have hl0 : (0 : Nat) < 2 ^ p.LB := Nat.two_pow_pos _
  rw [show Nat.add p.LB p.KB = p.LB + p.KB from rfl, show Nat.add (p.LB + p.KB) 1 = p.LB + p.KB + 1 from rfl,
    mkS_fbit hkE hl0, mkS_fbit hkL hlL, mkS_sbit (t := 1) (by omega) hkE hl0, mkS_sbit (t := 2) (by omega) hkL hlL] at h
  simp only [show (1 : Nat) % 2 = 1 from rfl, show (2 : Nat) % 2 = 0 from rfl, show (1 : Nat) / 2 = 0 from rfl,
    show (2 : Nat) / 2 = 1 from rfl, decide_true, decide_false, Bool.not_false, Bool.true_and, Bool.and_true,
    cond_true, show ¬ ((0 : Nat) = 1) by omega] at h
  simp only [shiftRight_eq', mod_eq', pow_eq', mkS_k hkL hlL, mkS_l hlL, mkS_k hkE hl0] at h
  exact h

/-- the loose pair (loose query `E`, field `L`) -/
theorem pairOK_loose {p : Prm} {VE VL kE lE kL : Nat} (hkE : kE < 2 ^ p.KB) (hlE : lE < 2 ^ p.LB)
    (hkL : kL < 2 ^ p.KB)
    (h : pairOK p.N p.B p.E1 p.W p.i3 p.LB p.KB (mkS p.LB p.KB VE 0 kE lE) (mkS p.LB p.KB VL 1 kL 0) = true) :
    tripCond p.N p.B p.E1 p.W p.i3 kE lE kL = true := by
  unfold pairOK at h
  beta_reduce at h
  rw [beq_bit, beq_bit, beq_bit, beq_bit] at h
  have hl0 : (0 : Nat) < 2 ^ p.LB := Nat.two_pow_pos _
  rw [show Nat.add p.LB p.KB = p.LB + p.KB from rfl, show Nat.add (p.LB + p.KB) 1 = p.LB + p.KB + 1 from rfl,
    mkS_fbit hkE hlE, mkS_fbit hkL hl0, mkS_sbit (t := 0) (by omega) hkE hlE, mkS_sbit (t := 1) (by omega) hkL hl0] at h
  simp only [show (1 : Nat) % 2 = 1 from rfl, show (0 : Nat) % 2 = 0 from rfl, show (1 : Nat) / 2 = 0 from rfl,
    show (0 : Nat) / 2 = 0 from rfl, decide_true, decide_false, Bool.not_false, Bool.true_and, Bool.and_true,
    Bool.false_and, cond_true, cond_false, show ¬ ((0 : Nat) = 1) by omega] at h
  simp only [shiftRight_eq', mod_eq', pow_eq', mkS_k hkE hlE, mkS_l hlE, mkS_k hkL hl0] at h
  exact h

/-- slot `x` is a slot of some piece of some chunk -/
def InG (p : Prm) (PM NM : List (List Nat)) (x : Nat) : Prop := ∃ r, r < 2 ^ p.b ∧ InCol p.S PM NM r x

/-- **The pass-2 meeting.**  `E` (value `V_E`) and `L` (value `(V_E + δ) mod 2^{w+e}`) are pieces' slots;
then the pass-2 array of `E`'s bucket holds both (`L` shifted by `2^{w+e}` if it wrapped), and the pair
passes `pairOK`. -/
theorem pair_glue {p : Prm} {PM NM : List (List Nat)} (hok : p.ok = true) (hlen : NM.length = PM.length)
    (hP : ∀ c, c < PM.length → PiecesOK p (nthL PM c) (nthL NM c))
    (h2 : ∀ r, r < 2 ^ p.b → ∃ d ms lists, pass2 p r d (col r PM) (col r NM) (col ((r + 1) % 2 ^ p.b) PM)
      (col ((r + 1) % 2 ^ p.b) NM) ms lists = true)
    {VE δ tE tL kE lE kL lL : Nat} (hVE : VE < 2 ^ (p.w + p.e)) (htE : tE < 4) (htL : tL < 4)
    (hkE : kE < 2 ^ p.KB) (hlE : lE < 2 ^ p.LB) (hkL : kL < 2 ^ p.KB) (hlL : lL < 2 ^ p.LB)
    (hE : InG p PM NM (mkS p.LB p.KB VE tE kE lE))
    (hL : InG p PM NM (mkS p.LB p.KB ((VE + δ) % 2 ^ (p.w + p.e)) tL kL lL))
    (hc : (tE = 1 ∧ tL = 2 ∧ δ ≤ 1) ∨ (tE = 0 ∧ tL = 1 ∧ δ < 2 ^ (p.e + 1))) :
    pairOK p.N p.B p.E1 p.W p.i3 p.LB p.KB (mkS p.LB p.KB VE tE kE lE) (mkS p.LB p.KB (VE + δ) tL kL lL) = true := by
  obtain ⟨hw1, -, -, -, -, heb, hb1, -, -⟩ := Prm.ok_facts hok
  have hSe := Prm.S_eq p
  have hTB := Prm.TB_eq p
  obtain ⟨rE, hrE, hEc⟩ := hE
  obtain ⟨rL, hrL, hLc⟩ := hL
  obtain ⟨Bw, hBw⟩ : ∃ Bw, Bw = 2 ^ (p.w + p.e - p.b) := ⟨_, rfl⟩
  have hWb : 2 ^ (p.S - 2 - p.b) = Bw * 2 ^ (p.LB + p.KB + 2) := by
    rw [hBw, ← Nat.pow_add]; congr 1; omega
  have hRB : 2 ^ p.b * Bw = 2 ^ (p.w + p.e) := by rw [hBw, ← Nat.pow_add]; congr 1; omega
  have hdB : 2 ^ (p.e + 1) * 2 ≤ Bw := by
    rw [hBw, ← Nat.pow_succ]; exact Nat.pow_le_pow_right (by norm_num) (by omega)
  have hS2 : 2 ^ (p.S - 2) = 2 ^ (p.w + p.e) * 2 ^ (p.LB + p.KB + 2) := by rw [← Nat.pow_add]; congr 1; omega
  have hδ : δ < 2 ^ (p.e + 1) := by
    rcases hc with ⟨-, -, h⟩ | ⟨-, -, h⟩
    · have := Nat.one_lt_two_pow (show p.e + 1 ≠ 0 by omega); omega
    · exact h
  -- buckets of the two values
  obtain ⟨e1, e2⟩ := inCol_range hP hrE hEc
  rw [hWb] at e1 e2
  obtain ⟨bE1, bE2⟩ := V_bucket htE hkE hlE e1 e2
  obtain ⟨l1', l2'⟩ := inCol_range hP hrL hLc
  rw [hWb] at l1' l2'
  obtain ⟨bL1, bL2⟩ := V_bucket htL hkL hlL l1' l2'
  obtain ⟨d, ms, lists, hp2⟩ := h2 rE hrE
  have hq : ∀ c, c < (col ((rE + 1) % 2 ^ p.b) PM).length →
      Sorted p.S (nth (col ((rE + 1) % 2 ^ p.b) PM) c) (nth (col ((rE + 1) % 2 ^ p.b) NM) c) := by
    intro c hc'
    rw [col_length] at hc'
    rw [nth_col, nth_col]
    exact (hP c hc' _ (Nat.mod_lt _ (Nat.two_pow_pos _))).2.1
  have hqv : ∀ z, InPieces p.S (col ((rE + 1) % 2 ^ p.b) PM) (col ((rE + 1) % 2 ^ p.b) NM) z → z < 2 ^ (p.S - 2) := by
    intro z hz
    rw [inPieces_col PM NM hlen] at hz
    have hr1 := Nat.mod_lt (rE + 1) (Nat.two_pow_pos p.b)
    obtain ⟨-, h⟩ := inCol_range hP hr1 hz
    calc z < ((rE + 1) % 2 ^ p.b + 1) * 2 ^ (p.S - 2 - p.b) := h
      _ ≤ 2 ^ p.b * 2 ^ (p.S - 2 - p.b) := Nat.mul_le_mul_right _ hr1
      _ = 2 ^ (p.S - 2) := by rw [← Nat.pow_add]; congr 1; omega
  have hTBp := Nat.two_pow_pos (p.LB + p.KB + 2)
  apply pass2_sound hp2 hq hqv
  · exact Or.inl ((inPieces_col PM NM hlen).mpr hEc)
  · unfold InB thrOf shvOf
    simp only [Nat.add_eq, shl_eq'', mod_eq', pow_eq', Nat.sub_eq, Nat.shiftLeft_eq]
    rw [← hBw, hTB]
    by_cases hwrap : VE + δ < 2 ^ (p.w + p.e)
    · rw [Nat.mod_eq_of_lt hwrap] at hLc bL1 bL2
      by_cases hsame : VE + δ < (rE + 1) * Bw
      · have h1 : rL < rE + 1 := Nat.lt_of_mul_lt_mul_right (a := Bw) (by omega)
        have h2' : rE < rL + 1 := Nat.lt_of_mul_lt_mul_right (a := Bw) (by omega)
        obtain rfl : rL = rE := by omega
        exact Or.inl ((inPieces_col PM NM hlen).mpr hLc)
      · have h1 : rE + 1 < rL + 1 := Nat.lt_of_mul_lt_mul_right (a := Bw) (by omega)
        have h2' : rL < rE + 2 := Nat.lt_of_mul_lt_mul_right (a := Bw) (by rw [Nat.add_mul] at bE2 ⊢; omega)
        obtain rfl : rL = rE + 1 := by omega
        have hmod : (rE + 1) % 2 ^ p.b = rE + 1 := Nat.mod_eq_of_lt hrL
        have hne : Nat.beq (rE + 1) (2 ^ p.b) = false := by
          cases h : Nat.beq (rE + 1) (2 ^ p.b)
          · rfl
          · have := Nat.eq_of_beq_eq_true h; omega
        rw [hmod, hne, cond_false]
        refine Or.inr ⟨mkS p.LB p.KB (VE + δ) tL kL lL, (inPieces_col PM NM hlen).mpr hLc, ?_, by rw [Nat.add_zero]⟩
        have := mkS_lt (V := VE + δ) htL hkL hlL
        calc mkS p.LB p.KB (VE + δ) tL kL lL < (VE + δ + 1) * 2 ^ (p.LB + p.KB + 2) := this
          _ ≤ ((rE + 1) * Bw + 2 ^ (p.e + 1)) * 2 ^ (p.LB + p.KB + 2) := Nat.mul_le_mul_right _ (by omega)
    · have hlt2 : VE + δ < 2 ^ (p.w + p.e) + 2 ^ (p.w + p.e) := by
        have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) (show p.e + 1 ≤ p.w + p.e by omega); omega
      have hm : (VE + δ) % 2 ^ (p.w + p.e) = VE + δ - 2 ^ (p.w + p.e) := by
        rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
      rw [hm] at hLc bL1 bL2
      have h0 : rL = 0 := by
        have : rL < 1 := Nat.lt_of_mul_lt_mul_right (a := Bw) (by omega)
        omega
      subst h0
      have hrR : rE + 1 = 2 ^ p.b := by
        have : 2 ^ p.b - 1 < rE + 1 := Nat.lt_of_mul_lt_mul_right (a := Bw)
          (show (2 ^ p.b - 1) * Bw < (rE + 1) * Bw by rw [Nat.sub_mul, Nat.one_mul, hRB]; omega)
        omega
      have hbeq : Nat.beq (rE + 1) (2 ^ p.b) = true := Nat.beq_eq.mpr hrR
      rw [hbeq, cond_true, hrR, Nat.mod_self]
      refine Or.inr ⟨mkS p.LB p.KB (VE + δ - 2 ^ (p.w + p.e)) tL kL lL,
        (inPieces_col PM NM hlen).mpr hLc, ?_, ?_⟩
      · have := mkS_lt (V := VE + δ - 2 ^ (p.w + p.e)) htL hkL hlL
        calc _ < (VE + δ - 2 ^ (p.w + p.e) + 1) * 2 ^ (p.LB + p.KB + 2) := this
          _ ≤ (0 * Bw + 2 ^ (p.e + 1)) * 2 ^ (p.LB + p.KB + 2) := Nat.mul_le_mul_right _ (by omega)
      · rw [hS2, mkS_add_V, show VE + δ - 2 ^ (p.w + p.e) + 2 ^ (p.w + p.e) = VE + δ by omega]
  · rcases Nat.eq_zero_or_pos δ with h0 | h0
    · subst h0
      rw [Nat.add_zero]
      apply mkS_lt_tag _ hkE hlE
      rcases hc with ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ <;> omega
    · calc mkS p.LB p.KB VE tE kE lE < (VE + 1) * 2 ^ (p.LB + p.KB + 2) := mkS_lt htE hkE hlE
        _ ≤ (VE + δ) * 2 ^ (p.LB + p.KB + 2) := Nat.mul_le_mul_right _ (by omega)
        _ ≤ _ := mkS_ge _ _ _ _ _ _
  · unfold PairCond
    rw [mkS_fbit hkE hlE, mkS_fbit hkL hlL, mkS_sbit htE hkE hlE, mkS_sbit htL hkL hlL, hTB,
      mkS_V htE hkE hlE, mkS_V htL hkL hlL]
    rcases hc with ⟨rfl, rfl, h⟩ | ⟨rfl, rfl, h⟩
    · left; simp; omega
    · right; simp; omega

/-- **Soundness of PESF.** -/
theorem pesf_sound {p : Prm} {PM NM : List (List Nat)} (hok : p.ok = true) (hlen : NM.length = PM.length)
    (hP : ∀ c, c < PM.length → PiecesOK p (nthL PM c) (nthL NM c))
    (hcov : ∀ k0, 1 ≤ k0 → k0 < p.N → BlkOK p (InG p PM NM) k0)
    (h2 : ∀ r, r < 2 ^ p.b → ∃ d ms lists, pass2 p r d (col r PM) (col r NM) (col ((r + 1) % 2 ^ p.b) PM)
      (col ((r + 1) % 2 ^ p.b) NM) ms lists = true)
    (hN : TripleCond p.N p.B p.N) : AllTriples p.N p.B := by
  obtain ⟨hw1, hwB, hN2, hKB, hLB, heb, hb1, hNW, hi⟩ := Prm.ok_facts hok
  intro k0 hk1 hkN'
  rcases Nat.lt_or_ge k0 p.N with hkN | hkN
  swap
  · obtain rfl : k0 = p.N := by omega
    exact hN
  obtain ⟨c, t0, hc, hcW, hbit, hW, -, hq, -⟩ := hcov k0 hk1 hkN
  apply tripleCond_of_lRange (W := p.W) (c0 := c) (hi := p.N - k0 + t0 + 1)
  · unfold kTail3
    rw [beq_bit]
    simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, Nat.beq_eq, aOf_lt hkN, Nat.sub_eq, pow_eq', mod_eq',
      Nat.mul_eq, Nat.add_eq, show p.N - k0 + t0 + 1 - 1 = p.N - k0 + t0 by omega]
    exact ⟨⟨⟨⟨by omega, hcW⟩, hc⟩, by omega⟩, hbit⟩
  intro l0 hl0 hl0' k1 hk1'
  rw [aOf_lt hkN]
  by_cases hA : p.N - k0 ≤ k1
  · exact (hq l0 hl0 (by omega)).2 k1 hA
  intro a a1 l1 k2 a2 ha hl1 hk2 h0 h1
  by_contra hbad
  push_neg at hbad
  have hK : k0 + k1 < p.N := by omega
  obtain ⟨cK, tK, hcK, hcKW, -, hWK, hfmK, -, hfK⟩ := hcov (k0 + k1) (by omega) hK
  obtain ⟨l1s, hl1s⟩ : ∃ l, l = min l1 (p.N + p.w - 1 - (k0 + k1)) := ⟨_, rfl⟩
  have hks := keepS_viol h0 h1 ha hk1 hkN hl0 hl1 hbad
  have hks' := keepS_mono hks (show l1s ≤ l1 by rw [hl1s]; exact Nat.min_le_left _ _)
  have hle := le_fm (hfmK (by omega)) hks' (by rw [bL_eq, hl1s]; exact Nat.min_le_right _ _)
  have hF := hfK (by omega) l1s (by rw [hl1s]; omega) hle
  have hQ := (hq l0 hl0 (by omega)).1
  have hk0B : k0 < 2 ^ p.KB := by omega
  have hKB' : k0 + k1 < 2 ^ p.KB := by omega
  have hl0B : l0 < 2 ^ p.LB := by omega
  have hjW : l0 + (p.N - k0 - 1 + p.w) ≤ p.W := by omega
  have hfin : tripCond p.N p.B p.E1 p.W p.i3 k0 l0 (k0 + k1) = true := by
    by_cases hle0 : l0 ≤ p.e
    · obtain ⟨β, hβ, hrel⟩ := keyLoose (e := p.e) (w := p.w) (B := p.B) hc hcK h0 h1 ha hl0 hk1' (by omega) hl1 hjW hwB hbad
      rw [← hl1s] at hrel
      obtain ⟨d, hd, hfd⟩ := loose_rel (yfE_lt (by omega)) hβ hrel
      rw [qSlot_eq, if_pos hle0] at hQ
      rw [fSlot_eq, hfd] at hF
      have hpair := pair_glue hok hlen hP h2 (loose_lt _ _ _) (by omega) (by omega) hk0B hl0B hKB'
        (Nat.two_pow_pos _) hQ hF (Or.inr ⟨rfl, rfl, hd⟩)
      exact pairOK_loose hk0B hl0B hKB' hpair
    · obtain ⟨β, hβ, hrel⟩ := keyStrict (e := p.e) (w := p.w) (B := p.B) hc hcK h0 h1 ha (by omega) hk1' (by omega) hl1 hjW hwB hbad
      rw [← hl1s] at hrel
      rw [qSlot_eq, if_neg hle0, hrel] at hQ
      rw [fSlot_eq] at hF
      have hpair := pair_glue hok hlen hP h2 (yfE_lt (by omega)) (by omega) (by omega) hKB'
        (Nat.two_pow_pos _) hk0B hl0B hF hQ (Or.inl ⟨rfl, rfl, hβ⟩)
      exact pairOK_strict hKB' hk0B hl0B hpair
  have hkc := tripCond_sound hfin hk1 (by omega) hK hl0
  rw [show k0 + k1 - k0 = k1 by omega] at hkc
  have := hkc a a1 l1 k2 a2 ha hl1 hk2 h0 h1
  omega

/-! ## Assembly -/

theorem blkOK_mono {p : Prm} {P Q : Nat → Prop} (h : ∀ x, P x → Q x) {k : Nat} (hb : BlkOK p P k) : BlkOK p Q k := by
  obtain ⟨c, t0, h1, h2, h3, h4, h5, h6, h7⟩ := hb
  exact ⟨c, t0, h1, h2, h3, h4, h5, fun l0 a b => ⟨h _ (h6 l0 a b).1, (h6 l0 a b).2⟩,
    fun hk l1 a b => h _ (h7 hk l1 a b)⟩

def CovR (p : Prm) (PM NM : List (List Nat)) (lo hi : Nat) : Prop :=
  ∀ k0, lo ≤ k0 → k0 < hi → BlkOK p (InG p PM NM) k0

theorem CovR.trans {p : Prm} {PM NM : List (List Nat)} {a b c : Nat} (h1 : CovR p PM NM a b) (h2 : CovR p PM NM b c) :
    CovR p PM NM a c := by
  intro k0 hl hh
  rcases Nat.lt_or_ge k0 b with h | h
  · exact h1 k0 hl h
  · exact h2 k0 h hh

theorem chunk_cov {p : Prm} {PM NM : List (List Nat)} {c k cnt d : Nat} {sc : List Nat}
    (h : pass1 p k cnt d (nthL PM c) (nthL NM c) sc = true) (hc : c < PM.length) : CovR p PM NM k (k + cnt) := by
  obtain ⟨-, -, -, -, hb⟩ := pass1_sound h
  intro k0 h1 h2
  exact blkOK_mono (fun x ⟨r, hr, hm⟩ => ⟨r, hr, c, hc, hm⟩) (hb k0 h1 h2).2.2

theorem chunk_pieces {p : Prm} {PM NM : List (List Nat)} {c k cnt d : Nat} {sc : List Nat}
    (h : pass1 p k cnt d (nthL PM c) (nthL NM c) sc = true) : PiecesOK p (nthL PM c) (nthL NM c) :=
  (pass1_sound h).2.2.2.1

def PAll (p : Prm) (PM NM : List (List Nat)) (n : Nat) : Prop := ∀ c, c < n → PiecesOK p (nthL PM c) (nthL NM c)

theorem PAll.zero (p : Prm) (PM NM : List (List Nat)) : PAll p PM NM 0 := fun _ h => absurd h (Nat.not_lt_zero _)

theorem PAll.succ {p : Prm} {PM NM : List (List Nat)} {n : Nat} (h : PAll p PM NM n)
    (hn : PiecesOK p (nthL PM n) (nthL NM n)) : PAll p PM NM (n + 1) := by
  intro c hc
  rcases Nat.lt_or_ge c n with h' | h'
  · exact h c h'
  · obtain rfl : c = n := by omega
    exact hn

def Q2 (p : Prm) (PM NM : List (List Nat)) (r : Nat) : Prop :=
  ∃ d ms lists, pass2 p r d (col r PM) (col r NM) (col ((r + 1) % 2 ^ p.b) PM) (col ((r + 1) % 2 ^ p.b) NM) ms lists
    = true

theorem q2_of {p : Prm} {PM NM : List (List Nat)} {r d : Nat} {ms : List Nat} {lists : List (List Nat)}
    (h : pass2 p r d (col r PM) (col r NM) (col ((r + 1) % 2 ^ p.b) PM) (col ((r + 1) % 2 ^ p.b) NM) ms lists = true) :
    Q2 p PM NM r := ⟨d, ms, lists, h⟩

def QAll (p : Prm) (PM NM : List (List Nat)) (n : Nat) : Prop := ∀ r, r < n → Q2 p PM NM r

theorem QAll.zero (p : Prm) (PM NM : List (List Nat)) : QAll p PM NM 0 := fun _ h => absurd h (Nat.not_lt_zero _)

theorem QAll.succ {p : Prm} {PM NM : List (List Nat)} {n : Nat} (h : QAll p PM NM n) (hn : Q2 p PM NM n) :
    QAll p PM NM (n + 1) := by
  intro r hr
  rcases Nat.lt_or_ge r n with h' | h'
  · exact h r h'
  · obtain rfl : r = n := by omega
    exact hn

/-- **The PESF certificate theorem**: the three-rise bound from pass 1 (all chunks), pass 2 (all
buckets) and the scalar check of `k₀ = N`. -/
theorem pesf_final {p : Prm} {PM NM : List (List Nat)} (hok : p.ok = true) (hlen : NM.length = PM.length)
    (hP : PAll p PM NM PM.length) (hcov : CovR p PM NM 1 p.N) (hQ : QAll p PM NM (2 ^ p.b))
    (hN : RangeCond3 p.N p.B p.N (p.N + 1)) : Collatz.ThreeRiseBound p.N p.B :=
  Collatz.threeRiseBound_of_allTriples
    (pesf_sound hok hlen hP (fun k0 h1 h2 => hcov k0 h1 h2) hQ (hN p.N le_rfl (by omega) le_rfl))

end MCycles.PESF
