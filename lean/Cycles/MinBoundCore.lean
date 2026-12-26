import Mathlib
import Collatz.Defs

/-!
# A kernel-checked bound for the minimum of a `3x + 1` cycle (T0034)

We prove, for `n < 2^j · L`, that `n ≤ 1` or some iterate `T^k n` of the shortcut map is `< n`, by a
computation that the kernel checks (`decide +kernel`; nothing is evaluated outside the kernel). From it,
`∀ n, 0 < n → n ≤ 2^K → Reaches T n 1` follows by strong induction (`reaches_of_drop`), which is
exactly the shape of Bařina's hypothesis `hX` with `K` in place of `71`.

**Sieve (Terras).** A node `(i, r, t, c)` is *valid* if `r < 2^i` and `T^i (r + 2^i m) = t + 3^c m`
for every `m`. The root `(0, 0, 0, 0)` is valid, and appending the bit `b` gives a valid child
(`valid_kid`). A node is *closed* if `3^c < 2^i`, `t ≤ r` and (`t < r` or `r ≤ 1`): then every
`n = r + 2^i m ≥ 2` drops, `T^i n < n` (`closed_sound`). `tree leaf d i r t c` walks the `2^d`
descendants of depth `i + d`, stops at closed nodes and calls `leaf` on the open nodes of depth
`i + d`.

**Packed lanes.** For an open node `(j, r, t, c)` the `L` numbers `n_m = r + 2^j m` (`m < L`) are run
in parallel: `X = Σ_m 2^{S m} x_m` holds one lane of `S` bits per number, and one step of `T` with
"zero the lane once it is below its start" is a handful of big-number operations (`STEP`, `ZERO`),
each of which the kernel performs with GMP. `OVOK` checks after every step that every lane is
`< 2^{S-2}`, so that no lane overflows into the next one; nothing about the size of the orbits is
assumed. The run succeeds when `X = 0`, i.e. every lane has dropped below its start.
-/

namespace Cycles.MinBound

open Collatz

/-! ## Packed lanes -/

/-- `pkf S f L = Σ_{m<L} 2^{S m} f m`. -/
def pkf (S : ℕ) (f : ℕ → ℕ) : ℕ → ℕ :=
  Nat.rec (motive := fun _ => ℕ) 0 (fun L ih => Nat.add ih (Nat.mul (Nat.pow 2 (Nat.mul S L)) (f L)))

theorem pkf_zero (S : ℕ) (f : ℕ → ℕ) : pkf S f 0 = 0 := rfl

theorem pkf_succ (S : ℕ) (f : ℕ → ℕ) (L : ℕ) : pkf S f (L + 1) = pkf S f L + 2 ^ (S * L) * f L :=
  rfl

theorem pkf_congr (S : ℕ) (f g : ℕ → ℕ) : ∀ L, (∀ m < L, f m = g m) → pkf S f L = pkf S g L
  | 0, _ => rfl
  | L + 1, h => by
    rw [pkf_succ, pkf_succ, pkf_congr S f g L (fun m hm => h m (by omega)), h L (by omega)]

theorem pkf_add (S : ℕ) (f g : ℕ → ℕ) :
    ∀ L, pkf S f L + pkf S g L = pkf S (fun m => f m + g m) L
  | 0 => rfl
  | L + 1 => by
    rw [pkf_succ, pkf_succ, pkf_succ, ← pkf_add S f g L]
    ring

theorem pkf_mul (S : ℕ) (f : ℕ → ℕ) (c : ℕ) : ∀ L, c * pkf S f L = pkf S (fun m => c * f m) L
  | 0 => by rw [pkf_zero, pkf_zero, mul_zero]
  | L + 1 => by
    rw [pkf_succ, pkf_succ, ← pkf_mul S f c L]
    ring

theorem pkf_sub (S : ℕ) (f g : ℕ → ℕ) (L : ℕ) (h : ∀ m < L, g m ≤ f m) :
    pkf S f L - pkf S g L = pkf S (fun m => f m - g m) L := by
  have e := pkf_add S (fun m => f m - g m) g L
  rw [pkf_congr S (fun m => f m - g m + g m) f L (fun m hm => Nat.sub_add_cancel (h m hm))] at e
  omega

theorem pkf_div (S : ℕ) (f g : ℕ → ℕ) (d L : ℕ) (hd : 0 < d) (h : ∀ m < L, f m = d * g m) :
    pkf S f L / d = pkf S g L := by
  rw [pkf_congr S f (fun m => d * g m) L h, ← pkf_mul, Nat.mul_div_cancel_left _ hd]

theorem pkf_lt (S : ℕ) (f : ℕ → ℕ) : ∀ L, (∀ m < L, f m < 2 ^ S) → pkf S f L < 2 ^ (S * L)
  | 0, _ => by rw [pkf_zero]; positivity
  | L + 1, h => by
    rw [pkf_succ]
    have h1 := pkf_lt S f L (fun m hm => h m (by omega))
    have h2 := h L (by omega)
    calc pkf S f L + 2 ^ (S * L) * f L < 2 ^ (S * L) + 2 ^ (S * L) * f L := by omega
      _ = 2 ^ (S * L) * (f L + 1) := by ring
      _ ≤ 2 ^ (S * L) * 2 ^ S := Nat.mul_le_mul_left _ h2
      _ = 2 ^ (S * (L + 1)) := by rw [← pow_add]; ring_nf

