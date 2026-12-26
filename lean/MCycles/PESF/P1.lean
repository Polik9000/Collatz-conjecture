import MCycles.PESF.P2
import MCycles.PESF.Arith

/-!
# Pass 1 (PESF soundness, part 3)

`pass1_sound`: the pieces of a chunk are sorted, fit their value buckets, and every query and field
of every block of the chunk is a slot of one of them; the side branch `k₁ ≥ A` of every query is
refuted (`sideLoop` for loose queries, the candidate list for strict ones, `strict_noside` else).
-/

namespace MCycles.PESF

open MCycles.Join3 Collatz.TwoRise Collatz.ThreeRise

/-! ## Entries -/

theorem hqE_lt (w e A c0 l0 : Nat) : hqE w e A c0 l0 < 2 ^ (w + e) := by
  rw [hqE_eq, Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow, Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _),
    ← Nat.pow_add]
  calc _ < 2 ^ (A - 1 + w) * 2 ^ e := Nat.mul_lt_mul_of_pos_right (Nat.mod_lt _ (Nat.two_pow_pos _))
          (Nat.two_pow_pos _)
    _ = 2 ^ (w + e + (A - 1)) := by rw [← Nat.pow_add]; congr 1; omega

theorem yfE_lt {N w e c K l1 : Nat} (hK : K + 1 ≤ N) : yfE N w e c K l1 < 2 ^ (w + e) := by
  rw [yfE_eq, Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow, Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _),
    ← Nat.pow_add]
  calc _ < 2 ^ (N + w - 1 - K) * 2 ^ e := Nat.mul_lt_mul_of_pos_right (Nat.mod_lt _ (Nat.two_pow_pos _))
          (Nat.two_pow_pos _)
    _ = 2 ^ (w + e + (N - K - 1)) := by rw [← Nat.pow_add]; congr 1; omega

theorem mkS_lt_S {p : Prm} {V t k l : Nat} (hV : V < 2 ^ (p.w + p.e)) (ht : t < 4) (hk : k < 2 ^ p.KB)
    (hl : l < 2 ^ p.LB) : mkS p.LB p.KB V t k l < 2 ^ (p.S - 2) := by
  calc mkS p.LB p.KB V t k l < (V + 1) * 2 ^ (p.LB + p.KB + 2) := mkS_lt ht hk hl
    _ ≤ 2 ^ (p.w + p.e) * 2 ^ (p.LB + p.KB + 2) := Nat.mul_le_mul_right _ hV
    _ = 2 ^ (p.S - 2) := by rw [← Nat.pow_add]; congr 1; rw [Prm.S_eq, Prm.TB_eq]; omega

theorem loose_lt (w e V : Nat) : ((V >>> e + 2 ^ w - 1) % 2 ^ w) <<< e < 2 ^ (w + e) := by
  rw [Nat.shiftLeft_eq, Nat.pow_add]
  exact Nat.mul_lt_mul_of_pos_right (Nat.mod_lt _ (Nat.two_pow_pos _)) (Nat.two_pow_pos _)

