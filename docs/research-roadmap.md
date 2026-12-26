# Research roadmap

## Goal

The goal is to prove or disprove the Collatz conjecture. We must not confuse progress on a related conjecture, finite computation, or a statistical model with a solution of Collatz.

The most promising direct route identified so far is the finiteness of **paradoxical prefixes** introduced by Olivier Rozier and Claude Terracol.

## Track A — paradoxical prefixes (direct Collatz route)

Use the shortcut map:

    T(n) = (3n + 1)/2, if n is odd;
           n/2,       if n is even.

For a prefix of j steps starting at n>2, let q be the number of odd inputs. Write

    T^j(n) = (3^q / 2^j) * n + E_j(n),    E_j(n) >= 0.

A prefix is paradoxical when

    3^q < 2^j   and   T^j(n) >= n.

Rozier and Terracol prove:

    finitely many paradoxical prefixes with starts > 2
        => the Collatz conjecture.

Equivalently, if Collatz is false, there must be infinitely many paradoxical prefixes. This is a proved bridge to the actual Collatz conjecture.

### What is already known

Their peer-reviewed 2026 paper proves that there are exactly 593 paradoxical prefixes starting at n <= 4,614, initiated by 550 distinct values. It reports no additional prefixes for 4,615 <= n <= 2.8 x 10^19 using the computations described in the paper. Their conjecture that no prefix starts above 4,614 is not proved.

Our independent implementation in `src/collatz_research/paradoxical.py` reproduces the 593 records for 3 <= n <= 5,000 and the same seven (j,q) groups. A direct scan to 1,000,000 finds no additional records. This is an independent reproducibility check only; it does not extend the published verified range.

### Next tasks

1. **Audit the paper's exact computational definition.** Confirm the indexing convention, exclusion of trivial-cycle repetitions, and whether the enumeration counts prefixes or distinct starts. Preserve a small hand-checkable test set.
2. **Reproduce the 593 census independently.** Compare every exact tuple (n,j,q,T^j(n)) with the paper's appendix/table, not only the total count.
3. **Reimplement the paper's necessary conditions.** Phase 2 completed the parity-vector partial order analysis and the Section 4 harmonic-mean pruning test (see Phase 2 outcomes). Initial step completed: added exact rational remainder calculation, Theorem 2.4 lower/upper bounds, and tests for the adjacent 01-to-10 remainder inequality. Exhaustive checks cover every binary word through length 12 (8,191 words). Next, implement the full parity-vector partial order and the restrictions in Sections 4–5.
4. **Reproduce the paper's large-range verification architecture.** Identify precisely which external stopping-time and maximum-excursion records are used, which range is computationally covered, and which inequalities are proved. Do not describe the paper's 2.8e19 verification as our own.
5. **Study the remaining infinite tail.** The paper's heuristic is that no paradoxical prefix starts above 4,614. A proof of this finiteness/absence would prove Collatz. The research question is whether the remainder bounds and Diophantine approximation estimates can be strengthened into a uniform theorem for all larger starts.
6. **Independent proof review.** Every proposed inequality must be reduced to a standalone lemma with explicit hypotheses, then checked symbolically and by exact computation. Finite tests support a proof; they do not replace it.

### Phase 2 outcomes (December 2026)

See `docs/phase2-report.md` for full statements, labels and the review log.

- **Done: start bound.** Every paradoxical sequence has `n < 2^j`, so a word has at most one start. This is PROVEN from R–T Theorem 2.4 and Lemma B.1, and is implicit in Lagarias 1985, Thm E.
- **Done: exact near-cycle criterion.** `v` is paradoxical iff `2^j d(v) <= R(v) - 3D`, with `D = 2^j - 3^q`. Its `d = 0` slice is the cycle equation. This is a barrier: a finiteness proof must also exclude nontrivial cycles.
- **Done: complete enumeration for `j <= 80`.** The word enumerator finds all paradoxical sequences with `j <= 80`, for every `n`: 588 sequences. It uses only Theorem 2.4 and makes no convergence assumption. The pruning is proven safe, and node counts are reported.
- **Closed (FAILED APPROACH): statistical and order-based pruning.** Conditional moments, partial-order ideals and harmonic-mean pruning cannot separate the near-critical words where paradoxes live. The conditional generating function is already known (Riche 2025 preprint).
- **Conditional result (routine generalization of R–T §6).** Collatz plus rate bounds on delay and excursion implies finiteness. This is the converse direction to R–T Cor. 3.3 and gives no progress toward Collatz.
- **Sharper start bound.** Rhin gives `n < 2 j^{13.3} 2^{0.369 j}`, so `N_J = 2^{0.369 J + O(log J)}`. Every paradoxical sequence has `j` at least about `2.71 log2 n`.

### Phase 3 outcomes (December 2026)

See `docs/phase3-report.md` (proofs in `docs/run-growth-bounds.md`, audit in `docs/literature-audit-phase3.md`).

- **Done: run-bounded finiteness** (former priority 1), as a transfer of the Simons–de Weger / Brox cycle theory to non-periodic paradoxical windows, which is the programme proposed in R–T Remark 5.5.
  - **P3.2 (PROVEN, elementary):** `q <= G_k log2(1 + (k+1)/Λ)`. The only new step is a two-sided split at a small interior value, with `z_0 <= z_j` in place of cyclicity.
  - **P3.3 (PROVEN given Rhin):** finitely many paradoxical sequences with at most `k` runs, with certified `J(k)`.
  - **P3.4 (PROVEN given Rhin):** at least about `log_θ j` runs. The coefficient is the same as in the cycle literature; no improvement is claimed.
