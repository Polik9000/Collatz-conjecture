import MCycles.R2.Main118
import Collatz.MCycleGrid111
import MCycles.PESF.N79B88.All
import MCycles.PESF.N122B135.All
import MCycles.PESF.N203B216.All
import MCycles.PESF.N325B340.All
import MCycles.PESF.N522B539.All
import MCycles.PESF.N845B866.All
import MCycles.PESF.N1371B1390.All
import MCycles.PESF.N2141B2159.All
import MCycles.PESF.N3499B3519.All

/-!
# Research loop T0007: no Collatz `m`-cycle with `m ≤ 118` (only `hX`)

`MCycles.R2.no_118_cycle_of_rises_H` (round 2) with every hypothesis but `hX` discharged:

* the 13 two-rise rows of `G` by Marshall's `grid111_ok` (as in `no_117_cycle_barina_only`);
* the 8 three-rise rows of `G` and `H₁ = ThreeRiseBound 3499 3539` by PESF certificates (research loop
  T0006: checker `MCycles/PESF/Check.lean`, soundness `MCycles.PESF.pesf_final` in `MCycles/PESF/Glue.lean`).
  `H₁` comes from `ThreeRiseBound 3499 3519` (B₃(3499) = 3519, T0001) by monotonicity.

The modules `MCycles/PESF/N<N>B<B>/` are generated (not stored in the repository) by
`research/loop/T0006-pes-formal/pesf.py` and compiled by `build.sh`; see
`research/loop/T0007-m118/REPORT.md` and the workflow `.github/workflows/t0007-m118.yml`.
-/

namespace Collatz.M118

open MCycles.R2

theorem G2_117_sub_grid111 : ∀ e ∈ G2_117, e ∈ grid111 := by decide +kernel

/-- The two-rise rows of `G` (Marshall). -/
theorem g2 : ∀ e ∈ G2_117, TwoRiseBound e.1 e.2 := fun e he => grid111_ok e (G2_117_sub_grid111 e he)

/-- The three-rise rows of `G` (PESF). -/
theorem g3 : ∀ e ∈ G3_117, ThreeRiseBound e.1 e.2 := by
  intro e he
  simp only [G3_117, List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact PESF.N79B88.threeRiseBound_79_88
  · exact PESF.N122B135.threeRiseBound_122_135
  · exact PESF.N203B216.threeRiseBound_203_216
  · exact PESF.N325B340.threeRiseBound_325_340
  · exact PESF.N522B539.threeRiseBound_522_539
  · exact PESF.N845B866.threeRiseBound_845_866
  · exact PESF.N1371B1390.threeRiseBound_1371_1390
  · exact PESF.N2141B2159.threeRiseBound_2141_2159

/-- `H₁` (PESF, `B₃(3499) ≤ 3519 ≤ 3539`). -/
theorem h1 : ThreeRiseBound 3499 3539 := fun n hn hN =>
  le_trans (PESF.N3499B3519.threeRiseBound_3499_3519 n hn hN) (by norm_num)

end Collatz.M118

namespace Collatz

/-- **No Collatz `m`-cycle with `m ≤ 118`**, assuming only Bařina's verification bound `2⁷¹`: every
nontrivial positive `T`-cycle has at least 119 local minima. -/
theorem no_118_cycle_barina_only (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 119 ≤ numLocalMin x p :=
  MCycles.R2.no_118_cycle_of_rises_H hX M118.g2 M118.g3 M118.h1

end Collatz
