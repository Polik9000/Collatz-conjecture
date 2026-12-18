import MCycles.R2.Main117

/-!
# Round 2 · K · negative controls (kernel-proved to be `false`)

Each perturbation of the data of `Main117.lean` must make the corresponding check fail. The
theorems below are proved by the kernel (`decide +kernel`), so the checks are not vacuous.
-/

namespace MCycles.R2

open Collatz

set_option maxRecDepth 100000

/-- Without the row `(3, 2141, 2159)` some cut fails. -/
theorem neg_without_2141 :
    cuts117.all (cutOK 117 (grid117.filter (fun r => r.2.1 ≠ 2141))) = false := by decide +kernel

/-- The same data do not exclude `m = 118`. -/
theorem neg_M118 : cuts117.all (cutOK 118 grid117) = false := by decide +kernel

/-- Marshall's ceiling check fails at `10²⁵` for `m = 117` (so the cut at `10²⁶` is needed). -/
theorem neg_ceil_1e25 : ceilOK 117 (10 ^ 25) = false := by decide +kernel

/-- The cuts do not start at `K = 0` (harmless: `K ≥ 1`), nor reach `10²⁷`. -/
theorem neg_cover_from_0 : coverOK 0 (10 ^ 26) cuts117 = false := by decide +kernel
theorem neg_cover_to_1e27 : coverOK 1 (10 ^ 27) cuts117 = false := by decide +kernel

/-- Each single row of `G` is needed: removing any one of the 21 makes some cut fail. -/
theorem neg_each_row :
    grid117.all (fun row => cuts117.all (cutOK 117 (grid117.erase row)) = false) = true := by
  decide +kernel

/-- The fourth cut (`2.06·10²⁰ ≤ K < 7.94·10²¹`) is tight in its tests: the rank-1 threshold `74`
cannot be raised to `75`, and the ranks `2` (at `2⁷⁵`) and `3` (at `2¹¹²`) cannot be lowered.
(The other thresholds have room, see `research/round2/K-lean/REPORT.md`.) -/
theorem neg_tight_cut4 :
    testOK 117 205632218873398596256 grid117 (75, 1) = false ∧
    testOK 117 205632218873398596256 grid117 (112, 2) = false := by
  constructor <;> decide +kernel

/-- Without the rank-1 test the fourth cut fails on the cost side. -/
theorem neg_cut4_without_rank1 :
    decide (costBound 117 71 [(75, 2), (112, 3)] ≤
      6931471803 / 10 ^ 10 * ((325919355854421968365 : ℚ) - 205632218873398596256 * deltaHi80)) =
      false := by decide +kernel

/-- A duplicated row changes nothing (positive control). -/
theorem pos_duplicate : cuts117.all (cutOK 117 (grid117 ++ [(3, 2141, 2159)])) = true := by
  decide +kernel

end MCycles.R2
