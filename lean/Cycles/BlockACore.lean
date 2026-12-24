import Cycles.ShiftCore

/-!
# The block theorem (T0031-self): Theorem A of the manuscript, difference form

A *block* is an agreement stretch of `L` letters for a shift `h` (`a j = a (j + h)` for the `L`
positions of the stretch), followed by `1 + g` arbitrary letters (the *gap*). A *cover* of the
cyclic exponent word is a list of consecutive blocks with shifts in `[1, Hm]` and gaps `g ≤ Q`.
For example a power `v^e` (`|v| = ℓ`, `e ≥ 1`) followed by a window `w` is the block
`L = ℓ e − ℓ`, `g = ℓ − 1 + |w|`, `h = ℓ`.

For a cycle started at its minimum (`SHyp`), the segment lemma of `ShiftCore` gives
`(L + 1) log 2 < φ_p` and `φ_{p+L+1} ≤ α φ_p` on a stretch starting at `p`; a gap of `g` letters
raises the potential by at most `g (α − 1) log 2`. With `ψ_p = φ_p + Q log 2` each block
multiplies `ψ` by at most `α` and has fewer than `ψ_p / log 2` letters:

**Theorem (`SHyp.cover`).** For a cover by `m` blocks starting at the minimum,
`u log 2 ≤ (φ_0 + Q log 2) · Σ_{j < m} α^j`.

The cost of a block is one factor `α`, independent of its length and of its exponent: compare
`SHyp.shiftV`, where every mismatch costs a factor `α`. `cover_rotate` moves a cover to any
starting point at the price of one more block.
-/

namespace Cycles.Shift

open Finset Cycles.RunsOne

/-- A block: an agreement stretch of `L` letters for the shift `h`, then `1 + g` letters. -/
structure Blk where
  L : ℕ
  g : ℕ
  h : ℕ

/-- Number of letters of a block. -/
def Blk.len (b : Blk) : ℕ := b.L + 1 + b.g

/-- Total number of letters of a list of blocks. -/
def blen : List Blk → ℕ
  | [] => 0
  | b :: bs => b.len + blen bs

/-- `bs` covers the word `a` from position `p` on: shifts in `[1, Hm]`, gaps `g ≤ Q`, and on the
stretch of each block the word agrees with its shift. -/
def Cover (a : ℕ → ℕ) (Hm Q : ℕ) : ℕ → List Blk → Prop
  | _, [] => True
  | p, b :: bs => (1 ≤ b.h ∧ b.h ≤ Hm ∧ b.g ≤ Q ∧ ∀ j < b.L, a (p + j) = a (p + j + b.h)) ∧
      Cover a Hm Q (p + b.len) bs

theorem blen_append (l1 l2 : List Blk) : blen (l1 ++ l2) = blen l1 + blen l2 := by
  induction l1 with
  | nil => simp [blen]
  | cons b l ih => simp only [List.cons_append, blen, ih]; omega

theorem cover_nil (a : ℕ → ℕ) (Hm Q p : ℕ) : Cover a Hm Q p [] := trivial

theorem cover_cons (a : ℕ → ℕ) (Hm Q p : ℕ) (b : Blk) (bs : List Blk) :
    Cover a Hm Q p (b :: bs) ↔ Cover a Hm Q p [b] ∧ Cover a Hm Q (p + b.len) bs := by
  simp only [Cover, and_true]

theorem cover_append (a : ℕ → ℕ) (Hm Q : ℕ) (l1 l2 : List Blk) : ∀ p : ℕ,
    Cover a Hm Q p (l1 ++ l2) ↔ Cover a Hm Q p l1 ∧ Cover a Hm Q (p + blen l1) l2 := by
  induction l1 with
  | nil => intro p; simp [Cover, blen]
  | cons b l ih =>
    intro p
    rw [List.cons_append, cover_cons, ih, cover_cons a Hm Q p b l]
    simp only [blen, show p + (b.len + blen l) = p + b.len + blen l by omega, and_assoc]

