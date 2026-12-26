import MCycles.PESF.Glue

/-!
# PESF: the columns of the piece matrices, transposed once

Pass 2 of bucket `r` reads column `r` of the piece matrices `PM`, `NM` (one row per chunk). With
`col r PM` every Q theorem walks `r` entries of every row: `O(r · chunks)` kernel steps per bucket, which
dominates for `2^b ≥ 512` buckets. Instead the generator writes the transposed matrices `QC`, `QN` (one
row per bucket), one theorem checks `tr (2^b) PM = QC` and `tr (2^b) NM = QN` (`O(chunks · 2^b)` once),
and the Q theorems read `nthL QC r` (`O(r)` per bucket). `q2_ofT` turns them into `Q2`.
-/

namespace MCycles.PESF

/-- prepend the entries of `l` to the rows of `acc` (entry `i` to row `i`; missing entries are `0`) -/
def consCol (l : List Nat) (acc : List (List Nat)) : List (List Nat) :=
  List.rec (motive := fun _ => List Nat → List (List Nat)) (fun _ => [])
    (fun a _ ih l => (nth l 0 :: a) :: ih (List.tail l)) acc l

/-- the transpose of a matrix (rows `M`), cut to `n` columns -/
def tr (n : Nat) : List (List Nat) → List (List Nat) :=
  List.rec (motive := fun _ => List (List Nat)) (List.replicate n []) (fun l _ ih => consCol l ih)

/-- Boolean equality of lists of numbers -/
def eqL : List Nat → List Nat → Bool :=
  List.rec (motive := fun _ => List Nat → Bool)
    (fun m => List.rec (motive := fun _ => Bool) true (fun _ _ _ => false) m)
    (fun a _ ih m => List.rec (motive := fun _ => Bool) false (fun b m' _ => Nat.beq a b && ih m') m)

/-- Boolean equality of matrices -/
def eqLL : List (List Nat) → List (List Nat) → Bool :=
  List.rec (motive := fun _ => List (List Nat) → Bool)
    (fun m => List.rec (motive := fun _ => Bool) true (fun _ _ _ => false) m)
    (fun a _ ih m => List.rec (motive := fun _ => Bool) false (fun b m' _ => eqL a b && ih m') m)

theorem eqL_eq : ∀ a b : List Nat, eqL a b = true → a = b := by
  intro a
  induction a with
  | nil => intro b h; cases b with
    | nil => rfl
    | cons _ _ => exact absurd h (by simp [eqL])
  | cons x a ih => intro b h; cases b with
    | nil => exact absurd h (by simp [eqL])
    | cons y b =>
      have h' : Nat.beq x y = true ∧ eqL a b = true := by simpa [eqL] using h
      rw [Nat.eq_of_beq_eq_true h'.1, ih b h'.2]

theorem eqLL_eq : ∀ a b : List (List Nat), eqLL a b = true → a = b := by
  intro a
  induction a with
  | nil => intro b h; cases b with
    | nil => rfl
    | cons _ _ => exact absurd h (by simp [eqLL])
  | cons x a ih => intro b h; cases b with
    | nil => exact absurd h (by simp [eqLL])
    | cons y b =>
      have h' : eqL x y = true ∧ eqLL a b = true := by simpa [eqLL] using h
      rw [eqL_eq x y h'.1, ih b h'.2]

theorem nth_tail (l : List Nat) (i : Nat) : nth (List.tail l) i = nth l (i + 1) := by
  cases l with
  | nil => cases i <;> rfl
  | cons x l => rfl

theorem consCol_length : ∀ (acc : List (List Nat)) (l : List Nat), (consCol l acc).length = acc.length := by
  intro acc
  induction acc with
  | nil => intro l; rfl
  | cons a acc ih => intro l; exact congrArg (· + 1) (ih (List.tail l))

theorem nthL_consCol : ∀ (acc : List (List Nat)) (l : List Nat) (i : Nat), i < acc.length →
    nthL (consCol l acc) i = nth l i :: nthL acc i := by
  intro acc
  induction acc with
  | nil => intro l i h; exact absurd h (Nat.not_lt_zero _)
  | cons a acc ih =>
    intro l i h
    cases i with
    | zero => rfl
    | succ i =>
      show nthL (consCol (List.tail l) acc) i = nth l (i + 1) :: nthL acc i
      rw [ih (List.tail l) i (by simpa using h), nth_tail]

theorem tr_length (n : Nat) : ∀ M : List (List Nat), (tr n M).length = n := by
  intro M
  induction M with
  | nil => exact List.length_replicate ..
  | cons l M ih => exact (consCol_length _ l).trans ih

theorem nthL_replicate_nil : ∀ n r : Nat, r < n → nthL (List.replicate n []) r = [] := by
  intro n
  induction n with
  | zero => intro r h; exact absurd h (Nat.not_lt_zero _)
  | succ n ih => intro r h; cases r with
    | zero => rfl
    | succ r => exact ih r (by omega)

theorem nthL_tr (n r : Nat) (hr : r < n) : ∀ M : List (List Nat), nthL (tr n M) r = col r M := by
  intro M
  induction M with
  | nil => exact nthL_replicate_nil n r hr
  | cons l M ih =>
    show nthL (consCol l (tr n M)) r = nth l r :: col r M
    rw [nthL_consCol _ l r (by rw [tr_length]; exact hr), ih]

/-- Pass 2 of bucket `r` on the transposed matrices gives `Q2`. -/
theorem q2_ofT {p : Prm} {PM NM QC QN : List (List Nat)} {r d : Nat} {ms : List Nat} {lists : List (List Nat)}
    (hT : eqLL (tr (2 ^ p.b) PM) QC = true) (hTN : eqLL (tr (2 ^ p.b) NM) QN = true)
    (hr : Nat.blt r (2 ^ p.b) = true)
    (h : pass2 p r d (nthL QC r) (nthL QN r) (nthL QC ((r + 1) % 2 ^ p.b)) (nthL QN ((r + 1) % 2 ^ p.b)) ms lists
      = true) :
    Q2 p PM NM r := by
  have hr' : r < 2 ^ p.b := Nat.le_of_ble_eq_true hr
  have h1 : (r + 1) % 2 ^ p.b < 2 ^ p.b := Nat.mod_lt _ (Nat.two_pow_pos _)
  rw [← eqLL_eq _ _ hT, ← eqLL_eq _ _ hTN, nthL_tr _ _ hr', nthL_tr _ _ hr', nthL_tr _ _ h1,
    nthL_tr _ _ h1] at h
  exact ⟨d, ms, lists, h⟩

end MCycles.PESF
