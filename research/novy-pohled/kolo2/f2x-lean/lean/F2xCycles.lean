import F2xGeneral

/-!
# Klasifikace: kdy ma analog `3x + d` nad 𝔽₂[X] jen trivialni cykly

Pro `d` s `X ∤ d` ma `Td d` vzdy dva "trivialni" cykly: pevny bod `0` a pevny bod `d`
(`Td_self`). Hlavni veta tohoto souboru:

`classification`:  `Td d` nema jine periodicke body nez `0` a `d`  ⟺  `d = (X + 1)^e`.

* Smer ⟸ (`cycles_pow`): indukce podle `e`. Pro `e = 0` je to hlavni veta
  `collatz_F2X` (kazdy nenulovy `f` dojde do 1, takze jediny periodicky bod je 1).
  Pro `e + 1`: po lichem kroku je vse delitelne `X + 1` a delitelnost se zachovava,
  takze cyklus lezi v `(X + 1) · 𝔽₂[X]` a je to `(X + 1)` krat cyklus pro `(X + 1)^e`.
  Cyklus bez licheho kroku je jen `{0}`.
* Smer ⟹ (`exists_nontrivial_cycle`): ma-li `d` prvociniteli `q ∤ X + 1`, pak draha
  bodu 1 pod `Td q` se nikdy nedotkne nasobku `q` (nasobky `q` jsou uzavrene na vzory),
  je od jisteho okamziku periodicka (konecna past `deg ≤ deg q`) a cyklus vynasobeny
  `d / q` je netrivialni cyklus `Td d`.

Navic `primitive_cycle_exists`: pro `d` nesoudelne s `X (X + 1)` ma `Td d` cyklus,
jehoz prvky jsou nesoudelne s `d` (analog Lagariasovy domnenky o primitivnich cyklech;
v ℤ otevrene, zde snadne diky konecne pasti).

Analog v ℤ: `3x + d` ma pro `d = 3^e` jen cykly `3^e ·` (cykly `3x + 1`), a pro `d`
s prvocinitelem `p ≠ 3` se draha 1 nikdy nedotkne nasobku `p`. V ℤ ale chybi konecna
past (lichy krok zvetsuje cislo krat 3/2), takze nevime ani, ze draha 1 je omezena.
-/

open Polynomial Function

namespace F2xCollatz

/-! ## Obecne pomucky o periodickych bodech -/