/-- the tag bits of a query or field are not those of the pad -/
theorem ne_pad {p : Prm} {V t k l : Nat} (ht : t < 3) (hk : k < 2 ^ p.KB) (hl : l < 2 ^ p.LB) :
    mkS p.LB p.KB V t k l ≠ p.P := by
  intro h
  have h1 := mkS_fbit (V := V) (t := t) hk hl
  have h2 := mkS_sbit (V := V) (t := t) (by omega) hk hl
  rw [h, Prm.P_eq, testBit_two_pow_sub_one'] at h1 h2
  have e1 : p.LB + p.KB < p.S - 1 := by rw [Prm.S_eq, Prm.TB_eq]; omega
  have e2 : p.LB + p.KB + 1 < p.S - 1 := by rw [Prm.S_eq, Prm.TB_eq]; omega
  simp [e1, e2] at h1 h2
  omega

/-! ## Blocks -/

theorem ble_false {a b : Nat} (h : ¬ a ≤ b) : Nat.ble a b = false := by
  cases hb : Nat.ble a b
  · rfl
  · exact absurd (Nat.le_of_ble_eq_true hb) h

theorem blt_false {a b : Nat} (h : ¬ a < b) : Nat.blt a b = false := ble_false (by omega)

theorem le_ceil_mul (x m : Nat) (hm : 0 < m) : x ≤ (x + m - 1) / m * m := by
  have h1 := Nat.div_add_mod (x + m - 1) m
  have h2 := Nat.mod_lt (x + m - 1) hm
  rw [Nat.mul_comm] at h1
  omega

theorem sideLoop_at {B E1 W i3 A k0 c0 cN : Nat} : ∀ cnt l, sideLoop B E1 W i3 A k0 c0 cN cnt l = true →
    ∀ l0, l ≤ l0 → l0 < l + cnt → sideBody B E1 W i3 A k0 c0 l0 cN = true := by
  intro cnt
  induction cnt with
  | zero => intro l _ l0 h1 h2; omega
  | succ cnt ih =>
    intro l h l0 h1 h2
    have e : sideLoop B E1 W i3 A k0 c0 cN (cnt + 1) l =
        (sideBody B E1 W i3 A k0 c0 l cN && sideLoop B E1 W i3 A k0 c0 cN cnt (Nat.add l 1)) := rfl
    rw [e, Bool.and_eq_true] at h
    rcases Nat.eq_or_lt_of_le h1 with rfl | hlt
    · exact h.1
    · exact ih (l + 1) h.2 l0 hlt (by omega)

/-- the facts `blockK` checks, and its entries -/
structure BlkSpec (p : Prm) (cN k c : Nat) : Prop where
  hk1 : 1 ≤ k
  hkN : k < p.N
  hcW : c < 2 ^ p.W
  hbit : c.testBit (p.N - k + lowScan (c >>> (p.N - k)) p.W 0) = true
  hW : (p.N - k) + (p.N - k + lowScan (c >>> (p.N - k)) p.W 0) + p.w ≤ p.W
  hfm : 2 ≤ k → fmOK p.N p.B p.w k (fmOf p.N p.B p.w k) = true
  hside : sideLoop p.B p.E1 p.W p.i3 (p.N - k) k c cN
    (min p.e (p.N - k + lowScan (c >>> (p.N - k)) p.W 0)) 1 = true
  hlt : (blockK p cN k c).1 < 2 ^ (p.S * (blockK p cN k c).2.1)
  hq : ∀ l0, 1 ≤ l0 → l0 ≤ p.N - k + lowScan (c >>> (p.N - k)) p.W 0 → ∃ jj, jj < (blockK p cN k c).2.1 ∧
    fld p.S (blockK p cN k c).1 jj = qSlot p.LB p.KB p.w p.e (hqE p.w p.e (p.N - k) c l0) k l0
  hf : 2 ≤ k → ∀ l1, 1 ≤ l1 → l1 ≤ fmOf p.N p.B p.w k → ∃ jj, jj < (blockK p cN k c).2.1 ∧
    fld p.S (blockK p cN k c).1 jj = fSlot p.LB p.KB (yfE p.N p.w p.e c k l1) k
  hall : ∀ jj, jj < (blockK p cN k c).2.1 → fld p.S (blockK p cN k c).1 jj = p.P ∨
    ∃ V t k' l, t < 3 ∧ k' < 2 ^ p.KB ∧ l < 2 ^ p.LB ∧ fld p.S (blockK p cN k c).1 jj = mkS p.LB p.KB V t k' l

theorem blockK_spec {p : Prm} (hp : p.ok = true) {cN k c : Nat} (h : (blockK p cN k c).2.2 = true) :
    BlkSpec p cN k c := by
  obtain ⟨hw1, -, -, hKB, hLB, -, -, -, -⟩ := Prm.ok_facts hp
  have hS : 1 ≤ p.S := by rw [Prm.S_eq]; omega
  obtain ⟨A, hA⟩ : ∃ A, A = p.N - k := ⟨_, rfl⟩
  obtain ⟨t0, ht0⟩ : ∃ t, t = lowScan (c >>> A) p.W 0 := ⟨_, rfl⟩
  obtain ⟨nf, hnf⟩ : ∃ nf, nf = cond (Nat.ble 2 k) (fmOf p.N p.B p.w k) 0 := ⟨_, rfl⟩
  obtain ⟨ng, hng⟩ : ∃ ng, ng = (A + t0 + nf + 2 ^ p.g - 1) / 2 ^ p.g := ⟨_, rfl⟩
  have e : blockK p cN k c = (grpCat p.S p.g (entK p.N p.w p.e p.LB p.KB c k A (A + t0) nf p.P) ng 0,
      ng * 2 ^ p.g,
      Nat.ble 1 k && Nat.blt k p.N && Nat.blt c (2 ^ p.W) &&
        Nat.beq (Nat.land (Nat.shiftRight (Nat.shiftRight c A) t0) 1) 1 &&
        Nat.ble (A + (A + t0) + p.w) p.W &&
        (Nat.blt k 2 || fmOK p.N p.B p.w k nf) && sideLoop p.B p.E1 p.W p.i3 A k c cN (min p.e (A + t0)) 1) := by
    subst hA ht0 hnf hng; rfl
  rw [e] at h
  dsimp only at h
  simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, Nat.beq_eq, Bool.or_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨hk1, hkN⟩, hcW⟩, hbit⟩, hW⟩, hfm⟩, hside⟩ := h
  have hz : c.testBit (A + t0) = true := by
    have := testBit_of_and1 (y := c >>> A) (t := t0) (by rw [Nat.beq_eq]; exact hbit)
    rwa [Nat.testBit_shiftRight] at this
  have hfm' : 2 ≤ k → fmOK p.N p.B p.w k (fmOf p.N p.B p.w k) = true := by
    intro h2
    have hnf' : nf = fmOf p.N p.B p.w k := by rw [hnf, show Nat.ble 2 k = true from Nat.ble_eq.mpr h2]; rfl
    rcases hfm with h | h
    · omega
    · rw [← hnf']; exact h
  have hnf0 : k < 2 → nf = 0 := by
    intro h2; rw [hnf, ble_false (by omega)]; rfl
  have hnfk : 2 ≤ k → nf = fmOf p.N p.B p.w k := by
    intro h2; rw [hnf, show Nat.ble 2 k = true from Nat.ble_eq.mpr h2]; rfl
  have hcnt : A + t0 + nf ≤ ng * 2 ^ p.g := by
    rw [hng]; exact le_ceil_mul _ _ (Nat.two_pow_pos _)
  have hlA : A + t0 < 2 ^ p.LB := by omega
  have hfmL : nf ≤ bL p.N p.w k := by
    by_cases h2 : 2 ≤ k
    · have := hfm' h2
      simp only [fmOK, Bool.and_eq_true, Nat.ble_eq] at this
      rw [hnfk h2]; exact this.1.1
    · rw [hnf0 (by omega)]; omega
  have hent : ∀ jj, jj < ng * 2 ^ p.g → entK p.N p.w p.e p.LB p.KB c k A (A + t0) nf p.P (0 + jj) = p.P ∨
      ∃ V t k' l, V < 2 ^ (p.w + p.e) ∧ t < 3 ∧ k' < 2 ^ p.KB ∧ l < 2 ^ p.LB ∧
        entK p.N p.w p.e p.LB p.KB c k A (A + t0) nf p.P (0 + jj) = mkS p.LB p.KB V t k' l := by
    intro jj _
    rw [Nat.zero_add]
    unfold entK
    by_cases h1 : jj < A + t0
    · rw [show Nat.blt jj (A + t0) = true from Nat.blt_eq.mpr h1, cond_true, qSlot_eq]
      right
      split_ifs with hl
      · exact ⟨_, 0, k, jj + 1, loose_lt _ _ _, by omega, by omega, by omega, rfl⟩
      · exact ⟨_, 2, k, jj + 1, hqE_lt _ _ _ _ _, by omega, by omega, by omega, rfl⟩
    · rw [blt_false h1, cond_false]
      by_cases h2 : jj < A + t0 + nf
      · rw [show Nat.blt jj (Nat.add (A + t0) nf) = true from Nat.blt_eq.mpr h2, cond_true, fSlot_eq]
        right
        exact ⟨_, 1, k, 0, yfE_lt (by omega), by omega, by omega, Nat.two_pow_pos _, rfl⟩
      · rw [show Nat.blt jj (Nat.add (A + t0) nf) = false from blt_false h2, cond_false]
        left; rfl
  have hentS : ∀ jj, jj < ng * 2 ^ p.g → entK p.N p.w p.e p.LB p.KB c k A (A + t0) nf p.P (0 + jj) < 2 ^ p.S := by
    intro jj hj
    rcases hent jj hj with h | ⟨V, t, k', l, hV, ht, hk', hl, h⟩
    · rw [h, Prm.P_eq]; exact Nat.lt_of_le_of_lt (Nat.sub_le _ _) (two_pow_pred_lt hS)
    · rw [h]; have := mkS_lt_S (p := p) (t := t) hV (by omega) hk' hl
      have : 2 ^ (p.S - 2) < 2 ^ p.S := Nat.pow_lt_pow_right (by norm_num) (by rw [Prm.S_eq]; omega)
      omega
  obtain ⟨hgl, hgf⟩ := grpCat_spec p.S p.g _ ng 0 hentS
  refine ⟨hk1, hkN, hcW, by rw [← hA, ← ht0]; exact hz, by rw [← hA, ← ht0]; exact hW, hfm',
    by rw [← hA, ← ht0]; exact hside, by rw [e]; exact hgl, ?_, ?_, ?_⟩
  · rw [e, ← hA, ← ht0]
    dsimp only
    intro l0 h1 h2
    refine ⟨l0 - 1, by omega, ?_⟩
    rw [hgf _ (by omega), Nat.zero_add]
    unfold entK
    rw [show Nat.blt (l0 - 1) (A + t0) = true from Nat.blt_eq.mpr (by omega), cond_true,
      show Nat.add (l0 - 1) 1 = l0 by simp; omega]
  · rw [e]
    dsimp only
    intro h2 l1 h1 hl1
    refine ⟨A + t0 + l1 - 1, by rw [hnfk h2] at hcnt; omega, ?_⟩
    rw [hgf _ (by rw [hnfk h2] at hcnt; omega), Nat.zero_add]
    unfold entK
    rw [blt_false (show ¬ A + t0 + l1 - 1 < A + t0 by omega), cond_false,
      show Nat.blt (A + t0 + l1 - 1) (Nat.add (A + t0) nf) = true from Nat.blt_eq.mpr (by rw [hnfk h2]; simp; omega),
      cond_true, show Nat.sub (Nat.add (A + t0 + l1 - 1) 1) (A + t0) = l1 by simp; omega]
  · rw [e]
    dsimp only
    intro jj hj
    rw [hgf jj hj]
    rcases hent jj hj with h | ⟨V, t, k', l, -, ht, hk', hl, h⟩
    · exact Or.inl h
    · exact Or.inr ⟨V, t, k', l, ht, hk', hl, h⟩

/-! ## The chunk array -/

theorem p1Loop_spec {p : Prm} (hp : p.ok = true) (cN : Nat) : ∀ cnt k c,
    (p1Loop p cN cnt k c).2.2 = true → 3 ^ (k - 1) * c % 2 ^ p.W = 1 → 1 ≤ k →
    (p1Loop p cN cnt k c).1 < 2 ^ (p.S * (p1Loop p cN cnt k c).2.1) ∧
    ∀ k0, k ≤ k0 → k0 < k + cnt → ∃ c', 3 ^ k0 * c' % 2 ^ p.W = 1 ∧ BlkSpec p cN k0 c' ∧
      ∀ jj, jj < (blockK p cN k0 c').2.1 →
        Mem p.S (p1Loop p cN cnt k c).2.1 (p1Loop p cN cnt k c).1 (fld p.S (blockK p cN k0 c').1 jj) := by
  obtain ⟨-, -, -, -, -, -, -, -, hi⟩ := Prm.ok_facts hp
  intro cnt
  induction cnt with
  | zero => intro k c _ _ _; exact ⟨by simp [p1Loop], fun k0 h1 h2 => by omega⟩
  | succ cnt ih =>
    intro k c h hc hk
    obtain ⟨c', hc'⟩ : ∃ c', c' = c * p.i3 % 2 ^ p.W := ⟨_, rfl⟩
    have e : p1Loop p cN (cnt + 1) k c =
        ((blockK p cN k c').1 ||| ((p1Loop p cN cnt (k + 1) c').1 <<< (p.S * (blockK p cN k c').2.1)),
          (blockK p cN k c').2.1 + (p1Loop p cN cnt (k + 1) c').2.1,
          (blockK p cN k c').2.2 && (p1Loop p cN cnt (k + 1) c').2.2) := by subst hc'; rfl
    rw [e] at h ⊢
    dsimp only at h ⊢
    rw [Bool.and_eq_true] at h
    have hc1 : 3 ^ k * c' % 2 ^ p.W = 1 := by rw [hc']; exact inv_step hc hi hk
    have hb := blockK_spec hp h.1
    obtain ⟨hlt, hmem⟩ := ih (k + 1) c' h.2 (by rw [Nat.add_sub_cancel]; exact hc1) (by omega)
    rw [lor_shl_eq hb.hlt]
    refine ⟨concat_lt hb.hlt hlt, fun k0 h1 h2 => ?_⟩
    rcases Nat.eq_or_lt_of_le h1 with rfl | hlt'
    · refine ⟨c', hc1, hb, fun jj hj => ⟨jj, by omega, ?_⟩⟩
      rw [fld_split hb.hlt, if_pos hj]
    · obtain ⟨c'', h3, h4, h5⟩ := hmem k0 hlt' (by omega)
      refine ⟨c'', h3, h4, fun jj hj => ?_⟩
      obtain ⟨i, hi', hfi⟩ := h5 jj hj
      refine ⟨(blockK p cN k c').2.1 + i, by omega, ?_⟩
      rw [fld_split hb.hlt, if_neg (by omega), Nat.add_sub_cancel_left, hfi]

/-! ## Pieces -/

theorem catL_len {S : Nat} : ∀ ps ns, (catL S ps ns).2.2 = true → ns.length = ps.length := by
  intro ps
  induction ps with
  | nil => intro ns h; cases ns with
    | nil => rfl
    | cons n ns => simp [catL] at h
  | cons q ps ih =>
    intro ns h
    cases ns with
    | nil => simp [catL] at h
    | cons n ns =>
      have e : (catL S (q :: ps) (n :: ns)).2.2 = (Nat.blt q (2 ^ (S * n)) && (catL S ps ns).2.2) := rfl
      rw [e, Bool.and_eq_true] at h
      simp [ih ns h.2]

theorem catL_pos {S : Nat} : ∀ ps ns, (catL S ps ns).2.2 = true → ∀ r, r < ps.length →
    ∃ off, off + nth ns r ≤ (catL S ps ns).2.1 ∧ nth ps r < 2 ^ (S * nth ns r) ∧
      ∀ i, i < nth ns r → fld S (catL S ps ns).1 (off + i) = fld S (nth ps r) i := by
  intro ps
  induction ps with
  | nil => intro ns _ r hr; simp at hr
  | cons q ps ih =>
    intro ns h r hr
    cases ns with
    | nil => simp [catL] at h
    | cons n ns =>
      have e : catL S (q :: ps) (n :: ns) = (q ||| ((catL S ps ns).1 <<< (S * n)),
          n + (catL S ps ns).2.1, Nat.blt q (2 ^ (S * n)) && (catL S ps ns).2.2) := rfl
      rw [e] at h ⊢
      dsimp only at h ⊢
      simp only [Bool.and_eq_true, Nat.blt_eq] at h
      obtain ⟨hq, hr'⟩ := h
      rw [lor_shl_eq hq]
      cases r with
      | zero =>
        refine ⟨0, by rw [nth_cons_zero]; omega, hq, fun i hi => ?_⟩
        rw [nth_cons_zero] at hi
        rw [Nat.zero_add, fld_split hq, if_pos hi, nth_cons_zero]
      | succ r =>
        simp only [List.length_cons] at hr
        obtain ⟨off, h1, h2, h3⟩ := ih ns hr' r (by omega)
        refine ⟨n + off, by rw [nth_cons_succ]; omega, by rw [nth_cons_succ, nth_cons_succ]; exact h2, ?_⟩
        intro i hi
        rw [nth_cons_succ] at hi
        rw [fld_split hq, if_neg (by omega), show n + off + i - n = off + i by omega, h3 i hi, nth_cons_succ]

theorem rangesOK_at {p : Prm} : ∀ ps ns r0, rangesOK p ps ns r0 = true → ∀ r, r < ps.length →
    nth ns r = 0 ∨ ((r0 + r) <<< (p.S - 2 - p.b) ≤ fld p.S (nth ps r) 0 ∧
      fld p.S (nth ps r) (nth ns r - 1) < (r0 + r + 1) <<< (p.S - 2 - p.b)) := by
  intro ps
  induction ps with
  | nil => intro ns r0 _ r hr; simp at hr
  | cons q ps ih =>
    intro ns r0 h r hr
    cases ns with
    | nil => exact absurd h (by simp [rangesOK])
    | cons n ns =>
      have e : rangesOK p (q :: ps) (n :: ns) r0 = ((Nat.beq n 0 ||
          (Nat.ble (Nat.shiftLeft r0 (Nat.sub (Nat.sub p.S 2) p.b)) (slotK p.S q 0) &&
            Nat.blt (slotK p.S q (Nat.sub n 1)) (Nat.shiftLeft (Nat.add r0 1) (Nat.sub (Nat.sub p.S 2) p.b))))
          && rangesOK p ps ns (Nat.add r0 1)) := rfl
      rw [e, Bool.and_eq_true] at h
      obtain ⟨h1, h2⟩ := h
      cases r with
      | zero =>
        rw [nth_cons_zero, nth_cons_zero]
        simp only [Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq, Nat.ble_eq, Nat.blt_eq, shl_eq'',
          Nat.sub_eq, Nat.add_eq] at h1
        rcases h1 with h1 | ⟨h1, h3⟩
        · exact Or.inl h1
        · exact Or.inr ⟨by rw [Nat.add_zero]; exact h1, by rw [Nat.add_zero]; exact h3⟩
      | succ r =>
        simp only [List.length_cons] at hr
        rw [nth_cons_succ, nth_cons_succ, show r0 + (r + 1) = (r0 + 1) + r by omega]
        exact ih ns (r0 + 1) h2 r (by omega)

/-! ## Side candidates -/

theorem sideCands_at {p : Prm} {cN X : Nat} : ∀ sc, sideCands p cN X sc = true → ∀ i, i ∈ sc →
    1 ≤ (fld p.S X i >>> p.LB) % 2 ^ p.KB ∧ (fld p.S X i >>> p.LB) % 2 ^ p.KB < p.N ∧
    1 ≤ fld p.S X i % 2 ^ p.LB ∧ fld p.S X i % 2 ^ p.LB ≤ p.W ∧
    3 ^ ((fld p.S X i >>> p.LB) % 2 ^ p.KB) * invK p.W p.i3 ((fld p.S X i >>> p.LB) % 2 ^ p.KB) % 2 ^ p.W = 1 ∧
    sideBody p.B p.E1 p.W p.i3 (p.N - (fld p.S X i >>> p.LB) % 2 ^ p.KB) ((fld p.S X i >>> p.LB) % 2 ^ p.KB)
      (invK p.W p.i3 ((fld p.S X i >>> p.LB) % 2 ^ p.KB)) (fld p.S X i % 2 ^ p.LB) cN = true := by
  intro sc
  induction sc with
  | nil => intro _ i hi; simp at hi
  | cons a sc ih =>
    intro h i hi
    have e : sideCands p cN X (a :: sc) =
        (Nat.ble 1 ((fld p.S X a >>> p.LB) % 2 ^ p.KB) && Nat.blt ((fld p.S X a >>> p.LB) % 2 ^ p.KB) p.N &&
          Nat.ble 1 (fld p.S X a % 2 ^ p.LB) && Nat.ble (fld p.S X a % 2 ^ p.LB) p.W &&
          Nat.beq (3 ^ ((fld p.S X a >>> p.LB) % 2 ^ p.KB) * invK p.W p.i3 ((fld p.S X a >>> p.LB) % 2 ^ p.KB)
            % 2 ^ p.W) 1 &&
          sideBody p.B p.E1 p.W p.i3 (p.N - (fld p.S X a >>> p.LB) % 2 ^ p.KB) ((fld p.S X a >>> p.LB) % 2 ^ p.KB)
            (invK p.W p.i3 ((fld p.S X a >>> p.LB) % 2 ^ p.KB)) (fld p.S X a % 2 ^ p.LB) cN &&
          sideCands p cN X sc) := rfl
    rw [e] at h
    simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, Nat.beq_eq] at h
    obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩ := h
    rcases List.mem_cons.mp hi with rfl | hi
    · exact ⟨h1, h2, h3, h4, h5, h6⟩
    · exact ih h7 i hi

theorem candMask_fld {p : Prm} (hp : p.ok = true) {X n : Nat} (hX : X < 2 ^ (p.S * n)) (i : Nat) (hi : i < n) :
    fld p.S (candMask p X n) i = gb p.S (decide ((fld p.S X i >>> p.TB) % 2 ^ (p.e + 1) = 0) &&
      (fld p.S X i).testBit (p.TB - 1) && !(fld p.S X i).testBit (p.TB - 2)) := by
  obtain ⟨hw1, -, -, -, -, -, -, -, -⟩ := Prm.ok_facts hp
  have hS : 1 ≤ p.S := by rw [Prm.S_eq]; omega
  have hS0 : 0 < p.S := hS
  have hSe := Prm.S_eq p
  have hTB := Prm.TB_eq p
  unfold candMask
  beta_reduce
  simp only [Nat.add_eq, Nat.mul_eq, Nat.sub_eq, pow_eq', shiftRight_eq', shl_eq'', Nat.land_eq, Nat.lor_eq,
    Nat.xor_eq]
  obtain ⟨T, hT⟩ : ∃ T, T = X >>> p.TB &&& (2 ^ (p.e + 1) - 1) * onesK p.S n := ⟨_, rfl⟩
  rw [← hT]
  have hTf : ∀ a, fld p.S T a = if a < n then (fld p.S X a >>> p.TB) % 2 ^ (p.e + 1) else 0 := by
    intro a; rw [hT, fld_shr_and hS (by omega)]
  have hMlt : (2 ^ (p.e + 1) - 1) * onesK p.S n < 2 ^ (p.S * n) := by
    rw [onesK_eq hS, Nat.mul_comm, pk_mul]
    exact pk_lt _ _ _ (fun _ _ => by
      have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) (show p.e + 1 ≤ p.S by omega)
      have := Nat.two_pow_pos (p.e + 1); omega)
  have hTlt : T < 2 ^ (p.S * n) := Nat.lt_of_le_of_lt (by rw [hT]; exact Nat.and_le_right) hMlt
  have hsm : ∀ a, a < n → fld p.S T a < 2 ^ (p.S - 1) := by
    intro a ha
    rw [hTf, if_pos ha]
    exact Nat.lt_of_lt_of_le (Nat.mod_lt _ (Nat.two_pow_pos _))
      (Nat.pow_le_pow_right (by norm_num) (by omega))
  have hge := fld_geP hS (xs := fld p.S T) (ys := fun _ => 1) (n := n) hsm
    (fun a _ => by have := Nat.two_pow_pos (p.S - 1); omega) i hi
  rw [pk_fld hS0 hTlt, ← onesK_eq hS] at hge
  rw [fld_and, fld_xor, hge, fld_guards' hS, fld_gmask hS, fld_and, fld_xor, hTf, if_pos hi]
  have hO1 : fld p.S (onesK p.S n) i = 1 := by rw [fld_onesK hS, if_pos hi]
  rw [hO1]
  have hb1 : (fld p.S (X >>> (p.TB - 1)) i &&& (fld p.S (X >>> (p.TB - 2)) i ^^^ 1)).testBit 0 =
      ((fld p.S X i).testBit (p.TB - 1) && !(fld p.S X i).testBit (p.TB - 2)) := by
    rw [Nat.testBit_and, Nat.testBit_xor, fld_shr_bit (by omega), fld_shr_bit (by omega)]
    simp
  rw [hb1]
  have : (if 1 ≤ (fld p.S X i >>> p.TB) % 2 ^ (p.e + 1) then 2 ^ (p.S - 1) else 0) =
      gb p.S (decide (1 ≤ (fld p.S X i >>> p.TB) % 2 ^ (p.e + 1))) := by
    unfold gb; by_cases h : 1 ≤ (fld p.S X i >>> p.TB) % 2 ^ (p.e + 1) <;> simp [h]
  rw [this, gb_xor, gb_and]
  congr 1
  by_cases h : (fld p.S X i >>> p.TB) % 2 ^ (p.e + 1) = 0
  · simp [h, hi]
  · simp [h, hi, show 1 ≤ (fld p.S X i >>> p.TB) % 2 ^ (p.e + 1) by omega]

/-! ## Pass 1 -/

def PieceOK (p : Prm) (r x n : Nat) : Prop :=
  x < 2 ^ (p.S * n) ∧ Sorted p.S x n ∧
    ∀ i, i < n → r * 2 ^ (p.S - 2 - p.b) ≤ fld p.S x i ∧ fld p.S x i < (r + 1) * 2 ^ (p.S - 2 - p.b)

def PiecesOK (p : Prm) (ps ns : List Nat) : Prop := ∀ r, r < 2 ^ p.b → PieceOK p r (nth ps r) (nth ns r)

/-- what pass 1 establishes for one first rise `k` (`InC`: "is a slot of some piece") -/
def BlkOK (p : Prm) (InC : Nat → Prop) (k : Nat) : Prop :=
  ∃ c t0, 3 ^ k * c % 2 ^ p.W = 1 ∧ c < 2 ^ p.W ∧ c.testBit (p.N - k + t0) = true ∧
    (p.N - k) + (p.N - k + t0) + p.w ≤ p.W ∧
    (2 ≤ k → fmOK p.N p.B p.w k (fmOf p.N p.B p.w k) = true) ∧
    (∀ l0, 1 ≤ l0 → l0 ≤ p.N - k + t0 →
      InC (qSlot p.LB p.KB p.w p.e (hqE p.w p.e (p.N - k) c l0) k l0) ∧
      ∀ k1, p.N - k ≤ k1 → KCond p.B (p.N - k) k l0 k1) ∧
    (2 ≤ k → ∀ l1, 1 ≤ l1 → l1 ≤ fmOf p.N p.B p.w k → InC (fSlot p.LB p.KB (yfE p.N p.w p.e c k l1) k))

theorem pass1_sound {p : Prm} {k cnt d : Nat} {ps ns sc : List Nat} (h : pass1 p k cnt d ps ns sc = true) :
    p.ok = true ∧ ns.length = ps.length ∧ ps.length = 2 ^ p.b ∧ PiecesOK p ps ns ∧
    ∀ k0, k ≤ k0 → k0 < k + cnt → 1 ≤ k0 ∧ k0 < p.N ∧
      BlkOK p (fun x => ∃ r, r < 2 ^ p.b ∧ Mem p.S (nth ns r) (nth ps r) x) k0 := by
  unfold pass1 at h
  beta_reduce at h
  generalize hcN : invK p.W p.i3 (Nat.sub p.N 1) = cN at h
  generalize hcs : invK p.W p.i3 (Nat.sub k 1) = cs at h
  generalize hr : p1Loop p cN cnt k cs = r at h
  generalize hcat : catL p.S ps ns = cat at h
  generalize hX0 : Nat.lor r.1 (Nat.shiftLeft (Nat.mul p.P (onesK p.S (Nat.sub (Nat.pow 2 d) r.2.1)))
    (Nat.mul p.S r.2.1)) = X0 at h
  generalize hXs : sortP p.S (Nat.pow 2 d) X0 d = Xs at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hok, hcN1⟩, hcs1⟩, hk1⟩, hr2⟩, hrn⟩, hpl⟩, hcat2⟩, hcc⟩, hXeq⟩, hXG⟩, hsrt⟩, hrg⟩, hcm⟩, hsc⟩ :=
    h
  obtain ⟨hw1, hwB, hN2, hKB, hLB, heb, hb1, hNW, hi⟩ := Prm.ok_facts hok
  have hS : 1 ≤ p.S := by rw [Prm.S_eq]; omega
  have hS0 : 0 < p.S := hS
  have hSe := Prm.S_eq p
  have hTB := Prm.TB_eq p
  simp only [Nat.add_eq, Nat.mul_eq, Nat.sub_eq, pow_eq', mod_eq', shiftRight_eq', shl_eq'', Nat.land_eq,
    Nat.lor_eq, Nat.xor_eq, Nat.ble_eq, Nat.beq_eq, Nat.blt_eq] at hcN1 hcs1 hk1 hrn hpl hcc hXeq hXG hX0 hXs hcm
  -- the chunk array
  obtain ⟨hrlt, hblk⟩ := p1Loop_spec hok cN cnt k cs (by rw [hr]; exact hr2) hcs1 hk1
  rw [hr] at hrlt hblk
  have hPlt : p.P < 2 ^ p.S := by rw [Prm.P_eq]; exact Nat.lt_of_le_of_lt (Nat.sub_le _ _) (two_pow_pred_lt hS)
  have hpads : ∀ m, p.P * onesK p.S m < 2 ^ (p.S * m) := fun m => by
    rw [onesK_eq hS, Nat.mul_comm, pk_mul]; exact pk_lt _ _ _ (fun _ _ => by simpa using hPlt)
  have hpadf : ∀ m a, fld p.S (p.P * onesK p.S m) a = if a < m then p.P else 0 := fun m a => by
    rw [onesK_eq hS, Nat.mul_comm, pk_mul, fld_pk _ _ _ (fun _ _ => by simpa using hPlt)]; simp
  rw [lor_shl_eq hrlt] at hX0
  have hX0lt : X0 < 2 ^ (p.S * 2 ^ d) := by
    rw [← hX0]
    have := concat_lt hrlt (hpads (2 ^ d - r.2.1))
    rwa [show r.2.1 + (2 ^ d - r.2.1) = 2 ^ d by omega] at this
  obtain ⟨hXlt, hXmem⟩ := sortP_spec hS X0 hX0lt d le_rfl
  rw [hXs] at hXlt hXmem
  obtain ⟨hclt, hcmem⟩ := catL_spec ps ns (by rw [hcat]; exact hcat2)
  rw [hcat] at hclt hcmem
  rw [lor_shl_eq hclt] at hXeq
  have hXf : ∀ a, a < 2 ^ d → fld p.S Xs a = if a < cat.2.1 then fld p.S cat.1 a else p.P := by
    intro a ha
    rw [hXeq, fld_split hclt]
    split_ifs with h1
    · rfl
    · rw [hpadf, if_pos (by omega)]
  have hlen : ns.length = ps.length := catL_len ps ns (by rw [hcat]; exact hcat2)
  -- entries are slots of pieces
  have hentry : ∀ V t k' l, t < 3 → k' < 2 ^ p.KB → l < 2 ^ p.LB → Mem p.S r.2.1 r.1 (mkS p.LB p.KB V t k' l) →
      ∃ rr, rr < 2 ^ p.b ∧ Mem p.S (nth ns rr) (nth ps rr) (mkS p.LB p.KB V t k' l) := by
    intro V t k' l ht hk' hl hm
    obtain ⟨i, hi', hfi⟩ := hXmem (mkS p.LB p.KB V t k' l) (by
      obtain ⟨i, hi', hfi⟩ := hm
      exact ⟨i, by omega, by rw [← hX0, fld_split hrlt, if_pos hi', hfi]⟩)
    rw [hXf i hi'] at hfi
    split_ifs at hfi with h1
    · obtain ⟨rr, hrr, hmm⟩ := inPieces_mem ps ns ((hcmem _).mp ⟨i, h1, hfi⟩)
      exact ⟨rr, by omega, hmm⟩
    · exact absurd hfi.symm (ne_pad ht hk' hl)
  -- the pieces
  have hsorted := sortedP_spec hS hXlt (by simpa [pow_eq'] using hXG) (by simpa only [pow_eq'] using hsrt)
  have hpieces : PiecesOK p ps ns := by
    intro rr hrr
    obtain ⟨off, h1, h2, h3⟩ := catL_pos ps ns (by rw [hcat]; exact hcat2) rr (by omega)
    rw [hcat] at h1 h3
    have hpos : ∀ i, i < nth ns rr → fld p.S (nth ps rr) i = fld p.S Xs (off + i) := by
      intro i hi'
      rw [hXf _ (by omega), if_pos (by omega), h3 i hi']
    have hsrt' : Sorted p.S (nth ps rr) (nth ns rr) := by
      intro i hi'
      rw [hpos i (by omega), hpos (i + 1) hi', ← Nat.add_assoc]
      exact hsorted _ (by omega)
    refine ⟨h2, hsrt', fun i hi' => ?_⟩
    rcases rangesOK_at ps ns 0 hrg rr (by omega) with h0 | ⟨hlo, hhi⟩
    · omega
    · rw [Nat.zero_add, Nat.shiftLeft_eq] at hlo hhi
      have m1 := sorted_mono hsrt' 0 i (by omega) hi'
      have m2 := sorted_mono hsrt' i (nth ns rr - 1) (by omega) (by omega)
      exact ⟨by omega, by omega⟩
  refine ⟨hok, hlen, by omega, hpieces, fun k0 h1 h2 => ?_⟩
  obtain ⟨c', hc', hb, hmem⟩ := hblk k0 h1 h2
  have hcN' : 3 ^ (p.N - 1) * cN % 2 ^ p.W = 1 := hcN1
  refine ⟨hb.hk1, hb.hkN, c', lowScan (c' >>> (p.N - k0)) p.W 0, hc', hb.hcW, hb.hbit, hb.hW, hb.hfm, ?_, ?_⟩
  · intro l0 hl1 hl2
    obtain ⟨jj, hjj, hfj⟩ := hb.hq l0 hl1 hl2
    have hmq := hmem jj hjj
    rw [hfj] at hmq
    have hk0 : k0 < 2 ^ p.KB := by have := hb.hkN; omega
    have hl0 : l0 < 2 ^ p.LB := by have := hb.hW; omega
    have hl0W : l0 ≤ p.W := by have := hb.hW; omega
    refine ⟨?_, ?_⟩
    · rw [qSlot_eq] at hmq ⊢
      split_ifs at hmq ⊢
      · exact hentry _ _ _ _ (by omega) hk0 hl0 hmq
      · exact hentry _ _ _ _ (by omega) hk0 hl0 hmq
    · by_cases hle : l0 ≤ p.e
      · have := sideLoop_at (min p.e (p.N - k0 + lowScan (c' >>> (p.N - k0)) p.W 0)) 1 hb.hside l0 hl1
          (by omega)
        exact side_sound this hi hc' hcN' rfl hb.hkN hl0W
      · by_cases hz : hqE p.w p.e (p.N - k0) c' l0 % 2 ^ (p.e + 1) = 0
        · -- a listed candidate
          rw [qSlot_eq, if_neg hle] at hmq
          obtain ⟨i, hir, hfi⟩ := hmq
          have hcf := candMask_fld hok hrlt i hir
          rw [hfi, show p.TB - 1 = p.LB + p.KB + 1 by omega, show p.TB - 2 = p.LB + p.KB by omega, hTB,
            mkS_V (t := 2) (by omega) hk0 hl0, hz, mkS_sbit (t := 2) (by omega) hk0 hl0, mkS_fbit hk0 hl0] at hcf
          simp only [decide_true, Bool.true_and, show (2 : Nat) / 2 = 1 by rfl, show (2 : Nat) % 2 = 0 by rfl,
            decide_false, Bool.not_false, Bool.and_true, show ¬ (0 = 1) by omega] at hcf
          have hcm' := congrArg (fun z => fld p.S z i) hcm
          simp only [fld_and] at hcm'
          have hne : fld p.S (maskOf p.S sc) i ≠ 0 := by
            intro h0
            rw [h0, Nat.and_zero, hcf] at hcm'
            exact gb_true_ne _ hcm'.symm
          have hin := fld_maskOf hS sc i hne
          obtain ⟨-, -, -, -, h5, h6⟩ := sideCands_at sc hsc i hin
          simp only [hfi, mkS_k hk0 hl0, mkS_l hl0] at h5 h6
          exact side_sound h6 hi h5 hcN' rfl hb.hkN hl0W
        · exact strict_noside hc' hb.hkN hw1 (by omega) (by have := hb.hW; omega) hz
  · intro h2' l1 hl1 hl2
    obtain ⟨jj, hjj, hfj⟩ := hb.hf h2' l1 hl1 hl2
    have hmq := hmem jj hjj
    rw [hfj, fSlot_eq] at hmq
    rw [fSlot_eq]
    exact hentry _ _ _ _ (by omega) (by have := hb.hkN; omega) (Nat.two_pow_pos _) hmq

end MCycles.PESF