theorem pkf_eq_zero (S : ℕ) (f : ℕ → ℕ) : ∀ L, pkf S f L = 0 → ∀ m < L, f m = 0
  | 0, _, m, hm => absurd hm (Nat.not_lt_zero _)
  | L + 1, h, m, hm => by
    rw [pkf_succ] at h
    have h1 : pkf S f L = 0 := by omega
    have h2 : 2 ^ (S * L) * f L = 0 := by omega
    rcases Nat.lt_succ_iff_lt_or_eq.1 hm with hm | rfl
    · exact pkf_eq_zero S f L h1 m hm
    · exact (Nat.mul_eq_zero.1 h2).resolve_left (by positivity)

theorem land_split {A B a b n : ℕ} (hA : A < 2 ^ n) (hB : B < 2 ^ n) :
    (A + 2 ^ n * a) &&& (B + 2 ^ n * b) = (A &&& B) + 2 ^ n * (a &&& b) := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [add_comm A, add_comm B, add_comm (A &&& B), Nat.testBit_land,
    Nat.testBit_two_pow_mul_add _ hA, Nat.testBit_two_pow_mul_add _ hB,
    Nat.testBit_two_pow_mul_add _ (Nat.and_lt_two_pow _ hB)]
  split_ifs <;> simp

theorem pkf_land (S : ℕ) (f g : ℕ → ℕ) : ∀ L, (∀ m < L, f m < 2 ^ S) → (∀ m < L, g m < 2 ^ S) →
    pkf S f L &&& pkf S g L = pkf S (fun m => f m &&& g m) L
  | 0, _, _ => by simp [pkf_zero]
  | L + 1, hf, hg => by
    rw [pkf_succ, pkf_succ, pkf_succ,
      land_split (pkf_lt S f L (fun m hm => hf m (by omega))) (pkf_lt S g L (fun m hm => hg m (by omega))),
      pkf_land S f g L (fun m hm => hf m (by omega)) (fun m hm => hg m (by omega))]

/-! ## Lane lemmas -/

theorem land_low {x S : ℕ} (h : x < 2 ^ S) : x &&& (2 ^ S - 1) = x := by
  rw [Nat.and_two_pow_sub_one_eq_mod, Nat.mod_eq_of_lt h]

theorem testBit_top {v k : ℕ} (h : v < 2 ^ (k + 1)) : v.testBit k = decide (2 ^ k ≤ v) := by
  rw [Nat.testBit_eq_decide_div_mod_eq]
  have hq : v / 2 ^ k < 2 := by
    rw [Nat.div_lt_iff_lt_mul (by positivity)]
    rw [pow_succ] at h
    linarith
  have e : 2 ^ k ≤ v ↔ 1 ≤ v / 2 ^ k := by
    rw [Nat.le_div_iff_mul_le (by positivity), one_mul]
  by_cases hv : 2 ^ k ≤ v
  · have : v / 2 ^ k = 1 := le_antisymm (Nat.lt_succ_iff.1 hq) (e.1 hv)
    simp [this, hv]
  · have : v / 2 ^ k = 0 := by
      by_contra hne
      exact hv (e.2 (Nat.pos_of_ne_zero hne))
    simp [this, hv]

theorem land_top {v k : ℕ} (h : v < 2 ^ (k + 1)) :
    v &&& 2 ^ k = if 2 ^ k ≤ v then 2 ^ k else 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_land, Nat.testBit_two_pow]
  by_cases hik : k = i
  · subst hik
    rw [testBit_top h]
    split_ifs with hv
    · simp [hv]
    · simp [hv]
  · split_ifs <;> simp [hik]

theorem land_hi2 {x k : ℕ} (h : x < 2 ^ (k + 2)) (h0 : x &&& (3 * 2 ^ k) = 0) : x < 2 ^ k := by
  by_contra hx
  push Not at hx
  have hq1 : 1 ≤ x / 2 ^ k := by rw [Nat.le_div_iff_mul_le (by positivity), one_mul]; exact hx
  have hq4 : x / 2 ^ k < 4 := by
    rw [Nat.div_lt_iff_lt_mul (by positivity)]
    calc x < 2 ^ (k + 2) := h
      _ = 4 * 2 ^ k := by ring
  have hb0 := congrArg (fun y => Nat.testBit y k) h0
  have hb1 := congrArg (fun y => Nat.testBit y (k + 1)) h0
  rw [Nat.testBit_land, Nat.zero_testBit, Nat.testBit_eq_decide_div_mod_eq,
    Nat.testBit_eq_decide_div_mod_eq] at hb0 hb1
  have g0 : 3 * 2 ^ k / 2 ^ k = 3 := Nat.mul_div_cancel _ (by positivity)
  have g1 : 3 * 2 ^ k / 2 ^ (k + 1) = 1 := by
    rw [pow_succ, ← Nat.div_div_eq_div_mul, g0]
  have d1 : x / 2 ^ (k + 1) = x / 2 ^ k / 2 := by rw [pow_succ, Nat.div_div_eq_div_mul]
  rw [g0] at hb0
  rw [g1, d1] at hb1
  set q := x / 2 ^ k
  interval_cases q <;> simp_all

