import MCycles.PESF.Slot

/-!
# Pass 2 (PESF soundness, part 2)

`pass2_sound`: in bucket `r`, every pair `x < y` of slots of the bucket's pieces (plus the slots of
the next bucket's pieces below `thr`, shifted by `shv` for the last bucket) with field/strict tags and
`ΔV ≤ 1`, or loose/field tags and `ΔV < 2^{e+1}`, passes `pairOK`.
-/

namespace MCycles.PESF

open MCycles.Join3 Collatz.TwoRise

/-! ## Lists -/

theorem nth_cons_zero (x : Nat) (l : List Nat) : nth (x :: l) 0 = x := rfl
theorem nth_cons_succ (x : Nat) (l : List Nat) (i : Nat) : nth (x :: l) (i + 1) = nth l i := rfl
theorem nthL_cons_zero (x : List Nat) (l : List (List Nat)) : nthL (x :: l) 0 = x := rfl
theorem nthL_cons_succ (x : List Nat) (l : List (List Nat)) (i : Nat) : nthL (x :: l) (i + 1) = nthL l i := rfl
theorem col_cons (r : Nat) (x : List Nat) (l : List (List Nat)) : col r (x :: l) = nth x r :: col r l := rfl
theorem col_nil (r : Nat) : col r [] = [] := rfl

theorem col_length (r : Nat) : ∀ l : List (List Nat), (col r l).length = l.length := by
  intro l; induction l with
  | nil => rfl
  | cons x l ih => simp [col_cons, ih]

/-- `x` is a slot of piece `r` of some chunk -/
def InCol (S : Nat) (PM NM : List (List Nat)) (r x : Nat) : Prop :=
  ∃ c, c < PM.length ∧ Mem S (nth (nthL NM c) r) (nth (nthL PM c) r) x

theorem inPieces_col {S r x : Nat} : ∀ PM NM : List (List Nat), NM.length = PM.length →
    (InPieces S (col r PM) (col r NM) x ↔ InCol S PM NM r x) := by
  intro PM
  induction PM with
  | nil => intro NM _; simp [InCol, col_nil, InPieces]
  | cons p PM ih =>
    intro NM hl
    cases NM with
    | nil => simp at hl
    | cons q NM =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at hl
      rw [col_cons, col_cons]
      show (Mem S (nth q r) (nth p r) x ∨ InPieces S (col r PM) (col r NM) x) ↔ _
      rw [ih NM hl]
      constructor
      · rintro (h | ⟨c, hc, h⟩)
        · exact ⟨0, by simp, h⟩
        · exact ⟨c + 1, by simp; omega, h⟩
      · rintro ⟨c, hc, h⟩
        cases c with
        | zero => exact Or.inl h
        | succ c => exact Or.inr ⟨c, by simp at hc; omega, h⟩

def Sorted (S x n : Nat) : Prop := ∀ i, i + 1 < n → fld S x i ≤ fld S x (i + 1)

theorem inPieces_mem {S x : Nat} : ∀ (ps ns : List Nat), InPieces S ps ns x →
    ∃ c, c < ps.length ∧ Mem S (nth ns c) (nth ps c) x := by
  intro ps
  induction ps with
  | nil => intro ns h; cases ns <;> exact h.elim
  | cons p ps ih =>
    intro ns h
    cases ns with
    | nil => exact h.elim
    | cons n ns =>
      rcases h with h | h
      · exact ⟨0, by simp, h⟩
      · obtain ⟨c, hc, h⟩ := ih ns h
        exact ⟨c + 1, by simp; omega, h⟩

/-! ## The overlap -/

