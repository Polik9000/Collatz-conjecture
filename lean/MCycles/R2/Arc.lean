import Mathlib

/-!
# Round 2 · K · the longest-arc lemma (abstract, Mathlib only)

The combinatorial core of the cut (1) of the peer review E (`05-peer-review/CYCLES.md`, §1), stated
for an arbitrary `m`-periodic sequence `k : ℕ → ℕ` (later: the rise lengths `kᵢ` of the minima of a
cycle) and an `m`-periodic set `P` of marked positions (later: the minima below `2^b`).

If at least `t ≥ 1` of the `m ≤ M` positions of one period are marked, cut the period at exactly
`t` marked positions. Every arc starts at a marked position; the longest arc has at most
`M − t + 1` positions and every other arc at most `⌊M/2⌋`. Hence, if every prefix of length
`1 ≤ l ≤ m` that starts at a marked position has sum at most `F l`,

  `∑_{i<m} k i ≤ max_{1 ≤ l ≤ M+1−t} F l + (t − 1) · max_{1 ≤ l ≤ ⌊M/2⌋} F l`.

No monotonicity or convexity of `F` is used. Positions are counted with multiplicity, so equal
values at different positions (equal minima) and periods that are multiples of a smaller period
are covered.
-/

namespace MCycles.R2

open Finset

/-- A sum over one period does not depend on the starting point. -/
theorem sum_range_shift {m : ℕ} (k : ℕ → ℕ) (hk : ∀ r, k (r + m) = k r) (a : ℕ) :
    ∑ i ∈ range m, k (a + i) = ∑ i ∈ range m, k i := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [← ih]
    have h1 : ∑ i ∈ range (m + 1), k (a + i) = ∑ i ∈ range m, k (a + (i + 1)) + k (a + 0) :=
      sum_range_succ' _ _
    have h2 : ∑ i ∈ range (m + 1), k (a + i) = ∑ i ∈ range m, k (a + i) + k (a + m) :=
      sum_range_succ _ _
    have h3 : ∑ i ∈ range m, k (a + (i + 1)) = ∑ i ∈ range m, k (a + 1 + i) :=
      sum_congr rfl (fun i _ => by rw [show a + (i + 1) = a + 1 + i by omega])
    have h4 : k (a + m) = k a := by rw [show a + m = a + m by rfl]; exact hk a
    rw [add_zero] at h1
    omega