/-- Dopredu invariantni vlastnost, ktera plati v nejakem bode cyklu, plati vsude na cyklu. -/
theorem per_of_invariant {F : P → P} {Q : P → Prop} (hQ : ∀ g, Q g → Q (F g))
    {f : P} {k : ℕ} (hk : 0 < k) (hper : F^[k] f = f) {i : ℕ} (hi : Q (F^[i] f)) : Q f := by
  have h1 : ∀ t, Q (F^[t] (F^[i] f)) := by
    intro t
    induction t with
    | zero => simpa using hi
    | succ t ih =>
      rw [iterate_succ_apply']
      exact hQ _ ih
  have hp : IsPeriodicPt F k f := hper
  have h2 : F^[k * (i + 1)] f = f := hp.mul_const (i + 1)
  have h3 : k * (i + 1) = (k * (i + 1) - i) + i := by
    have : i < k * (i + 1) := by nlinarith
    omega
  rw [← h2, h3, iterate_add_apply]
  exact h1 _

/-! ## Prenaseni cyklu nasobenim: `Td (c q) (c h) = c · Td q h` -/

theorem Td_mul' {c q : P} (hc : ¬ X ∣ c) (hq : ¬ X ∣ q) (h : P) :
    Td (c * q) (c * h) = c * Td q h := by
  have hcq : ¬ X ∣ c * q := not_dvd_mul_of_not_dvd hc hq
  apply X_mul_cancel
  by_cases hX : X ∣ h
  · rw [X_mul_Td_of_dvd (dvd_mul_of_dvd_right hX c),
      show X * (c * Td q h) = c * (X * Td q h) by ring, X_mul_Td_of_dvd hX]
  · rw [X_mul_Td_of_not_dvd hcq (not_dvd_mul_of_not_dvd hc hX),
      show X * (c * Td q h) = c * (X * Td q h) by ring, X_mul_Td_of_not_dvd hq hX]
    ring

theorem Td_mul'_iterate {c q : P} (hc : ¬ X ∣ c) (hq : ¬ X ∣ q) :
    ∀ (k : ℕ) (h : P), (Td (c * q))^[k] (c * h) = c * (Td q)^[k] h := by
  intro k
  induction k with
  | zero => intro h; simp
  | succ k ih =>
    intro h
    rw [iterate_succ_apply, Td_mul' hc hq, ih, iterate_succ_apply]

/-! ## Smer ⟸: pro `d = (X + 1)^e` jsou jen cykly `{0}` a `{d}` -/

theorem not_X_dvd_X_add_one : ¬ X ∣ (X : P) + 1 := by
  rw [X_dvd_iff]
  simp

theorem not_X_dvd_X_add_one_pow (e : ℕ) : ¬ X ∣ ((X : P) + 1) ^ e := by
  rw [X_dvd_iff, coeff_zero_eq_eval_zero]
  simp

theorem coprime_X_add_one_X : IsCoprime ((X : P) + 1) X := ⟨1, -1, by ring⟩

theorem dvd_Td_of_X_mul {d g : P} (h : (X + 1) ∣ X * Td d g) : (X + 1) ∣ Td d g :=
  coprime_X_add_one_X.dvd_of_dvd_mul_left h

theorem T_one : T 1 = 1 := by
  simpa using T_one_add_X_mul 0

theorem cycles_pow : ∀ (e : ℕ) (f : P), f ≠ 0 → ∀ k : ℕ, 0 < k →
    (Td ((X + 1) ^ e))^[k] f = f → f = (X + 1) ^ e := by
  intro e
  induction e with
  | zero =>
    intro f hf k hk hper
    rw [pow_zero] at hper ⊢
    rw [Td_one] at hper
    obtain ⟨n, hn⟩ := collatz_F2X f hf
    exact per_of_invariant (Q := fun g => g = 1) (fun g hg => by rw [hg]; exact T_one)
      hk hper hn
  | succ e ih =>
    intro f hf k hk hper
    have hd : ¬ X ∣ ((X : P) + 1) ^ (e + 1) := not_X_dvd_X_add_one_pow _
    have hd1 : (X + 1) ∣ ((X : P) + 1) ^ (e + 1) := dvd_pow_self _ (Nat.succ_ne_zero e)
    by_cases hodd : ∃ i, ¬ X ∣ (Td ((X + 1) ^ (e + 1)))^[i] f
    · obtain ⟨i, hi⟩ := hodd
      -- delitelnost `X + 1` se zachovava ...
      have hinv : ∀ g, (X + 1) ∣ g → (X + 1) ∣ Td ((X + 1) ^ (e + 1)) g := by
        intro g hg
        apply dvd_Td_of_X_mul
        by_cases hX : X ∣ g
        · rw [X_mul_Td_of_dvd hX]
          exact hg
        · rw [X_mul_Td_of_not_dvd hd hX]
          exact dvd_add (dvd_mul_of_dvd_left (dvd_refl _) g) hd1
      -- ... a po lichem kroku plati
      have hstart : (X + 1) ∣ (Td ((X + 1) ^ (e + 1)))^[i + 1] f := by
        rw [iterate_succ_apply']
        apply dvd_Td_of_X_mul
        rw [X_mul_Td_of_not_dvd hd hi]
        exact dvd_add (dvd_mul_right _ _) hd1
      obtain ⟨g0, rfl⟩ := per_of_invariant hinv hk hper hstart
      have hg0 : g0 ≠ 0 := by
        rintro rfl
        simp at hf
      have hdd : ((X : P) + 1) ^ (e + 1) = (X + 1) * (X + 1) ^ e := pow_succ' _ _
      have hper' : (Td ((X + 1) ^ e))^[k] g0 = g0 := by
        have := Td_mul'_iterate not_X_dvd_X_add_one (not_X_dvd_X_add_one_pow e) k g0
        rw [← hdd, hper] at this
        exact mul_left_cancel₀ X_add_one_ne_zero this.symm
      rw [ih g0 hg0 k hk hper', hdd]
    · -- cyklus bez licheho kroku: X^k f = f, tedy f = 0
      push Not at hodd
      have hpow : ∀ i, X ^ i * (Td ((X + 1) ^ (e + 1)))^[i] f = f := by
        intro i
        induction i with
        | zero => simp
        | succ i ih2 =>
          rw [iterate_succ_apply', pow_succ, mul_assoc, X_mul_Td_of_dvd (hodd i), ih2]
      have h1 := hpow k
      rw [hper] at h1
      have h2 := congrArg natDegree h1
      rw [natDegree_mul (pow_ne_zero _ X_ne_zero) hf, natDegree_X_pow] at h2
      omega

/-! ## Smer ⟹: prvocinitel `q ∤ X + 1` dava netrivialni cyklus -/

theorem finite_natDegree_le (n : ℕ) : {g : P | g.natDegree ≤ n}.Finite := by
  apply (Set.finite_range
    (fun v : Fin (n + 1) → ZMod 2 => ∑ i : Fin (n + 1), monomial (i : ℕ) (v i))).subset
  intro g hg
  refine ⟨fun i => g.coeff i, ?_⟩
  show ∑ i : Fin (n + 1), monomial (i : ℕ) (g.coeff i) = g
  rw [Fin.sum_univ_eq_sum_range (fun i => monomial i (g.coeff i)) (n + 1)]
  exact (as_sum_range' g (n + 1) (Nat.lt_succ_of_le hg)).symm

/-- Kazda draha `Td q` je od jisteho okamziku periodicka. -/
theorem eventually_periodic {q : P} (hq : ¬ X ∣ q) (f : P) :
    ∃ N k : ℕ, 0 < k ∧ (Td q)^[k] ((Td q)^[N] f) = (Td q)^[N] f := by
  obtain ⟨N, hN⟩ := Td_eventually_trapped hq f
  obtain ⟨a, b, hab, he⟩ := Set.Finite.exists_lt_map_eq_of_forall_mem
    (f := fun i : ℕ => (Td q)^[N + i] f) (t := {g : P | g.natDegree ≤ q.natDegree})
    (fun i => hN (N + i) (Nat.le_add_right N i)) (finite_natDegree_le _)
  refine ⟨N + a, b - a, by omega, ?_⟩
  rw [← iterate_add_apply, show b - a + (N + a) = N + b by omega, ← he]

/-- Nasobky prvocisla `q ∤ X + 1` jsou uzavrene na vzory, takze draha nenasobku je nenasobek. -/
theorem not_dvd_iterate {q : P} (hq : Prime q) (hq1 : ¬ q ∣ X + 1) (hqX : ¬ X ∣ q)
    {f : P} (hf : ¬ q ∣ f) : ∀ i, ¬ q ∣ (Td q)^[i] f := by
  intro i
  induction i with
  | zero => simpa using hf
  | succ i ih =>
    rw [iterate_succ_apply']
    intro hc
    apply ih
    by_cases hX : X ∣ (Td q)^[i] f
    · rw [← X_mul_Td_of_dvd (d := q) hX]
      exact dvd_mul_of_dvd_right hc X
    · have h1 : q ∣ (X + 1) * (Td q)^[i] f + q := by
        rw [← X_mul_Td_of_not_dvd hqX hX]
        exact dvd_mul_of_dvd_right hc X
      have h2 : q ∣ (X + 1) * (Td q)^[i] f := (dvd_add_left (dvd_refl q)).1 h1
      rcases hq.dvd_or_dvd h2 with h3 | h3
      · exact absurd h3 hq1
      · exact h3

theorem exists_nontrivial_cycle {d q : P} (hd : ¬ X ∣ d) (hq : Prime q) (hq1 : ¬ q ∣ X + 1)
    (hqd : q ∣ d) : ∃ f : P, f ≠ 0 ∧ f ≠ d ∧ ∃ k : ℕ, 0 < k ∧ (Td d)^[k] f = f := by
  obtain ⟨c, rfl⟩ := hqd
  have hqX : ¬ X ∣ q := fun h => hd (dvd_mul_of_dvd_left h c)
  have hcX : ¬ X ∣ c := fun h => hd (dvd_mul_of_dvd_right h q)
  have hc0 : c ≠ 0 := by
    rintro rfl
    exact hd (by simp)
  obtain ⟨N, k, hk, hper⟩ := eventually_periodic hqX 1
  have hnp : ¬ q ∣ (Td q)^[N] 1 := not_dvd_iterate hq hq1 hqX hq.not_dvd_one N
  refine ⟨c * (Td q)^[N] 1, ?_, ?_, k, hk, ?_⟩
  · refine mul_ne_zero hc0 (fun h => hnp ?_)
    rw [h]
    exact dvd_zero q
  · intro h
    apply hnp
    rw [mul_comm q c] at h
    rw [mul_left_cancel₀ hc0 h]
  · rw [mul_comm q c, Td_mul'_iterate hcX hqX, hper]

theorem isUnit_eq_one {u : P} (hu : IsUnit u) : u = 1 := by
  obtain ⟨r, hr, rfl⟩ := Polynomial.isUnit_iff.1 hu
  have key : ∀ s : ZMod 2, s ≠ 0 → s = 1 := by decide
  rw [key r hr.ne_zero, C_1]

/-! ## Analog Lagariasovy domnenky o primitivnich cyklech (zde veta)

Lagarias (1990) se domniva, ze pro kazde `k > 0` nesoudelne s 6 ma `3x + k` aspon jeden
*primitivni* cyklus (prvky nesoudelne s `k`). Analog nad 𝔽₂[X] ("nesoudelne s 6" =
"nesoudelne s `X (X + 1)`") je snadna veta: draha bodu 1 zustava nesoudelna s `d`
a je od jisteho okamziku periodicka. -/

theorem coprime_Td {d g : P} (hd : ¬ X ∣ d) (hd1 : IsCoprime (X + 1) d)
    (hg : IsCoprime g d) : IsCoprime (Td d g) d := by
  by_cases hX : X ∣ g
  · have e := X_mul_Td_of_dvd (d := d) hX
    rw [← e] at hg
    exact hg.of_mul_left_right
  · have e := X_mul_Td_of_not_dvd hd hX
    have h1 : IsCoprime ((X + 1) * g + d) d := by
      have := (hd1.mul_left hg).add_mul_left_left 1
      simpa using this
    rw [← e] at h1
    exact h1.of_mul_left_right

theorem primitive_cycle_exists {d : P} (hd : ¬ X ∣ d) (hd1 : IsCoprime (X + 1) d) :
    ∃ f : P, f ≠ 0 ∧ IsCoprime f d ∧ ∃ k : ℕ, 0 < k ∧ (Td d)^[k] f = f := by
  have hco : ∀ i, IsCoprime ((Td d)^[i] 1) d := by
    intro i
    induction i with
    | zero => simpa using isCoprime_one_left
    | succ i ih =>
      rw [iterate_succ_apply']
      exact coprime_Td hd hd1 ih
  obtain ⟨N, k, hk, hper⟩ := eventually_periodic hd 1
  refine ⟨(Td d)^[N] 1, ?_, hco N, k, hk, hper⟩
  intro h0
  have hu : IsUnit d := by
    have := hco N
    rw [h0] at this
    exact isCoprime_zero_left.1 this
  have hd1' : d = 1 := isUnit_eq_one hu
  subst hd1'
  rw [Td_one, iterate_fixed T_one] at h0
  exact one_ne_zero h0

/-! ## Rozklad v 𝔽₂[X]: polynom bez prvocinitelu ruznych od `X + 1` je mocnina `X + 1` -/

theorem prime_dvd_X_add_one {p : P} (hp : Prime p) (h : p ∣ X + 1) : p = X + 1 := by
  obtain ⟨u, hu⟩ := h
  have hirr : Irreducible ((X : P) + 1) := irreducible_of_degree_eq_one (by compute_degree!)
  rcases hirr.isUnit_or_isUnit hu with h1 | h1
  · exact absurd h1 hp.not_isUnit
  · rw [hu, isUnit_eq_one h1, mul_one]

theorem eq_pow_of_prime_factors {d : P} (hd : d ≠ 0)
    (h : ∀ q : P, Prime q → q ∣ d → q ∣ X + 1) : ∃ e : ℕ, d = (X + 1) ^ e := by
  induction d using UniqueFactorizationMonoid.induction_on_prime with
  | h₁ => exact absurd rfl hd
  | h₂ u hu => exact ⟨0, by rw [isUnit_eq_one hu, pow_zero]⟩
  | h₃ a p ha hp ih =>
    have hpX : p = X + 1 := prime_dvd_X_add_one hp (h p hp (dvd_mul_right p a))
    obtain ⟨e, he⟩ := ih ha (fun q hq hqa => h q hq (dvd_mul_of_dvd_right hqa p))
    exact ⟨e + 1, by rw [hpX, he, pow_succ']⟩

/-! ## Hlavni veta souboru -/

/-- **Klasifikace.** Pro `d ∈ 𝔽₂[X]` s `d(0) = 1`: zobrazeni `Td d` (analog `3x + d`)
nema jine periodicke body nez `0` a `d`, prave kdyz `d` je mocnina `X + 1`.
Pripad `d = 1 = (X + 1)^0` je puvodni zobrazeni `T`. -/
theorem classification {d : P} (hd : ¬ X ∣ d) :
    (∀ f : P, (∃ k : ℕ, 0 < k ∧ (Td d)^[k] f = f) → f = 0 ∨ f = d) ↔
      ∃ e : ℕ, d = (X + 1) ^ e := by
  constructor
  · intro H
    have hd0 : d ≠ 0 := by
      rintro rfl
      exact hd (dvd_zero X)
    apply eq_pow_of_prime_factors hd0
    intro q hq hqd
    by_contra hq1
    obtain ⟨f, hf0, hfd, k, hk, hper⟩ := exists_nontrivial_cycle hd hq hq1 hqd
    rcases H f ⟨k, hk, hper⟩ with h | h
    · exact hf0 h
    · exact hfd h
  · rintro ⟨e, rfl⟩ f ⟨k, hk, hper⟩
    by_cases hf : f = 0
    · exact Or.inl hf
    · exact Or.inr (cycles_pow e f hf k hk hper)

end F2xCollatz
