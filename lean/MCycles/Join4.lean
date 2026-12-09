import MCycles.Join3

/-!
# Three-rise bounds by a bucketed join (Phase 5.42)

`MCycles.Join3` compares each query key with *every* field of the blocks `K > k₀`, bit-parallel. The
work is about `N⁴/8` field comparisons. Here the fields are first sorted into `2^β` buckets by their
top `β` bits, and a query key is compared with one bucket only (two for the key `h − 1`).

**Buckets.** A bucket (`Cell`) is `(n, vals, ks)`: `n` entries, the values packed in `w + 1`-bit
fields of `vals` (top bit zero), the blocks `K` in `kb`-bit fields of `ks`. Bucket `b` lives in row
`b >>> s`, column `b % 2^s` of a table of `2^{β−s}` rows of `2^s` cells.

**Validation without a permutation argument.** Only *completeness* is needed: every field
`yf … K ℓ₁` occurs (with its `K`) in its bucket. Extra entries would only cost work. Each row of the
table is checked by recomputing it: `rOK … r R` inserts every field whose bucket lies in row `r` into
an empty row, in a fixed order, and compares the result with the literal `R`. Rows are independent
(64 declarations for `β = 12`, `s = 6`), so they are checked in parallel.

**Queries.** For a key `v` the checker takes its bucket, computes the guard bits of the entries equal
to `v` (the zero-field trick of `Join3.zf`), and requires each such entry to be listed in the
certificate `ms` and to have `K ≤ k₀` (a block not in the suffix) or `K` among the hit blocks `ks`,
which `hitsOK` treats exactly as in `Join3`.
-/

namespace MCycles.Join4

open Collatz.TwoRise Collatz.ThreeRise MCycles.Join3

/-! ## Lists by index -/

def lget {α : Type} (d : α) : List α → Nat → α :=
  List.rec (motive := fun _ => Nat → α) (fun _ => d)
    (fun a _ ih i => Nat.casesOn (motive := fun _ => α) i a (fun j => ih j))

def lmod {α : Type} (f : α → α) : List α → Nat → List α :=
  List.rec (motive := fun _ => Nat → List α) (fun _ => [])
    (fun a l ih i => Nat.casesOn (motive := fun _ => List α) i (f a :: l) (fun j => a :: ih j))

section lists
variable {α : Type}

theorem lget_nil (d : α) (i : Nat) : lget d [] i = d := rfl
theorem lget_zero (d a : α) (l : List α) : lget d (a :: l) 0 = a := rfl
theorem lget_succ (d a : α) (l : List α) (i : Nat) : lget d (a :: l) (i + 1) = lget d l i := rfl
theorem lmod_nil (f : α → α) (i : Nat) : lmod f [] i = [] := rfl
theorem lmod_zero (f : α → α) (a : α) (l : List α) : lmod f (a :: l) 0 = f a :: l := rfl
theorem lmod_succ (f : α → α) (a : α) (l : List α) (i : Nat) :
    lmod f (a :: l) (i + 1) = a :: lmod f l i := rfl

theorem length_lmod (f : α → α) : ∀ (l : List α) (i : Nat), (lmod f l i).length = l.length := by
  intro l
  induction l with
  | nil => intro i; rfl
  | cons a l ih =>
    intro i
    cases i with
    | zero => rfl
    | succ i => rw [lmod_succ, List.length_cons, List.length_cons, ih]

theorem lget_lmod (f : α → α) (d : α) : ∀ (l : List α) (i j : Nat),
    lget d (lmod f l i) j = if j = i ∧ i < l.length then f (lget d l j) else lget d l j := by
  intro l
  induction l with
  | nil => intro i j; rw [lmod_nil, lget_nil]; simp [lget_nil]
  | cons a l ih =>
    intro i j
    cases i with
    | zero =>
      cases j with
      | zero => rw [lmod_zero, lget_zero, lget_zero]; simp
      | succ j => rw [lmod_zero, lget_succ, lget_succ]; simp
    | succ i =>
      cases j with
      | zero => rw [lmod_succ, lget_zero, lget_zero]; simp
      | succ j =>
        rw [lmod_succ, lget_succ, lget_succ, ih i j, List.length_cons]
        simp only [Nat.add_right_cancel_iff, Nat.add_lt_add_iff_right]

theorem lget_replicate (d a : α) : ∀ n i, i < n → lget d (List.replicate n a) i = a := by
  intro n
  induction n with
  | zero => intro i h; omega
  | succ n ih =>
    intro i h
    cases i with
    | zero => rfl
    | succ i => exact ih i (by omega)

end lists

/-! ## Cells -/

abbrev Cell := Nat × Nat × Nat

/-- Append the entry `(v, K)` to a cell. -/
def cins (w kb : Nat) (e : Cell) (v K : Nat) : Cell :=
  (Nat.add e.1 1,
    Nat.add (Nat.mod e.2.1 (Nat.pow 2 (Nat.mul (Nat.add w 1) e.1))) (Nat.shiftLeft v (Nat.mul (Nat.add w 1) e.1)),
    Nat.add (Nat.mod e.2.2 (Nat.pow 2 (Nat.mul kb e.1))) (Nat.shiftLeft K (Nat.mul kb e.1)))

/-- `(v, K)` is an entry of the cell. -/
def InC (w kb : Nat) (e : Cell) (v K : Nat) : Prop :=
  ∃ i, i < e.1 ∧ fld (w + 1) e.2.1 i = v ∧ fld kb e.2.2 i = K