theorem cover_shift (a : ℕ → ℕ) (Hm Q r : ℕ) (bs : List Blk) : ∀ p : ℕ,
    Cover (fun j => a (r + j)) Hm Q p bs ↔ Cover a Hm Q (r + p) bs := by
  induction bs with
  | nil => intro p; simp [Cover]
  | cons b bs ih =>
    intro p
    simp only [Cover]
    rw [ih, show r + (p + b.len) = r + p + b.len by omega]
    simp only [← add_assoc]

theorem cover_per {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) (Hm Q : ℕ) (bs : List Blk) :
    ∀ p : ℕ, Cover a Hm Q p bs → Cover a Hm Q (p + u) bs := by
  induction bs with
  | nil => intro p _; trivial
  | cons b bs ih =>
    intro p hc
    simp only [Cover] at hc ⊢
    obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := hc
    refine ⟨⟨h1, h2, h3, fun j hj => ?_⟩, ?_⟩
    · rw [show p + u + j = (p + j) + u by omega, show p + j + u + b.h = (p + j + b.h) + u by omega,
        hpa, hpa]
      exact h4 j hj
    · rw [show p + u + b.len = (p + b.len) + u by omega]
      exact ih _ h5

/-- The block containing position `i`. -/
theorem exists_blk (bs : List Blk) : ∀ p i : ℕ, p ≤ i → i < p + blen bs →
    ∃ l1 b l2, bs = l1 ++ b :: l2 ∧ p + blen l1 ≤ i ∧ i < p + blen l1 + b.len := by
  induction bs with
  | nil => intro p i h1 h2; simp only [blen] at h2; omega
  | cons b bs ih =>
    intro p i h1 h2
    by_cases hb : i < p + b.len
    · exact ⟨[], b, bs, rfl, by simp only [blen]; omega, by simp only [blen]; omega⟩
    · obtain ⟨l1, c, l2, e, h3, h4⟩ := ih (p + b.len) i (by omega) (by simp only [blen] at h2; omega)
      refine ⟨b :: l1, c, l2, by rw [e]; rfl, ?_, ?_⟩ <;> simp only [blen] <;> omega

/-- Cutting a block at an inner position `δ`. -/
theorem blk_split {a : ℕ → ℕ} {Hm Q q : ℕ} {b : Blk} (hb : Cover a Hm Q q [b]) {δ : ℕ}
    (h0 : 0 < δ) (h1 : δ < b.len) :
    ∃ b1 b2 : Blk, Cover a Hm Q q [b1] ∧ Cover a Hm Q (q + δ) [b2] ∧ b1.len = δ ∧
      b2.len = b.len - δ := by
  simp only [Cover, and_true] at hb
  obtain ⟨hh1, hh2, hg, hag⟩ := hb
  unfold Blk.len at h1
  by_cases hd : δ ≤ b.L
  · refine ⟨⟨δ - 1, 0, b.h⟩, ⟨b.L - δ, b.g, b.h⟩, ?_, ?_, ?_, ?_⟩
    · simp only [Cover, and_true]
      exact ⟨hh1, hh2, Nat.zero_le _, fun j hj => hag j (by omega)⟩
    · simp only [Cover, and_true]
      refine ⟨hh1, hh2, hg, fun j hj => ?_⟩
      rw [show q + δ + j = q + (δ + j) by omega]
      exact hag _ (by omega)
    · simp only [Blk.len]; omega
    · simp only [Blk.len]; omega
  · refine ⟨⟨b.L, δ - b.L - 1, b.h⟩, ⟨0, b.L + b.g - δ, b.h⟩, ?_, ?_, ?_, ?_⟩
    · simp only [Cover, and_true]
      exact ⟨hh1, hh2, by omega, fun j hj => hag j hj⟩
    · simp only [Cover, and_true]
      exact ⟨hh1, hh2, by omega, fun j hj => by omega⟩
    · simp only [Blk.len]; omega
    · simp only [Blk.len]; omega