theorem prefL_sound {S thr : Nat} : ∀ (qs nqs ms : List Nat), (prefL S thr qs nqs ms).2 = true →
    (∀ c, c < qs.length → Sorted S (nth qs c) (nth nqs c)) →
    (∀ z, InPieces S qs nqs z → z < thr → InPieces S (prefL S thr qs nqs ms).1 ms z) ∧
    (∀ z, InPieces S (prefL S thr qs nqs ms).1 ms z → InPieces S qs nqs z) := by
  intro qs
  induction qs with
  | nil =>
    intro nqs ms _ _
    refine ⟨fun z h => ?_, fun z h => ?_⟩
    · cases nqs <;> exact h.elim
    · have e : (prefL S thr [] nqs ms).1 = [] := rfl
      rw [e] at h; cases ms <;> exact h.elim
  | cons q qs ih =>
    intro nqs ms h hs
    cases nqs with
    | nil => exact absurd h (by simp [prefL])
    | cons n nqs =>
      cases ms with
      | nil => exact absurd h (by simp [prefL])
      | cons m ms =>
        have e : prefL S thr (q :: qs) (n :: nqs) (m :: ms) =
            (q % 2 ^ (S * m) :: (prefL S thr qs nqs ms).1,
              Nat.ble m n && (Nat.beq m n || Nat.ble thr (slotK S q m)) && (prefL S thr qs nqs ms).2) := rfl
        rw [e] at h ⊢
        simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.ble_eq, Nat.beq_eq] at h
        obtain ⟨⟨hmn, hm⟩, hr⟩ := h
        obtain ⟨ih1, ih2⟩ := ih nqs ms hr (fun c hc => hs (c + 1) (by simp; omega))
        have hs0 : Sorted S q n := hs 0 (by simp)
        refine ⟨fun z hz hzt => ?_, fun z hz => ?_⟩
        · rcases hz with ⟨i, hi, hzi⟩ | hz
          · left
            by_cases him : i < m
            · exact ⟨i, him, by rw [fld_mod, if_pos him]; exact hzi⟩
            · exfalso
              rcases hm with hm | hm
              · omega
              · have hmono := sorted_mono (n := n) hs0 m i (by omega) hi
                have : slotK S q m = fld S q m := rfl
                omega
          · exact Or.inr (ih1 z hz hzt)
        · rcases hz with ⟨i, hi, hzi⟩ | hz
          · left
            rw [fld_mod, if_pos hi] at hzi
            exact ⟨i, by omega, hzi⟩
          · exact Or.inr (ih2 z hz)

/-! ## Loops -/

theorem pairsOK_at {N B E1 W i3 LB KB S Y t : Nat} : ∀ (is : List Nat),
    pairsOK N B E1 W i3 LB KB S Y t is = true → ∀ i, i ∈ is →
    pairOK N B E1 W i3 LB KB (slotK S Y i) (slotK S Y (i + t)) = true := by
  intro is
  induction is with
  | nil => intro _ i hi; simp at hi
  | cons a is ih =>
    intro h i hi
    have e : pairsOK N B E1 W i3 LB KB S Y t (a :: is) =
        (pairOK N B E1 W i3 LB KB (slotK S Y a) (slotK S Y (Nat.add a t)) &&
          pairsOK N B E1 W i3 LB KB S Y t is) := rfl
    rw [e, Bool.and_eq_true] at h
    rcases List.mem_cons.mp hi with rfl | hi
    · exact h.1
    · exact ih h.2 i hi

def offBody (p : Prm) (n Ys Vs Fd Sq Lq : Nat) (is : List Nat) (t : Nat) : Bool :=
  (fun Gt Ot =>
    (fun Vl Vh =>
      Nat.beq (Nat.land Gt
          (Nat.lor (Nat.land (Nat.land Fd (Nat.shiftRight Sq (Nat.mul p.S t)))
              (Nat.xor Gt (geP Gt Vh (Nat.add Vl (Nat.mul (Nat.pow 2 (Nat.add p.TB 1)) Ot)))))
            (Nat.land (Nat.land Lq (Nat.shiftRight Fd (Nat.mul p.S t)))
              (Nat.xor Gt (geP Gt Vh (Nat.add Vl (Nat.mul (Nat.pow 2 (Nat.add (Nat.add p.e 1) p.TB)) Ot)))))))
        (maskOf p.S is) &&
      pairsOK p.N p.B p.E1 p.W p.i3 p.LB p.KB p.S Ys t is)
    (Nat.mod Vs (Nat.pow 2 (Nat.mul p.S (Nat.sub n t)))) (Nat.shiftRight Vs (Nat.mul p.S t)))
  (guards p.S (Nat.sub n t)) (onesK p.S (Nat.sub n t))

theorem offLoop_at {p : Prm} {n Ys Vs Fd Sq Lq : Nat} : ∀ (lists : List (List Nat)) t0,
    offLoop p n Ys Vs Fd Sq Lq lists t0 = true → ∀ t, t0 ≤ t → t < t0 + lists.length →
    ∃ is, offBody p n Ys Vs Fd Sq Lq is t = true := by
  intro lists
  induction lists with
  | nil => intro t0 _ t h1 h2; simp at h2; omega
  | cons is lists ih =>
    intro t0 h t h1 h2
    have e : offLoop p n Ys Vs Fd Sq Lq (is :: lists) t0 =
        (offBody p n Ys Vs Fd Sq Lq is t0 && offLoop p n Ys Vs Fd Sq Lq lists (Nat.add t0 1)) := rfl
    rw [e, Bool.and_eq_true] at h
    rcases Nat.eq_or_lt_of_le h1 with rfl | hlt
    · exact ⟨is, h.1⟩
    · simp only [List.length_cons] at h2
      exact ih (t0 + 1) h.2 t hlt (by omega)

