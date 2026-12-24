import Cycles.BlockACore

/-!
# The unified block theorem (T0033): height-controlled shifts and descent-free gaps

The block theorem of `BlockACore` used shifts `h ≤ Hm` only through the size bound
`x_{p+h} τ_p ≤ x_0 E² (3/2)^h`. In fact only the *height* of the copy matters:
`x_{p+h} τ_p = x_{p+h} τ_{p+h} · e^{h_{p+h} − h_p} ≤ x_0 E² e^{h_{p+h} − h_p}`. So a stretch may agree
with a copy arbitrarily far away (`h < u`), provided the copy is at most `Dn` bits higher:
`HtOK a Dn p h : 3^h ≤ 2^{a_p + ⋯ + a_{p+h−1} + Dn}`. Moreover letters `≥ 2` lower the height
(`log 3 − 2 log 2 < 0`), so a gap may contain any number of them; only its letters `1` count.

A block (`Blk`, as in `BlockACore`) is now: a stretch of `L` letters agreeing with the shift `h`
(`1 ≤ h < u`, `HtOK`, needed only when `L > 0`), one arbitrary letter, and a gap of `g` letters with
at most `Q` letters equal to `1`. With `ψ_p = log (2 x_0 E² 2^{Dn}) + h_p + Q log 2`:

**Theorem (`SHyp.coverU`).** For a cover from the minimum by `m` blocks, the number of letters `1`
satisfies `#ones · log 2 ≤ ψ_0 · Σ_{j<m} α^j`, and `(2 − α) u log 2 ≤ #ones · log 2 + Λ`
(`SHyp.ones_bound`).

This contains the classes of T0019 (`a^p b^q`), T0029–T0031 (short shifts: `HtOK` with `Dn = H`,
`cover_toU`), T0022 (runs of `1`: stretch `1^{r−1}`, shift `1`, gap = descents) and near-squares
`S T S U` (shifts `|ST|`, `|SU|`, arbitrary).
-/

namespace Cycles.Shift

open Finset Cycles.RunsOne

/-- Letters `1` among the `g` letters from `p`. -/
def onesc (a : ℕ → ℕ) (p g : ℕ) : ℕ := ((range g).filter (fun j => a (p + j) = 1)).card

/-- The copy `h` letters further is at most `Dn` bits higher: `3^h ≤ 2^{Σ + Dn}`. -/
def HtOK (a : ℕ → ℕ) (Dn p h : ℕ) : Prop := 3 ^ h ≤ 2 ^ (∑ j ∈ range h, a (p + j) + Dn)

/-- Covers with height-controlled shifts and descent-free gaps. -/
def CoverU (a : ℕ → ℕ) (u Dn Q : ℕ) : ℕ → List Blk → Prop
  | _, [] => True
  | p, b :: bs => ((0 < b.L → 1 ≤ b.h ∧ b.h < u ∧ HtOK a Dn p b.h) ∧
      onesc a (p + b.L + 1) b.g ≤ Q ∧ ∀ j < b.L, a (p + j) = a (p + j + b.h)) ∧
      CoverU a u Dn Q (p + b.len) bs

/-! ### Counting letters `1` -/

theorem onesc_succ (a : ℕ → ℕ) (p g : ℕ) :
    onesc a p (g + 1) = onesc a p g + if a (p + g) = 1 then 1 else 0 := by
  unfold onesc
  rw [Finset.range_add_one, filter_insert]
  split_ifs with h
  · rw [card_insert_of_notMem (by simp)]
  · rfl

theorem onesc_add (a : ℕ → ℕ) (p g : ℕ) : ∀ g2, onesc a p (g + g2) = onesc a p g + onesc a (p + g) g2 := by
  intro g2
  induction g2 with
  | zero => simp [onesc]
  | succ g2 ih =>
    rw [← add_assoc, onesc_succ, ih, onesc_succ, show p + (g + g2) = p + g + g2 by omega]; omega

theorem onesc_le (a : ℕ → ℕ) (p g : ℕ) : onesc a p g ≤ g := by
  unfold onesc
  calc _ ≤ (range g).card := card_filter_le _ _
    _ = g := card_range g