theorem fld_ext {f Y Z j : Nat} (h : ∀ b, b < f → Y.testBit (f * j + b) = Z.testBit (f * j + b)) :
    fld f Y j = fld f Z j := by
  unfold fld
  apply Nat.eq_of_testBit_eq
  intro b
  simp only [Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]
  by_cases hb : b < f
  · simp [hb, h b hb]
  · simp [hb]

theorem tb_lo {X v k p : Nat} (hp : p < k) : (X % 2 ^ k + v <<< k).testBit p = X.testBit p := by
  rw [Nat.shiftLeft_eq, Nat.add_comm, Nat.mul_comm,
    Nat.testBit_two_pow_mul_add v (Nat.mod_lt _ (Nat.two_pow_pos k)), if_pos hp,
    Nat.testBit_mod_two_pow]
  simp [hp]

theorem tb_hi {X v k p : Nat} (hp : k ≤ p) : (X % 2 ^ k + v <<< k).testBit p = v.testBit (p - k) := by
  rw [Nat.shiftLeft_eq, Nat.add_comm, Nat.mul_comm,
    Nat.testBit_two_pow_mul_add v (Nat.mod_lt _ (Nat.two_pow_pos k)), if_neg (by omega)]

theorem fld_app_old {f X v n j : Nat} (hj : j < n) :
    fld f (X % 2 ^ (f * n) + v <<< (f * n)) j = fld f X j := by
  apply fld_ext
  intro b hb
  have : f * (j + 1) ≤ f * n := Nat.mul_le_mul_left _ hj
  rw [Nat.mul_add, Nat.mul_one] at this
  exact tb_lo (by omega)

theorem fld_app_new {f X v n : Nat} (hv : v < 2 ^ f) :
    fld f (X % 2 ^ (f * n) + v <<< (f * n)) n = v := by
  have e : v = fld f v 0 := by
    unfold fld; rw [Nat.mul_zero, Nat.shiftRight_zero, Nat.mod_eq_of_lt hv]
  conv => rhs; rw [e]
  apply Nat.eq_of_testBit_eq
  intro b
  unfold fld
  simp only [Nat.testBit_mod_two_pow, Nat.testBit_shiftRight, Nat.mul_zero, Nat.zero_add]
  by_cases hb : b < f
  · rw [tb_hi (by omega), show f * n + b - f * n = b by omega]
  · simp [hb]

theorem cins_eq (w kb : Nat) (e : Cell) (v K : Nat) : cins w kb e v K =
    (e.1 + 1, e.2.1 % 2 ^ ((w + 1) * e.1) + v <<< ((w + 1) * e.1),
      e.2.2 % 2 ^ (kb * e.1) + K <<< (kb * e.1)) := rfl

theorem inC_cins_old {w kb : Nat} {e : Cell} {v K v' K' : Nat} (h : InC w kb e v' K') :
    InC w kb (cins w kb e v K) v' K' := by
  obtain ⟨i, hi, h1, h2⟩ := h
  refine ⟨i, ?_, ?_, ?_⟩
  · rw [cins_eq]; exact Nat.lt_succ_of_lt hi
  · rw [cins_eq]; exact (fld_app_old hi).trans h1
  · rw [cins_eq]; exact (fld_app_old hi).trans h2

theorem inC_cins_new {w kb : Nat} {e : Cell} {v K : Nat} (hv : v < 2 ^ (w + 1)) (hK : K < 2 ^ kb) :
    InC w kb (cins w kb e v K) v K := by
  refine ⟨e.1, ?_, ?_, ?_⟩
  · rw [cins_eq]; exact Nat.lt_succ_self _
  · rw [cins_eq]; exact fld_app_new hv
  · rw [cins_eq]; exact fld_app_new hK

theorem not_inC_zero {w kb v K : Nat} : ¬ InC w kb ((0, 0, 0) : Cell) v K := by
  rintro ⟨i, hi, _⟩
  exact Nat.not_lt_zero _ hi

/-! ## Rows -/

def bix (w β v : Nat) : Nat := Nat.shiftRight v (Nat.sub w β)
def rowOf (w β s v : Nat) : Nat := Nat.shiftRight (bix w β v) s
def colOf (w β s v : Nat) : Nat := Nat.mod (bix w β v) (Nat.pow 2 s)

def rins (w β s kb r : Nat) (row : List Cell) (v K : Nat) : List Cell :=
  cond (Nat.beq (rowOf w β s v) r) (lmod (fun e => cins w kb e v K) row (colOf w β s v)) row

def InRow (w β s kb : Nat) (row : List Cell) (v K : Nat) : Prop :=
  InC w kb (lget ((0, 0, 0) : Cell) row (colOf w β s v)) v K

theorem length_rins (w β s kb r : Nat) (row : List Cell) (v K : Nat) :
    (rins w β s kb r row v K).length = row.length := by
  unfold rins
  cases Nat.beq (rowOf w β s v) r
  · rfl
  · exact length_lmod _ _ _

theorem inRow_rins_old {w β s kb r : Nat} {row : List Cell} {v K v' K' : Nat}
    (h : InRow w β s kb row v' K') : InRow w β s kb (rins w β s kb r row v K) v' K' := by
  unfold rins
  cases Nat.beq (rowOf w β s v) r
  · exact h
  · unfold InRow at h ⊢
    simp only [Bool.cond_true]
    rw [lget_lmod]
    split
    · exact inC_cins_old h
    · exact h

theorem colOf_lt (w β s v : Nat) : colOf w β s v < 2 ^ s := Nat.mod_lt _ (Nat.two_pow_pos s)

