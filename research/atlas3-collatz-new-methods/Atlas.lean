/-!
Finite algebra behind WINDOWS.md, sections 2, 3 and 5.
Lean 4, core only. Words are read in chronological order.
The external quantitative Subspace Theorem and the real estimates are not formalized.
-/
namespace AtlasIII

abbrev Word := List Bool

def ones : Word → Nat
  | [] => 0
  | b :: w => ones w + (if b then 1 else 0)

def offset : Word → Int
  | [] => 0
  | b :: w => (if b then (3 : Int) ^ ones w else 0) + 2 * offset w

/-- An orbit segment including the parity checks, for the odd rule (3x+d)/2. -/
def Follows (d : Int) : Word → Int → Int → Prop
  | [], x, y => x = y
  | b :: w, x, y => ∃ z : Int, x % 2 = (if b then 1 else 0) ∧
      2 * z = (if b then 3 * x + d else x) ∧ Follows d w z y

def Aff (w : Word) (d x y : Int) : Prop :=
  2 ^ w.length * y = 3 ^ ones w * x + d * offset w

theorem affine {w : Word} {d x y : Int} (h : Follows d w x y) :
    Aff w d x y := by
  induction w generalizing x with
  | nil => simp [Follows] at h; simp [Aff, ones, offset, h]
  | cons b w ih =>
    obtain ⟨z, _, step, tail⟩ := h
    have ht := ih tail
    unfold Aff at ht ⊢
    cases b <;> simp [ones, offset, Int.pow_succ] at step ⊢ <;> grind

/-- Necessary full divisibility, even if d or the denominator is negative. -/
theorem cycle_dvd {w : Word} {d x : Int} (h : Follows d w x x) :
    ((2 : Int) ^ w.length - 3 ^ ones w) ∣ d * offset w := by
  have ha := affine h
  unfold Aff at ha
  exact ⟨x, by grind⟩