/-- The number of marked positions in a window of one period does not depend on its start. -/
theorem card_filter_Ico_shift {m : ℕ} (P : ℕ → Prop) [DecidablePred P]
    (hP : ∀ r, P (r + m) ↔ P r) (a : ℕ) :
    ((Ico a (a + m)).filter P).card = ((range m).filter P).card := by
  have e1 : ((Ico a (a + m)).filter P).card = ∑ i ∈ range m, (if P (a + i) then 1 else 0) := by
    rw [card_filter, Finset.sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
  rw [e1, card_filter]
  exact sum_range_shift (fun i => if P i then 1 else 0)
    (fun r => by simp only [hP r]) a

/-- **Linear decomposition.** A segment of length `n ≤ m` that starts at a marked position `a`
and contains at least `j ≥ 1` marked positions splits into `j` arcs of positive lengths `ls`,
each starting at a marked position; the sum over the segment is at most `∑ F l` over the arcs. -/
theorem decompose (k : ℕ → ℕ) (P : ℕ → Prop) [DecidablePred P] {m : ℕ} (F : ℕ → ℕ)
    (hF : ∀ r, P r → ∀ l, 1 ≤ l → l ≤ m → ∑ i ∈ range l, k (r + i) ≤ F l) :
    ∀ j a n, P a → n ≤ m → j + 1 ≤ ((Ico a (a + n)).filter P).card →
      ∃ ls : List ℕ, ls.length = j + 1 ∧ (∀ l ∈ ls, 1 ≤ l) ∧ ls.sum = n ∧
        ∑ i ∈ range n, k (a + i) ≤ (ls.map F).sum := by
  intro j
  induction j with
  | zero =>
    intro a n hPa hnm hcard
    have hn : 1 ≤ n := by
      by_contra h
      have : n = 0 := by omega
      subst this
      simp at hcard
    refine ⟨[n], rfl, by simpa using hn, by simp, ?_⟩
    simpa using hF a hPa n hn hnm
  | succ j ih =>
    intro a n hPa hnm hcard
    -- the marked positions after `a`
    set Q := (Ico (a + 1) (a + n)).filter P with hQ
    have hsub : (Ico a (a + n)).filter P ⊆ insert a Q := by
      intro i hi
      rw [mem_filter, mem_Ico] at hi
      rcases Nat.eq_or_lt_of_le hi.1.1 with h | h
      · rw [← h]; exact mem_insert_self _ _
      · exact mem_insert_of_mem (by rw [hQ, mem_filter, mem_Ico]; exact ⟨⟨h, hi.1.2⟩, hi.2⟩)
    have hQcard : j + 1 ≤ Q.card := by
      have h1 := card_le_card hsub
      have h2 := card_insert_le a Q
      omega
    have hQne : Q.Nonempty := card_pos.mp (by omega)
    set c := Q.min' hQne with hc
    have hcQ : c ∈ Q := min'_mem Q hQne
    rw [hQ, mem_filter, mem_Ico] at hcQ
    obtain ⟨⟨hac, hcn⟩, hPc⟩ := hcQ
    -- all of `Q` lies in `[c, a + n)`
    have hQ' : Q ⊆ (Ico c (c + (a + n - c))).filter P := by
      intro i hi
      have hci : c ≤ i := min'_le Q i hi
      rw [hQ, mem_filter, mem_Ico] at hi
      rw [mem_filter, mem_Ico]
      exact ⟨⟨hci, by omega⟩, hi.2⟩
    have hcard' : j + 1 ≤ ((Ico c (c + (a + n - c))).filter P).card :=
      le_trans hQcard (card_le_card hQ')
    obtain ⟨ls, hlen, hpos, hsum, hle⟩ := ih c (a + n - c) hPc (by omega) hcard'
    refine ⟨(c - a) :: ls, by simp [hlen], ?_, ?_, ?_⟩
    · intro l hl
      rcases List.mem_cons.mp hl with h | h
      · omega
      · exact hpos l h
    · simp only [List.sum_cons, hsum]; omega
    · have hsplit : ∑ i ∈ range n, k (a + i) =
          ∑ i ∈ range (c - a), k (a + i) + ∑ i ∈ range (a + n - c), k (c + i) := by
        have e : n = (c - a) + (a + n - c) := by omega
        conv_lhs => rw [e]
        rw [sum_range_add]
        congr 1
        exact sum_congr rfl (fun i _ => by rw [show a + (c - a + i) = c + i by omega])
      rw [hsplit, List.map_cons, List.sum_cons]
      have hfirst := hF a hPa (c - a) (by omega) (by omega)
      omega

/-- A nonempty list of naturals has a largest element. -/
theorem exists_max_mem (ls : List ℕ) (h : ls ≠ []) : ∃ x ∈ ls, ∀ y ∈ ls, y ≤ x := by
  induction ls with
  | nil => exact absurd rfl h
  | cons a l ih =>
    by_cases hl : l = []
    · subst hl; exact ⟨a, by simp, by simp⟩
    · obtain ⟨x, hx, hmax⟩ := ih hl
      by_cases hax : x ≤ a
      · refine ⟨a, by simp, fun y hy => ?_⟩
        rcases List.mem_cons.mp hy with h | h
        · omega
        · exact le_trans (hmax y h) hax
      · refine ⟨x, List.mem_cons_of_mem a hx, fun y hy => ?_⟩
        rcases List.mem_cons.mp hy with h | h
        · omega
        · exact hmax y h

/-- **The arc lengths.** `t ≥ 1` positive lengths with sum at most `M`: the largest is at most
`M + 1 − t`, each other one at most `⌊M/2⌋`. -/
theorem list_arc_bound {M t A B : ℕ} (F : ℕ → ℕ) (ls : List ℕ) (hlen : ls.length = t)
    (hpos : ∀ l ∈ ls, 1 ≤ l) (hsum : ls.sum ≤ M) (ht : 1 ≤ t)
    (hA : ∀ l, 1 ≤ l → l ≤ M + 1 - t → F l ≤ A) (hB : ∀ l, 1 ≤ l → l ≤ M / 2 → F l ≤ B) :
    (ls.map F).sum ≤ A + (t - 1) * B := by
  have hne : ls ≠ [] := by
    intro h; subst h; simp at hlen; omega
  obtain ⟨x, hx, hmax⟩ := exists_max_mem ls hne
  have hperm : ls.Perm (x :: ls.erase x) := List.perm_cons_erase hx
  have hsum' : ls.sum = x + (ls.erase x).sum := by rw [hperm.sum_eq, List.sum_cons]
  have hmap : (ls.map F).sum = F x + ((ls.erase x).map F).sum := by
    rw [(hperm.map F).sum_eq, List.map_cons, List.sum_cons]
  have hlen' : (ls.erase x).length = t - 1 := by
    rw [List.length_erase_of_mem hx, hlen]
  -- the other arcs have total length at least `t − 1`
  have hrest : t - 1 ≤ (ls.erase x).sum := by
    have h1 : ∀ y ∈ ls.erase x, 1 ≤ y := fun y hy => hpos y (List.mem_of_mem_erase hy)
    have := List.length_le_sum_of_one_le _ h1
    omega
  have hxA : F x ≤ A := hA x (hpos x hx) (by omega)
  have hrestB : ((ls.erase x).map F).sum ≤ (t - 1) * B := by
    have hb : ∀ z ∈ (ls.erase x).map F, z ≤ B := by
      intro z hz
      obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hz
      have hyx : y ≤ x := hmax y (List.mem_of_mem_erase hy)
      have hyrest : y ≤ (ls.erase x).sum := List.le_sum_of_mem hy
      exact hB y (hpos y (List.mem_of_mem_erase hy)) (by omega)
    have := List.sum_le_length_nsmul _ B hb
    rw [List.length_map, hlen', smul_eq_mul] at this
    exact this
  omega

/-- **The longest-arc lemma (cut (1) of E).** For an `m`-periodic sequence `k`, an `m`-periodic
set `P` with at least `t ≥ 1` marked positions in one period, `m ≤ M`, and prefix bounds `F` from
every marked position:
`∑_{i<m} k i ≤ A + (t − 1) B` whenever `F l ≤ A` on `1 ≤ l ≤ M + 1 − t` and `F l ≤ B` on
`1 ≤ l ≤ ⌊M/2⌋`. -/
theorem arc_sum_le {m M t A B : ℕ} (k : ℕ → ℕ) (hk : ∀ r, k (r + m) = k r)
    (P : ℕ → Prop) [DecidablePred P] (hP : ∀ r, P (r + m) ↔ P r)
    (ht1 : 1 ≤ t) (ht : t ≤ ((range m).filter P).card) (hmM : m ≤ M)
    (F : ℕ → ℕ) (hF : ∀ r, P r → ∀ l, 1 ≤ l → l ≤ m → ∑ i ∈ range l, k (r + i) ≤ F l)
    (hA : ∀ l, 1 ≤ l → l ≤ M + 1 - t → F l ≤ A) (hB : ∀ l, 1 ≤ l → l ≤ M / 2 → F l ≤ B) :
    ∑ i ∈ range m, k i ≤ A + (t - 1) * B := by
  have hne : ((range m).filter P).Nonempty := card_pos.mp (by omega)
  obtain ⟨a, ha⟩ := hne
  rw [mem_filter, mem_range] at ha
  have hcard : (t - 1) + 1 ≤ ((Ico a (a + m)).filter P).card := by
    rw [card_filter_Ico_shift P hP a]; omega
  obtain ⟨ls, hlen, hpos, hsum, hle⟩ := decompose k P F hF (t - 1) a m ha.2 le_rfl hcard
  rw [← sum_range_shift k hk a]
  exact le_trans hle (list_arc_bound F ls (by omega) hpos (by omega) ht1 hA hB)

end MCycles.R2
