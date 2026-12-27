import Atlas

/-! Scale packing for an arbitrary finite collection of rational hyperplanes.
Only integer powers of two are needed in Theorem A. -/
namespace AtlasIII

private def band (r d : Nat) : List Nat :=
  List.range' (d.log2 - 7) (13 + r.log2)

private theorem band_mem {d r j : Nat} (hr : 0 < r)
    (lo : 2^j ≤ 16*r*d) (hi : d ≤ 128*2^j) :
    j ∈ band r d := by
  have pos : 0 < 2 ^ j := Nat.pow_pos (by decide)
  have dn : d ≠ 0 := by intro h; rw [h, Nat.mul_zero] at lo; omega
  have rd := (Nat.log2_eq_iff dn).mp rfl
  have rr := (Nat.log2_eq_iff (Nat.ne_of_gt hr)).mp rfl
  have lower : d.log2 < 7+j+1 := by
    apply (Nat.log2_lt dn).mpr
    rw [Nat.pow_succ, Nat.pow_add]
    change d < 128 * 2^j * 2
    omega
  have upper : j < 4+(r.log2+1)+(d.log2+1) := by
    apply (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp
    rw [Nat.pow_add, Nat.pow_add]
    apply Nat.lt_of_le_of_lt lo
    exact Nat.mul_lt_mul_of_le_of_lt
      (Nat.mul_le_mul_left 16 (Nat.le_of_lt rr.2)) rd.2
      (Nat.mul_pos (by decide) (Nat.pow_pos (by decide)))
  apply List.mem_range'.mpr
  exact ⟨j - (d.log2 - 7), by omega, by omega⟩

private theorem length_bind {α β : Type} (l : List α) (f : α → List β)
    (n : Nat) (h : ∀ i, (f i).length = n) :
    (l.flatMap f).length = l.length * n := by
  induction l with
  | nil => simp
  | cons i l ih =>
    rw [List.flatMap_cons, List.length_append, h, ih, List.length_cons, Nat.succ_mul]
    omega

/-- Sufficient data for a scale j to occur under a fixed relation with
nonzero support l and coefficient orders a. Zero coefficients were deleted. -/
def Occurs (r : Nat) (l : List Nat) (a : Nat → Nat) (j : Nat) : Prop :=
  ∃ (h z : Nat → Int) (e : Nat → Nat),
    (∀ i ∈ l, Exact (h i) (a i)) ∧ (∀ i ∈ l, Exact (z i) (e i)) ∧
    (∀ i ∈ l, ∀ k ∈ l, i < k →
      2^j ≤ 16*r*(e k - e i) ∧ e k - e i ≤ 128*2^j) ∧
    (l.map (fun i => h i * z i)).sum = 0

def slots (r : Nat) (l : List Nat) (a : Nat → Nat) : List Nat :=
  l.flatMap fun i => l.flatMap fun k => band r (a i - a k)

theorem covered {r j : Nat} {l : List Nat} {a : Nat → Nat} (hr : 0 < r)
    (hn : l ≠ []) (hd : l.Nodup) (ho : Occurs r l a j) :
    j ∈ slots r l a := by
  obtain ⟨h,z,e,ha,he,sep,hz⟩ := ho
  obtain ⟨i,hi,k,hk,_,lo,up⟩ :=
    hyperplane_band l h z a e (2^j) r hn hd ha he sep hz
  exact List.mem_flatMap.mpr ⟨i,hi,List.mem_flatMap.mpr ⟨k,hk,band_mem hr lo up⟩⟩

theorem slots_length (r : Nat) (l : List Nat) (a : Nat → Nat) :
    (slots r l a).length = l.length * (l.length * (13 + r.log2)) := by
  apply length_bind
  intro i
  apply length_bind
  intro k
  exact List.length_range'

private theorem length_bind_le {α β : Type} (l : List α) (f : α → List β)
    (n : Nat) (h : ∀ i ∈ l, (f i).length ≤ n) :
    (l.flatMap f).length ≤ l.length * n := by
  induction l with
  | nil => simp
  | cons i l ih =>
    have h1 := h i (by simp)
    have h2 := ih (fun j hj => h j (by simp [hj]))
    rw [List.flatMap_cons, List.length_append, List.length_cons, Nat.succ_mul]
    omega

/-- The subspaces can be different and need not be computable.
Only a bound on the size of the cover is used. -/
theorem dyadic_packing (r s : Nat) (hr : 0 < r)
    (events planes : List Nat) (support : Nat → List Nat)
    (orders : Nat → Nat → Nat)
    (simple : events.Nodup)
    (dims : ∀ p ∈ planes, (support p).length ≤ s)
    (cover : ∀ j ∈ events, ∃ p ∈ planes, support p ≠ [] ∧
      (support p).Nodup ∧ Occurs r (support p) (orders p) j) :
    events.length ≤ planes.length * (s * (s * (13 + r.log2))) := by
  let f := fun p => slots r (support p) (orders p)
  have length : ∀ p ∈ planes, (f p).length ≤ s * (s * (13 + r.log2)) := by
    intro p hp
    rw [show f p = slots r (support p) (orders p) from rfl, slots_length]
    exact Nat.mul_le_mul (dims p hp) (Nat.mul_le_mul_right _ (dims p hp))
  have sub : events ⊆ planes.flatMap f := by
    intro j hj
    obtain ⟨p,hp,hn,hd,ho⟩ := cover j hj
    exact List.mem_flatMap.mpr ⟨p,hp,covered hr hn hd ho⟩
  have bound := simple.length_le_of_subset sub
  exact Nat.le_trans bound (length_bind_le planes f _ length)

end AtlasIII

#print axioms AtlasIII.dyadic_packing