/-! ## Slot comparison of an array with its shift -/

theorem fld_small_of_guard {S n X : Nat} (hS : 1 ≤ S) (hX : X < 2 ^ (S * n)) (hG : X &&& guards S n = 0)
    (i : Nat) : fld S X i < 2 ^ (S - 1) := by
  have h0 := congrArg (fun z => fld S z i) hG
  simp only [fld_and, fld_guards hS, fld_zero] at h0
  have hxi := fld_lt S X i
  by_cases hi : i < n
  · rw [if_pos hi] at h0
    have hz := Nat.lt_of_lt_of_eq hxi (show 2 ^ S = 2 ^ (S - 1 + 1) by congr 1; omega)
    rw [and_two_pow_of_lt hz] at h0
    split_ifs at h0 with hc
    · exact absurd h0 (Nat.pos_iff_ne_zero.mp (Nat.two_pow_pos _))
    · omega
  · rw [fld_of_lt hX (by omega)]; exact Nat.two_pow_pos _

theorem cmp_slot {S n Vs t c : Nat} (hS : 1 ≤ S) (hV : Vs < 2 ^ (S * n)) (hs : ∀ i, fld S Vs i < 2 ^ (S - 1))
    (hm : ∀ i j, i ≤ j → j < n → fld S Vs i ≤ fld S Vs j) (hc : c ≤ 2 ^ (S - 1)) :
    ∀ i, i < n - t → fld S (guards S (n - t) ^^^ geP (guards S (n - t)) (Vs >>> (S * t))
      (Vs % 2 ^ (S * (n - t)) + c * onesK S (n - t))) i = gb S (decide (fld S Vs (t + i) < fld S Vs i + c)) := by
  have hS0 : 0 < S := by omega
  intro i hi
  have hVh : Vs >>> (S * t) = pk S (fun i => fld S Vs (t + i)) (n - t) := by
    have hlt : Vs >>> (S * t) < 2 ^ (S * (n - t)) := by
      rw [Nat.shiftRight_eq_div_pow, Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← Nat.pow_add]
      exact Nat.lt_of_lt_of_le hV (Nat.pow_le_pow_right (by norm_num) (by
        rw [← Nat.mul_add]; exact Nat.mul_le_mul_left _ (by omega)))
    rw [← pk_fld hS0 hlt]
    apply pk_congr; intro a _
    rw [fld_shr]
  have hVl : Vs % 2 ^ (S * (n - t)) + c * onesK S (n - t) = pk S (fun i => fld S Vs i + c) (n - t) := by
    rw [← pk_fld hS0 (Nat.mod_lt Vs (Nat.two_pow_pos (S * (n - t)))), onesK_eq hS, Nat.mul_comm c, pk_mul,
      pk_add]
    apply pk_congr; intro a ha
    rw [fld_mod, if_pos ha, Nat.one_mul]
  rw [hVh, hVl, fld_xor, fld_guards' hS,
    fld_geP hS (fun a _ => hs (t + a)) (fun a ha => by have := hm a (t + a) (by omega) (by omega); omega) i hi]
  have : (if fld S Vs i + c ≤ fld S Vs (t + i) then 2 ^ (S - 1) else 0) =
      gb S (decide (fld S Vs i + c ≤ fld S Vs (t + i))) := by
    unfold gb; by_cases h : fld S Vs i + c ≤ fld S Vs (t + i) <;> simp [h]
  rw [this, gb_xor]
  congr 1
  simp only [hi, decide_true]
  by_cases h : fld S Vs i + c ≤ fld S Vs (t + i)
  · simp [h, show ¬ fld S Vs (t + i) < fld S Vs i + c by omega]
  · simp [h, show fld S Vs (t + i) < fld S Vs i + c by omega]

/-! ## Pass 2 -/