/-! ## The packed operations -/

/-- One step of `T` in every lane: `x ↦ (x + (2x + 1)·(x mod 2)) / 2`. -/
def STEP (S ONES X : ℕ) : ℕ :=
  Nat.div (Nat.add X (Nat.land (Nat.add (Nat.mul 2 X) ONES)
    (Nat.mul (Nat.land X ONES) (Nat.sub (Nat.pow 2 S) 1)))) 2

/-- Zero every lane that is below its start: `y ↦ if s ≤ y then y else 0`. -/
def ZERO (S HH SV Y : ℕ) : ℕ :=
  Nat.land Y (Nat.mul (Nat.div (Nat.land (Nat.sub (Nat.add Y HH) SV) HH) (Nat.pow 2 (Nat.sub S 1)))
    (Nat.sub (Nat.pow 2 S) 1))

/-- Every lane is `< 2^{S-2}` (the two top bits of every lane are `0`). -/
def OVOK (GG X : ℕ) : Bool := Nat.beq (Nat.land X GG) 0

/-- Iterate `ZERO ∘ STEP` at most `fuel` times, checking `OVOK`, until `X = 0`. -/
def run (S ONES HH GG SV : ℕ) : ℕ → ℕ → Bool :=
  Nat.rec (motive := fun _ => ℕ → Bool) (fun X => Nat.beq X 0)
    (fun _ ih X => cond (Nat.beq X 0) true
      ((fun Y => and (OVOK GG Y) (ih Y)) (ZERO S HH SV (STEP S ONES X))))

/-- The lanes `n_m = r + 2^j m`, `m < L`, of an open node `(j, r, t, c)`, started at
`T^j n_m = t + 3^c m`. -/
def leafOK (S j L ONES HH GG IDX fuel r t c : ℕ) : Bool :=
  and (Nat.blt (Nat.add t (Nat.mul (Nat.pow 3 c) L)) (Nat.pow 2 (Nat.sub S 1)))
    (and (Nat.blt (Nat.add r (Nat.mul (Nat.pow 2 j) L)) (Nat.pow 2 (Nat.sub S 1)))
      (and (Nat.ble 1 r)
        ((fun SV => (fun X0 => and (OVOK GG X0) (run S ONES HH GG SV fuel X0))
            (ZERO S HH SV (Nat.add (Nat.mul t ONES) (Nat.mul (Nat.pow 3 c) IDX))))
          (Nat.add (Nat.mul r ONES) (Nat.mul (Nat.pow 2 j) IDX)))))

/-- The constants of the packed computation. -/
structure Consts (S L ONES HH GG IDX : ℕ) : Prop where
  two_le : 2 ≤ S
  ones : ONES = pkf S (fun _ => 1) L
  hh : HH = pkf S (fun _ => 2 ^ (S - 1)) L
  gg : GG = pkf S (fun _ => 3 * 2 ^ (S - 2)) L
  idx : IDX = pkf S (fun m => m) L

/-! ## Semantics of the packed operations -/

section packed

variable {S L ONES HH GG IDX : ℕ}

theorem S_eq (h : Consts S L ONES HH GG IDX) : S = (S - 2) + 2 := by have := h.two_le; omega