- **Done (COMPUTATIONALLY VERIFIED, record-free, budgeted):** exactly 38 paradoxical sequences have at most 7 runs (5 at `j = 8`, 33 at `j = 27`).
- **Done:** the cell `(92,58)`, former priority 4, is scanned exhaustively. It contains exactly the 5 published starts.
- **Closed (FAILED as a restriction):** near-cycle residue arithmetic (Direction A). The Phase 2 criterion is already exact. Residues carry no size information.
- **Not achieved:** finiteness. Observed run counts grow roughly linearly in `j`, while size-only methods are capped at `log_θ j`.

### Phase 4 outcomes (December 2026): arithmetic of run realizers

See `docs/phase4-report.md` (proofs in `docs/run-realizer-arithmetic.md`, audit in `docs/phase4-literature-audit.md`).

- **Done (PROVEN; KNOWN in substance):** exact run-realizer model (necessary and sufficient conditions, boundary cases). Realizer vectors of a word form one progression `y_i(0) + t·3^{Q_i}2^{J_i}`, and paradoxes have `t = 0`.
- **Closed (FAILED, by theorem): congruence restrictions.** Every word has a positive realizer satisfying the ordinary run congruences. Restrictions specific to paradoxes remain possible.
- **Done (PROVEN, using Matveev's theorem via Bugeaud–Mignotte–Siksek Thm 9.4):** per-run linear form in four logarithms and its Baker consequence. The consequence is vacuous for `j ≤ 4·10^{11}`.
- **Done (PROVEN implication; CONDITIONAL on conjecture S2 and Rhin):** 2-adic "storage" (`β_{i+1} ≤ log2 y_i + C log j`) implies `k ≥ 2 log_θ j − 2 log_θ log2 j − O(1)`. That is a factor 2 over P3.4, still logarithmic.
- **Done (PROVEN barriers):**
  - the relaxed chains satisfying size and the two fixed-coefficient inequalities of Proposition 5.6 retain at least an `exp(−0.4)` fraction of size-only growth for `k ≤ 10^{12}`; the possible relative coefficient gain is less than `6.7·10^{−13}`;
  - from size plus storage (2- and 3-adic) alone, the coefficient can at most double.
  - These are barriers for inference from those inequalities only.
- **Data (COMPUTATIONALLY VERIFIED):**
  - on the 77M transitions into complete runs scanned by E2, the largest observed defects round to 6.00 / 10.00 bits;
  - the run counts of the 593 known paradoxical words are typical for random words with the same `(j, q)` (minimum inclusive lower-tail probability about 11.56%).
- **Closed (FAILED): linear run lower bound** (Phase 2 Conj. 16) via realizer arithmetic. A linear lower bound alone gives no contradiction in the Phase 3 gain inequality.

### Open conjectures (status after Phase 4)

- Phase 2 Conj. 16 (linear run count): CONJECTURED, now explained heuristically as typical behaviour of random words; not a promising route.
- S2/S3 storage conjectures: CONJECTURED (Phase 4 §4).
- R–T conjecture (no paradoxical start above 4,614): open; equivalent in strength to the main goal.

### Abandoned directions

- Statistical and order-based pruning (Phase 2).
- Near-cycle residue arithmetic (Phase 3, Direction A).
- Run-count lower bounds by size (Phase 3), by congruences or by local arithmetic (Phase 4).
- Extending run-bounded classifications (`K = 8`) or sharper irrationality measures. These produce finite results only.

### Phase 5.1 and 5.3 closure decisions

- **[Phase 5.1 — closed](phase5.1-report.md).** The five reduced ratios describe the seven observed census pairs. A universal classification of paradoxical ratios remains unproved.
- **[Phase 5.3 — closed](phase5.3-report.md).** For a common start bound, scanning every midpoint CRT cut gives exactly the canonical-start rejection criterion. Repeating the reduction cannot strengthen it.

Reopen either approach only with a stronger mathematical idea. State the proposed theorem or inequality and explain what information it adds beyond the finite ratio pattern or canonical-start reduction.

### Remaining options (honest assessment)

None of these is expected to prove finiteness with current tools.

1. **Simultaneous 2-adic/3-adic smallness.** A paradoxical word has both `n_0(v) < 2^{0.37j+O(log j)}` (mod `2^j`) and `x_j` the least residue mod `3^q`. This is the precise arithmetic content. It contains the cycle problem. No tractable entry point is known.
2. **Excursion from small values** (Phase 2 §6, R–T §6). As hard as strong forms of Collatz.
3. **Independent verification items:** the R–T journal version, Rhin's original statement, and the extended Roosendaal delay records (unchanged from Phase 2).

Recommendation: stop the parity-word/run line. Do not start a new phase without a concrete idea for item 1.

## Track B — Terras's coefficient stopping time (related, not equivalent)

Define

    tau(n) = min { k >= 1 : 3^d_k(n) < 2^k }
    chi(n) = min { k >= 1 : T^k(n) < n }.

Terras conjectured tau(n)=chi(n) for every n>=2. Rozier and Terracol explain that this is equivalent to other formulations about the length and first term of paradoxical prefixes, but it is not the same as proving that the entire set of paradoxical prefixes is finite.

Elias De Jesús's November 2026 preprint reports that any counterexample to Terras's coefficient stopping time conjecture would need at least 82 maximal odd runs in its first-crossing word, at least 10,439,860,591 steps, and at least 6,586,818,670 odd inputs. The work is a preprint, not a peer-reviewed journal article or a formal Lean verification. It reports independent review of parts of the argument. It does not settle Collatz.

Our million-start scan found no failure of Terras's equality in that finite range. It is a baseline only.

## Track C — exact arithmetic and reproducibility

1. Use integer comparisons such as `3**q < 2**j`; never floating-point thresholds.
2. Store the exact parity word and exact remainder numerator/denominator for every record.
3. Make long scans resumable and checkpointed.
4. Compare independent implementations and published tables.
5. Add property-based tests for the affine identity:
   
       2^j * T^j(n) = 3^q * n + R
   
   with the integer remainder R determined by the parity word.
6. Record software version, range, run command, hashes, and machine/runtime details for every large computation.

## Phase 5.4 — Wave time on distinct trajectories

[The Phase 5.4 report](phase5.4-report.md) proves that, for every fixed finite prime set $S$, waves beginning at $S$-smooth integers occupy zero asymptotic time on any divergent shortcut orbit. Waves with an outside prime factor occupy lower limiting proportion at least $2\log_3 2-1$. Waves with outside cofactor exceeding an explicit positive power of their start occupy at least half that proportion.

For a fixed source and a prefix of $N$ distinct inputs, the full lengths of waves with $\log b_S(\mu)\le\sqrt{\log\mu}$ sum to an effective $O_{S,n}(N\log\log(3N)/\log(3N))$. The open implication is whether divergence ever forces positive time in that restricted class for some fixed $S$. Nontrivial cycles and finiteness of paradoxical prefixes remain open.

## Phase 5.5 — Limits of the weighted wave-start bridge

[The Phase 5.5 report](phase5.5-report.md) gives an infinite model of the Phase 5.4 wave occupation and prime-return estimates. Its wave share tends to two thirds while every fixed finite prime pool captures only bounded full wave time. The model fails the exact even transition between waves. A separate construction realizes arbitrarily long exact positive prefixes avoiding any prescribed pool at every wave start; the source varies and the repeated block cannot persist forever from a positive integer.

The weighted bridge remains open. Given Theorem D it is equivalent to excluding divergent positive orbits. A new fixed-source dynamical estimate would be needed to force capture. The report also derives zero full-length occupation at every fixed sublinear logarithmic threshold from the qualitative Phase 5.4 inequalities.

## Phases 5.6–5.9 (archived)

[5.6](phase5.6-report.md), [5.7](phase5.7-report.md), [5.8](phase5.8-report.md) and [5.9](phase5.9-report.md) were written on PR #8, which was closed without merge. Phases 5.10, 5.13 and 5.14 cite them. The reports and verifiers (`results/phase5.6`–`5.9`) were copied verbatim from the PR head `806e30c` on 25 Dec 2026. All four verifiers pass. The reports have not had an independent review.

## Phase 5.10 — Fixed-prime capture of aligned 111 blocks

[The Phase 5.10 report](phase5.10-report.md) proves that in sufficiently many consecutive equal-length waves separated by one even input, at most one start per odd prime in a fixed pool can be eligible in aggregate. The threshold is uniform in wave length and source. Exact positive prefixes can have aligned 111 density tending to one while each fixed pool captures a vanishing fraction. A positive fixed-source occupation bound remains open. [Exact verifier](../results/phase5.10/verify.py)

## Phase 5.11 — Varying run junctions

[The report](phase5.11-report.md) bounds prime parts at later states by retaining one eligible anchor through arbitrary odd and even runs. Before another eligible start, the number of parity runs must grow at least on the scale of log(log μ) / log(log(log μ)), where μ is the first start. On one divergent orbit the forward intervals covered by the theorem occupy zero time density. Forcing positive occupation by any fixed pool remains open. [Exact verifier](../results/phase5.11/verify.py)

## Phase 5.12 — Quantitative recurrence of eligible waves

[The report](phase5.12-report.md) sharpens the effective distinct-prefix upper bounds to $O_{S,n}(N/\log^2(3N))$ eligible starts and $O_{S,n}(N/\log(3N))$ full wave weight. At intermediate heights, fixing the smooth part and length leaves at most one outside cofactor for an exceptionally long wave. A sparse schedule satisfies the numerical separation estimates with infinitely many eligible marks and logarithmic full weight. The open question is whether one positive source forces a fixed pool to capture unbounded multiples of the new weight scale. [Exact verifier](../results/phase5.12/verify.py)

## Phase 5.13 — Weighted cofactor moments

For a fixed source and pool, the full weight with normalized cofactor at most $t$ is effectively $O_{S,n}(t^2N/\log(3N))$ uniformly for $t\ge1$ on distinct prefixes. In any sample with $Q=M\log(3N)/N$ sufficiently large, at least half the weight has normalized cofactor of order $\sqrt Q$ or larger. On divergence the all-wave mean must grow. Finite parity and exact prime-depth constraints allow arbitrarily large outside cofactors. Pause lower-occupation work pending an independent source constraint. [Report](phase5.13-report.md) · [Exact verifier](../results/phase5.13/verify.py)

## Phase 5.14 — Cofactors at both ends of a wave junction

On distinct prefixes the full incoming wave weight whose next odd-run start has normalized outside cofactor at most $t$ is effectively $O_{S,n}(t^2N/\log(3N))$ for every $t\ge1$. The destination can be a singleton or fall beyond the horizon. Together with Phase 5.13 this forces simultaneous escape at both endpoints on the original weighted sample. A fixed-source contradiction still requires an independent upper bound or a cumulative dynamical cost of repeated escape. [Report](phase5.14-report.md) · [Exact verifier](../results/phase5.14/verify.py)

## Phase 5.19 — Forward persistence of endpoint excess

Across consecutive runs, removing at most one position per pool prime of size at least five leaves total loss against the successor’s linear parity rise bounded by a constant times its length. This forces a quadratic interior excess term for long successors of high edges. For any positive source a finite count bounds the wave inputs whose adjusted level drops far below their incoming endpoint minimum anywhere in a forward window. On a hypothetical divergent orbit, Phase 5.18 then yields at least $cN/2$ wave inputs beginning logarithmically long windows wholly above the critical level by a fixed logarithmic margin, including even states. A pair of length-two waves can still exhibit unbounded loss over varying sources. The open question is how much of this persistence must cross distinct run boundaries on one fixed source. The strict upper budget remains open. [Report](phase5.19-report.md) · [Exact verifier](../results/phase5.19/verify.py)

## Phase 5.20 — Boundary crossing or concentration inside long odd runs

For each fixed number of requested crossings, Phase 5.19’s good origins either cross that many later wave starts with positive input density or have positive input density in waves of logarithmic odd length. Charging clipped start-to-start intervals accounts for even gaps and singleton trains. Concentration on few waves also forces a quadratic sum in the selected counts per wave for integrated interior rise. Which alternative holds on a fixed divergent orbit remains open. A next test is a fixed-source upper bound for the good mass above the explicit length cutoff in (3), or an independent upper bound conflicting with (4). [Report](phase5.20-report.md) · [Exact verifier](../results/phase5.20/verify.py)

## Phase 5.21 — Good inputs preceding a long wave

At each run start the full odd length is bounded by the number of earlier good origins at the same horizon times $\log_2(3/2)$, up to $O_{n,S}(\sqrt N\log(3N))$. On a hypothetical divergent positive orbit this bounds the largest good share by 0.369071 and the sum of squared shares by 0.226295 in the limit superior. Linear mass on many logarithmically long waves remains compatible even with vanishing energy. The next target is an upper count of visits to $-1$ modulo the growing power of two specified in the report. [Report](phase5.21-report.md)

## Phase 5.22 — Growing binary residue-class visits

On one nonrepeating positive orbit, only $o(N)$ visits to the Phase 5.21 class have height at most $2^{d_N}N^{1/\alpha}/\log(3N)$. A concentration horizon therefore requires linear mass on marked inputs at high adjusted levels. Repeated marked successors with a common odd cofactor and gap also force exponential spacing of the possible predecessor lengths. The open test is to bound the upper time density of the remaining high marked inputs strictly below $c/16$ for fixed $n,S,r$. [Report](phase5.22-report.md)

## Phase 5.23 — 2-adic empirical measures and the atom at −1

**Outcome C (no-go).**

**Proved.** On one fixed positive orbit, every empirical accumulation measure on $\mathbb Z_2$ is $T$-invariant. Moreover
$$\lim_D\limsup_N H_D(N)/N=\max_{\mu\in\Omega(n)}\mu(\{-1\}),$$
and the maximum is attained. Hence the fixed-depth target (B) is equivalent to the atomic target (D), and either suffices for the Phase 5.22 requirement. On 2-adic orbits (D) is strictly stronger than that requirement; on positive orbits the converse is unproved.

**Also proved.**
- Exact flux and layer-cake identities.
- Atoms of invariant measures lie on cycles.
- A drift bound limits atoms at contracting cycles only, never at $-1$.

**Why the target is not reached.** There are non-integral 2-adic sources whose empirical measures converge to $\delta_{-1}$. They satisfy invariance, every closed condition true on $\mathbb N$, the drift inequality and, for the empty prime pool, the formal-level constraints of 5.18–5.22. For a nonempty pool these constraints are undefined at non-integral points. Their finite parity words, residues and marked counts are reproduced by positive integers, but not their real heights. So these listed ingredients cannot prove the atomic bound or the Phase 5.22 requirement $\limsup H_{d_N}(N)/N<c/16$.

**Category and measure are inconclusive.**
- The sources with $\delta_{-1}\in\Omega$ are comeagre and Haar-null.
- The sources with $\Omega=\{\delta_{-1}\}$, and all drift-compatible sources, are meagre.
- Haar-almost every source has atom zero.

**Next question.**
- Atom zero is exactly asymptotic tightness of the time-weighted clipped run-length distribution.
- Uniform integrability of its first moment is sufficient but strictly stronger, at least on 2-adic orbits.
- Coupling the source's stabilization with real heights is a proposed direction, not a proved necessity.

[Report](phase5.23-report.md) · [Literature audit](phase5.23-literature-audit.md) · [Exact verifier](../results/phase5.23/verify.py)

## Phase 5.24 — Fixed-source arithmetic at growing depth

On any nonrepeating positive orbit, only $O_{S,r}(N^{999/1000})$ marks satisfy $x_t+1\le2^{d_N}N^{25/24}$. The proof counts the descendants of low-odd-count words on the same sparse orbit. At finite logarithmically normalized heights the odd proportion is exactly $\log_3 2$ as a measure identity. Linear normalization retains a terminal flux. Every finite parity schedule can also be embedded after binary stabilization on a varying positive source with a quantitatively bounded preamble. The uncontrolled part is the time spent at higher marks. The next test is a cumulative ternary return charge across high-cofactor junctions. [Report](phase5.24-report.md) · [Literature audit](phase5.24-literature-audit.md) · [Verifier](../results/phase5.24/verify.py)

## Phase 5.25 — Cumulative ternary compatibility

**Outcome C (no-go).** Exponentially many positive histories at the same clock reach the same endpoint, with a linear stabilization reserve and a positive fraction of marks above the 5.24 cutoff. Every overlapping ternary equation can also hold on one mixed-completion trajectory with formal marked density one. Fixed-source positive integrality is still missing. Study the clipped marked mass between consecutive tail minima of one divergent positive orbit. [Report](phase5.25-report.md) · [Literature audit](phase5.25-literature-audit.md) · [Verifier](../results/phase5.25/verify.py)

## Phase 5.26 — Sampling at tail minima

On a prescribed-branch dyadic trajectory the entire future certifies every excursion boundary. Marked occupation tends to zero at all completed horizons, yet its upper density above the Phase 5.24 cutoff is one before selected descents. The low-mark allowance even holds throughout the construction. Other paths place marks directly at the floor. The strict positive-integer bound remains open. Next test arithmetic integrality of high-occupation prefixes at their observation time, with an explicit size restriction on the source representative. [Report and obstruction scope](phase5.26-report.md) · [Literature audit](phase5.26-literature-audit.md)

## Phase 5.27 — Inverse profiles along a fixed orbit

Using the uniform predecessor floor, the normalized Syracuse atom profiles of a hypothetical divergent orbit converge uniformly after shifting depth by the elapsed odd clock. The earliest atom exceeding a sufficiently small fixed multiple of the height has depth within a bounded distance of that clock. A block's off-path residual at every depth is bounded by its bypass density. With the fixed-target Cesàro trace, the depth-averaged residual conversely detects that density up to universal factors. The open problem is a nonsummable lower bound for the part of these profiles supplied by off-path integer branches. [Proof and hypotheses](phase5.27-report.md) · [Literature audit](phase5.27-literature-audit.md) · [Exact verifier](../results/phase5.27/verify.py)

## Phase 5.28 — Global inverse energy and synchronized mergers

The normalized finite-mask energy admits a uniformly summable expansion in divergent-component profile second moments under the audited density inputs. The energy of pairs synchronized by time $t$ is at most the earlier masked energy plus an exponentially small height tail. As $t$ grows it equals that earlier energy up to $o(t)$ uniformly in the final depth. A matching occupation upper bound or a sublinear estimate for the remaining late mergers is open. [Proof](phase5.28-report.md) · [Dependencies](phase5.28-literature-audit.md) · [Exact verifier](../results/phase5.28/verify.py)

## Phase 5.29 — Spatial localization of first synchronized mergers

Finite sets of merger states capture the normalized energy up to arbitrarily small error under the audited density inputs. A summable majorant reduces a divergence obstruction to persistent simultaneous amplitudes at two fixed distinct parents of a divergent state. Under the additional marginal atom floor, every fixed pair of unit parents has a positive depth liminf proportional from below to its branching density product, including on convergent trees. A constraint coupling this incoming mass to a nonrepeating outgoing orbit is open. [Proof](phase5.29-report.md) · [Dependencies](phase5.29-literature-audit.md) · [Exact verifier](../results/phase5.29/verify.py)

## Phase 5.30 — Incoming path concentration and moving-root valuations

The actual inverse law dominates complete arithmetic paths after replacing terminal nonunits. At each depth their maximal height and valuation errors are sublinear in mass. On a fixed divergent tail the center of the depth-$K$ total becomes $2(K-i)+A_i$ uniformly on interior strips. A binary source sieve exponentially suppresses early deficits in sufficiently long source intervals. Small-anchor paths with a later deterministic deficit remain possible. Under the joint central floor each square-root-window bin around the transported center carries mass on the inverse square-root scale. [Proof](phase5.30-report.md) · [Dependencies](phase5.30-literature-audit.md) · [Exact verifier](../results/phase5.30/verify.py)

## Phase 5.31 — Fixed-anchor arithmetic at side entries

Across all off-path parents of one nonrepeating spine, copies of a long anchored word have exponentially small total layer weight, even allowing an unrestricted initial segment in the range of report (2). The proof combines ternary word identity, exclusion of the original positive representative, sparse orbit counting and the elementary cylinder cap. No inverse-density input is required. Repeated observation of the original incoming sources still costs exactly the sum of their transport factors. A first-entry count also permits an arbitrary final word of up to exponentially many steps in the range of report (5). The next question is how much information survives an interior change between two long matching segments. [Report](phase5.31-report.md) · [Dependencies and obstruction](phase5.31-literature-audit.md) · [Verifier](../results/phase5.31/verify.py)

## Phase 5.32 — Approximate words before first entry

A fixed number of arbitrary valuation changes still gives exponential first-entry suppression. Distinct states matching a run have a large binary difference, which controls the small positive representative left by the shifted ternary cylinder. At the original anchor, every central bin with a conditional mass floor needs exponentially many Hamming balls of radius one percent of the depth. The comparable lower bound is for avoidance. Test whether a central total forces concentration in an intermediate ternary fiber whose off-spine representatives have a provable size gap. [Report](phase5.32-report.md) · [Dependency and obstruction audit](phase5.32-literature-audit.md) · [Verifier](../results/phase5.32/verify.py)

## Phase 5.33 — Intermediate integers at fixed total

Under the uniform joint atom floor, every central bin at a fixed unit has mass at least $c_y/\sqrt n$ on paths with prescribed square-root block windows. At each of finitely many proportional cuts their actual prefix multiplicities are $\exp(t\log(4/3)+O_y(\sqrt n))$. The residue collision exponent on this restriction is the smaller of ternary precision and log height. For most bins the maximal-clock argument also controls a near-full restriction. The necessary mass fits the capacity. Seek an additional restriction on fresh side entries that removes an exponential fraction of representatives while retaining a proved floor on the same event. [Report](phase5.33-report.md) · [Dependencies and obstruction](phase5.33-literature-audit.md) · [Exact verifier](../results/phase5.33/verify.py)

## Phase 5.34 — Fresh side entries at a common integer scale

Under the joint floor and basin inputs, aligned central first-entry bins at any fixed finite set of sites consume a positive fraction of its actual fresh visitor capacity. At arbitrarily thin fixed scale windows, both required and available counts are proportional to the window width times the summed late-site density increments. The density increments are summable. Unconditionally, the normalized height of a source tends to the upper bin edge along an escaping spine exactly when its entry index tends to infinity. The next target is an admissible-integer deficit inside these narrowed intervals at enough aligned depths to beat the reciprocal or density-amplified fresh floor. [Report](phase5.34-report.md) · [Dependencies and obstruction](phase5.34-literature-audit.md) · [Verifier](../results/phase5.34/verify.py)

## Phase 5.35 — Finite first-entry obstructions from exact affine remainders

**Outcome C.** The unit-residue mean of the central source count with offset at most $h$ has order $h2^S/(3^n\sqrt n)$. Rich classes can coexist at many nearly equal heights on one convergent orbit with disjoint first-entry trees, even in a thin common source window. Adjacent odd sources can first merge after linearly many differing exponents. A fixed initial height across unbounded observations remains the missing restriction. Next test the least representative cost for multiple thick classes with the intervening valuation words and their multiplicities retained. [Report](phase5.35-report.md) · [Literature audit](phase5.35-literature-audit.md) · [Exact checks](../results/phase5.35/verify.py)

## Phase 5.36 — Finite certificates for fixed-origin basin amplification

**Outcome B, conditional.** The supremum of finite prefix-free unit side-branch multiplier sums is comparable to the amplified fresh density at a nonreturning site. Such certificates share a disjoint fixed-origin budget. Every finite threshold also has a certificate inside every coarse terminal class, simultaneously at prescribed sites of convergent lifts and across all sufficiently deep central bins under JF. The unresolved issue is the depth and cost of certificates along one positive escaping spine. Seek quantitative depth control on the actual disjoint side trees. [Report](phase5.36-report.md) · [Literature audit](phase5.36-literature-audit.md) · [Exact checks](../results/phase5.36/verify.py)

## Phase 5.37 — Smaller-source mergers on an initial climb

A smaller positive odd source that first joins an initial exponent-one climb from $n$ with $3\mid n$ at step $i$ after $k$ steps has $k-i>v_3(n)$. No fixed pair of bounds on observation time and excess incoming length works for all starts. [Report](phase5.37-report.md) · [Verifier](../results/phase5.37/verify.py)

## Phase 5.38 — Descent between the ends of rising runs

**Outcome C.** The peak return map is the 5.15 run successor up to an endpoint factor 2. A proper side branch from a member of P below $p=(4y-1)/3$ needs lag greater than $v_3(y-1)$ at the initial climb of $y$, and explicit CRT families defeat every fixed (depth, window) rule. The open step is a rank that decreases along one fixed escaping orbit. [Report](phase5.38-report.md) · [Verifier](../results/phase5.38/verify.py)

## Phase 5.39 — Depth and window growing with p

**Outcome C.** Depth-one entries are exactly the returns of F, up to window states that already lie in P below p. An optimized CRT family gives survivors for every rule with depth at most $c_D\ln p$ and window at most $c_J\ln p$ whenever $1.792c_D+1.878c_J<1$. Census certificates below $10^8$ give starts that survive every depth for up to 68 returns. A rule with unbounded depth closes the induction exactly when Collatz holds, and a logarithmic window is a stopping-time bound. The open step is the descent of one fixed orbit, not the depth of side branches. [Report](phase5.39-report.md) · [Literature audit](phase5.39-literature-audit.md) · [Verifier](../results/phase5.39/verify.py)

## Phase 5.40 — Collatz m-cycles with Barina's bound 2^71

**Outcome C. Direction change: from Proposition E to one citable statement about cycles.** Simons–de Weger m ≤ 68 and Hercher m ≤ 91 are reproduced exactly; Hercher's printed iteration is matched step by step, and the replay also runs from K ≥ 1. With $X_0=2^{71}-1$ (Barina 2025), Hercher's method still gives only m ≤ 91. At m = 92 the bottleneck is the convergent $p_{43}/q_{43}$ of $\log_2 3$, with $q_{43}\approx2.06\cdot10^{20}$ and $a_{44}=37$. Exactly one pair $(K,L)=(q_{43},p_{43}-q_{43})$ survives. Without new ideas, m ≤ 92 needs $X_0\ge15905\cdot2^{60}\approx2^{73.96}$, and m ≤ 100 needs $X_0\ge62740\cdot2^{60}\approx2^{75.94}$. Public unrefereed claims (m ≤ 95, 101, 111) add new ingredients. [Report](phase5.40-report.md) · [Literature audit](phase5.40-literature-audit.md) · [Verifier](../results/phase5.40/verify.py)

## Phase 5.41 — Audit of the Lean proof of m ≤ 101

**No error found. Valid with reservations; not machine-verified by us.** The Lean build could not be run because installing the toolchain was refused by the session's permission policy, so the audit is static. Neither public proof contains `sorry`, `axiom`, `native_decide`, `implemented_by` or `unsafe`. The definitions agree with Simons–de Weger and Hercher. The hypotheses `hX` (every n ≤ 2^71 reaches 1) and `RhinBound` (SW Lemma 12, same constants) are no stronger than Barina 2025 and Rhin + SW Lemma 8. The new step, a two-rise bound plus a chain of minima started at the least element, was re-derived and recomputed with our own code. The two-rise values agree with brute force and with all 35 values of the Lean table `gridLo` (and with 73 values of `gridHi` up to N = 2400). The residual pair $(q_{43},p_{43}-q_{43})$ at m = 92 is excluded with chain sum 0.105 K < K, and all residual pairs for m = 93–96 are also excluded. m = 97–101 and the Rhin-free m ≤ 111 version were only read. [Report](phase5.41-report.md) · [Literature audit](phase5.41-literature-audit.md) · [Verifier](../results/phase5.41/verify.py)

## Phase 5.42 — Cheaper three-rise certificates and a machine-checked m ≤ 113

**Minimum goal reached (m ≤ 113), main goal (m ≤ 121) not reached; Outcome C for the speed criterion.** With `hX` (every n ≤ 2^71 reaches 1) and `RhinBound`, there is no Collatz cycle with m ≤ 113 local minima: **machine-checked modulo stated hypotheses** (Lean 4, built in our GitHub Actions workflow, `#print axioms` only `propext`, `Classical.choice`, `Quot.sound`). It extends Marshall's m ≤ 111 by six new three-rise bounds, for example B3(845) ≤ 866, all sharp. The new checker `Join3` packs all "fields" of a 2-adic window identity into one number and compares a query with all of them in a few big-number operations. It is 94× faster than Marshall's checker at N = 325, about 134× at N = 522 and about 73–85× at N = 845, so the 100× criterion fails where m = 112 needs it. The full build took about 17 hours of stage wall time and 52 CPU hours. The cost grows like N⁴, so m ≤ 121 (bounds up to N = 38,243) needs a new idea. [Report](phase5.42-report.md) · [Literature audit](phase5.42-literature-audit.md) · [Verifier](../results/phase5.42/verify.py)

## Phase 5.43 — Part A: Rhin-free m ≤ 113 (machine-checked modulo hX only)

**Part A reached: with Bařina's `2^71` verification (`hX`) as the only hypothesis, there is no Collatz cycle with m ≤ 113 local minima** (`no_113_cycle_barina_only`): **machine-checked modulo stated hypotheses** (Lean 4, Actions run 48539367399, `#print axioms` only `propext`, `Classical.choice`, `Quot.sound`). `RhinBound` is gone for m = 112, 113: two more kernel checks `ceilOK m Kceil`, using Marshall's `mOK3D_sound_eff`, `effMeasure_of_100` and his Gelfond-type bound. Found on the way: at the pinned commit Marshall's `Collatz.NoRhin` and `Collatz.Gelfond.Main` form an import cycle with the root module and do not build; we use verbatim copies with the import line changed (see report). **Part B reached: with `hX` only, no Collatz cycle with m ≤ 114 local minima** (`no_114_cycle_barina_only`, Actions run 49115383035, same three axioms). It needs one new three-rise point, N = 2141 with bound 2159 (exact B3(2141) = 2159; 2158 is violated by an explicit witness), and Marshall's chain for m = 114. [Report](phase5.43-report.md) · [Literature audit](phase5.43-literature-audit.md) · [Verifier](../results/phase5.43/verify.py)

## Naming rule for "Phase 5.43" (decided in Phase 5.44, BLOCKED point 8)

The canonical **Phase 5.43** is the Lean phase on `main` (no Collatz m-cycle for m ≤ 114, modulo hX; `docs/phase5.43-report.md`).
The unmerged branch `claude/new-session-vbi3gn` holds a different attempt, also called 5.43 (near-smooth weighted wave-time
estimate), which was outside the task of that phase. If it is ever merged, it is renamed **5.43b** first: its report, its
`results/phase5.43/verify.py` and its `docs/research-roadmap.md` entry, and the phase loop in `.github/workflows/tests.yml`.
That branch was only read in Phase 5.44; it is neither changed nor deleted.

## Phase 5.46 — Kernel micro-benchmark of the sort-merge join

**Outcome B (partial).** The three building blocks of the Phase 5.45 sort-merge join were benchmarked in the Lean kernel (36 theorems, `decide +kernel`, two normal `lean-dev` runs: 49535065544 evidences 18 of 36 in its log, the rest cut by the workflow's `tail -60`; 49542716006, one theorem per file, evidences 36 of 36). Intervals over both runs (runners differ by up to 1.8×): 41–75 µs per entry per merge-sort level, 26–46 µs per merge iteration (21–38 µs per consumed element; the first version's divisor 2n − 1 was wrong, the exact counts are 1,666 / 16,666 iterations), 0.29–0.82 ms per entry for pigeonhole validation with the payload 3^{−K} mod 2^W, 0.34–3.5 ms per range-tested pair; literal certificates cost 2.4–5.7 ms per entry of wall clock beyond the kernel time. CPU: run 1 not recorded (2 min 51 s is wall time), run 2 141 s for the new files. With these constants the Join3 / kernel-sorted-join ratio is 0.51–1.61 at N = 845 and 0.96–3.17 at N = 1,371 (heuristic, extrapolated 100–300×, Join3 baselines are whole-file times from other runners): no clear gain or loss, no crossover can be placed. Also: the "2·10⁵ CPU years" of 5.42 §8 / BLOCKED 7 corrected to 180–370 CPU years; the 5.44 `estimate.py` baseline mislabel documented. Report: `docs/phase5.46-report.md`.

## Stop conditions and honesty rules

- A finite scan, however large, cannot prove that no larger paradoxical prefix exists.
- A negative mean drift in a 2-adic model is not a deterministic proof for every positive integer.
- A proof of Terras's coefficient stopping time conjecture is not automatically a proof that all paradoxical prefixes are finite.
- A proof that paradoxical prefixes are finite would, by Rozier–Terracol, prove Collatz.
- Any purported Collatz proof must be a complete argument for all positive integers, with every lemma and dependency stated. If a counterexample is found, verify it by exact arithmetic and provide the full trajectory or cycle certificate.

## Phase 5.47 — Controlled benchmark of Join3 against the SMJ building blocks (same machine)

**Outcome C (NO-GO) for the sort-merge join in its current form; the kernel-sorting variant is excluded outright.** Join3 and the SMJ blocks were run on one machine
(cloud container, 4 cores, Lean 4.35.0-rc3), pinned and sequential; no GitHub Actions run. Join3 was measured completely at N = 325 (107.5 CPU s) and N = 845
(**1,360 CPU s, kernel 1,071 s**, 44 modules). Kernel sorting was measured up to n = 3·10⁴ (44.7 s, 6.0 GB, ≈ 176 KB per element); extrapolated to full size the sort alone is ≈ 2.2–3.1× the whole Join3 check at N = 325 and ≈ 29 GB (extrapolated, not run). With an
untrusted sorted certificate (C′: packed numeral in 16 kbit pieces decoded in the kernel, payload from a table, butterfly bit reversal, chunked lists) the measured
overheads fall (9,016-entry check 72.6 → 5.2 CPU s; validation 1.3 → 0.5 ms per entry; 9,000-pair range test 114–126 → 7.0 s; chunking the pair list removed the Phase 5.46 growth with n, the kernel mechanism is unidentified), but the like-for-like model gives **Join3 / C′ = 0.85–1.33 (CPU) and 0.75–1.25 (kernel) at N = 845** (after correcting the merge term to consumed elements; Outcome unchanged), below the 1.5 threshold and the 2× target;
1.4–2.2 at N = 1,371 is an extrapolation (≈ 316 certificate chunks, assumptions in the report §6) with a scaled, unmeasured Join3 figure. The conclusion concerns the variants measured here on one machine; it does not show that a sort-merge join is impossible or that no implementation could beat Join3. Recommendation: close the SMJ branch in its current form; keep the packed-certificate,
chunking and table-payload findings. An earlier draft (Outcome B, 1.15–1.82) mixed CPU and kernel times and is superseded. External-review summary:
`docs/external-review-readiness.md`. Report: `docs/phase5.47-report.md`.

## Research loop T0006–T0007 — PESF and the formal bound m ≤ 118 (December 2026)

**Outcome A.** T0006 proves in Lean the soundness of the packed sort check (PESF): `MCycles.PESF.pesf_final` turns the generated per-chunk and per-bucket `= true` theorems into Marshall's `Collatz.ThreeRiseBound N B`. Kernel-accepted instances include (3499, 3519) at 0.74–0.78 CPU-h on a 4-core runner (Join3: 45.6 runner-h); at N = 845 the check is 10.3–11.3× faster than Join3 on the same runner. Small sweep N = 2…20: all 38 runs with B = B₃(N) accepted, all 38 with B₃(N) − 1 rejected. T0007 uses PESF for the 8 three-rise grid rows and for H₁ = `ThreeRiseBound 3499 3539` and proves `Collatz.no_118_cycle_barina_only` (hypothesis `hX` only: every nontrivial positive cycle of T has at least 119 local minima). Accepted in GitHub Actions run 51276276504 (commit ee28b94, base from run 51129787876, certificates from run 51142997310 via cache), axioms [propext, Classical.choice, Quot.sound]; negative checks `neg_119_H`, `neg_119_H3519`, `neg_118_without_H` also accepted. Track A (pushing m) is frozen by the loop strategy after this result. Reports: `research/loop/T0007-m118/REPORT.md`; loop results T0006, T0007 in the coordinator repository.