/-- **Rotation.** A cover of a `u`-periodic word from position `0` gives a cover from any
position `i < u` with at most one more block. -/
theorem cover_rotate {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) {Hm Q : ℕ}
    {bs : List Blk} (hc : Cover a Hm Q 0 bs) (hl : blen bs = u) {i : ℕ} (hi : i < u) :
    ∃ bs' : List Blk, Cover a Hm Q i bs' ∧ blen bs' = u ∧ bs'.length ≤ bs.length + 1 := by
  obtain ⟨l1, b, l2, e, h1, h2⟩ := exists_blk bs 0 i (Nat.zero_le _) (by omega)
  subst e
  rw [zero_add] at h1 h2
  rw [cover_append, zero_add] at hc
  obtain ⟨c1, c2⟩ := hc
  rw [cover_cons] at c2
  obtain ⟨cb, cl2⟩ := c2
  have hlen : blen l1 + (b.len + blen l2) = u := by
    rw [blen_append] at hl; simpa [blen] using hl
  have cl1 : Cover a Hm Q (0 + u) l1 := cover_per hpa Hm Q l1 0 c1
  rw [zero_add] at cl1
  set q := blen l1 with hq
  rcases Nat.eq_zero_or_pos (i - q) with hδ | hδ
  · have hiq : i = q := by omega
    refine ⟨b :: l2 ++ l1, ?_, ?_, ?_⟩
    · refine (cover_append a Hm Q _ _ i).mpr ⟨?_, ?_⟩
      · rw [cover_cons, hiq]; exact ⟨cb, cl2⟩
      · rw [show i + blen (b :: l2) = u by simp only [blen]; omega]; exact cl1
    · rw [blen_append]; simp only [blen]; omega
    · simp only [List.length_append, List.length_cons]; omega
  · obtain ⟨b1, b2, cb1, cb2, e1, e2⟩ := blk_split cb hδ (by omega)
    rw [show q + (i - q) = i by omega] at cb2
    refine ⟨b2 :: l2 ++ l1 ++ [b1], ?_, ?_, ?_⟩
    · refine (cover_append a Hm Q _ _ i).mpr ⟨(cover_append a Hm Q _ _ i).mpr ⟨?_, ?_⟩, ?_⟩
      · rw [cover_cons]
        refine ⟨cb2, ?_⟩
        rw [show i + b2.len = q + b.len by omega]; exact cl2
      · rw [show i + blen (b2 :: l2) = u by simp only [blen]; omega]; exact cl1
      · rw [show i + blen (b2 :: l2 ++ l1) = q + u by rw [blen_append]; simp only [blen]; omega]
        exact cover_per hpa Hm Q [b1] q cb1
    · rw [blen_append, blen_append]; simp only [blen]; omega
    · simp only [List.length_append, List.length_cons, List.length_nil]; omega

variable {x a : ℕ → ℕ} {u : ℕ}

/-- A gap of `g` letters raises the potential by at most `g (α − 1) log 2`. -/
theorem SHyp.phi_gap (H : SHyp x a u) (Hm p g : ℕ) :
    phi x a u Hm (p + g) ≤ phi x a u Hm p + g * ((alpha - 1) * Real.log 2) := by
  unfold phi
  rw [hgt_add a p g]
  have hS : (g : ℝ) ≤ ((∑ j ∈ range g, a (p + j) : ℕ) : ℝ) := by
    have : g ≤ ∑ j ∈ range g, a (p + j) := by
      calc g = ∑ j ∈ range g, 1 := by simp
        _ ≤ _ := sum_le_sum (fun j _ => H.a_pos (p + j))
    exact_mod_cast this
  have hl2 := log_two_pos'
  have e : (g : ℝ) * Real.log 3 = g * (alpha * Real.log 2) := by rw [alpha_mul]
  have := mul_le_mul_of_nonneg_right hS hl2.le
  nlinarith