theorem T_lt {x S : ℕ} (hS : 2 ≤ S) (h : x < 2 ^ (S - 2)) : T x < 2 ^ (S - 1) := by
  have e : 2 ^ (S - 1) = 2 * 2 ^ (S - 2) := by
    rw [← pow_succ']; congr 1; omega
  unfold T
  split_ifs <;> omega

theorem step_sem (hc : Consts S L ONES HH GG IDX) (x : ℕ → ℕ) (hx : ∀ m < L, x m < 2 ^ (S - 2)) :
    STEP S ONES (pkf S x L) = pkf S (fun m => T (x m)) L := by
  have hS := hc.two_le
  have p2 : 2 ^ (S - 2) * 4 = 2 ^ S := by rw [show (4 : ℕ) = 2 ^ 2 by norm_num, ← pow_add]; congr 1; omega
  have hxS : ∀ m < L, x m < 2 ^ S := fun m hm => by have := hx m hm; omega
  have h1S : (1 : ℕ) < 2 ^ S := Nat.one_lt_two_pow (by omega)
  show (pkf S x L + ((2 * pkf S x L + ONES) &&& ((pkf S x L &&& ONES) * (2 ^ S - 1)))) / 2 = _
  have hp : 0 < 2 ^ (S - 2) := by positivity
  have e1 : pkf S x L &&& ONES = pkf S (fun m => x m % 2) L := by
    rw [hc.ones, pkf_land S x (fun _ => 1) L hxS (fun _ _ => h1S)]
    exact pkf_congr S _ _ L (fun m _ => Nat.and_one_is_mod _)
  have e2 : (pkf S x L &&& ONES) * (2 ^ S - 1) = pkf S (fun m => (2 ^ S - 1) * (x m % 2)) L := by
    rw [e1, Nat.mul_comm, pkf_mul]
  have e3 : 2 * pkf S x L + ONES = pkf S (fun m => 2 * x m + 1) L := by
    rw [hc.ones, pkf_mul, pkf_add]
  have e4 : pkf S (fun m => 2 * x m + 1) L &&& pkf S (fun m => (2 ^ S - 1) * (x m % 2)) L =
      pkf S (fun m => (2 * x m + 1) &&& ((2 ^ S - 1) * (x m % 2))) L :=
    pkf_land S _ _ L (fun m hm => by have := hx m hm; omega)
      (fun m hm => by
        have : x m % 2 ≤ 1 := by omega
        calc (2 ^ S - 1) * (x m % 2) ≤ (2 ^ S - 1) * 1 := Nat.mul_le_mul_left _ this
          _ < 2 ^ S := by omega)
  rw [e2, e3, e4, pkf_add]
  apply pkf_div S _ _ 2 L (by norm_num)
  intro m hm
  have hxm := hxS m hm
  rcases Nat.mod_two_eq_zero_or_one (x m) with h0 | h1
  · rw [h0, mul_zero, Nat.and_zero]
    unfold T; rw [if_pos h0]; omega
  · rw [h1, mul_one, land_low (by have := hx m hm; omega)]
    unfold T; rw [if_neg (by omega)]; omega

theorem zero_sem (hc : Consts S L ONES HH GG IDX) (y s : ℕ → ℕ)
    (hy : ∀ m < L, y m < 2 ^ (S - 1)) (hs : ∀ m < L, s m < 2 ^ (S - 1)) :
    ZERO S HH (pkf S s L) (pkf S y L) = pkf S (fun m => if s m ≤ y m then y m else 0) L := by
  have hS := hc.two_le
  have p1 : 2 ^ (S - 1) * 2 = 2 ^ S := by rw [← pow_succ]; congr 1; omega
  have k1 : S - 1 + 1 = S := by omega
  have hp : 0 < 2 ^ (S - 1) := by positivity
  show pkf S y L &&& ((pkf S y L + HH - pkf S s L &&& HH) / 2 ^ (S - 1) * (2 ^ S - 1)) = _
  rw [hc.hh, pkf_add, pkf_sub S _ _ L (fun m hm => by have := hs m hm; omega)]
  rw [pkf_land S _ _ L (fun m hm => by have := hy m hm; omega) (fun m hm => by omega)]
  rw [pkf_div S _ (fun m => if s m ≤ y m then 1 else 0) (2 ^ (S - 1)) L (by positivity)
    (fun m hm => by
      have hv : y m + 2 ^ (S - 1) - s m < 2 ^ (S - 1 + 1) := by
        rw [k1]; have := hy m hm; omega
      rw [land_top hv]
      by_cases h : s m ≤ y m
      · rw [if_pos (by omega), if_pos h, mul_one]
      · rw [if_neg (by omega), if_neg h, mul_zero])]
  rw [Nat.mul_comm, pkf_mul]
  rw [pkf_land S _ _ L (fun m hm => by have := hy m hm; omega)
    (fun m hm => by split_ifs <;> omega)]
  apply pkf_congr
  intro m hm
  by_cases h : s m ≤ y m
  · rw [if_pos h, if_pos h, mul_one, land_low (by have := hy m hm; omega)]
  · rw [if_neg h, if_neg h, mul_zero, Nat.and_zero]

theorem ovok_sem (hc : Consts S L ONES HH GG IDX) (x : ℕ → ℕ) (hx : ∀ m < L, x m < 2 ^ S)
    (h : OVOK GG (pkf S x L) = true) : ∀ m < L, x m < 2 ^ (S - 2) := by
  have hS := hc.two_le
  have e : S = (S - 2) + 2 := by omega
  change Nat.beq (pkf S x L &&& GG) 0 = true at h
  rw [hc.gg, pkf_land S _ _ L hx (fun m hm => by
    have hp : 0 < 2 ^ (S - 2) := by positivity
    calc 3 * 2 ^ (S - 2) < 4 * 2 ^ (S - 2) := by omega
      _ = 2 ^ S := by rw [show (4 : ℕ) = 2 ^ 2 by norm_num, ← pow_add]; congr 1; omega)] at h
  have h0 := pkf_eq_zero S _ L (Nat.eq_of_beq_eq_true h)
  intro m hm
  exact land_hi2 (by rw [← e]; exact hx m hm) (h0 m hm)

/-- One lane: `T`, then zero if below the start `s`. -/
def stepL (s x : ℕ) : ℕ := if s ≤ T x then T x else 0

theorem run_sound (hc : Consts S L ONES HH GG IDX) (s : ℕ → ℕ) (hs : ∀ m < L, s m < 2 ^ (S - 1)) :
    ∀ fuel (x : ℕ → ℕ), (∀ m < L, x m < 2 ^ (S - 2)) →
      run S ONES HH GG (pkf S s L) fuel (pkf S x L) = true →
      ∀ m < L, ∃ k, (stepL (s m))^[k] (x m) = 0 := by
  have hS := hc.two_le
  intro fuel
  induction fuel with
  | zero =>
    intro x _ h m hm
    exact ⟨0, pkf_eq_zero S x L (Nat.eq_of_beq_eq_true h) m hm⟩
  | succ f ih =>
    intro x hx h m hm
    simp only [run] at h
    by_cases h0 : pkf S x L = 0
    · exact ⟨0, pkf_eq_zero S x L h0 m hm⟩
    have hb : Nat.beq (pkf S x L) 0 = false := by
      cases hq : Nat.beq (pkf S x L) 0
      · rfl
      · exact absurd (Nat.eq_of_beq_eq_true hq) h0
    rw [hb, cond_false, Bool.and_eq_true] at h
    have hT : ∀ m < L, T (x m) < 2 ^ (S - 1) := fun m hm => T_lt hS (hx m hm)
    have e : ZERO S HH (pkf S s L) (STEP S ONES (pkf S x L)) =
        pkf S (fun m => stepL (s m) (x m)) L := by
      rw [step_sem hc x hx, zero_sem hc _ s hT hs]
      rfl
    rw [e] at h
    have hy : ∀ m < L, stepL (s m) (x m) < 2 ^ S := fun m hm => by
      have := hT m hm
      have : 2 ^ (S - 1) < 2 ^ S := Nat.pow_lt_pow_right (by norm_num) (by omega)
      unfold stepL; split_ifs <;> omega
    have hy2 := ovok_sem hc _ hy h.1
    obtain ⟨k, hk⟩ := ih _ hy2 h.2 m hm
    exact ⟨k + 1, by rw [Function.iterate_succ_apply]; exact hk⟩

end packed

/-! ## From lanes to orbits -/

/-- `n ≤ 1`, or some iterate drops below `n`. -/
def Drops (n : ℕ) : Prop := n ≤ 1 ∨ ∃ k, T^[k] n < n

theorem stepL_drop (n : ℕ) (hn : 1 ≤ n) : ∀ k y i,
    y = (if n ≤ T^[i] n then T^[i] n else 0) → (stepL n)^[k] y = 0 → ∃ k', T^[k'] n < n := by
  intro k
  induction k with
  | zero =>
    intro y i hy h0
    simp only [Function.iterate_zero, id] at h0
    by_cases hi : n ≤ T^[i] n
    · rw [if_pos hi] at hy; omega
    · exact ⟨i, by omega⟩
  | succ k ih =>
    intro y i hy h0
    by_cases hi : n ≤ T^[i] n
    · rw [if_pos hi] at hy
      rw [Function.iterate_succ_apply] at h0
      refine ih _ (i + 1) ?_ h0
      rw [hy, Function.iterate_succ_apply']
      rfl
    · exact ⟨i, by omega⟩

/-! ## The sieve -/

def closed (i r t c : ℕ) : Bool :=
  and (Nat.blt (Nat.pow 3 c) (Nat.pow 2 i)) (and (Nat.ble t r) (or (Nat.blt t r) (Nat.ble r 1)))

/-- `T^{i+1}` value of the child obtained by appending the bit `b`. -/
def kidT (t c b : ℕ) : ℕ :=
  (fun t2 => cond (Nat.beq (Nat.mod t2 2) 0) (Nat.div t2 2) (Nat.div (Nat.add (Nat.mul 3 t2) 1) 2))
    (Nat.add t (Nat.mul (Nat.pow 3 c) b))

def kidC (t c b : ℕ) : ℕ := Nat.add c (Nat.mod (Nat.add t (Nat.mul (Nat.pow 3 c) b)) 2)

/-- Walk the descendants of depth `i + d` of `(i, r, t, c)`. -/
def tree (leaf : ℕ → ℕ → ℕ → Bool) : ℕ → ℕ → ℕ → ℕ → ℕ → Bool :=
  Nat.rec (motive := fun _ => ℕ → ℕ → ℕ → ℕ → Bool)
    (fun i r t c => or (closed i r t c) (leaf r t c))
    (fun _ ih i r t c => or (closed i r t c)
      (and (ih (Nat.add i 1) r (kidT t c 0) (kidC t c 0))
           (ih (Nat.add i 1) (Nat.add r (Nat.pow 2 i)) (kidT t c 1) (kidC t c 1))))

/-- The open nodes `(r, t, c)` of depth `i + d` below `(i, r, t, c)`. -/
def opens : ℕ → ℕ → ℕ → ℕ → ℕ → List (ℕ × ℕ × ℕ) :=
  Nat.rec (motive := fun _ => ℕ → ℕ → ℕ → ℕ → List (ℕ × ℕ × ℕ))
    (fun i r t c => cond (closed i r t c) [] [(r, t, c)])
    (fun _ ih i r t c => cond (closed i r t c) []
      (List.append (ih (Nat.add i 1) r (kidT t c 0) (kidC t c 0))
           (ih (Nat.add i 1) (Nat.add r (Nat.pow 2 i)) (kidT t c 1) (kidC t c 1))))

theorem kidT_eq (t c b : ℕ) : kidT t c b = T (t + 3 ^ c * b) := by
  show cond (Nat.beq ((t + 3 ^ c * b) % 2) 0) ((t + 3 ^ c * b) / 2) ((3 * (t + 3 ^ c * b) + 1) / 2) = _
  unfold T
  rcases Nat.mod_two_eq_zero_or_one (t + 3 ^ c * b) with h | h <;> rw [h] <;> simp

theorem kidC_eq (t c b : ℕ) : kidC t c b = c + (t + 3 ^ c * b) % 2 := rfl

theorem tree_zero (leaf : ℕ → ℕ → ℕ → Bool) (i r t c : ℕ) :
    tree leaf 0 i r t c = (closed i r t c || leaf r t c) := rfl

theorem tree_succ (leaf : ℕ → ℕ → ℕ → Bool) (d i r t c : ℕ) :
    tree leaf (d + 1) i r t c = (closed i r t c ||
      (tree leaf d (i + 1) r (kidT t c 0) (kidC t c 0) &&
        tree leaf d (i + 1) (r + 2 ^ i) (kidT t c 1) (kidC t c 1))) := rfl

theorem opens_zero (i r t c : ℕ) :
    opens 0 i r t c = cond (closed i r t c) [] [(r, t, c)] := rfl

theorem opens_succ (d i r t c : ℕ) :
    opens (d + 1) i r t c = cond (closed i r t c) []
      (opens d (i + 1) r (kidT t c 0) (kidC t c 0) ++
        opens d (i + 1) (r + 2 ^ i) (kidT t c 1) (kidC t c 1)) := rfl

def Valid (i r t c : ℕ) : Prop := r < 2 ^ i ∧ ∀ m, T^[i] (r + 2 ^ i * m) = t + 3 ^ c * m

theorem valid_root : Valid 0 0 0 0 := ⟨by norm_num, fun m => by simp⟩

theorem valid_kid {i r t c : ℕ} (h : Valid i r t c) (b : ℕ) (hb : b ≤ 1) :
    Valid (i + 1) (r + 2 ^ i * b) (kidT t c b) (kidC t c b) := by
  obtain ⟨hr, hT⟩ := h
  refine ⟨?_, fun m => ?_⟩
  · rw [pow_succ]
    interval_cases b <;> omega
  · have e : r + 2 ^ i * b + 2 ^ (i + 1) * m = r + 2 ^ i * (b + 2 * m) := by ring
    rw [e, Function.iterate_succ_apply', hT, kidT_eq, kidC_eq]
    set t2 := t + 3 ^ c * b
    have e2 : t + 3 ^ c * (b + 2 * m) = t2 + 2 * (3 ^ c * m) := by simp only [t2]; ring
    rw [e2]
    unfold T
    rcases Nat.mod_two_eq_zero_or_one t2 with h0 | h1
    · have h0' : (t2 + 2 * (3 ^ c * m)) % 2 = 0 := by omega
      rw [if_pos h0', if_pos h0, h0, add_zero]
      omega
    · have h1' : ¬ (t2 + 2 * (3 ^ c * m)) % 2 = 0 := by omega
      have e3 : 3 ^ (c + 1) * m = 3 * (3 ^ c * m) := by ring
      rw [if_neg h1', if_neg (by omega), h1, e3]
      omega

theorem closed_sound {i r t c : ℕ} (hv : Valid i r t c) (h : closed i r t c = true) (m : ℕ) :
    Drops (r + 2 ^ i * m) := by
  unfold closed at h
  simp only [Nat.pow_eq, Bool.and_eq_true, Bool.or_eq_true, Nat.blt_eq, Nat.ble_eq] at h
  obtain ⟨h3, htr, h1⟩ := h
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · rcases h1 with h1 | h1
    · right; exact ⟨i, by rw [hv.2 0]; simpa using h1⟩
    · left; simpa using h1
  · right
    refine ⟨i, ?_⟩
    rw [hv.2 m]
    have : 3 ^ c * m < 2 ^ i * m := Nat.mul_lt_mul_of_pos_right h3 hm
    omega

theorem tree_sound (leaf : ℕ → ℕ → ℕ → Bool) (j M : ℕ)
    (hleaf : ∀ r t c, Valid j r t c → leaf r t c = true → ∀ m < M, Drops (r + 2 ^ j * m)) :
    ∀ d i r t c, i + d = j → Valid i r t c → tree leaf d i r t c = true →
      ∀ m < 2 ^ d * M, Drops (r + 2 ^ i * m) := by
  intro d
  induction d with
  | zero =>
    intro i r t c hij hv h m hm
    rw [tree_zero, Bool.or_eq_true] at h
    rcases h with h | h
    · exact closed_sound hv h m
    · rw [add_zero] at hij; subst hij
      exact hleaf r t c hv h m (by simpa using hm)
  | succ d ih =>
    intro i r t c hij hv h m hm
    rw [tree_succ, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with h | ⟨h0, h1⟩
    · exact closed_sound hv h m
    have hm2 : m / 2 < 2 ^ d * M := by
      rw [Nat.div_lt_iff_lt_mul (by norm_num)]
      calc m < 2 ^ (d + 1) * M := hm
        _ = 2 ^ d * M * 2 := by ring
    have e : r + 2 ^ i * m = (r + 2 ^ i * (m % 2)) + 2 ^ (i + 1) * (m / 2) := by
      have := Nat.mod_add_div m 2
      rw [pow_succ]
      nth_rewrite 1 [← this]
      ring
    rw [e]
    rcases Nat.mod_two_eq_zero_or_one m with hb | hb
    · rw [hb]
      have := ih (i + 1) r (kidT t c 0) (kidC t c 0) (by omega)
        (by simpa using valid_kid hv 0 (by norm_num)) (by simpa using h0) (m / 2) hm2
      simpa using this
    · rw [hb]
      have := ih (i + 1) (r + 2 ^ i) (kidT t c 1) (kidC t c 1) (by omega)
        (by simpa using valid_kid hv 1 (by norm_num)) (by simpa using h1) (m / 2) hm2
      simpa using this

theorem opens_sound (j M : ℕ) (Q : ℕ × ℕ × ℕ → Prop)
    (hQ : ∀ r t c, Valid j r t c → Q (r, t, c) → ∀ m < M, Drops (r + 2 ^ j * m)) :
    ∀ d i r t c, i + d = j → Valid i r t c → (∀ x ∈ opens d i r t c, Q x) →
      ∀ m < 2 ^ d * M, Drops (r + 2 ^ i * m) := by
  intro d
  induction d with
  | zero =>
    intro i r t c hij hv h m hm
    rw [opens_zero] at h
    by_cases hc : closed i r t c = true
    · exact closed_sound hv hc m
    · rw [Bool.not_eq_true] at hc
      rw [hc, cond_false] at h
      rw [add_zero] at hij; subst hij
      exact hQ r t c hv (h _ (List.mem_singleton_self _)) m (by simpa using hm)
  | succ d ih =>
    intro i r t c hij hv h m hm
    rw [opens_succ] at h
    by_cases hc : closed i r t c = true
    · exact closed_sound hv hc m
    rw [Bool.not_eq_true] at hc
    rw [hc, cond_false] at h
    have h0 : ∀ x ∈ opens d (i + 1) r (kidT t c 0) (kidC t c 0), Q x :=
      fun x hx => h x (List.mem_append_left _ hx)
    have h1 : ∀ x ∈ opens d (i + 1) (r + 2 ^ i) (kidT t c 1) (kidC t c 1), Q x :=
      fun x hx => h x (List.mem_append_right _ hx)
    have hm2 : m / 2 < 2 ^ d * M := by
      rw [Nat.div_lt_iff_lt_mul (by norm_num)]
      calc m < 2 ^ (d + 1) * M := hm
        _ = 2 ^ d * M * 2 := by ring
    have e : r + 2 ^ i * m = (r + 2 ^ i * (m % 2)) + 2 ^ (i + 1) * (m / 2) := by
      have := Nat.mod_add_div m 2
      rw [pow_succ]
      nth_rewrite 1 [← this]
      ring
    rw [e]
    rcases Nat.mod_two_eq_zero_or_one m with hb | hb
    · rw [hb]
      have := ih (i + 1) r (kidT t c 0) (kidC t c 0) (by omega)
        (by simpa using valid_kid hv 0 (by norm_num)) h0 (m / 2) hm2
      simpa using this
    · rw [hb]
      have := ih (i + 1) (r + 2 ^ i) (kidT t c 1) (kidC t c 1) (by omega)
        (by simpa using valid_kid hv 1 (by norm_num)) h1 (m / 2) hm2
      simpa using this

/-! ## Leaves -/

theorem leaf_sound {S j L ONES HH GG IDX : ℕ} (hc : Consts S L ONES HH GG IDX) (fuel : ℕ) :
    ∀ r t c, Valid j r t c → leafOK S j L ONES HH GG IDX fuel r t c = true →
      ∀ m < L, Drops (r + 2 ^ j * m) := by
  intro r t c hv h m hm
  have hS := hc.two_le
  unfold leafOK at h
  simp only [Nat.add_eq, Nat.mul_eq, Nat.pow_eq, Nat.sub_eq, Bool.and_eq_true, Nat.blt_eq,
    Nat.ble_eq] at h
  obtain ⟨ht, hr, hr1, hov, hrun⟩ := h
  -- the packed start values and starts
  have eX : t * ONES + 3 ^ c * IDX = pkf S (fun m => t + 3 ^ c * m) L := by
    rw [hc.ones, hc.idx, pkf_mul, pkf_mul, pkf_add]
    apply pkf_congr; intro m _; ring
  have eS : r * ONES + 2 ^ j * IDX = pkf S (fun m => r + 2 ^ j * m) L := by
    rw [hc.ones, hc.idx, pkf_mul, pkf_mul, pkf_add]
    apply pkf_congr; intro m _; ring
  have hy : ∀ m < L, t + 3 ^ c * m < 2 ^ (S - 1) := fun m hm => by
    have : 3 ^ c * m ≤ 3 ^ c * L := Nat.mul_le_mul_left _ hm.le
    omega
  have hs : ∀ m < L, r + 2 ^ j * m < 2 ^ (S - 1) := fun m hm => by
    have : 2 ^ j * m ≤ 2 ^ j * L := Nat.mul_le_mul_left _ hm.le
    omega
  rw [eS, eX, zero_sem hc _ _ hy hs] at hov hrun
  have hx0 : ∀ m < L, (if r + 2 ^ j * m ≤ t + 3 ^ c * m then t + 3 ^ c * m else 0) < 2 ^ S :=
    fun m hm => by
      have := hy m hm
      have : 2 ^ (S - 1) < 2 ^ S := Nat.pow_lt_pow_right (by norm_num) (by omega)
      split_ifs <;> omega
  have hx2 := ovok_sem hc _ hx0 hov
  obtain ⟨k, hk⟩ := run_sound hc _ hs fuel _ hx2 hrun m hm
  right
  refine stepL_drop (r + 2 ^ j * m) (by omega) k _ j ?_ hk
  rw [hv.2 m]

/-! ## From drops to `Reaches T n 1` -/

theorem T_pos {x : ℕ} (hx : 0 < x) : 0 < T x := by
  unfold T; split_ifs <;> omega

theorem iter_T_pos {x : ℕ} (hx : 0 < x) : ∀ k, 0 < T^[k] x
  | 0 => hx
  | k + 1 => by rw [Function.iterate_succ_apply']; exact T_pos (iter_T_pos hx k)

theorem reaches_of_drop (N : ℕ) (h : ∀ n < N, Drops n) : ∀ n, 0 < n → n < N → Reaches T n 1 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn hN
    rcases h n hN with h1 | ⟨k, hk⟩
    · exact ⟨0, by simp; omega⟩
    · obtain ⟨k', hk'⟩ := ih (T^[k] n) hk (iter_T_pos hn k) (by omega)
      exact ⟨k' + k, by rw [Function.iterate_add_apply, hk']⟩

/-- **The assembly.** If every open node of depth `d₀` passes `tree` with leaves `leafOK`, then every
`n < 2^{d₀ + d} L` drops (`j = d₀ + d`). -/
theorem drops_below {S L ONES HH GG IDX : ℕ} (hc : Consts S L ONES HH GG IDX) (d0 d fuel : ℕ)
    (h : ∀ x ∈ opens d0 0 0 0 0,
      tree (leafOK S (d0 + d) L ONES HH GG IDX fuel) d d0 x.1 x.2.1 x.2.2 = true) :
    ∀ n < 2 ^ (d0 + d) * L, Drops n := by
  have hQ : ∀ r t c, Valid d0 r t c →
      tree (leafOK S (d0 + d) L ONES HH GG IDX fuel) d d0 r t c = true →
      ∀ m < 2 ^ d * L, Drops (r + 2 ^ d0 * m) :=
    fun r t c hv ht => tree_sound _ (d0 + d) L (leaf_sound hc fuel) d d0 r t c rfl hv ht
  have := opens_sound d0 (2 ^ d * L)
    (fun x => tree (leafOK S (d0 + d) L ONES HH GG IDX fuel) d d0 x.1 x.2.1 x.2.2 = true)
    hQ d0 0 0 0 0 (by simp) valid_root h
  intro n hn
  have := this n (by rw [pow_add] at hn; linarith [hn])
  simpa using this

/-- `hX` with `2^K` in place of `2^71`. -/
theorem hX_of_drops (K : ℕ) (hK : 1 ≤ K) (h : ∀ n < 2 ^ K, Drops n) :
    ∀ n, 0 < n → n ≤ 2 ^ K → Reaches T n 1 := by
  have hr := reaches_of_drop (2 ^ K) h
  intro n hn hle
  rcases Nat.lt_or_ge n (2 ^ K) with hlt | hge
  · exact hr n hn hlt
  · have e : n = 2 ^ K := le_antisymm hle hge
    have hT : T n = 2 ^ (K - 1) := by
      rw [e]; unfold T
      have : 2 ^ K = 2 * 2 ^ (K - 1) := by rw [← pow_succ']; congr 1; omega
      rw [if_pos (by rw [this]; simp), this]; simp
    obtain ⟨k, hk⟩ := hr (T n) (by rw [hT]; positivity)
      (by rw [hT]; exact Nat.pow_lt_pow_right (by norm_num) (by omega))
    exact ⟨k + 1, by rw [Function.iterate_succ_apply, hk]⟩

end Cycles.MinBound

namespace Cycles.MinBound

theorem fa_nil {α : Type*} (p : α → Prop) : ∀ x ∈ ([] : List α), p x :=
  fun _ h => absurd h List.not_mem_nil

theorem fa_cons {α : Type*} {p : α → Prop} {a : α} {l : List α} (ha : p a) (hl : ∀ x ∈ l, p x) :
    ∀ x ∈ a :: l, p x :=
  List.forall_mem_cons.2 ⟨ha, hl⟩

theorem fa_append {α : Type*} {p : α → Prop} {l₁ l₂ : List α} (h₁ : ∀ x ∈ l₁, p x)
    (h₂ : ∀ x ∈ l₂, p x) : ∀ x ∈ l₁ ++ l₂, p x :=
  List.forall_mem_append.2 ⟨h₁, h₂⟩

end Cycles.MinBound