theorem Prm.ok_facts {p : Prm} (h : p.ok = true) :
    1 ≤ p.w ∧ p.w + p.N ≤ p.B + 3 ∧ 2 ≤ p.N ∧ p.N < 2 ^ p.KB ∧ p.N + p.W ≤ 2 ^ p.LB ∧
      p.e + 2 + p.b ≤ p.w + p.e ∧ 1 ≤ p.b ∧ 2 * p.N + p.w ≤ p.W ∧ 3 * p.i3 % 2 ^ p.W = 1 := by
  simp only [Prm.ok, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, Nat.beq_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩ := h
  exact ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩

theorem Prm.TB_eq (p : Prm) : p.TB = p.LB + p.KB + 2 := rfl
theorem Prm.S_eq (p : Prm) : p.S = p.TB + (p.w + p.e) + 2 := rfl
theorem Prm.P_eq (p : Prm) : p.P = 2 ^ (p.S - 1) - 1 := rfl

def thrOf (p : Prm) (r : Nat) : Nat :=
  Nat.shiftLeft (Nat.add (Nat.shiftLeft (Nat.mod (Nat.add r 1) (Nat.pow 2 p.b)) (Nat.sub (Nat.add p.w p.e) p.b))
    (Nat.pow 2 (Nat.add p.e 1))) p.TB

def shvOf (p : Prm) (r : Nat) : Nat := cond (Nat.beq (Nat.add r 1) (Nat.pow 2 p.b)) (Nat.pow 2 (Nat.sub p.S 2)) 0

/-- a slot of the pass-2 array of bucket `r` -/
def InB (p : Prm) (r : Nat) (ps ns qs nqs : List Nat) (x : Nat) : Prop :=
  InPieces p.S ps ns x ∨ ∃ z, InPieces p.S qs nqs z ∧ z < thrOf p r ∧ x = z + shvOf p r

/-- field `x`, strict query `y`, `ΔV ≤ 1`; or loose query `x`, field `y`, `ΔV < 2^{e+1}` -/
def PairCond (p : Prm) (x y : Nat) : Prop :=
  (x.testBit (p.LB + p.KB) = true ∧ x.testBit (p.LB + p.KB + 1) = false ∧ y.testBit (p.LB + p.KB) = false ∧
      y.testBit (p.LB + p.KB + 1) = true ∧ y >>> p.TB ≤ x >>> p.TB + 1) ∨
    (x.testBit (p.LB + p.KB) = false ∧ x.testBit (p.LB + p.KB + 1) = false ∧ y.testBit (p.LB + p.KB) = true ∧
      y.testBit (p.LB + p.KB + 1) = false ∧ y >>> p.TB < x >>> p.TB + 2 ^ (p.e + 1))

theorem shr_shl_le {a b T : Nat} (h : a ≤ b) : (a >>> T) <<< T ≤ (b >>> T) <<< T := by
  rw [Nat.shiftLeft_eq, Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow]
  exact Nat.mul_le_mul_right _ (Nat.div_le_div_right h)

theorem shr_shl_lt_iff {a b T c : Nat} : (b >>> T) <<< T < (a >>> T) <<< T + c * 2 ^ T ↔ b >>> T < a >>> T + c := by
  rw [Nat.shiftLeft_eq, Nat.shiftLeft_eq, ← Nat.add_mul]
  exact Nat.mul_lt_mul_right (Nat.two_pow_pos T)

theorem pass2_sound {p : Prm} {r d : Nat} {ps ns qs nqs ms : List Nat} {lists : List (List Nat)}
    (h : pass2 p r d ps ns qs nqs ms lists = true)
    (hq : ∀ c, c < qs.length → Sorted p.S (nth qs c) (nth nqs c))
    (hqv : ∀ z, InPieces p.S qs nqs z → z < 2 ^ (p.S - 2))
    {x y : Nat} (hx : InB p r ps ns qs nqs x) (hy : InB p r ps ns qs nqs y) (hxy : x < y)
    (hc : PairCond p x y) : pairOK p.N p.B p.E1 p.W p.i3 p.LB p.KB x y = true := by
  have hS : 1 ≤ p.S := by rw [Prm.S_eq]; omega
  have hS0 : 0 < p.S := hS
  unfold pass2 at h
  beta_reduce at h
  generalize hc1 : catL p.S ps ns = c1 at h
  generalize hthr : Nat.shiftLeft (Nat.add (Nat.shiftLeft (Nat.mod (Nat.add r 1) (Nat.pow 2 p.b))
    (Nat.sub (Nat.add p.w p.e) p.b)) (Nat.pow 2 (Nat.add p.e 1))) p.TB = thr at h
  generalize hpr : prefL p.S thr qs nqs ms = pr at h
  generalize hc2 : catL p.S pr.1 ms = c2 at h
  generalize hshv : cond (Nat.beq (Nat.add r 1) (Nat.pow 2 p.b)) (Nat.pow 2 (Nat.sub p.S 2)) 0 = shv at h
  generalize hX0 : Nat.lor (Nat.lor c1.1 (Nat.shiftLeft (Nat.add c2.1 (Nat.mul shv (onesK p.S c2.2.1)))
      (Nat.mul p.S c1.2.1))) (Nat.shiftLeft (Nat.mul p.P (onesK p.S (Nat.sub (Nat.pow 2 d) (Nat.add c1.2.1 c2.2.1))))
      (Nat.mul p.S (Nat.add c1.2.1 c2.2.1))) = X0 at h
  generalize hYs : sortP p.S (Nat.pow 2 d) X0 d = Ys at h
  generalize hO : onesK p.S (Nat.pow 2 d) = O at h
  generalize hG : guards p.S (Nat.pow 2 d) = G at h
  generalize hVs : Nat.land Ys (Nat.mul (Nat.shiftLeft (Nat.sub (Nat.pow 2 (Nat.add (Nat.add p.w p.e) 1)) 1) p.TB) O)
    = Vs at h
  generalize hFb : Nat.shiftLeft (Nat.land (Nat.shiftRight Ys (Nat.sub p.TB 2)) O) (Nat.sub p.S 1) = Fb at h
  generalize hSb : Nat.shiftLeft (Nat.land (Nat.shiftRight Ys (Nat.sub p.TB 1)) O) (Nat.sub p.S 1) = Sb at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨hok, -⟩, hc1ok⟩, hprok⟩, hc2ok⟩, hcnt⟩, hYG⟩, hsrt⟩, hgap⟩, hoff⟩ := h
  have hthr' : thrOf p r = thr := hthr
  have hshv' : shvOf p r = shv := hshv
  unfold InB at hx hy
  rw [hthr', hshv'] at hx hy
  obtain ⟨hw1, -, -, hKB, hLB, heb, hb1, -, -⟩ := Prm.ok_facts hok
  have hTB := Prm.TB_eq p
  have hSe := Prm.S_eq p
  -- normal forms
  simp only [Nat.add_eq, Nat.mul_eq, Nat.sub_eq, pow_eq', mod_eq', shiftRight_eq', shl_eq'', Nat.land_eq,
    Nat.lor_eq, Nat.xor_eq, Nat.ble_eq, Nat.beq_eq] at hX0 hYs hO hG hVs hFb hSb hcnt hYG hshv hthr
  -- the pieces
  obtain ⟨hc1lt, hc1mem⟩ := catL_spec ps ns (by rw [hc1]; exact hc1ok)
  rw [hc1] at hc1lt hc1mem
  obtain ⟨hpr1, hpr2⟩ := prefL_sound qs nqs ms (by rw [hpr]; exact hprok) hq
  rw [hpr] at hpr1 hpr2
  obtain ⟨hc2lt, hc2mem⟩ := catL_spec pr.1 ms (by rw [hc2]; exact hc2ok)
  rw [hc2] at hc2lt hc2mem
  have hshvle : shv ≤ 2 ^ (p.S - 2) := by
    rw [← hshv]; cases (Nat.beq (r + 1) (2 ^ p.b)) <;> simp
  have hc2s : ∀ i, i < c2.2.1 → fld p.S c2.1 i < 2 ^ (p.S - 2) := fun i hi =>
    hqv _ (hpr2 _ ((hc2mem _).mp ⟨i, hi, rfl⟩))
  have hS2 : 2 ^ (p.S - 2) + 2 ^ (p.S - 2) = 2 ^ (p.S - 1) := by
    rw [show p.S - 1 = (p.S - 2) + 1 by omega, Nat.pow_succ]; ring
  have hZ : c2.1 + shv * onesK p.S c2.2.1 = pk p.S (fun i => fld p.S c2.1 i + shv) c2.2.1 := by
    rw [onesK_eq hS, Nat.mul_comm shv, pk_mul, ← pk_fld hS0 hc2lt, pk_add]
    conv_rhs => rw [pk_fld hS0 hc2lt]
    apply pk_congr; intro a _; simp
  have hZb : ∀ i, i < c2.2.1 → fld p.S c2.1 i + shv < 2 ^ p.S := fun i hi => by
    have := hc2s i hi; have := two_pow_pred_lt hS; omega
  have hZlt : c2.1 + shv * onesK p.S c2.2.1 < 2 ^ (p.S * c2.2.1) := by rw [hZ]; exact pk_lt _ _ _ hZb
  have hfZ : ∀ i, i < c2.2.1 → fld p.S (c2.1 + shv * onesK p.S c2.2.1) i = fld p.S c2.1 i + shv := by
    intro i hi; rw [hZ, fld_pk _ _ _ hZb, if_pos hi]
  have hPlt : p.P < 2 ^ p.S := by rw [Prm.P_eq]; have := two_pow_pred_lt hS; omega
  have hpads : p.P * onesK p.S (2 ^ d - (c1.2.1 + c2.2.1)) < 2 ^ (p.S * (2 ^ d - (c1.2.1 + c2.2.1))) := by
    rw [onesK_eq hS, Nat.mul_comm, pk_mul]; exact pk_lt _ _ _ (fun _ _ => by simpa using hPlt)
  rw [lor_shl_eq hc1lt] at hX0
  have hY1 := concat_lt hc1lt hZlt
  rw [lor_shl_eq hY1] at hX0
  have hX0lt : X0 < 2 ^ (p.S * 2 ^ d) := by
    rw [← hX0]
    have := concat_lt hY1 hpads
    rwa [show c1.2.1 + c2.2.1 + (2 ^ d - (c1.2.1 + c2.2.1)) = 2 ^ d by omega] at this
  have hmem0 : ∀ z, (InPieces p.S ps ns z ∨ ∃ z', InPieces p.S qs nqs z' ∧ z' < thr ∧ z = z' + shv) →
      Mem p.S (2 ^ d) X0 z := by
    intro z hz
    rw [← hX0]
    rcases hz with hz | ⟨z', hz', hzt, rfl⟩
    · obtain ⟨i, hi, hzi⟩ := (hc1mem z).mpr hz
      refine ⟨i, by omega, ?_⟩
      rw [fld_split hY1, if_pos (by omega), fld_split hc1lt, if_pos hi, hzi]
    · obtain ⟨i, hi, hzi⟩ := (hc2mem z').mpr (hpr1 z' hz' hzt)
      refine ⟨c1.2.1 + i, by omega, ?_⟩
      rw [fld_split hY1, if_pos (by omega), fld_split hc1lt, if_neg (by omega),
        show c1.2.1 + i - c1.2.1 = i by omega, hfZ i hi, hzi]
  obtain ⟨hYlt, hYmem⟩ := sortP_spec hS X0 hX0lt d le_rfl
  rw [hYs] at hYlt hYmem
  rw [← hG] at hYG
  have hsorted := sortedP_spec hS hYlt hYG (by simpa only [pow_eq'] using hsrt)
  have hmono := sorted_mono hsorted
  have hsmall := fld_small_of_guard hS hYlt hYG
  obtain ⟨i, hi, hxi⟩ := hYmem x (hmem0 x hx)
  obtain ⟨j, hj, hyj⟩ := hYmem y (hmem0 y hy)
  have hij : i < j := by
    by_contra hc'
    have := hmono j i (by omega) hi
    omega
  -- values, tags
  rw [← hO] at hVs hFb hSb
  have hcV : (2 ^ (p.w + p.e + 1) - 1) <<< p.TB < 2 ^ p.S := by
    rw [Nat.shiftLeft_eq]
    calc (2 ^ (p.w + p.e + 1) - 1) * 2 ^ p.TB < 2 ^ (p.w + p.e + 1) * 2 ^ p.TB :=
          Nat.mul_lt_mul_of_pos_right (by have := Nat.two_pow_pos (p.w + p.e + 1); omega) (Nat.two_pow_pos _)
      _ = 2 ^ (p.S - 1) := by rw [← Nat.pow_add]; congr 1; omega
      _ < 2 ^ p.S := two_pow_pred_lt hS
  have hVsf : ∀ a, a < 2 ^ d → fld p.S Vs a = (fld p.S Ys a >>> p.TB) <<< p.TB := by
    intro a ha
    rw [← hVs, fld_and_const hS hcV, if_pos ha]
    apply and_shl_mask
    have := hsmall a
    rwa [show p.S - 1 = p.TB + (p.w + p.e + 1) by omega] at this
  have hVslt : Vs < 2 ^ (p.S * 2 ^ d) := Nat.lt_of_le_of_lt (by rw [← hVs]; exact Nat.and_le_left) hYlt
  have hVss : ∀ a, fld p.S Vs a < 2 ^ (p.S - 1) := by
    intro a
    rw [← hVs, fld_and]
    exact Nat.lt_of_le_of_lt Nat.and_le_left (hsmall a)
  have hVm : ∀ a b, a ≤ b → b < 2 ^ d → fld p.S Vs a ≤ fld p.S Vs b := by
    intro a b hab hb
    rw [hVsf a (by omega), hVsf b hb]
    exact shr_shl_le (hmono a b hab hb)
  have hFbf : ∀ a, fld p.S Fb a = gb p.S (decide (a < 2 ^ d) && (fld p.S Ys a).testBit (p.LB + p.KB)) := by
    intro a
    rw [← hFb, fld_gmask hS, fld_shr_bit (by omega), show p.TB - 2 = p.LB + p.KB by omega]
  have hSbf : ∀ a, fld p.S Sb a = gb p.S (decide (a < 2 ^ d) && (fld p.S Ys a).testBit (p.LB + p.KB + 1)) := by
    intro a
    rw [← hSb, fld_gmask hS, fld_shr_bit (by omega), show p.TB - 1 = p.LB + p.KB + 1 by omega]
  have hFdf : ∀ a, fld p.S (Fb ^^^ (Fb &&& Sb)) a = gb p.S (decide (a < 2 ^ d) &&
      (fld p.S Ys a).testBit (p.LB + p.KB) && !(fld p.S Ys a).testBit (p.LB + p.KB + 1)) := by
    intro a
    rw [fld_xor, fld_and, hFbf, hSbf, gb_and, gb_xor]
    congr 1
    cases decide (a < 2 ^ d) <;> cases (fld p.S Ys a).testBit (p.LB + p.KB) <;>
      cases (fld p.S Ys a).testBit (p.LB + p.KB + 1) <;> rfl
  have hSqf : ∀ a, fld p.S (Sb ^^^ (Fb &&& Sb)) a = gb p.S (decide (a < 2 ^ d) &&
      !(fld p.S Ys a).testBit (p.LB + p.KB) && (fld p.S Ys a).testBit (p.LB + p.KB + 1)) := by
    intro a
    rw [fld_xor, fld_and, hFbf, hSbf, gb_and, gb_xor]
    congr 1
    cases decide (a < 2 ^ d) <;> cases (fld p.S Ys a).testBit (p.LB + p.KB) <;>
      cases (fld p.S Ys a).testBit (p.LB + p.KB + 1) <;> rfl
  have hLqf : ∀ a, fld p.S (G ^^^ (Fb ||| Sb)) a = gb p.S (decide (a < 2 ^ d) &&
      !(fld p.S Ys a).testBit (p.LB + p.KB) && !(fld p.S Ys a).testBit (p.LB + p.KB + 1)) := by
    intro a
    rw [fld_xor, fld_or, hFbf, hSbf, gb_or, ← hG, fld_guards' hS, gb_xor]
    congr 1
    cases decide (a < 2 ^ d) <;> cases (fld p.S Ys a).testBit (p.LB + p.KB) <;>
      cases (fld p.S Ys a).testBit (p.LB + p.KB + 1) <;> rfl
  have hc1le : 2 ^ (p.TB + 1) ≤ 2 ^ (p.S - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hc2le : 2 ^ (p.e + 1 + p.TB) ≤ 2 ^ (p.S - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hxV : fld p.S Vs i = (x >>> p.TB) <<< p.TB := by rw [hVsf i hi, hxi]
  have hyV : fld p.S Vs j = (y >>> p.TB) <<< p.TB := by rw [hVsf j hj, hyj]
  have e1 : (2 : Nat) ^ (p.TB + 1) = 2 * 2 ^ p.TB := by rw [Nat.pow_succ]; ring
  have e2 : (2 : Nat) ^ (p.e + 1 + p.TB) = 2 ^ (p.e + 1) * 2 ^ p.TB := by rw [Nat.pow_add]
  obtain ⟨t, rfl⟩ : ∃ t, j = i + t := ⟨j - i, by omega⟩
  by_cases hT : t ≤ lists.length
  · -- a listed offset
    obtain ⟨is, hb⟩ := offLoop_at lists 1 hoff t (by omega) (by omega)
    unfold offBody at hb
    beta_reduce at hb
    simp only [Bool.and_eq_true, Nat.beq_eq] at hb
    obtain ⟨hmask, hpairs⟩ := hb
    simp only [Nat.add_eq, Nat.mul_eq, Nat.sub_eq, pow_eq', mod_eq', shiftRight_eq', Nat.land_eq,
      Nat.lor_eq, Nat.xor_eq] at hmask hpairs
    have hit : i < 2 ^ d - t := by omega
    have hm : fld p.S _ i = fld p.S _ i := congrArg (fun z => fld p.S z i) hmask
    rw [fld_and, fld_or, fld_and, fld_and, fld_and, fld_and, fld_shr, fld_shr,
      cmp_slot hS hVslt hVss hVm hc1le i hit, cmp_slot hS hVslt hVss hVm hc2le i hit,
      fld_guards' hS, hFdf, hSqf, hLqf, hFdf] at hm
    simp only [gb_and, gb_or] at hm
    have htrue : (decide (i < 2 ^ d - t) &&
        ((decide (i < 2 ^ d) && (fld p.S Ys i).testBit (p.LB + p.KB) && !(fld p.S Ys i).testBit (p.LB + p.KB + 1) &&
          (decide (t + i < 2 ^ d) && !(fld p.S Ys (t + i)).testBit (p.LB + p.KB) &&
            (fld p.S Ys (t + i)).testBit (p.LB + p.KB + 1)) &&
          decide (fld p.S Vs (t + i) < fld p.S Vs i + 2 ^ (p.TB + 1))) ||
        (decide (i < 2 ^ d) && !(fld p.S Ys i).testBit (p.LB + p.KB) && !(fld p.S Ys i).testBit (p.LB + p.KB + 1) &&
          (decide (t + i < 2 ^ d) && (fld p.S Ys (t + i)).testBit (p.LB + p.KB) &&
            !(fld p.S Ys (t + i)).testBit (p.LB + p.KB + 1)) &&
          decide (fld p.S Vs (t + i) < fld p.S Vs i + 2 ^ (p.e + 1 + p.TB))))) = true := by
      simp only [show t + i = i + t by omega, hxi, hyj, hxV, hyV, e1, e2, shr_shl_lt_iff]
      rcases hc with ⟨h1, h2, h3, h4, h5⟩ | ⟨h1, h2, h3, h4, h5⟩
      · simp [h1, h2, h3, h4, hit, hi, hj, show y >>> p.TB < x >>> p.TB + 2 by omega]
      · simp [h1, h2, h3, h4, hit, hi, hj, h5]
    rw [htrue] at hm
    have hne : fld p.S (maskOf p.S is) i ≠ 0 := by rw [← hm]; exact gb_true_ne _
    have hin := fld_maskOf hS is i hne
    have := pairsOK_at is hpairs i hin
    have ex : slotK p.S Ys i = x := hxi
    have ey : slotK p.S Ys (i + t) = y := hyj
    rwa [ex, ey] at this
  · -- beyond the last listed offset: the gap check
    exfalso
    unfold gapOK at hgap
    beta_reduce at hgap
    simp only [Nat.beq_eq, Nat.add_eq, Nat.mul_eq, Nat.sub_eq, pow_eq', mod_eq', shiftRight_eq', Nat.land_eq,
      Nat.lor_eq, Nat.xor_eq] at hgap
    have hiT : i < 2 ^ d - (lists.length + 1) := by omega
    have hm : fld p.S _ i = fld p.S 0 i := congrArg (fun z => fld p.S z i) hgap
    rw [fld_zero] at hm
    rw [fld_and, fld_or, fld_and, fld_and,
      cmp_slot hS hVslt hVss hVm hc1le i hiT, cmp_slot hS hVslt hVss hVm hc2le i hiT,
      fld_guards' hS, hFdf, hLqf] at hm
    simp only [gb_and, gb_or] at hm
    have hmon := hVm (lists.length + 1 + i) (i + t) (by omega) hj
    have htrue : (decide (i < 2 ^ d - (lists.length + 1)) &&
        ((decide (i < 2 ^ d) && (fld p.S Ys i).testBit (p.LB + p.KB) && !(fld p.S Ys i).testBit (p.LB + p.KB + 1) &&
          decide (fld p.S Vs (lists.length + 1 + i) < fld p.S Vs i + 2 ^ (p.TB + 1))) ||
        (decide (i < 2 ^ d) && !(fld p.S Ys i).testBit (p.LB + p.KB) && !(fld p.S Ys i).testBit (p.LB + p.KB + 1) &&
          decide (fld p.S Vs (lists.length + 1 + i) < fld p.S Vs i + 2 ^ (p.e + 1 + p.TB))))) = true := by
      simp only [hxi]
      rcases hc with ⟨h1, h2, h3, h4, h5⟩ | ⟨h1, h2, h3, h4, h5⟩
      · have : fld p.S Vs (lists.length + 1 + i) < fld p.S Vs i + 2 ^ (p.TB + 1) := by
          have : fld p.S Vs (i + t) < fld p.S Vs i + 2 ^ (p.TB + 1) := by
            rw [hxV, hyV, e1, shr_shl_lt_iff]; omega
          omega
        simp [h1, h2, hiT, hi, this]
      · have : fld p.S Vs (lists.length + 1 + i) < fld p.S Vs i + 2 ^ (p.e + 1 + p.TB) := by
          have : fld p.S Vs (i + t) < fld p.S Vs i + 2 ^ (p.e + 1 + p.TB) := by
            rw [hxV, hyV, e2, shr_shl_lt_iff]; exact h5
          omega
        simp [h1, h2, hiT, hi, this]
    rw [htrue] at hm
    exact gb_true_ne _ hm

end MCycles.PESF