/-- Clearing a reference denominator H. The actual trajectory uses d,
whereas the auxiliary reference is already scaled by H. -/
theorem cancel {w : Word} {d H x y p p' : Int}
    (h : Follows d w x y) (hp : Aff w (H * d) p p') :
    2 ^ w.length * (H * y - p') = 3 ^ ones w * (H * x - p) := by
  have ha := affine h
  unfold Aff at ha hp
  grind

/-- (2), after clearing all reference denominators. -/
theorem transport {w : Word} {d H x y p p' : Int} (t m : Nat)
    (h : Follows d w x y) (hp : Aff w (H * d) p p') :
    2 ^ (t + w.length) * 3 ^ m * (H * y - p') =
      2 ^ t * 3 ^ (m + ones w) * (H * x - p) := by
  have hc := cancel h hp
  rw [Int.pow_add, Int.pow_add]
  grind

/-- The gap part of (3). For the first coordinate use prev = H*x. -/
theorem gap {w : Word} {d x y : Int} (H prev next : Int) (e m : Nat)
    (h : Follows d w x y) :
    2 ^ (e + w.length) * 3 ^ m * (H * y - next) -
      2 ^ e * 3 ^ (m + ones w) * (H * x - prev) =
    2 ^ e * 3 ^ m * (H * d * offset w + 3 ^ ones w * prev -
      2 ^ w.length * next) := by
  have ha := affine h
  unfold Aff at ha
  rw [Int.pow_add, Int.pow_add]
  grind

/-- A strict drop of the translated ordinate through any letter a ≥ 2. -/
theorem drop {x y q a : Nat} (ha : 2 ≤ a) (hq : q < y)
    (step : 2 ^ a * y = 3 * x + q) :
    4 * (y - q) ≤ 3 * (x - q) := by
  have h : 4 * y ≤ 2 ^ a * y :=
    Nat.mul_le_mul_right y (Nat.pow_le_pow_right (by decide : 0 < 2) ha)
  omega

/-- A recognition predicate for a list of free letters, counting the
number of odd-to-odd steps. No upper bound on the exponents. -/
inductive Free (q : Nat) : Nat → Nat → Nat → Prop where
  | nil (x : Nat) : Free q 0 x x
  | step {l a x y z : Nat} (ha : 2 ≤ a) (hq : q < y)
      (hs : 2 ^ a * y = 3 * x + q) (tail : Free q l y z) :
      Free q (l + 1) x z

theorem free_contract {q l x y : Nat} (h : Free q l x y) :
    4 ^ l * (y - q) ≤ 3 ^ l * (x - q) := by
  induction h with
  | nil => simp
  | @step l a x y z ha hq hs _ ih =>
    have h1 := Nat.mul_le_mul_left 4 ih
    have h2 := Nat.mul_le_mul_left (3 ^ l) (drop ha hq hs)
    rw [Nat.pow_succ, Nat.pow_succ]
    grind

/-- Exact order, without a valuation convention for zero. -/
def Exact (a : Int) (e : Nat) : Prop :=
  ∃ u : Int, a = 2 ^ e * u ∧ u % 2 = 1

theorem exact_mul {x y : Int} {i j : Nat} (hx : Exact x i) (hy : Exact y j) :
    Exact (x * y) (i+j) := by
  obtain ⟨u, rfl, hu⟩ := hx
  obtain ⟨v, rfl, hv⟩ := hy
  refine ⟨u*v, ?_, ?_⟩
  · rw [Int.pow_add]; grind
  · rw [Int.mul_emod, hu, hv]; decide

theorem odd_three (m : Nat) : (3 : Int)^m % 2 = 1 := by
  induction m with
  | zero => decide
  | succ m ih => rw [Int.pow_succ, Int.mul_emod, ih]; decide

/-- Valuation separation at the right-maximal cuts of W. -/
theorem exit_order (e m : Nat) {a b : Int} (hne : a % 2 ≠ b % 2) :
    Exact (2 ^ e * 3 ^ m * (a-b)) e := by
  refine ⟨3 ^ m * (a-b), by grind, ?_⟩
  rw [Int.mul_emod, odd_three]
  omega


theorem next_not_dvd {x : Int} {i : Nat} (h : Exact x i) :
    ¬ (2 : Int) ^ (i+1) ∣ x := by
  obtain ⟨u, rfl, hu⟩ := h
  rintro ⟨z, hz⟩
  rw [Int.pow_succ, Int.mul_assoc] at hz
  have he := Int.eq_of_mul_eq_mul_left (Int.pow_ne_zero (by decide : (2:Int) ≠ 0)) hz
  omega

theorem lower_dvd {x : Int} {i j : Nat} (h : Exact x j) (hij : i ≤ j) :
    (2 : Int) ^ i ∣ x := by
  obtain ⟨u, rfl, _⟩ := h
  refine ⟨(2:Int) ^ (j-i) * u, ?_⟩
  rw [← Int.mul_assoc, ← Int.pow_add, Nat.add_sub_of_le hij]

private theorem min_index (f : Nat → Nat) (l : List Nat) (hn : l ≠ []) :
    ∃ i ∈ l, ∀ j ∈ l, f i ≤ f j := by
  induction l with
  | nil => contradiction
  | cons i l ih =>
    by_cases h : l = []
    · subst l; exact ⟨i, by simp, by simp⟩
    obtain ⟨j, hj, hj'⟩ := ih h
    by_cases hij : f i ≤ f j
    · refine ⟨i, by simp, ?_⟩
      intro k hk
      rcases List.mem_cons.mp hk with rfl | hk'
      · exact Nat.le_refl _
      · exact Nat.le_trans hij (hj' k hk')
    · refine ⟨j, by simp [hj], ?_⟩
      intro k hk
      rcases List.mem_cons.mp hk with rfl | hk'
      · omega
      · exact hj' k hk'

private theorem dvd_sum (l : List Nat) (f : Nat → Int) (d : Int)
    (h : ∀ i ∈ l, d ∣ f i) : d ∣ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons i l ih =>
    rw [List.map_cons, List.sum_cons]
    exact Int.dvd_add (h i (by simp)) (ih (fun j hj => h j (by simp [hj])))

/-- The minimum order in an arbitrary nonempty zero sum ties.
The support contains each nonzero term exactly once. -/
theorem tied_minimum (l : List Nat) (f : Nat → Int) (v : Nat → Nat)
    (hn : l ≠ []) (hd : l.Nodup) (he : ∀ i ∈ l, Exact (f i) (v i))
    (hz : (l.map f).sum = 0) :
    ∃ i ∈ l, ∃ j ∈ l, i < j ∧ v i = v j := by
  obtain ⟨i, hi, hmin⟩ := min_index v l hn
  obtain ⟨a, b, rfl⟩ := List.mem_iff_append.mp hi
  by_cases h : ∃ j ∈ a ++ b, v i = v j
  · obtain ⟨j, hj, hv⟩ := h
    have hij : i ≠ j := by
      intro hij
      subst j
      simp only [List.nodup_append, List.nodup_cons] at hd
      grind
    have hj' : j ∈ a ++ i :: b := by simp at hj ⊢; grind
    rcases Nat.lt_or_gt_of_ne hij with hlt | hgt
    · exact ⟨i, by simp, j, hj', hlt, hv⟩
    · exact ⟨j, hj', i, by simp, hgt, hv.symm⟩
  · have hs : (2:Int) ^ (v i + 1) ∣ ((a ++ b).map f).sum := by
      apply dvd_sum
      intro j hj
      have hj' : j ∈ a ++ i :: b := by simp at hj ⊢; grind
      have hne : v i ≠ v j := fun hv => h ⟨j, hj, hv⟩
      exact lower_dvd (he j hj') (Nat.lt_of_le_of_ne (hmin j hj') hne)
    have hneg : ((a ++ b).map f).sum = -f i := by
      simp only [List.map_append, List.map_cons, List.sum_append, List.sum_cons] at hz ⊢
      omega
    rw [hneg, Int.dvd_neg] at hs
    exact False.elim (next_not_dvd (he i (by simp)) hs)

/-- Quantifier over all integer hyperplanes and dimensions. After removing
zero coefficients, a relation forces a fixed coefficient-order difference
in the scale band. The EF cover is external. -/
theorem hyperplane_band (l : List Nat) (h z : Nat → Int) (a e : Nat → Nat)
    (J r : Nat) (hn : l ≠ []) (hd : l.Nodup)
    (ha : ∀ i ∈ l, Exact (h i) (a i))
    (he : ∀ i ∈ l, Exact (z i) (e i))
    (sep : ∀ i ∈ l, ∀ j ∈ l, i < j →
      J ≤ 16*r*(e j - e i) ∧ e j - e i ≤ 128*J)
    (hz : (l.map (fun i => h i * z i)).sum = 0) :
    ∃ i ∈ l, ∃ j ∈ l, i < j ∧
      J ≤ 16*r*(a i - a j) ∧ a i - a j ≤ 128*J := by
  obtain ⟨i, hi, j, hj, hij, heq⟩ :=
    tied_minimum l (fun i => h i * z i) (fun i => a i + e i) hn hd
      (fun i hmem => exact_mul (ha i hmem) (he i hmem)) hz
  have hdif : a i - a j = e j - e i := by omega
  refine ⟨i, hi, j, hj, hij, ?_⟩
  rw [hdif]
  exact sep i hi j hj hij

end AtlasIII

#print axioms AtlasIII.cycle_dvd
#print axioms AtlasIII.transport
#print axioms AtlasIII.gap
#print axioms AtlasIII.free_contract
#print axioms AtlasIII.exit_order
#print axioms AtlasIII.hyperplane_band