theorem inRow_rins_new {w β s kb r : Nat} {row : List Cell} {v K : Nat} (hlen : row.length = 2 ^ s)
    (hv : v < 2 ^ (w + 1)) (hK : K < 2 ^ kb) (hr : rowOf w β s v = r) :
    InRow w β s kb (rins w β s kb r row v K) v K := by
  have hb : Nat.beq (rowOf w β s v) r = true := by rw [Nat.beq_eq]; exact hr
  unfold rins InRow
  rw [hb, Bool.cond_true, lget_lmod, if_pos (show colOf w β s v = colOf w β s v ∧
    colOf w β s v < row.length from ⟨rfl, by rw [hlen]; exact colOf_lt w β s v⟩)]
  exact inC_cins_new hv hK

/-- Insert the fields `ℓ₁ = l, …, l + n − 1` of block `K` that belong to row `r`. -/
def rBlk (w β s kb r N c K : Nat) : Nat → Nat → List Cell → List Cell :=
  Nat.rec (motive := fun _ => Nat → List Cell → List Cell) (fun _ row => row)
    (fun _ ih l1 row => ih (Nat.add l1 1) (rins w β s kb r row (yf N w c K l1) K))

/-- Blocks `K, …, K + cnt − 1`; on entry `c = i3^{K−1} mod 2^W`. -/
def rLoop (N w W i3 β s kb r : Nat) : Nat → Nat → Nat → List Cell → List Cell :=
  Nat.rec (motive := fun _ => Nat → Nat → List Cell → List Cell) (fun _ _ row => row)
    (fun _ ih K c row =>
      ih (Nat.add K 1) (Nat.mod (Nat.mul c i3) (Nat.pow 2 W))
        (rBlk w β s kb r N (Nat.mod (Nat.mul c i3) (Nat.pow 2 W)) K (bL N w K) 1 row))

/-- Row `r` of the bucket table is `R`. -/
def rOK (N w W i3 β s kb r : Nat) (R : List Cell) : Bool :=
  Nat.ble s β && Nat.ble β w && Nat.beq (Nat.mod (Nat.mul 3 i3) (Nat.pow 2 W)) 1 &&
    Nat.blt N (Nat.pow 2 kb) && Nat.ble 2 N &&
    decide (rLoop N w W i3 β s kb r (Nat.sub N 2) 2 (Nat.mod i3 (Nat.pow 2 W))
      (List.replicate (Nat.pow 2 s) ((0, 0, 0) : Cell)) = R)

theorem rBlk_succ (w β s kb r N c K n l1 : Nat) (row : List Cell) :
    rBlk w β s kb r N c K (n + 1) l1 row = rBlk w β s kb r N c K n (l1 + 1)
      (rins w β s kb r row (yf N w c K l1) K) := rfl

theorem rBlk_sound {w β s kb r N c K : Nat} (hK : K < 2 ^ kb) : ∀ n l1 (row : List Cell),
    row.length = 2 ^ s →
    (rBlk w β s kb r N c K n l1 row).length = 2 ^ s ∧
    (∀ v' K', InRow w β s kb row v' K' → InRow w β s kb (rBlk w β s kb r N c K n l1 row) v' K') ∧
    (∀ j, l1 ≤ j → j < l1 + n → rowOf w β s (yf N w c K j) = r →
      InRow w β s kb (rBlk w β s kb r N c K n l1 row) (yf N w c K j) K) := by
  intro n
  induction n with
  | zero =>
    intro l1 row hlen
    exact ⟨hlen, fun _ _ h => h, fun j h1 h2 _ => absurd h2 (by omega)⟩
  | succ n ih =>
    intro l1 row hlen
    rw [rBlk_succ]
    have hlen' : (rins w β s kb r row (yf N w c K l1) K).length = 2 ^ s := by
      rw [length_rins]; exact hlen
    obtain ⟨hl, hold, hnew⟩ := ih (l1 + 1) _ hlen'
    refine ⟨hl, fun v' K' h => hold v' K' (inRow_rins_old h), ?_⟩
    intro j h1 h2 hr
    rcases Nat.eq_or_lt_of_le h1 with e | hlt
    · subst e
      have hv : yf N w c K l1 < 2 ^ (w + 1) :=
        Nat.lt_of_lt_of_le (yf_lt _ _ _ _ _) (Nat.pow_le_pow_right (by norm_num) (by omega))
      exact hold _ _ (inRow_rins_new hlen hv hK hr)
    · exact hnew j (by omega) (by omega) hr

theorem pow_mod_step {i3 K M : Nat} (hK : 1 ≤ K) : i3 ^ (K - 1) % M * i3 % M = i3 ^ K % M := by
  have e : i3 ^ K = i3 ^ (K - 1) * i3 := by
    conv => lhs; rw [show K = K - 1 + 1 by omega]
    rw [Nat.pow_succ]
  rw [e, Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]

theorem rLoop_succ (N w W i3 β s kb r cnt K c : Nat) (row : List Cell) :
    rLoop N w W i3 β s kb r (cnt + 1) K c row = rLoop N w W i3 β s kb r cnt (K + 1) (c * i3 % 2 ^ W)
      (rBlk w β s kb r N (c * i3 % 2 ^ W) K (bL N w K) 1 row) := rfl