/-- **One block.** -/
theorem SHyp.block_step (H : SHyp x a u) {Hm Q : ℕ} (hHu : Hm < u) {p : ℕ} {b : Blk}
    (hc : Cover a Hm Q p [b]) (hpu : p + b.len ≤ u) :
    (b.len : ℝ) * Real.log 2 < phi x a u Hm p + Q * Real.log 2 ∧
      phi x a u Hm (p + b.len) + Q * Real.log 2 ≤ alpha * (phi x a u Hm p + Q * Real.log 2) := by
  simp only [Cover, and_true] at hc
  obtain ⟨hh1, hh2, hg, hag⟩ := hc
  unfold Blk.len at hpu ⊢
  obtain ⟨s1, s2⟩ := H.segment (h := b.h) (Hm := Hm) hh1 (by omega) hh2 (p := p) (L := b.L)
    (by omega) hag
  have hgap := H.phi_gap Hm (p + b.L + 1) b.g
  have hgQ : (b.g : ℝ) ≤ Q := by exact_mod_cast hg
  have hα1 := one_le_alpha
  have hl2 := log_two_pos'
  have k1 := mul_le_mul_of_nonneg_right hgQ hl2.le
  have k2 := mul_le_mul_of_nonneg_right hgQ (show 0 ≤ (alpha - 1) * Real.log 2 by nlinarith)
  push_cast
  rw [show p + (b.L + 1 + b.g) = p + b.L + 1 + b.g by omega]
  constructor
  · linarith
  · linarith

/-- **The invariant along a cover.** -/
theorem SHyp.cover_inv (H : SHyp x a u) {Hm Q : ℕ} (hHu : Hm < u) (bs : List Blk) :
    ∀ p t : ℕ, Cover a Hm Q p bs → p + blen bs ≤ u →
      phi x a u Hm p + Q * Real.log 2 ≤ alpha ^ t * (phi x a u Hm 0 + Q * Real.log 2) →
      (p : ℝ) * Real.log 2 ≤ (phi x a u Hm 0 + Q * Real.log 2) * G t →
      ((p + blen bs : ℕ) : ℝ) * Real.log 2 ≤
        (phi x a u Hm 0 + Q * Real.log 2) * G (t + bs.length) := by
  induction bs with
  | nil => intro p t _ _ _ h2; simpa [blen] using h2
  | cons b bs ih =>
    intro p t hc hpu h1 h2
    rw [cover_cons] at hc
    obtain ⟨hb, hc2⟩ := hc
    simp only [blen] at hpu
    obtain ⟨s1, s2⟩ := H.block_step hHu hb (by omega)
    have hα0 : 0 ≤ alpha := le_trans zero_le_one one_le_alpha
    have n1 : phi x a u Hm (p + b.len) + Q * Real.log 2 ≤
        alpha ^ (t + 1) * (phi x a u Hm 0 + Q * Real.log 2) := by
      calc _ ≤ alpha * (phi x a u Hm p + Q * Real.log 2) := s2
        _ ≤ alpha * (alpha ^ t * (phi x a u Hm 0 + Q * Real.log 2)) :=
          mul_le_mul_of_nonneg_left h1 hα0
        _ = _ := by ring
    have hG : G (t + 1) = G t + alpha ^ t := by unfold G; rw [sum_range_succ]
    have n2 : ((p + b.len : ℕ) : ℝ) * Real.log 2 ≤
        (phi x a u Hm 0 + Q * Real.log 2) * G (t + 1) := by
      rw [hG]; push_cast; nlinarith
    have := ih (p + b.len) (t + 1) hc2 (by omega) n1 n2
    rw [show p + blen (b :: bs) = p + b.len + blen bs by simp only [blen]; omega,
      show t + (b :: bs).length = t + 1 + bs.length by simp only [List.length_cons]; omega]
    exact this

/-- **Block theorem (min frame).** A cover of the exponent word from the minimum by `m` blocks,
shifts in `[1, Hm]`, `Hm < u`, gaps `≤ Q`, has `u log 2 ≤ (φ_0 + Q log 2) · G m`. -/
theorem SHyp.cover (H : SHyp x a u) {Hm Q : ℕ} (hHu : Hm < u) {bs : List Blk}
    (hc : Cover a Hm Q 0 bs) (hl : blen bs = u) :
    (u : ℝ) * Real.log 2 ≤ (phi x a u Hm 0 + Q * Real.log 2) * G bs.length := by
  have := H.cover_inv hHu bs 0 0 hc (by omega) (by simp) (by simp [G])
  simpa [hl] using this

end Cycles.Shift