theorem onesc_mono (a : ℕ → ℕ) (p : ℕ) {g g' : ℕ} (h : g ≤ g') : onesc a p g ≤ onesc a p g' := by
  have := onesc_add a p g (g' - g)
  rw [show g + (g' - g) = g' by omega] at this
  omega

/-- Letters `≥ 1` that are not `1` are `≥ 2`: `2g ≤ Σ a + #ones`. -/
theorem two_le_sum_add_ones {a : ℕ → ℕ} (ha : ∀ k, 1 ≤ a k) (p : ℕ) : ∀ g,
    2 * g ≤ ∑ j ∈ range g, a (p + j) + onesc a p g := by
  intro g
  induction g with
  | zero => simp
  | succ g ih =>
    rw [sum_range_succ, onesc_succ]
    have := ha (p + g)
    split_ifs with h1 <;> omega

/-! ### The height condition -/

theorem sum_shift_one {a : ℕ → ℕ} {q h : ℕ} (he : a q = a (q + h)) :
    ∑ j ∈ range h, a (q + 1 + j) = ∑ j ∈ range h, a (q + j) := by
  have e1 := sum_range_succ' (fun j => a (q + j)) h
  have e2 := sum_range_succ (fun j => a (q + j)) h
  simp only [add_zero] at e1
  have e3 : ∑ j ∈ range h, a (q + (j + 1)) = ∑ j ∈ range h, a (q + 1 + j) :=
    sum_congr rfl (fun j _ => by rw [show q + (j + 1) = q + 1 + j by omega])
  rw [e3] at e1
  omega

/-- Along a stretch the height condition does not change. -/
theorem htOK_along {a : ℕ → ℕ} {q h L : ℕ} (hag : ∀ j < L, a (q + j) = a (q + j + h)) :
    ∀ δ ≤ L, ∑ j ∈ range h, a (q + δ + j) = ∑ j ∈ range h, a (q + j) := by
  intro δ
  induction δ with
  | zero => intro _; simp
  | succ δ ih =>
    intro hδ
    rw [← ih (by omega), show q + (δ + 1) = q + δ + 1 by omega]
    exact sum_shift_one (hag δ (by omega))

theorem sum_per {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) (p h : ℕ) :
    ∑ j ∈ range h, a (p + u + j) = ∑ j ∈ range h, a (p + j) :=
  sum_congr rfl (fun j _ => by rw [show p + u + j = (p + j) + u by omega, hpa])

theorem onesc_per {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) (p g : ℕ) :
    onesc a (p + u) g = onesc a p g := by
  unfold onesc
  congr 1
  apply filter_congr
  intro j _
  rw [show p + u + j = (p + j) + u by omega, hpa]

/-! ### Covers: algebra, shifting, rotation -/

theorem coverU_cons (a : ℕ → ℕ) (u Dn Q p : ℕ) (b : Blk) (bs : List Blk) :
    CoverU a u Dn Q p (b :: bs) ↔ CoverU a u Dn Q p [b] ∧ CoverU a u Dn Q (p + b.len) bs := by
  simp only [CoverU, and_true]

theorem coverU_append (a : ℕ → ℕ) (u Dn Q : ℕ) (l1 l2 : List Blk) : ∀ p : ℕ,
    CoverU a u Dn Q p (l1 ++ l2) ↔ CoverU a u Dn Q p l1 ∧ CoverU a u Dn Q (p + blen l1) l2 := by
  induction l1 with
  | nil => intro p; simp [CoverU, blen]
  | cons b l ih =>
    intro p
    rw [List.cons_append, coverU_cons, ih, coverU_cons a u Dn Q p b l]
    simp only [blen, show p + (b.len + blen l) = p + b.len + blen l by omega, and_assoc]

theorem coverU_shift (a : ℕ → ℕ) (u Dn Q r : ℕ) (bs : List Blk) : ∀ p : ℕ,
    CoverU (fun j => a (r + j)) u Dn Q p bs ↔ CoverU a u Dn Q (r + p) bs := by
  induction bs with
  | nil => intro p; simp [CoverU]
  | cons b bs ih =>
    intro p
    simp only [CoverU, HtOK, onesc]
    rw [ih, show r + (p + b.len) = r + p + b.len by omega]
    simp only [← add_assoc]

theorem coverU_per {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) (Dn Q : ℕ) (bs : List Blk) :
    ∀ p : ℕ, CoverU a u Dn Q p bs → CoverU a u Dn Q (p + u) bs := by
  induction bs with
  | nil => intro p _; trivial
  | cons b bs ih =>
    intro p hc
    simp only [CoverU] at hc ⊢
    obtain ⟨⟨h1, h3, h4⟩, h5⟩ := hc
    refine ⟨⟨fun hL => ?_, ?_, fun j hj => ?_⟩, ?_⟩
    · obtain ⟨g1, g2, g3⟩ := h1 hL
      refine ⟨g1, g2, ?_⟩
      unfold HtOK at g3 ⊢
      rwa [sum_per hpa]
    · rw [show p + u + b.L + 1 = (p + b.L + 1) + u by omega, onesc_per hpa]; exact h3
    · rw [show p + u + j = (p + j) + u by omega, show p + j + u + b.h = (p + j + b.h) + u by omega,
        hpa, hpa]
      exact h4 j hj
    · rw [show p + u + b.len = (p + b.len) + u by omega]
      exact ih _ h5

/-- Cutting a block at an inner position `δ`. -/
theorem blkU_split {a : ℕ → ℕ} {u Dn Q q : ℕ} {b : Blk} (hb : CoverU a u Dn Q q [b]) {δ : ℕ}
    (h0 : 0 < δ) (h1 : δ < b.len) :
    ∃ b1 b2 : Blk, CoverU a u Dn Q q [b1] ∧ CoverU a u Dn Q (q + δ) [b2] ∧ b1.len = δ ∧
      b2.len = b.len - δ := by
  simp only [CoverU, and_true] at hb
  obtain ⟨hsh, hg, hag⟩ := hb
  unfold Blk.len at h1
  by_cases hd : δ ≤ b.L
  · refine ⟨⟨δ - 1, 0, b.h⟩, ⟨b.L - δ, b.g, b.h⟩, ?_, ?_, ?_, ?_⟩
    · simp only [CoverU, and_true]
      refine ⟨fun _ => hsh (by omega), by simp [onesc], fun j hj => hag j (by omega)⟩
    · simp only [CoverU, and_true]
      refine ⟨fun hL => ?_, ?_, fun j hj => ?_⟩
      · obtain ⟨g1, g2, g3⟩ := hsh (by omega)
        refine ⟨g1, g2, ?_⟩
        unfold HtOK at g3 ⊢
        rwa [htOK_along hag δ hd]
      · rw [show q + δ + (b.L - δ) + 1 = q + b.L + 1 by omega]; exact hg
      · rw [show q + δ + j = q + (δ + j) by omega]
        exact hag _ (by omega)
    · simp only [Blk.len]; omega
    · simp only [Blk.len]; omega
  · refine ⟨⟨b.L, δ - b.L - 1, b.h⟩, ⟨0, b.L + b.g - δ, b.h⟩, ?_, ?_, ?_, ?_⟩
    · simp only [CoverU, and_true]
      exact ⟨hsh, le_trans (onesc_mono a _ (by omega)) hg, fun j hj => hag j hj⟩
    · simp only [CoverU, and_true]
      refine ⟨fun hL => by omega, ?_, fun j hj => by omega⟩
      have e := onesc_add a (q + b.L + 1) (δ - b.L) (b.L + b.g - δ)
      rw [show δ - b.L + (b.L + b.g - δ) = b.g by omega,
        show q + b.L + 1 + (δ - b.L) = q + δ + 0 + 1 by omega] at e
      omega
    · simp only [Blk.len]; omega
    · simp only [Blk.len]; omega

/-- **Rotation.** -/
theorem coverU_rotate {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) {Dn Q : ℕ}
    {bs : List Blk} (hc : CoverU a u Dn Q 0 bs) (hl : blen bs = u) {i : ℕ} (hi : i < u) :
    ∃ bs' : List Blk, CoverU a u Dn Q i bs' ∧ blen bs' = u ∧ bs'.length ≤ bs.length + 1 := by
  obtain ⟨l1, b, l2, e, h1, h2⟩ := exists_blk bs 0 i (Nat.zero_le _) (by omega)
  subst e
  rw [zero_add] at h1 h2
  rw [coverU_append, zero_add] at hc
  obtain ⟨c1, c2⟩ := hc
  rw [coverU_cons] at c2
  obtain ⟨cb, cl2⟩ := c2
  have hlen : blen l1 + (b.len + blen l2) = u := by
    rw [blen_append] at hl; simpa [blen] using hl
  have cl1 : CoverU a u Dn Q (0 + u) l1 := coverU_per hpa Dn Q l1 0 c1
  rw [zero_add] at cl1
  set q := blen l1 with hq
  rcases Nat.eq_zero_or_pos (i - q) with hδ | hδ
  · have hiq : i = q := by omega
    refine ⟨b :: l2 ++ l1, ?_, ?_, ?_⟩
    · refine (coverU_append a u Dn Q _ _ i).mpr ⟨?_, ?_⟩
      · rw [coverU_cons, hiq]; exact ⟨cb, cl2⟩
      · rw [show i + blen (b :: l2) = u by simp only [blen]; omega]; exact cl1
    · rw [blen_append]; simp only [blen]; omega
    · simp only [List.length_append, List.length_cons]; omega
  · obtain ⟨b1, b2, cb1, cb2, e1, e2⟩ := blkU_split cb hδ (by omega)
    rw [show q + (i - q) = i by omega] at cb2
    refine ⟨b2 :: l2 ++ l1 ++ [b1], ?_, ?_, ?_⟩
    · refine (coverU_append a u Dn Q _ _ i).mpr ⟨(coverU_append a u Dn Q _ _ i).mpr ⟨?_, ?_⟩, ?_⟩
      · rw [coverU_cons]
        refine ⟨cb2, ?_⟩
        rw [show i + b2.len = q + b.len by omega]; exact cl2
      · rw [show i + blen (b2 :: l2) = u by simp only [blen]; omega]; exact cl1
      · rw [show i + blen (b2 :: l2 ++ l1) = q + u by rw [blen_append]; simp only [blen]; omega]
        exact coverU_per hpa Dn Q [b1] q cb1
    · rw [blen_append, blen_append]; simp only [blen]; omega
    · simp only [List.length_append, List.length_cons, List.length_nil]; omega

/-- Moving a cover by a period, in both directions. -/
theorem coverU_per_iff {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) (Dn Q : ℕ) (bs : List Blk)
    (p : ℕ) : CoverU a u Dn Q (p + u) bs ↔ CoverU a u Dn Q p bs := by
  have e1 := coverU_shift a u Dn Q (p + u) bs 0
  have e2 := coverU_shift a u Dn Q p bs 0
  have hf : (fun j => a (p + u + j)) = (fun j => a (p + j)) := by
    funext j; rw [show p + u + j = (p + j) + u by omega, hpa]
  rw [hf, add_zero] at e1
  rw [add_zero] at e2
  rw [← e1, e2]

theorem coverU_mod {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) (Dn Q : ℕ) (bs : List Blk)
    (q : ℕ) (hc : CoverU a u Dn Q q bs) : CoverU a u Dn Q (q % u) bs := by
  have key : ∀ k r, CoverU a u Dn Q (r + u * k) bs → CoverU a u Dn Q r bs := by
    intro k
    induction k with
    | zero => intro r h; simpa using h
    | succ k ih =>
      intro r h
      apply ih
      rw [← coverU_per_iff hpa]
      rw [show r + u * k + u = r + u * (k + 1) by ring]; exact h
  apply key (q / u)
  rw [Nat.mod_add_div]; exact hc

/-- **Rotation from any start.** -/
theorem coverU_rotate' {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) {Dn Q : ℕ}
    {bs : List Blk} {q : ℕ} (hc : CoverU a u Dn Q q bs) (hl : blen bs = u) {i : ℕ} (hi : i < u) :
    ∃ bs' : List Blk, CoverU a u Dn Q i bs' ∧ blen bs' = u ∧ bs'.length ≤ bs.length + 1 := by
  have hu : 0 < u := by omega
  set r := q % u with hr
  have hru : r < u := Nat.mod_lt _ hu
  have h1 : CoverU a u Dn Q r bs := coverU_mod hpa Dn Q bs q hc
  have h2 : CoverU (fun j => a (r + j)) u Dn Q 0 bs :=
    (coverU_shift a u Dn Q r bs 0).mpr (by simpa using h1)
  have hpa' : ∀ j, (fun j => a (r + j)) (j + u) = (fun j => a (r + j)) j := by
    intro j; simp only; rw [show r + (j + u) = (r + j) + u by omega, hpa]
  set i' := (i + u - r) % u
  obtain ⟨bs', c', l', n'⟩ := coverU_rotate hpa' h2 hl (Nat.mod_lt _ hu)
  have h3 : CoverU a u Dn Q (r + i') bs' := (coverU_shift a u Dn Q r bs' i').mp c'
  have h4 := coverU_mod hpa Dn Q bs' _ h3
  have e : (r + i') % u = i := by
    rcases le_or_gt r i with hri | hri
    · have : i' = i - r := by
        show (i + u - r) % u = i - r
        rw [show i + u - r = (i - r) + u by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
      rw [this, show r + (i - r) = i by omega, Nat.mod_eq_of_lt hi]
    · have : i' = i + u - r := Nat.mod_eq_of_lt (by omega)
      rw [this, show r + (i + u - r) = i + u by omega, Nat.add_mod_right, Nat.mod_eq_of_lt hi]
  rw [e] at h4
  exact ⟨bs', h4, l', n'⟩

/-- Letters `1` over a full period do not depend on the start. -/
theorem onesc_full {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) (p : ℕ) :
    ∀ h, onesc a (p + h) u = onesc a p u := by
  intro h
  induction h with
  | zero => rfl
  | succ h ih =>
    rw [show p + (h + 1) = p + h + 1 by omega, ← ih]
    have e1 := onesc_add a (p + h) 1 u
    have e2 := onesc_succ a (p + h) u
    have e3 := onesc_succ a (p + h) 0
    have e0 : onesc a (p + h) 0 = 0 := by simp [onesc]
    rw [hpa] at e2
    simp only [e0, add_zero, zero_add] at e3
    rw [show 1 + u = u + 1 by omega] at e1
    omega

theorem onesc_congr {a : ℕ → ℕ} {p q L : ℕ} (hag : ∀ j < L, a (p + j) = a (q + j)) :
    onesc a p L = onesc a q L := by
  unfold onesc
  congr 1
  apply filter_congr
  intro j hj
  rw [hag j (mem_range.mp hj)]

/-- **A cycle has `3^u < 2^{a_P + ⋯ + a_{P+u−1}}`** (from any start `P`). -/
theorem cyc_three_pow_lt {x a : ℕ → ℕ} {u : ℕ} (hu : 0 < u)
    (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1)) (hper : ∀ k, x (k + u) = x k)
    (hpos : ∀ k, 0 < x k) (P : ℕ) : 3 ^ u < 2 ^ (∑ j ∈ range u, a (P + j)) := by
  set X := ∏ j ∈ range u, x (P + j) with hX
  have hX0 : 0 < X := prod_pos (fun j _ => hpos _)
  have hY : ∏ j ∈ range u, x (P + j + 1) = X := by
    have e1 := prod_range_succ' (fun j => x (P + j)) u
    have e2 := prod_range_succ (fun j => x (P + j)) u
    rw [hper] at e2
    simp only [add_zero] at e1
    have e3 : ∏ j ∈ range u, x (P + (j + 1)) = ∏ j ∈ range u, x (P + j + 1) :=
      prod_congr rfl (fun j _ => by rw [← add_assoc])
    rw [e3] at e1
    rw [← hX] at e2
    have : (∏ j ∈ range u, x (P + j + 1)) * x P = X * x P := e1.symm.trans e2
    exact Nat.eq_of_mul_eq_mul_right (hpos P) this
  have hprod : ∏ j ∈ range u, (3 * x (P + j) + 1) = 2 ^ (∑ j ∈ range u, a (P + j)) * X := by
    rw [prod_congr rfl (fun j _ => hrec (P + j)), prod_mul_distrib, prod_pow_eq_pow_sum, hY]
  have hlt : ∏ j ∈ range u, (3 * x (P + j)) < ∏ j ∈ range u, (3 * x (P + j) + 1) :=
    prod_lt_prod_of_nonempty₀ (fun j _ => by have := hpos (P + j); omega) (fun j _ => by omega)
      (nonempty_range_iff.mpr (by omega))
  rw [prod_mul_distrib, prod_const, card_range, hprod] at hlt
  rw [← hX] at hlt
  exact lt_of_mul_lt_mul_right hlt (Nat.zero_le X)

/-- Short shifts with the sharp drift: if `3^H ≤ 2^{H + Dn}`, every shift `h ≤ H` has drift `≤ Dn`. -/
theorem cover_toU' {a : ℕ → ℕ} (ha : ∀ k, 1 ≤ a k) {u Hm Q Dn : ℕ} (hHu : Hm < u)
    (hD : 3 ^ Hm ≤ 2 ^ (Hm + Dn)) (bs : List Blk) :
    ∀ p, Cover a Hm Q p bs → CoverU a u Dn Q p bs := by
  induction bs with
  | nil => intro p _; trivial
  | cons b bs ih =>
    intro p hc
    simp only [Cover] at hc
    simp only [CoverU]
    obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := hc
    refine ⟨⟨fun _ => ⟨h1, by omega, ?_⟩, le_trans (onesc_le a _ _) h3, h4⟩, ih _ h5⟩
    unfold HtOK
    have hS : b.h ≤ ∑ j ∈ range b.h, a (p + j) := by
      calc b.h = ∑ j ∈ range b.h, 1 := by simp
        _ ≤ _ := sum_le_sum (fun j _ => ha (p + j))
    -- `3^h · 3^{H−h} ≤ 2^{h+Dn} · 2^{H−h} ≤ 2^{h+Dn} · 3^{H−h}`
    have k1 : 3 ^ b.h * 3 ^ (Hm - b.h) ≤ 2 ^ (b.h + Dn) * 3 ^ (Hm - b.h) := by
      rw [← pow_add, show b.h + (Hm - b.h) = Hm by omega]
      calc 3 ^ Hm ≤ 2 ^ (Hm + Dn) := hD
        _ = 2 ^ (b.h + Dn) * 2 ^ (Hm - b.h) := by rw [← pow_add]; congr 1; omega
        _ ≤ 2 ^ (b.h + Dn) * 3 ^ (Hm - b.h) :=
          Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by norm_num) _)
    have k2 : 3 ^ b.h ≤ 2 ^ (b.h + Dn) := Nat.le_of_mul_le_mul_right k1 (by positivity)
    exact le_trans k2 (Nat.pow_le_pow_right (by norm_num) (by omega))

/-- Short shifts are height-controlled: a cover of `BlockACore` is a `CoverU` with `Dn = Hm`. -/
theorem cover_toU {a : ℕ → ℕ} (ha : ∀ k, 1 ≤ a k) {u Hm Q : ℕ} (hHu : Hm < u) (bs : List Blk) :
    ∀ p, Cover a Hm Q p bs → CoverU a u Hm Q p bs := by
  induction bs with
  | nil => intro p _; trivial
  | cons b bs ih =>
    intro p hc
    simp only [Cover] at hc
    simp only [CoverU]
    obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := hc
    refine ⟨⟨fun _ => ⟨h1, by omega, ?_⟩, le_trans (onesc_le a _ _) h3, h4⟩, ih _ h5⟩
    -- `3^h ≤ 4^h ≤ 2^{Σ + Hm}`
    unfold HtOK
    have hS : b.h ≤ ∑ j ∈ range b.h, a (p + j) := by
      calc b.h = ∑ j ∈ range b.h, 1 := by simp
        _ ≤ _ := sum_le_sum (fun j _ => ha (p + j))
    calc 3 ^ b.h ≤ 4 ^ b.h := Nat.pow_le_pow_left (by norm_num) _
      _ = 2 ^ (b.h + b.h) := by rw [show (4 : ℕ) = 2 ^ 2 by norm_num, ← pow_mul]; ring_nf
      _ ≤ 2 ^ (∑ j ∈ range b.h, a (p + j) + Hm) := Nat.pow_le_pow_right (by norm_num) (by omega)

/-! ### The potential argument -/

variable {x a : ℕ → ℕ} {u : ℕ}

/-- `x_k τ_k ≤ x_0 E²` for `k ≤ 2u`. -/
theorem SHyp.xtau_le2 (H : SHyp x a u) {k : ℕ} (hk : k ≤ u + u) :
    (x k : ℝ) * tau a k ≤ x 0 * tau a u ^ 2 := by
  have Hy := H.hyp
  have hE := Hy.one_le_E
  have hx0 : (0 : ℝ) ≤ x 0 := by positivity
  have hτu := tau_pos a u
  rcases le_or_gt k u with h1 | h1
  · have := Hy.xtau_le h1
    have : (x 0 : ℝ) * tau a u * 1 ≤ x 0 * tau a u * tau a u :=
      mul_le_mul_of_nonneg_left hE (by positivity)
    nlinarith
  · set j := k - u
    have hj : j ≤ u := by omega
    have hxe : x k = x j := by rw [show k = j + u by omega, H.per]
    have hτ : tau a k = tau a j * tau a u := by rw [show k = j + u by omega, H.tau_add_u]
    rw [hxe, hτ]
    have := Hy.xtau_le hj
    have := mul_le_mul_of_nonneg_right this hτu.le
    nlinarith

/-- `K = x_0 E² 2^{Dn}`. -/
noncomputable def KU (x a : ℕ → ℕ) (u Dn : ℕ) : ℝ := (x 0 : ℝ) * tau a u ^ 2 * 2 ^ Dn

/-- The potential `φ_p = log K + h_p + log 2`. -/
noncomputable def phiU (x a : ℕ → ℕ) (u Dn p : ℕ) : ℝ := Real.log (KU x a u Dn) + hgt a p + Real.log 2

theorem SHyp.KU_pos (H : SHyp x a u) (Dn : ℕ) : 0 < KU x a u Dn := by
  unfold KU; have := H.hyp.x0_pos; have := tau_pos a u; positivity

theorem SHyp.log_KU (H : SHyp x a u) (Dn : ℕ) :
    Real.log (KU x a u Dn) = Real.log (x 0) + 2 * Real.log (tau a u) + Dn * Real.log 2 := by
  have := H.hyp.x0_pos; have := tau_pos a u
  unfold KU
  rw [Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_pow, Real.log_pow]
  push_cast; ring

/-- `log x_k ≤ log (x_0 E²) + h_k` for `k ≤ 2u`. -/
theorem SHyp.log_x_le (H : SHyp x a u) {k : ℕ} (hk : k ≤ u + u) :
    Real.log (x k) ≤ Real.log (x 0) + 2 * Real.log (tau a u) + hgt a k := by
  have h1 := H.xtau_le2 hk
  have hxk : (0 : ℝ) < x k := by exact_mod_cast H.x_pos k
  have := H.hyp.x0_pos; have := tau_pos a u; have := tau_pos a k
  have h2 := Real.log_le_log (by positivity) h1
  rw [Real.log_mul hxk.ne' (tau_pos a k).ne', Real.log_mul (by positivity) (by positivity),
    Real.log_pow] at h2
  unfold hgt; push_cast at h2; linarith

/-- `log K + h_p > 0` for `p ≤ u`. -/
theorem SHyp.logKU_hgt_pos (H : SHyp x a u) (Dn : ℕ) {p : ℕ} (hp : p ≤ u) :
    0 < Real.log (KU x a u Dn) + hgt a p := by
  have Hy := H.hyp
  have hτ := Hy.tau_le hp
  have hE := Hy.one_le_E
  have hlogτ : Real.log (tau a p) ≤ Real.log (tau a u) := Real.log_le_log (tau_pos a p) hτ
  have hlogE : 0 ≤ Real.log (tau a u) := Real.log_nonneg hE
  have hx0 : 0 < Real.log (x 0) := Real.log_pos (by exact_mod_cast H.big)
  have hD : (0 : ℝ) ≤ Dn * Real.log 2 := by have := log_two_pos'; positivity
  rw [H.log_KU]; unfold hgt; linarith

/-- **The letter sum of a stretch**: `(a_p + ⋯ + a_{p+L−1}) log 2 < log K + h_p`. -/
theorem SHyp.segU_sum (H : SHyp x a u) (Dn : ℕ) {p L h : ℕ} (hp : p ≤ u)
    (hsh : 0 < L → 1 ≤ h ∧ h < u ∧ HtOK a Dn p h)
    (hag : ∀ j < L, a (p + j) = a (p + j + h)) :
    ((∑ j ∈ range L, a (p + j) : ℕ) : ℝ) * Real.log 2 < Real.log (KU x a u Dn) + hgt a p := by
  set S := ∑ j ∈ range L, a (p + j) with hS
  have hl2 := log_two_pos'
  rcases Nat.eq_zero_or_pos L with hL | hL
  · have : S = 0 := by rw [hS, hL]; simp
    rw [this]; push_cast; rw [zero_mul]; exact H.logKU_hgt_pos Dn hp
  · obtain ⟨hh1, hhu, hht⟩ := hsh hL
    have hlt := H.two_pow_lt (by omega) hhu p L hag
    -- `log max ≤ log K + h_p`
    have hxp := H.log_x_le (k := p) (by omega)
    have hxq := H.log_x_le (k := p + h) (by omega)
    have hgq := hgt_add a p h
    have hht' : (h : ℝ) * Real.log 3 ≤ ((∑ j ∈ range h, a (p + j) : ℕ) + Dn) * Real.log 2 := by
      have := (Nat.cast_le (α := ℝ)).mpr hht
      push_cast at this
      have h3 := Real.log_le_log (by positivity) this
      rw [Real.log_pow, Real.log_pow] at h3
      push_cast at h3 ⊢; linarith
    have hlogE : 0 ≤ Real.log (tau a u) := Real.log_nonneg H.hyp.one_le_E
    have hD : (0 : ℝ) ≤ Dn * Real.log 2 := by positivity
    have hm : Real.log (max (x p : ℝ) (x (p + h))) ≤ Real.log (KU x a u Dn) + hgt a p := by
      rw [H.log_KU]
      rcases le_total (x p : ℝ) (x (p + h)) with hle | hle
      · rw [max_eq_right hle]; linarith
      · rw [max_eq_left hle]; linarith
    have hpos : (0 : ℝ) < (2 : ℝ) ^ S := by positivity
    have h4 := Real.log_lt_log hpos hlt
    rw [Real.log_pow] at h4
    linarith

/-- **One segment, height-controlled.** -/
theorem SHyp.segmentU (H : SHyp x a u) (Dn : ℕ) {p L h : ℕ} (hp : p ≤ u)
    (hsh : 0 < L → 1 ≤ h ∧ h < u ∧ HtOK a Dn p h)
    (hag : ∀ j < L, a (p + j) = a (p + j + h)) :
    ((L : ℝ) + 1) * Real.log 2 < phiU x a u Dn p ∧
      phiU x a u Dn (p + L + 1) ≤ alpha * phiU x a u Dn p := by
  set S := ∑ j ∈ range L, a (p + j) with hS
  have hl2 := log_two_pos'
  -- `S log 2 < log K + h_p`
  have h2 : (S : ℝ) * Real.log 2 < Real.log (KU x a u Dn) + hgt a p := by
    rcases Nat.eq_zero_or_pos L with hL | hL
    · have : S = 0 := by rw [hS, hL]; simp
      rw [this]; push_cast; rw [zero_mul]; exact H.logKU_hgt_pos Dn hp
    · obtain ⟨hh1, hhu, hht⟩ := hsh hL
      have hlt := H.two_pow_lt (by omega) hhu p L hag
      -- `log max ≤ log K + h_p`
      have hxp := H.log_x_le (k := p) (by omega)
      have hxq := H.log_x_le (k := p + h) (by omega)
      have hgq := hgt_add a p h
      have hht' : (h : ℝ) * Real.log 3 ≤ ((∑ j ∈ range h, a (p + j) : ℕ) + Dn) * Real.log 2 := by
        have := (Nat.cast_le (α := ℝ)).mpr hht
        push_cast at this
        have h3 := Real.log_le_log (by positivity) this
        rw [Real.log_pow, Real.log_pow] at h3
        push_cast at h3 ⊢; linarith
      have hlogE : 0 ≤ Real.log (tau a u) := Real.log_nonneg H.hyp.one_le_E
      have hD : (0 : ℝ) ≤ Dn * Real.log 2 := by positivity
      have hm : Real.log (max (x p : ℝ) (x (p + h))) ≤ Real.log (KU x a u Dn) + hgt a p := by
        rw [H.log_KU]
        rcases le_total (x p : ℝ) (x (p + h)) with hle | hle
        · rw [max_eq_right hle]; linarith
        · rw [max_eq_left hle]; linarith
      have hpos : (0 : ℝ) < (2 : ℝ) ^ S := by positivity
      have h4 := Real.log_lt_log hpos hlt
      rw [Real.log_pow] at h4
      linarith
  have hLS : (L : ℝ) ≤ S := by
    have : L ≤ S := by
      calc L = ∑ j ∈ range L, 1 := by simp
        _ ≤ S := sum_le_sum (fun j _ => H.a_pos (p + j))
    exact_mod_cast this
  have hα2 := alpha_mul
  have hα1 := one_le_alpha
  refine ⟨?_, ?_⟩
  · unfold phiU
    nlinarith
  · have hg := hgt_add a p L
    have hg1 := hgt_succ a (p + L)
    have ha1 : (1 : ℝ) ≤ a (p + L) := by exact_mod_cast H.a_pos (p + L)
    unfold phiU
    rw [hg1, hg]
    rw [← hS]
    have h3 : (L : ℝ) * Real.log 2 ≤ Real.log (KU x a u Dn) + hgt a p := by nlinarith
    have h4 : (L : ℝ) * Real.log 2 * (alpha - 1) ≤ (Real.log (KU x a u Dn) + hgt a p) * (alpha - 1) :=
      mul_le_mul_of_nonneg_right h3 (by linarith)
    have h5 : (a (p + L) : ℝ) * Real.log 2 ≥ Real.log 2 := by nlinarith
    nlinarith

/-- A gap raises the potential by at most `#ones · (α − 1) log 2`. -/
theorem SHyp.phiU_gap (H : SHyp x a u) (Dn p g : ℕ) :
    phiU x a u Dn (p + g) ≤ phiU x a u Dn p + onesc a p g * ((alpha - 1) * Real.log 2) := by
  unfold phiU
  rw [hgt_add a p g]
  have h2 := two_le_sum_add_ones H.a_pos p g
  have hS : 2 * (g : ℝ) ≤ ((∑ j ∈ range g, a (p + j) : ℕ) : ℝ) + onesc a p g := by exact_mod_cast h2
  have hog : (onesc a p g : ℝ) ≤ g := by exact_mod_cast onesc_le a p g
  have hl2 := log_two_pos'
  have hα := alpha_mul
  have hα2 : alpha < 2 := by
    have : Real.log 3 < 2 * Real.log 2 := by
      rw [← Real.log_rpow (by norm_num)]
      exact Real.log_lt_log (by norm_num) (by norm_num)
    have := alpha_mul
    nlinarith
  have e : (g : ℝ) * Real.log 3 = g * (alpha * Real.log 2) := by rw [alpha_mul]
  have k1 := mul_le_mul_of_nonneg_right hS hl2.le
  have k2 := mul_le_mul_of_nonneg_right hog (show 0 ≤ (2 - alpha) * Real.log 2 by nlinarith)
  nlinarith

/-- **One block.** -/
theorem SHyp.blockU_step (H : SHyp x a u) {Dn Q : ℕ} {p : ℕ} {b : Blk}
    (hc : CoverU a u Dn Q p [b]) (hpu : p + b.len ≤ u) :
    ((b.L + 1 + Q : ℕ) : ℝ) * Real.log 2 < phiU x a u Dn p + Q * Real.log 2 ∧
      phiU x a u Dn (p + b.len) + Q * Real.log 2 ≤ alpha * (phiU x a u Dn p + Q * Real.log 2) ∧
      onesc a p b.len ≤ b.L + 1 + Q := by
  simp only [CoverU, and_true] at hc
  obtain ⟨hsh, hg, hag⟩ := hc
  unfold Blk.len at hpu ⊢
  obtain ⟨s1, s2⟩ := H.segmentU Dn (p := p) (L := b.L) (h := b.h) (by omega) hsh hag
  have hgap := H.phiU_gap Dn (p + b.L + 1) b.g
  have hgQ : (onesc a (p + b.L + 1) b.g : ℝ) ≤ Q := by exact_mod_cast hg
  have hα1 := one_le_alpha
  have hl2 := log_two_pos'
  have k2 := mul_le_mul_of_nonneg_right hgQ (show 0 ≤ (alpha - 1) * Real.log 2 by nlinarith)
  refine ⟨?_, ?_, ?_⟩
  · push_cast; nlinarith
  · rw [show p + (b.L + 1 + b.g) = p + b.L + 1 + b.g by omega]
    nlinarith
  · have e := onesc_add a p (b.L + 1) b.g
    rw [show p + (b.L + 1) = p + b.L + 1 by omega] at e
    have := onesc_le a p (b.L + 1)
    omega

/-- **The invariant along a cover.** -/
theorem SHyp.coverU_inv (H : SHyp x a u) {Dn Q : ℕ} (bs : List Blk) :
    ∀ p t : ℕ, CoverU a u Dn Q p bs → p + blen bs ≤ u →
      phiU x a u Dn p + Q * Real.log 2 ≤ alpha ^ t * (phiU x a u Dn 0 + Q * Real.log 2) →
      (onesc a 0 p : ℝ) * Real.log 2 ≤ (phiU x a u Dn 0 + Q * Real.log 2) * G t →
      (onesc a 0 (p + blen bs) : ℝ) * Real.log 2 ≤
        (phiU x a u Dn 0 + Q * Real.log 2) * G (t + bs.length) := by
  induction bs with
  | nil => intro p t _ _ _ h2; simpa [blen] using h2
  | cons b bs ih =>
    intro p t hc hpu h1 h2
    rw [coverU_cons] at hc
    obtain ⟨hb, hc2⟩ := hc
    simp only [blen] at hpu
    obtain ⟨s1, s2, s3⟩ := H.blockU_step hb (by omega)
    have hα0 : 0 ≤ alpha := le_trans zero_le_one one_le_alpha
    have n1 : phiU x a u Dn (p + b.len) + Q * Real.log 2 ≤
        alpha ^ (t + 1) * (phiU x a u Dn 0 + Q * Real.log 2) := by
      calc _ ≤ alpha * (phiU x a u Dn p + Q * Real.log 2) := s2
        _ ≤ alpha * (alpha ^ t * (phiU x a u Dn 0 + Q * Real.log 2)) :=
          mul_le_mul_of_nonneg_left h1 hα0
        _ = _ := by ring
    have hG : G (t + 1) = G t + alpha ^ t := by unfold G; rw [sum_range_succ]
    have ho : onesc a 0 (p + b.len) ≤ onesc a 0 p + (b.L + 1 + Q) := by
      have := onesc_add a 0 p b.len
      rw [zero_add] at this
      omega
    have hoR : (onesc a 0 (p + b.len) : ℝ) ≤ onesc a 0 p + ((b.L + 1 + Q : ℕ) : ℝ) := by
      exact_mod_cast ho
    have hl2 := log_two_pos'
    have n2 : (onesc a 0 (p + b.len) : ℝ) * Real.log 2 ≤
        (phiU x a u Dn 0 + Q * Real.log 2) * G (t + 1) := by
      rw [hG]
      have := mul_le_mul_of_nonneg_right hoR hl2.le
      nlinarith
    have := ih (p + b.len) (t + 1) hc2 (by omega) n1 n2
    rw [show p + blen (b :: bs) = p + b.len + blen bs by simp only [blen]; omega,
      show t + (b :: bs).length = t + 1 + bs.length by simp only [List.length_cons]; omega]
    exact this

/-- **Unified block theorem (min frame).** -/
theorem SHyp.coverU (H : SHyp x a u) {Dn Q : ℕ} {bs : List Blk}
    (hc : CoverU a u Dn Q 0 bs) (hl : blen bs = u) :
    (onesc a 0 u : ℝ) * Real.log 2 ≤ (phiU x a u Dn 0 + Q * Real.log 2) * G bs.length := by
  have := H.coverU_inv bs 0 0 hc (by omega) (by simp) (by simp [G, onesc])
  simpa [hl] using this

/-- **Letters `≥ 2` are paid by letters `1`:** `(2 − α) u log 2 ≤ #ones · log 2 + Λ`. -/
theorem SHyp.ones_bound (H : SHyp x a u) :
    (2 - alpha) * u * Real.log 2 ≤ (onesc a 0 u : ℝ) * Real.log 2 + Real.log (tau a u) := by
  have h2 := two_le_sum_add_ones H.a_pos 0 u
  have hS : 2 * (u : ℝ) ≤ ((∑ j ∈ range u, a (0 + j) : ℕ) : ℝ) + onesc a 0 u := by exact_mod_cast h2
  have hg := hgt_add a 0 u
  rw [hgt_zero, zero_add] at hg
  have hΛ : Real.log (tau a u) = ((∑ j ∈ range u, a (0 + j) : ℕ) : ℝ) * Real.log 2 - u * Real.log 3 := by
    unfold hgt at hg; linarith
  have hl2 := log_two_pos'
  have hα := alpha_mul
  have k := mul_le_mul_of_nonneg_right hS hl2.le
  have e : (u : ℝ) * Real.log 3 = u * (alpha * Real.log 2) := by rw [alpha_mul]
  nlinarith

end Cycles.Shift