theorem rBlk_keep {w β s kb r N c K : Nat} : ∀ (n l1 : Nat) (row : List Cell) {v K' : Nat},
    InRow w β s kb row v K' → InRow w β s kb (rBlk w β s kb r N c K n l1 row) v K' := by
  intro n
  induction n with
  | zero => intro l1 row v K' h; exact h
  | succ n ih =>
    intro l1 row v K' h
    rw [rBlk_succ]
    exact ih _ _ (inRow_rins_old h)

theorem rLoop_keep {N w W i3 β s kb r : Nat} : ∀ (cnt K c : Nat) (row : List Cell) {v K' : Nat},
    InRow w β s kb row v K' → InRow w β s kb (rLoop N w W i3 β s kb r cnt K c row) v K' := by
  intro cnt
  induction cnt with
  | zero => intro K c row v K' h; exact h
  | succ cnt ih =>
    intro K c row v K' h
    rw [rLoop_succ]
    exact ih _ _ _ (rBlk_keep _ _ _ h)

theorem rLoop_sound {N w W i3 β s kb r : Nat} : ∀ cnt K c (row : List Cell),
    row.length = 2 ^ s → c = i3 ^ (K - 1) % 2 ^ W → 1 ≤ K → K + cnt ≤ 2 ^ kb →
    (rLoop N w W i3 β s kb r cnt K c row).length = 2 ^ s ∧
    (∀ K', K ≤ K' → K' < K + cnt → ∀ j, j < bL N w K' →
      rowOf w β s (yf N w (i3 ^ K' % 2 ^ W) K' (j + 1)) = r →
      InRow w β s kb (rLoop N w W i3 β s kb r cnt K c row) (yf N w (i3 ^ K' % 2 ^ W) K' (j + 1)) K') := by
  intro cnt
  induction cnt with
  | zero =>
    intro K c row hlen _ _ _
    exact ⟨hlen, fun K' h1 h2 => absurd h2 (by omega)⟩
  | succ cnt ih =>
    intro K c row hlen hc hK hkb
    rw [rLoop_succ]
    have hc' : c * i3 % 2 ^ W = i3 ^ K % 2 ^ W := by rw [hc]; exact pow_mod_step hK
    obtain ⟨hl1, hold1, hnew1⟩ := rBlk_sound (w := w) (β := β) (s := s) (kb := kb) (r := r) (N := N)
      (c := c * i3 % 2 ^ W) (K := K) (by omega) (bL N w K) 1 row hlen
    have hc'' : c * i3 % 2 ^ W = i3 ^ (K + 1 - 1) % 2 ^ W := by rw [hc', Nat.add_sub_cancel]
    obtain ⟨hl2, hnew2⟩ := ih (K + 1) _ _ hl1 hc'' (by omega) (by omega)
    refine ⟨hl2, ?_⟩
    intro K' h1 h2 j hj hr
    rcases Nat.eq_or_lt_of_le h1 with e | hlt
    · subst e
      have hv : yf N w (i3 ^ K % 2 ^ W) K (j + 1) = yf N w (c * i3 % 2 ^ W) K (j + 1) := by rw [hc']
      rw [hv] at hr ⊢
      exact rLoop_keep _ _ _ _ (hnew1 (j + 1) (by omega) (by omega) hr)
    · exact hnew2 K' (by omega) (by omega) j hj hr

theorem rowOf_lt {w β s v : Nat} (hv : v < 2 ^ w) (hs : s ≤ β) (hβ : β ≤ w) :
    rowOf w β s v < 2 ^ (β - s) := by
  show Nat.shiftRight (Nat.shiftRight v (Nat.sub w β)) s < 2 ^ (β - s)
  rw [shiftRight_eq', shiftRight_eq', ← Nat.shiftRight_add, Nat.shiftRight_eq_div_pow,
    Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← Nat.pow_add]
  rw [show β - s + (Nat.sub w β + s) = w by simp only [Nat.sub_eq]; omega]
  exact hv

/-- Row soundness. -/
theorem rOK_sound {N w W i3 β s kb r : Nat} {R : List Cell} (h : rOK N w W i3 β s kb r R = true) :
    s ≤ β ∧ β ≤ w ∧ 3 * i3 % 2 ^ W = 1 ∧
    ∀ K, 2 ≤ K → K < N → ∀ j, j < bL N w K →
      rowOf w β s (yf N w (i3 ^ K % 2 ^ W) K (j + 1)) = r →
      InRow w β s kb R (yf N w (i3 ^ K % 2 ^ W) K (j + 1)) K := by
  have e : rOK N w W i3 β s kb r R = (Nat.ble s β && Nat.ble β w &&
      Nat.beq (Nat.mod (Nat.mul 3 i3) (Nat.pow 2 W)) 1 && Nat.blt N (Nat.pow 2 kb) && Nat.ble 2 N &&
      decide (rLoop N w W i3 β s kb r (Nat.sub N 2) 2 (Nat.mod i3 (Nat.pow 2 W))
        (List.replicate (Nat.pow 2 s) ((0, 0, 0) : Cell)) = R)) := rfl
  rw [e, Bool.and_eq_true, Bool.and_eq_true, Bool.and_eq_true, Bool.and_eq_true, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨hs, hβ⟩, hi⟩, hkb⟩, h2⟩, hR⟩ := h
  have hR' := of_decide_eq_true hR
  rw [Nat.ble_eq] at hs hβ h2
  rw [Nat.blt_eq] at hkb
  rw [Nat.beq_eq] at hi
  have hi' : 3 * i3 % 2 ^ W = 1 := hi
  have hkb' : N < 2 ^ kb := hkb
  refine ⟨hs, hβ, hi', ?_⟩
  intro K hK2 hKN j hj hr
  have hlen : (List.replicate (Nat.pow 2 s) ((0, 0, 0) : Cell)).length = 2 ^ s := by
    rw [List.length_replicate]; rfl
  have hc : Nat.mod i3 (Nat.pow 2 W) = i3 ^ (2 - 1) % 2 ^ W := by
    show i3 % 2 ^ W = i3 ^ 1 % 2 ^ W
    rw [Nat.pow_one]
  have := (rLoop_sound (N := N) (w := w) (W := W) (i3 := i3) (β := β) (s := s) (kb := kb) (r := r)
    (Nat.sub N 2) 2 (Nat.mod i3 (Nat.pow 2 W)) _ hlen hc (by omega)
    (by show 2 + (N - 2) ≤ 2 ^ kb; omega)).2 K hK2 (by show K < 2 + (N - 2); omega) j hj hr
  rw [hR'] at this
  exact this

/-! ## The bucket table -/

def bget (w β s : Nat) (BK : List (List Cell)) (v : Nat) : Cell :=
  lget ((0, 0, 0) : Cell) (lget ([] : List Cell) BK (rowOf w β s v)) (colOf w β s v)

/-- Every field of every block `K ∈ [2, N)` is an entry of its bucket. -/
def BFull (N w W i3 β s kb : Nat) (BK : List (List Cell)) : Prop :=
  ∀ K, 2 ≤ K → K < N → ∀ j, j < bL N w K →
    InC w kb (bget w β s BK (yf N w (i3 ^ K % 2 ^ W) K (j + 1))) (yf N w (i3 ^ K % 2 ^ W) K (j + 1)) K

theorem bFull_of_rows {N w W i3 β s kb : Nat} {BK : List (List Cell)}
    (hall : ∀ r, r < 2 ^ (β - s) → rOK N w W i3 β s kb r (lget [] BK r) = true) :
    BFull N w W i3 β s kb BK := by
  intro K hK2 hKN j hj
  have h0 := rOK_sound (hall 0 (Nat.two_pow_pos _))
  obtain ⟨hs, hβ, _, _⟩ := h0
  have hr := rowOf_lt (yf_lt N w (i3 ^ K % 2 ^ W) K (j + 1)) hs hβ
  exact (rOK_sound (hall _ hr)).2.2.2 K hK2 hKN j hj rfl

theorem inv_pow {i3 W : Nat} (hi : 3 * i3 % 2 ^ W = 1) (K : Nat) : 3 ^ K * (i3 ^ K % 2 ^ W) % 2 ^ W = 1 := by
  have h2 : 2 ^ W ≠ 1 := by intro e; rw [e, Nat.mod_one] at hi; exact absurd hi (by decide)
  have h1 : 1 % 2 ^ W = 1 := Nat.mod_eq_of_lt (by have := Nat.two_pow_pos W; omega)
  rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← Nat.mul_pow, Nat.pow_mod, hi, Nat.one_pow, h1]

/-! ## Queries -/

/-- Guard bits of the listed entry indices. -/
def imsk (w : Nat) : List Nat → Nat :=
  List.rec (motive := fun _ => Nat) 0
    (fun i _ ih => Nat.lor (Nat.shiftLeft 1 (Nat.add (Nat.mul (Nat.add w 1) i) w)) ih)

def lmem (K : Nat) : List Nat → Bool :=
  List.rec (motive := fun _ => Bool) false (fun a _ ih => Nat.beq a K || ih)

/-- Each listed index is an entry whose block is not in the suffix or is a listed hit block. -/
def msOK (kb k0 n KS : Nat) (ks : List Nat) : List Nat → Bool :=
  List.rec (motive := fun _ => Bool) true
    (fun i _ ih => (Nat.blt i n && (Nat.ble (fld kb KS i) k0 || lmem (fld kb KS i) ks)) && ih)

def keyCell (w kb k0 n Y KS O G v : Nat) (ks ms : List Nat) : Bool :=
  Nat.blt Y (Nat.pow 2 (Nat.mul (Nat.add w 1) n)) && Nat.beq (Nat.land Y G) 0 &&
    Nat.beq (Nat.land (Nat.xor G (zOf w Y O G v)) (imsk w ms)) (Nat.xor G (zOf w Y O G v)) &&
    msOK kb k0 n KS ks ms

/-- The key `v` against its bucket. -/
def keyOK (w β s kb k0 : Nat) (BK : List (List Cell)) (v : Nat) (ks ms : List Nat) : Bool :=
  keyCell w kb k0 (bget w β s BK v).1 (bget w β s BK v).2.1 (bget w β s BK v).2.2
    (Nat.div (Nat.sub (Nat.pow 2 (Nat.mul (Nat.add w 1) (bget w β s BK v).1)) 1)
      (Nat.sub (Nat.pow 2 (Nat.add w 1)) 1))
    (Nat.mul (Nat.pow 2 w) (Nat.div (Nat.sub (Nat.pow 2 (Nat.mul (Nat.add w 1) (bget w β s BK v).1)) 1)
      (Nat.sub (Nat.pow 2 (Nat.add w 1)) 1)))
    v ks ms

/-- One query; the certificate is `(ks, ms₁, ms₂)`: hit blocks, matched entries of both keys. -/
def qCore4 (N B E1 W w i3 β s kb CS k0 c0 A : Nat) (BK : List (List Cell)) (l0 x t : Nat)
    (ks ms1 ms2 : List Nat) : Bool :=
  Nat.beq (Nat.land (Nat.shiftRight (Nat.shiftRight x A) t) 1) 1 && Nat.ble l0 (Nat.add A t) &&
    Nat.ble (Nat.add l0 (Nat.add (Nat.sub A 1) w)) W &&
    cond (Nat.ble A (Nat.sub (Nat.add A t) l0))
      (Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 (Nat.sub N 1)) (cOf W CS (Nat.sub N 1))) (Nat.pow 2 W)) 1 &&
        k1Loop B E1 W i3 A (Nat.pow 2 A) (Nat.pow 2 W) k0 x l0
          (Nat.sub (Nat.add (Nat.sub (Nat.add A t) l0) 1) A) A (cOf W CS (Nat.sub N 1)))
      true &&
    keyOK w β s kb k0 BK (hq w A c0 l0) ks ms1 &&
    keyOK w β s kb k0 BK (Nat.mod (Nat.sub (Nat.add (hq w A c0 l0) (Nat.pow 2 w)) 1) (Nat.pow 2 w)) ks ms2 &&
    hitsOK N B E1 W CS A k0 x l0 (Nat.sub (Nat.add A t) l0) ks

def qBody4 (N B E1 W w i3 β s kb CS k0 c0 A : Nat) (BK : List (List Cell)) (l0 : Nat)
    (q : List Nat × List Nat × List Nat) : Bool :=
  qCore4 N B E1 W w i3 β s kb CS k0 c0 A BK l0
    (Nat.mod (Nat.mul c0 (Nat.sub (Nat.add (Nat.pow 2 W) 1) (Nat.pow 2 l0))) (Nat.pow 2 W))
    (lowScan (Nat.shiftRight (Nat.mod (Nat.mul c0 (Nat.sub (Nat.add (Nat.pow 2 W) 1) (Nat.pow 2 l0)))
      (Nat.pow 2 W)) A) W 0) q.1 q.2.1 q.2.2

def qLoop4 (N B E1 W w i3 β s kb CS k0 c0 A : Nat) (BK : List (List Cell)) :
    List (List Nat × List Nat × List Nat) → Nat → Bool :=
  List.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun q _ ih l0 => qBody4 N B E1 W w i3 β s kb CS k0 c0 A BK l0 q && ih (Nat.add l0 1))

/-- The checker for first rise `k₀ < N` and `ℓ₀ ∈ [l, l + cs.length)`. -/
def chunkOK4 (N B E1 W w i3 β s kb : Nat) (BK : List (List Cell)) (CS k0 c0 l : Nat)
    (cs : List (List Nat × List Nat × List Nat)) : Bool :=
  Nat.ble 1 k0 && Nat.blt k0 N && Nat.ble 1 l && Nat.ble 1 w && Nat.ble (Nat.add w N) (Nat.add B 3) &&
    Nat.ble (Nat.add l cs.length) (Nat.add W 1) &&
    Nat.beq (Nat.mod (Nat.mul 3 i3) (Nat.pow 2 W)) 1 &&
    Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 k0) c0) (Nat.pow 2 W)) 1 &&
    qLoop4 N B E1 W w i3 β s kb CS k0 c0 (Nat.sub N k0) BK cs l

/-! ## Soundness of the queries -/

theorem testBit_imsk {w p : Nat} : ∀ ms : List Nat, (imsk w ms).testBit p = true →
    ∃ i, i ∈ ms ∧ p = (w + 1) * i + w := by
  intro ms
  induction ms with
  | nil => intro h; exact absurd h (by rw [show imsk w [] = 0 from rfl, Nat.zero_testBit]; decide)
  | cons i ms ih =>
    intro h
    have e : imsk w (i :: ms) = Nat.lor (Nat.shiftLeft 1 (Nat.add (Nat.mul (Nat.add w 1) i) w)) (imsk w ms) :=
      rfl
    rw [e, Nat.lor_eq, Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with h | h
    · rw [shl_eq'', Nat.shiftLeft_eq, Nat.one_mul, Nat.testBit_two_pow] at h
      refine ⟨i, List.mem_cons.mpr (Or.inl rfl), ?_⟩
      have := of_decide_eq_true h
      simp only [Nat.add_eq, Nat.mul_eq] at this
      omega
    · obtain ⟨i', hi', hp⟩ := ih h
      exact ⟨i', List.mem_cons.mpr (Or.inr hi'), hp⟩

theorem lmem_true {K : Nat} : ∀ ks : List Nat, lmem K ks = true → K ∈ ks := by
  intro ks
  induction ks with
  | nil => intro h; exact absurd (show false = true from h) Bool.false_ne_true
  | cons a ks ih =>
    intro h
    have e : lmem K (a :: ks) = (Nat.beq a K || lmem K ks) := rfl
    rw [e, Bool.or_eq_true, Nat.beq_eq] at h
    rcases h with h | h
    · exact List.mem_cons.mpr (Or.inl h.symm)
    · exact List.mem_cons.mpr (Or.inr (ih h))

theorem msOK_mem {kb k0 n KS : Nat} {ks : List Nat} : ∀ ms : List Nat, msOK kb k0 n KS ks ms = true →
    ∀ i, i ∈ ms → i < n ∧ (fld kb KS i ≤ k0 ∨ fld kb KS i ∈ ks) := by
  intro ms
  induction ms with
  | nil => intro _ i hi; simp at hi
  | cons a ms ih =>
    intro h i hi
    have e : msOK kb k0 n KS ks (a :: ms) =
        ((Nat.blt a n && (Nat.ble (fld kb KS a) k0 || lmem (fld kb KS a) ks)) && msOK kb k0 n KS ks ms) := rfl
    rw [e, Bool.and_eq_true] at h
    rcases List.mem_cons.mp hi with hia | hi'
    · subst hia
      have h1 := h.1
      rw [Bool.and_eq_true, Nat.blt_eq, Bool.or_eq_true, Nat.ble_eq] at h1
      refine ⟨h1.1, ?_⟩
      rcases h1.2 with h2 | h2
      · exact Or.inl h2
      · exact Or.inr (lmem_true ks h2)
    · exact ih h.2 i hi'

/-- A matching entry of the key's bucket is listed, hence its block is `≤ k₀` or a hit block. -/
theorem keyOK_sound {w β s kb k0 : Nat} {BK : List (List Cell)} {v K : Nat} {ks ms : List Nat}
    (h : keyOK w β s kb k0 BK v ks ms = true) (hv : v < 2 ^ w) (hin : InC w kb (bget w β s BK v) v K) :
    K ≤ k0 ∨ K ∈ ks := by
  obtain ⟨i, hi, hval, hK⟩ := hin
  -- name the cell
  obtain ⟨e, he⟩ : ∃ e, e = bget w β s BK v := ⟨_, rfl⟩
  rw [← he] at hi hval hK
  have h' : keyCell w kb k0 e.1 e.2.1 e.2.2
      (Nat.div (Nat.sub (Nat.pow 2 (Nat.mul (Nat.add w 1) e.1)) 1) (Nat.sub (Nat.pow 2 (Nat.add w 1)) 1))
      (Nat.mul (Nat.pow 2 w) (Nat.div (Nat.sub (Nat.pow 2 (Nat.mul (Nat.add w 1) e.1)) 1)
        (Nat.sub (Nat.pow 2 (Nat.add w 1)) 1))) v ks ms = true := by
    rw [he]; exact h
  simp only [keyCell, Bool.and_eq_true, Nat.blt_eq, Nat.beq_eq] at h'
  obtain ⟨⟨⟨hYlt, hYG⟩, hZ⟩, hms⟩ := h'
  have hO := ones_eq_div (f := w + 1) (n := e.1) (by omega)
  simp only [Nat.add_eq, Nat.mul_eq, Nat.sub_eq, div_eq', pow_eq', Nat.land_eq] at hYlt hYG hZ hO
  rw [hO] at hYG hZ
  have z1 := zf v hv e.1 e.2.1 hYlt hYG i hi
  have g1 := gbit (w := w) e.1 i hi
  have hbit : (Nat.xor (2 ^ w * ones (w + 1) e.1) (zOf w e.2.1 (ones (w + 1) e.1)
      (2 ^ w * ones (w + 1) e.1) v)).testBit ((w + 1) * i + w) = true := by
    have ez : zOf w e.2.1 (ones (w + 1) e.1) (2 ^ w * ones (w + 1) e.1) v =
        ((e.2.1 ^^^ v * ones (w + 1) e.1) + (2 ^ w - 1) * ones (w + 1) e.1) &&& (2 ^ w * ones (w + 1) e.1) :=
      rfl
    rw [ez, Nat.xor_eq, Nat.testBit_xor, z1, g1, hval]
    simp
  rw [← hZ, Nat.testBit_and, Bool.and_eq_true] at hbit
  obtain ⟨i', hi'ms, hp⟩ := testBit_imsk ms hbit.2
  have hii : i' = i := by
    have : (w + 1) * i' = (w + 1) * i := by omega
    exact Nat.eq_of_mul_eq_mul_left (by omega) this
  subst hii
  obtain ⟨_, hc⟩ := msOK_mem ms hms i' hi'ms
  rw [hK] at hc
  exact hc

/-- **Soundness of one query.** -/
theorem qCore4_sound {N B E1 W w i3 β s kb CS k0 c0 A l0 x t : Nat} {BK : List (List Cell)}
    {ks ms1 ms2 : List Nat}
    (h : qCore4 N B E1 W w i3 β s kb CS k0 c0 A BK l0 x t ks ms1 ms2 = true)
    (hi : 3 * i3 % 2 ^ W = 1) (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hA : A = N - k0) (hk0 : 1 ≤ k0)
    (hkN : k0 < N) (hl0 : 1 ≤ l0) (hl0W : l0 ≤ W) (hw1 : 1 ≤ w) (hw : w + N ≤ B + 3)
    (hx : x = c0 * (2 ^ W + 1 - 2 ^ l0) % 2 ^ W) (hB : BFull N w W i3 β s kb BK) : LCond B A k0 l0 := by
  simp only [qCore4, Bool.and_eq_true, Nat.beq_eq, Nat.ble_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨hbit, hlt⟩, hjW⟩, hloop⟩, hk1⟩, hk2⟩, hhits⟩ := h
  simp only [Nat.add_eq, Nat.sub_eq] at hlt hjW hhits
  have hz : x.testBit (A + t) = true := by
    have h1 := testBit_of_land hbit
    rwa [shiftRight_eq', Nat.testBit_shiftRight] at h1
  have hxW : x < 2 ^ W := by rw [hx]; exact Nat.mod_lt _ (Nat.two_pow_pos _)
  have hzW : A + t < W := testBit_lt_of_lt hxW hz
  intro k1 hk1' a a1 l1 k2 a2 ha hl1 hk2' h0 h1
  apply Nat.le_of_not_lt
  intro hbad
  rcases Nat.lt_or_ge k1 (1 + (A + t - l0)) with hk | hk
  swap
  · have hm := mod_eq_of_rel hc0 h0 (j := A + t + 1) (by omega) (by omega) (by omega)
    have hxm := x_mod (c0 := c0) (W := W) (j := A + t + 1) (l0 := l0) (by omega) (by omega)
    rw [← hxm, ← hx] at hm
    have e := congrArg (fun z => Nat.testBit z (A + t)) hm
    simp [Nat.testBit_mod_two_pow, testBit_small ha (Nat.le_add_right A t), hz] at e
  rcases Nat.lt_or_ge k1 A with hkA | hkA
  swap
  · have hcap : A ≤ A + t - l0 := by omega
    have hb : Nat.ble A (Nat.sub (Nat.add A t) l0) = true := by rw [Nat.ble_eq]; exact hcap
    rw [hb, Bool.cond_true, Bool.and_eq_true, Nat.beq_eq] at hloop
    obtain ⟨hcN, hl⟩ := hloop
    simp only [mod_eq', Nat.mul_eq, pow_eq', Nat.sub_eq, Nat.add_eq] at hcN hl
    have hcN' : 3 ^ (k0 + A - 1) * cOf W CS (N - 1) % 2 ^ W = 1 := by
      rw [show k0 + A - 1 = N - 1 by omega]; exact hcN
    have := k1Loop_sound (B := B) (E1 := E1) (A := A) hi hc0 hx hl0W _ A _ hl hcN' (by omega) k1 hkA
      (by omega)
    have := this a a1 l1 k2 a2 ha hl1 hk2' h0 h1
    omega
  -- `1 ≤ k₁ < A`: the bucketed join
  have hc := inv_pow hi (k0 + k1)
  have hkey := key (N := N) (B := B) (w := w) (W := W) hc0 hc h0 h1 (by rw [← hA]; exact ha) hl0 hk1'
    (by omega) hl1 (by omega) hw hbad
  rw [← hA] at hkey
  obtain ⟨L, hL⟩ : ∃ L, L = N + w - 1 - (k0 + k1) := ⟨_, rfl⟩
  have hLb : L = bL N w (k0 + k1) := by rw [hL, bL_eq]
  obtain ⟨l1s, hl1s⟩ : ∃ x, x = min l1 L := ⟨_, rfl⟩
  rw [← hL, ← hl1s] at hkey
  have hl1s1 : 1 ≤ l1s := by rw [hl1s]; exact Nat.le_min.mpr ⟨hl1, by omega⟩
  have hl1sL : l1s ≤ L := by rw [hl1s]; exact Nat.min_le_right _ _
  have hin := hB (k0 + k1) (by omega) (by omega) (l1s - 1) (by omega)
  rw [Nat.sub_add_cancel hl1s1] at hin
  obtain ⟨hh, hhd⟩ : ∃ h, h = hq w A c0 l0 := ⟨_, rfl⟩
  have hhlt : hh < 2 ^ w := by rw [hhd, hq_eq]; exact Nat.mod_lt _ (Nat.two_pow_pos _)
  have hK : k0 + k1 ≤ k0 ∨ k0 + k1 ∈ ks := by
    rcases hkey with e | e
    · rw [e] at hin
      exact keyOK_sound hk1 (by rw [← hhd]; exact hhlt) hin
    · have e2 := pred_mod (yf_lt _ _ _ _ _) e
      rw [e2] at hin
      refine keyOK_sound hk2 (Nat.mod_lt _ (Nat.two_pow_pos _)) ?_
      exact hin
  rcases hK with hK | hKm
  · omega
  obtain ⟨_, _, hK'c⟩ := hitsOK_mem ks hhits (k0 + k1) hKm
  rcases hK'c with hcap | ⟨hcK, htok⟩
  · omega
  · rw [show k0 + k1 - k0 = k1 by omega] at htok
    have := tOK_sound htok hc0 hcK hx hl0W a a1 l1 k2 a2 ha hl1 hk2' h0 h1
    omega

theorem qLoop4_sound {N B E1 W w i3 β s kb CS k0 c0 A : Nat} {BK : List (List Cell)}
    (hi : 3 * i3 % 2 ^ W = 1) (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hA : A = N - k0) (hk0 : 1 ≤ k0)
    (hkN : k0 < N) (hw1 : 1 ≤ w) (hw : w + N ≤ B + 3) (hB : BFull N w W i3 β s kb BK) :
    ∀ cs : List (List Nat × List Nat × List Nat), ∀ l,
      qLoop4 N B E1 W w i3 β s kb CS k0 c0 A BK cs l = true → 1 ≤ l → l + cs.length ≤ W + 1 →
      ∀ l0, l ≤ l0 → l0 < l + cs.length → LCond B A k0 l0 := by
  intro cs
  induction cs with
  | nil => intro l _ _ _ l0 h1 h2; simp at h2; omega
  | cons q cs ih =>
    intro l h hl hW l0 h1 h2
    have e : qLoop4 N B E1 W w i3 β s kb CS k0 c0 A BK (q :: cs) l =
        (qBody4 N B E1 W w i3 β s kb CS k0 c0 A BK l q &&
          qLoop4 N B E1 W w i3 β s kb CS k0 c0 A BK cs (Nat.add l 1)) := rfl
    rw [e, Bool.and_eq_true] at h
    simp only [List.length_cons] at hW h2
    rcases Nat.eq_or_lt_of_le h1 with he | hlt
    · subst he
      exact qCore4_sound h.1 hi hc0 hA hk0 hkN hl (by omega) hw1 hw rfl hB
    · exact ih (l + 1) h.2 (by omega) (by omega) l0 hlt (by omega)

/-- **Soundness of the chunk checker.** -/
theorem chunk4_sound {N B E1 W w i3 β s kb CS k0 c0 l : Nat} {BK : List (List Cell)}
    {cs : List (List Nat × List Nat × List Nat)}
    (h : chunkOK4 N B E1 W w i3 β s kb BK CS k0 c0 l cs = true) (hB : BFull N w W i3 β s kb BK) :
    LRange3 N B k0 l (l + cs.length) := by
  simp only [chunkOK4, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, Nat.beq_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨hk0, hkN⟩, hl⟩, hw1⟩, hw⟩, hW⟩, hi⟩, hc0⟩, hq⟩ := h
  simp only [Nat.add_eq, Nat.mul_eq, Nat.sub_eq, mod_eq', pow_eq'] at hw hW hi hc0
  intro l0 h1 h2
  rw [aOf_lt hkN]
  exact qLoop4_sound hi hc0 rfl hk0 hkN hw1 hw hB cs l hq hl hW l0 h1 h2

end MCycles.Join4
