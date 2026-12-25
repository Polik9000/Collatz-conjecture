# New-method survey: a cheaper machine check of "no Collatz cycle with m ≤ 121 local minima"

Date: 13 December 2026. A read-only survey of `Polik9000/Collatz-conjecture` (main at `94aaef6`) and of
`LeeMarshall1113/collatz-m-cycles` (commit `4c5dfaf`). Nothing was committed, pushed or run in GitHub Actions.
Phase 5.44 is not finished (`docs/phase5.44-report.md` is not on main), so per the task this file is only
handed over to the owner, not pushed.

The experiment scripts are in the session scratchpad (`exp/hardchain.py`, `t2.py`–`t10.py`, `swar.py`,
`swar2.py`, `hits.py`, `hitcat*.py`). Section 5 describes them.

---

## 0. Shrnutí česky (pro gymnazistu)

**O co jde.** U Collatzovy posloupnosti nevíme, jestli neexistuje nějaký jiný „cyklus“ než 1 → 2 → 1.
Umíme ale dokázat, že takový cyklus by musel být obrovský. Měříme to počtem „lokálních minim“ m, tedy
kolikrát cestou po cyklu klesneme do dolíku. V Leanu (programu, který kontroluje důkazy) máme dnes
ověřeno: žádný cyklus s m ≤ 114 (za předpokladu Bařinova výpočtu do 2^71). Chceme m ≤ 121.

**Proč je to drahé.** Důkaz sleduje, jak rychle mohou minima cyklu růst. Brzdí ho tabulka „kolik kroků
nahoru může číslo pod 2^N udělat ve třech po sobě jdoucích stoupáních“ (meze B3). Pro m ≤ 121 by
Marshallova tabulka potřebovala tento údaj až pro čísla s 38 243 bity. Náš kontrolor (Join3) porovnává
„každý s každým“. Je to jako hledat shodné dvojice ve dvou balících karet tak, že každou kartu z prvního
balíku přiložíš ke všem kartám druhého. Pro tak velké balíky by to trvalo stovky let výpočtu.

**Co jsme našli.**
1. Nepotřebujeme větší balíky, ale **jinou tabulku**: meze pro **čtyři** stoupání za sebou (B4). Stačí pro
   malá čísla, do zhruba 200 bitů. Podle našeho modelu (heuristika, ověřená na Marshallových číslech) by
   B4 jen ve čtyřech bodech (N = 72, 73, 118, 193) a bez jakékoli nové meze B3 dalo **m ≤ 117**. Odhad je
   desítky až stovky CPU hodin místo tisíců. Pro m ≤ 121 se požadavek na B3 zmenší z 38 243 na 5 582 bitů.
   Kromě toho by bylo potřeba B4 až do 508 bitů. Odhad je asi 4 000–6 000 CPU hodin, tedy řádově na hranici
   rozpočtu 2 000 runner-hodin, s velkou nejistotou.
2. Karty jde **seřadit** přímo uvnitř jednoho velkého čísla, bez seznamů: „bitonickou“ třídicí sítí, kde
   každý krok je jen pár operací s celým číslem naráz. Malým pokusem v Pythonu jsme ověřili, že to funguje.
   Zda to bude dost rychlé v Leanu, zatím nevíme.
3. Lepší konstanty z teorie čísel (míry iracionality log₂3) **nepomohou**: nejtěžší případ cyklu je
   jeden konkrétní tvar a ten známe přesně. Ani vyšší výpočetní hranice než 2^71 skoro nepomůže (asi +1 m).

**Šance.** m = 115 dnešní metodou: velmi pravděpodobné (asi 80 %, asi 110 CPU hodin navíc).
m ≤ 117 přes B4: asi 50–60 %. Hlavní práce je dokázat v Leanu „čtyřkrokovou“ nerovnost a napsat
kontrolor B4. m ≤ 121: asi 15–20 %.

**Doporučení.** Phase 5.45: „B4 v Leanu, cíl m ≤ 117“. Prvním měřitelným krokem je jeden bod B4(72) ≤ 86
ověřený kernelem a k tomu odhad času. Pokud to nevyjde, je záložní cíl m = 115 dnešní metodou.

---

## 1. Verdict

**Outcome B.** A concrete change of the proof chain lowers the cost of m ≤ 121 from about 220 CPU-years
(Join3 at N = 38,243; heuristic) to an estimated 4,000–6,000 CPU hours (heuristic, uncertain by about ×3
either way). The change: add four-rise bounds B4 at small N, so that three-rise bounds are needed only up
to N = 5,582. Below that, m ≤ 117 (B4 at four points N ≤ 193) and m = 115 (one Join3 point N = 3,499) are
realistic smaller goals.

It is not Outcome A, for two reasons: the central estimate for m ≤ 121 is at the budget edge, and two
components have not been built: the r = 4 chain lemma in Lean and a B4 kernel checker.

## 2. State of the literature and of Marshall's repository (task 1)

Checked on 13 Dec 2026 (git clones plus web search; limited check, not a complete review).

| Item | What it is | Category of its main claim |
|---|---|---|
| Marshall, `LeeMarshall1113/collatz-m-cycles` | `git ls-remote`: `main` = `HEAD` = `4c5dfaf` (7 Nov 2026), tags v1.0/v1.1, branch `lean-no-rhin` (`ed225a8`, older). **No new commits since our pin.** `computed/README.md` still says m ≤ 121 and m ≤ 127 are "NOT formally verified". | Lean m ≤ 110/111; m ≤ 121/127 computation only |
| Our repo, Phase 5.43 | `no_114_cycle_barina_only` | machine-checked modulo hX |
| Reichelt, `Chris-Reichelt/collatz-verified-extensions` (last commit 2 Dec 2026) | claims no cycle with ≤ 137 local minima "under the published convergence threshold and logarithmic-form inputs"; its own `REPORT.txt`: "The cycle exclusion and the C programs are not formalized end to end in Lean." | computation (Lean only for side lemmas) |
| Abd0r, `Abd0r/collatz-m-cycles-launch-gate` (last commit 29 Nov 2026, Zenodo 10.5281/zenodo.24637571) | claims m ≤ 126 with "hybrid 5-, 4-, 3-, 2-step launch-gates" and a 3-adic Bugeaud–Laurent bound; Lean files formalize structural lemmas; "every numerical bound is outward-interval certified (mpmath.iv)" | computation plus partial Lean |
| Merle, `ericmerle3789/collatz-conditional-cycles` | erratum 2026-10: the headline conditional theorem is circular | not relevant |
| Hercher, JIS 26 (2023), Art. 23.3.5, with a 2026 corrigendum on Theorem 21 | m ≤ 91 | refereed (corrigendum not read by me) |
| Angeltveit, arXiv 2602.10466 (2026) | faster algorithm for checking all n < 2^N; aims at 2^77 | algorithm; no new bound yet (abstract only) |
| "Wang, m ≤ 95, Integers 2026" | cited only in Abd0r's README | **not verified by me** |

**Conclusion:** I found no machine-checked (kernel, end to end) result for m > 114, and no new method in
Marshall's repository. Two observations matter for us. Abd0r also uses windows of up to 5 steps, which
points the same way as §4.1 below. A faster convergence check (Angeltveit) does not help much (§4.4).

## 3. Cost breakdown for m = 115 … 121 (task 2)

### 3.1 Where N = 38,243 comes from

Marshall's chain (METHOD.md §4) bounds the sizes Y_t = log₂(n_t + 1) of the minima: one step multiplies by
δ = log₂3, and an r-step window using B_r(N) ≈ N + c_r adds about (δ − 1)·N. So in the "B_r regime" the
growth per step is about δ^(1/r). The worst shape for every m ≥ 110 is the "hard shape"
K = 27,444,133,206,411,171,953 (a continued-fraction denominator of δ). Its chain starts at
Y₀ = log₂ Ub ≈ 71.2–71.8. This start sits just above Bařina's 2^71, and that is not a coincidence of our
choosing.

**Heuristic rule (derived here, checked against the numbers below).** If B_r grids are available from Y₀
up to N_r, the chain closes for roughly

  m ≈ log_δ(Y_end/Y₀) + Σ_{r ≥ 2} log_δ(N_r / Y₀).

Each r-rise grid adds log_δ of its range: one minimum per factor δ ≈ 1.585 in N. Examples: B3 from 2,141 to
38,243 is log_δ 17.9 ≈ 6.3 minima (114 → about 121). B4 from 72 to 852 is ≈ 5.4 minima (121 → about 127).
These agree with Marshall's results. So **N = 38,243 is not an artifact of grid choice**. With B2 and B3
only, every extra minimum costs a factor about 1.585 in the top B3 point, and Join3 costs grow like N⁴
(about ×6.3 per minimum). B4 is a much cheaper lever, because its range starts at Y₀ ≈ 72.

### 3.2 Exact re-run of the chain (finite computation in the chain, heuristic in the shape set)

I re-implemented Theorem 3.1 (fixed point 2^−64, Marshall's `DU`, `Ub_cert`, suffix-minimum grids) in
`exp/hardchain.py`. **Validation:** it reproduces Marshall's numbers exactly to the printed digits:
0.996289 (m = 121, B2+B3), 1.579081 (m = 122), 0.996288 (m = 127 with B4), and Marshall's Lean m = 110
figure 0.9897 at our m = 114 Lean grid. The shapes checked are all 24 survivors with K < 10²¹ and entry
m ≤ 121 from `computed/target10_rrise/hard.txt`. Shapes with K ≥ 10²¹ are assumed easier, as in all of
Marshall's runs: that assumption is **heuristic**. Grid values are Marshall's exact computed B2/B3/B4
(not Lean-checked). Point sets were minimized greedily, dropping the most expensive points first
(`t7help.prune`).

Base set = what our Lean has today: B2 = Marshall's Lean `grid111` (top 647,476) and B3 = `grid3_114`
(top 2,141).

| target | extra points needed (beyond today's Lean grids) | worst ratio | rise-bound cost (heuristic) |
|---|---|---|---|
| m = 115, B3 only | B3(3499) = 3519 | 0.9897 | Join3 ≈ 110 CPU h |
| m = 116, B3 only | B3 at 3499, 5582 | 0.9897 | ≈ 820 CPU h |
| m = 117, B3 only | B3 at 2228, 3499, 5582, 8903 | 0.9897 | ≈ 5,400 CPU h |
| m = 121, B3 only | B3 at 2228 … 36078 (19 pts) **and** B2 at 971691, 1039710 | 0.9963 | Join3 ≈ 3.5·10⁶ CPU h (≈ 400 CPU-years; the top point alone ≈ 225 CPU-years) |
| m = 115, with B4 | B4(72) = 86 only | 0.9897 | negligible |
| m = 116, with B4 | B4 at 72, 73, 118 | 0.9897 | negligible |
| **m = 117, with B4** | **B4 at 72, 73, 118, 193** | 0.9897 | ≈ 8 CPU h (B4 model below) |
| m = 118 | B4 as above + B3(3499) | 0.9897 | ≈ 120 CPU h |
| m = 119 | B4 {72,73,118,193,316} + B3(3499) | 0.9897 | ≈ 260 CPU h |
| m = 120 | B4 {72,73,118,193,316} + B3 {3499, 5582} | 0.9897 | ≈ 970 CPU h |
| **m = 121** | **B4 {72,74,118,193,198,316,321,508} + B3 {2228, 3499, 5582}** | 0.9897 | **≈ 840 (Join3) + ≈ 2,800 (B4) CPU h** |
| m = 121, alternative | B4 {72,74,118,122,193} + B3 {3499, 5582, 8903, 14197} | 0.9894 | Join3 ≈ 35,000 CPU h; with a sub-N⁴ B3 checker (§4.2) perhaps ≈ 100–500 CPU h |

No new B2 point above 647,476 is needed in any B4 row. Cost models (all **heuristic**):
* Join3: 9,297 s·(N/1371)⁴, calibrated on the measured J1371 build (5.42 §2). This gives about 15 CPU h at
  N = 2,141, which agrees with the 5.43 estimate.
* B4 with a Join3-like bit-parallel join, split 2+4: N²/2 queries against N⁴/24 packed fields at the
  measured Join3 rate of 2.5·10⁻⁸ s per field comparison, i.e. 5.2·10⁻¹⁰·N⁶ s. Uncertain by at least ×3
  either way: survivors, paging by K1, and the w window for 3-term sums are not designed.

**Correction to `docs/phase5.42-report.md` §8 (heuristic either way).** It states about 2·10⁵ CPU-years
for N = 38,243. With its own numbers, 1,689 s·(38243/845)⁴ = 7.1·10⁹ s ≈ **225 CPU-years**, so the figure
is about 1000× too high. The conclusion ("out of reach") does not change.

### 3.3 Walks and per-shape certificates (heuristic)

Measured in 5.42: M113 walk 6.6 h + certificates 3.4 h for 9,290 shapes, about 1.1 CPU h per 1,000 shapes.
Marshall's survivor counts: 13,309 (m = 114), about 21,000 (115, interpolated), 33,420, 52,953, 83,904,
132,992, 210,737, 334,036 (121). Our Lean lists are about 11% longer (14,785 against 13,309 at m = 114).
Cumulative cost:

| up to m | shapes (Lean, about) | walk + certs |
|---|---|---|
| 115 | 23k | ≈ 30 CPU h |
| 117 | 120k | ≈ 130 CPU h |
| 119 | 360k | ≈ 400 CPU h |
| 121 | 965k | ≈ 1,050 CPU h |

Phase 5.43 showed that real cost can be several times the estimate because of failed runs. More
important: **the walk is sequential** (1,282 modules on the critical path for m = 113, about 22 s each).
Scaled by shape count, m = 117 needs about 50 h of wall time, and m = 121 about 300 h. That is more than 20
stages of 170 min. Restructuring the walk into independently checked segments is a precondition for
m ≥ 118.

## 4. Candidate methods (task 3)

### 4.1 Four-rise bounds B4 at small N, plus an r = 4 chain in Lean (own direction)

* **Idea.** Formalize Marshall's Lemma 2.2 for r = 4 (`16·2^s(n₄+1) ≤ 3^s(n+c)`, c₄ = 350/81, proved on
  paper in his `PROOFS.md`). Extend `mOK3D`/`mOK3D_sound_eff` with a 4-step candidate. Write `AllQuads N B`
  with a kernel checker. Then the chain needs B3 only up to 5,582 (m ≤ 121) or not beyond 2,141 at all
  (m ≤ 117). Theorem R (the 2-adic closed form) is **not** needed in Lean, as for B3.
* **Why cheaper.** By the rule in §3.1, B4 gains minima in the range 72–500, where everything is small.
  B3 would have to go to 38k for the same gain.
* **Cost.** Rise bounds: m ≤ 117 about 8 CPU h (model; say 10–100), m ≤ 121 about 3,600 CPU h (range
  1,500–15,000). Total including walks and overhead: m ≤ 117 about 150–500 CPU h (40–130 runner-hours);
  m ≤ 121 about 5,000 CPU h, roughly 1,250 runner-hours (range 600–5,000).
* **Lean.** Only `decide +kernel` and Nat arithmetic, like Join3. No forbidden constructs.
* **Taken from.** Marshall's METHOD.md §2 (Lemma 2.2 general r, Cor. 2.3), §7 (B4 grid, `b4join.py`) and
  his exact B4 values. The values must be re-checked by the kernel; they are not trusted.
* **Main risks.** (i) The B4 kernel join is undesigned: the 3-term analogue of Join3's `key` window lemma,
  the window width w ≤ B+3−N, the survivor rate, and memory, since the packed 2+4 field set is about
  N⁴/24·25 bits ≈ 8.7 GB at N = 508, so it must be paged by K1. (ii) The r = 4 chain soundness proof,
  about 1–3k lines of Lean (estimate). (iii) The sequential walk (§3.3). (iv) Shapes with K ≥ 10²¹ are not
  modelled.
* **Chance.** m ≤ 117 about 55%: the B4 points are small, and the theory is an extension of existing
  code. m ≤ 121 about 15–20%: N = 508 B4 and the walk scale are both unproven.

### 4.2 (a) Sorting/merging certificate in packed big-number form

* **Idea.** Put query keys and field keys (with tags and K/k0 satellite bits) into one big Nat with
  b-bit fields. Sort them **inside the kernel** with a bitonic sorting network. Each stage is a fixed
  number of whole-number operations: AND masks, a guarded subtraction for a fieldwise comparison, and an
  XOR swap. Then do one SWAR pass that marks adjacent (query, field) pairs with equal keys.
  * The block condition K > k0 is handled by the sort order (value, K or k0, tag). Then "no field after a
    query inside a value group" is equivalent to "no adjacent (Q, F) pair with equal value".
  * The h − 1 variant is a second copy of the queries.
  * Fields for one K are sliding w-bit windows of one number. They can be generated by O(w log N) shift and
    mask steps instead of a per-field kernel loop.
* **Bit-parallel test of sortedness and disjointness.** Yes:
  * sortedness is ((S >> b) | G) − S, then a check that all guard bits remain (one subtraction);
  * disjointness after sorting is an adjacent-equality mask (a constant number of operations).
  * Permutation is the hard part: there is no cheap kernel check that a supplied sorted list is a
    permutation. The network solves it, because each compare-exchange stage is provably a permutation.
    This needs a generic Lean lemma about fieldwise min/max on packed Nats.
* **Cost.** Bit work about M·b·log²M/2 with M ≈ 1.5 N² entries. Measured in Python, whose big ints play
  the role of GMP: 17–26 ns per entry×stage up to M = 2^18 (§5). Extrapolated (heuristic): B3 at
  N = 14,197 gives M ≈ 3·10⁸, so the sorting is about 1–3 CPU h. The real floor is elsewhere: the
  **survivors** (§5, E3): about 0.5–1.6 hits per query, about half of them realizable prefixes. These need
  an exact test (`tOK`, about 1–3 ms in the kernel). At N = 14,197 that is about 10⁸ tests, about
  30–100 CPU h. At N = 36,078 it is about 6·10⁸ tests, about 200–500 CPU h. So the total is N² log² N plus
  a Θ(N²) exact-test floor, instead of N⁴.
* **Lean.** Plain Nat operations under `decide +kernel`. Open questions: memory, since at large N one
  number is several GB, so the data must be chunked, and chunking re-introduces cost linear in the number
  of chunks; LEAN_NAT_MAX_SIZE; and olean size if sorted runs were stored as literals (the Actions cache
  holds only 10 GB).
* **Taken from.** Batcher's bitonic sorter and SWAR technique (standard; no specific paper verified here).
  Marshall's Python `b3join.py` uses a sort join, but outside the kernel.
* **Main risk.** The Lean kernel's constant factor on multi-GB Nats (allocation, copying on every
  operation) is unknown. Proving the network sound is a few hundred to a thousand lines.
* **Chance.** About 25% that it works at N ≈ 10⁴ within 1,000 CPU h. Impact is high only together with
  §4.1 (the alternative row for m = 121 in §3.2).

### 4.3 (b) 2-adic / algebraic filter

* **Measured (E3, finite computation, N ≤ 2,141).** Join3 survivors per query are 0.69, 0.61, 0.49, 0.70
  and **1.59** at N = 325, 522, 845, 1371 and 2141. At N = 845, 'eq' hits outnumber 'h−1' hits 46:1, so
  they are structured, not random. In a sample of 3,000 hits at N = 845, about 50% have a realizable prefix
  (max k2 ≥ 1) and about 50% have prefix length k0+l0+k1+l1 > N. The second half is killed by a length
  test that costs nothing.
* **Assessment.** A filter of this kind removes at most a constant factor (about ×2) of the exact tests. It
  does not change the N² × N² comparison structure, because the filter couples l0 (query) with K + l1
  (field): it is a 2-D range condition. **No exponent change.** Chance of an order-of-magnitude gain:
  under 10%. It is still worth adding to Join3 as a cheap pre-filter.

### 4.4 (c) Stronger analytic bounds (irrationality measure of log₂3, linear forms in logarithms)

* **Assessment.** Rhin, Gelfond-type `EffMeasure` and Laurent–Mignotte–Nesterenko all enter only through
  Kceil, the upper limit on K. The binding shape K ≈ 2.7·10¹⁹ lies far below Kceil ≈ 3·10²⁷, and its Λ is
  a known number. So **a better measure does not change the needed N at all.** It only trims the number of
  shapes, and with it walk cost. **Chance of helping the B3 bottleneck: about 0%.**
* **Higher verified start (d).** The hard shape has log₂Ub ≈ 71.2–71.8, so a bound of 2^72 would exclude it
  outright. My run (t10, heuristic) shows the next shape K = 7.77·10¹⁹ (log₂Ub ≈ 72.8) then binds. With
  today's Lean grids, m = 115 would close at 2^72, but m = 117 still fails (ratio 2.2) even at 2^73. That
  is **about +1 minimum** for a verification at least 2× Bařina's run, outside our hands, and not
  Lean-checked anyway (hX stays a hypothesis). Not recommended.

### 4.5 (e) External certificate and small verified checker (LRAT/cake_lpr style)

* **Assessment.** The B3/B4 statements are not naturally SAT instances. A cake_lpr or DRAT-trim check would
  move trust to a different checker, so the claim would no longer be "machine-checked modulo hX" in the
  project's sense (CONTRIBUTING.md). Lean's own `bv_decide` relies on `ofReduceBool`, which is forbidden.
  Inside Lean, "external generator plus small kernel checker" is exactly what Join3 already is. The only
  real lever is a better certificate format, which is §4.2. **Chance: about 5%** as a separate route; it
  falls back to §4.2.

### 4.6 (f) Splitting into GitHub Actions jobs

* Join3/B4 points split naturally into modules by k0 or K1 ranges. That is embarrassingly parallel, so
  4 cores per runner are used fully.
* The bottleneck is the **sequential walk** (§3.3). A design where each walk segment is a standalone
  theorem ("the walk from state s_i reaches s_{i+1}") would make it parallel. This needs a change to
  Marshall's `WalkSplit` interface.
* With that change, ≤ 2,000 runner-hours (8,000 CPU h) holds the §4.1 plan for m ≤ 121 on paper. Expect
  real cost to be 2–3× the estimate, as in 5.43.
* **Realistic for m ≤ 117–119; borderline for m ≤ 121.**

### 4.7 Further idea (untested): five-rise bounds B5 at N ≤ about 150

* By the rule in §3.1, B5 from 72 to about 150 would add about log_δ(150/72) ≈ 1.6 more minima.
* Brute-force cost grows like N⁸, but N is tiny.
* No exact B5 values exist in Marshall's repository; Abd0r's "G5" gate is a related idea.
* Chance unknown (not modelled). Worth one small Python experiment in 5.45.

### Summary table

| method | est. cost for m ≤ 121 (heuristic) | Lean-feasible without forbidden constructs | chance | main risk |
|---|---|---|---|---|
| 4.1 B4 at small N + r = 4 chain | ≈ 5,000 CPU h (≈ 1,250 runner-h); m ≤ 117: ≈ 150–500 CPU h | yes (`decide +kernel`, new soundness proofs) | m ≤ 117: 55%; m ≤ 121: 15–20% | B4 checker design at N = 508; sequential walk |
| 4.2 packed bitonic sort certificate | with 4.1: B3 to 14,197 at ≈ 100–500 CPU h instead of 35,000 | yes (SWAR lemmas needed) | 25% | kernel constant factor on GB-size Nats; survivor floor Θ(N²) |
| 4.3 2-adic filter | ≤ ×2 saving | yes | <10% for ×10 | 2-D coupling of l0 and K + l1 |
| 4.4 better irrationality measure | no change to N | n/a | ≈ 0% | binding shape is far below Kceil |
| 4.4(d) higher verified start | ≈ +1 minimum | (hypothesis only) | ≈ 0% for 121 | needs at least 2^72 verification |
| 4.5 external LRAT-type certificate | same as 4.2 | no (changes the claim category) | 5% | trust base |
| 4.6 splitting / Actions | enabler only | yes | — | walk must be parallelized |
| Join3 as is (B3 only) | ≈ 3.5·10⁶ CPU h | yes | 0% | N⁴ |

## 5. Experiments (task 4; about 25 min CPU in total, Python 3.13 with numpy only, no new libraries)

* **E1. Chain re-implementation** (`exp/hardchain.py`, `t1.py`). Finite computation. It reproduces
  Marshall's ratios 0.996289, 1.579081 and 0.996288 and Lean m = 114 = 0.9897 (above).
* **E2. Minimal grids per m** (`t2.py`–`t9.py`). The finite computation is the chain on the 24 small-K
  survivors; the conclusion is heuristic, because shapes with K ≥ 10²¹ were not checked. Results are in
  the §3.2 table. Key line (t8):
  `m=117 B4cap=200: newB3=[] B4=[72, 73, 118, 193] worst=0.9897`.
  A check with the hard shape alone was too optimistic: K = 7.77·10¹⁹ fails (1.39) on a smaller B4 set
  (t6). That is why all later runs use all 24 shapes.
* **E3. Join3 survivor rate** (`hits.py`, `hitcat.py`, `hitcat2.py`, re-using
  `results/phase5.42/verify.py` read-only). Finite computation:

| N, B | w | fields | queries | survivors / query |
|---|---|---|---|---|
| 325, 340 | 18 | 57,817 | 52,326 | 0.69 |
| 522, 539 | 20 | 145,340 | 135,460 | 0.61 |
| 845, 866 | 24 | 375,135 | 355,746 | 0.49 |
| 1371, 1390 | 22 | 966,514 | 937,765 | 0.70 |
| 2141, 2159 | 21 | 2,331,510 | 2,288,730 | 1.59 |

  At N = 845: 46:1 'eq' to 'h−1' hits; of 3,000 sampled hits, 1,477 are realizable and 1,520 have
  prefix > N.
* **E4. Packed bitonic sort and disjointness** (`swar.py`, `swar2.py`). Finite computation for
  correctness, heuristic for timing.
  * The SWAR sort equals `sorted()` for M = 16 … 2^18 (40-bit fields).
  * Disjointness via sorted adjacency matched set intersection in 200 random trials.
  * Time: 18.0, 16.7, 18.6 and 26.2 ns per entry×stage at M = 2^10, 2^14, 2^16 and 2^18 (about 16 big-int
    operations per stage, masks built by doubling). M = 2^20 was stopped (time cap).
  * Core of one compare-exchange stage, on one Python int:
    ```python
    A = S & low; Bv = (S >> sh) & low
    d = ((A | (G & low)) - Bv) & G            # guard bit survives iff A >= B, fieldwise
    ge = d >> (b - 1); m = (ge << b) - ge      # spread to whole field
    swap = (m & lowasc) | (~m & lowdesc)
    x = (A ^ Bv) & swap; S = S ^ x ^ (x << sh)
    ```
  * Not measured: Lean kernel speed for the same operations. That is the first thing 4.2 must measure.
* **E5. Higher verification bound** (`t10.py`, heuristic). Results in 4.4.

## 6. Recommendation: outline of the Phase 5.45 task

**Direction: four-rise bounds in Lean, goal m ≤ 117 (minimum goal m = 115).**

* **Goal.** `no_117_cycle_barina_only`, built in our workflow, with `#print axioms` showing only propext,
  Classical.choice, Quot.sound. Minimum goal: `no_115_cycle_barina_only`, via B4(72) ≤ 86 or B3(3499) ≤ 3519.
* **Step 0 (no Actions, about 1 h).** Re-run Marshall's `fastchain.py` (it needs numba and mpmath; set up a
  venv) with the grids B2 = `grid111`, B3 = `grid3_114`, B4 = {72, 73, 118, 193} for m = 115 … 117 over
  **all** shapes. This removes the "K < 10²¹" caveat of §3.2. Stop if any shape fails.
* **Step 1 (first measurable step, small).**
  * Write `AllQuads N B`, a direct checker (a 4-block analogue of Marshall's `AllTriples`, brute-force
    style is acceptable at N = 72), with a soundness proof. Prove `AllQuads 72 86` by `decide +kernel` in
    `lean-dev.yml`.
  * In parallel, prove the r = 4 step lemma (`four_step_core`).
  * Record the kernel time. That time sets the cost model for N = 118 and 193.
* **Step 2.** Extend the chain checker (`mOK4D` / `_sound_eff`) and generate m = 115 data. Build.
* **Step 3.** If step 1 extrapolates to ≤ 200 CPU h for B4(193), build m = 116, 117.
* **Stop conditions.**
  * Step 0 fails: go back to m = 115 via B3(3499) with Join3, about 110 CPU h.
  * The B4(72) kernel check takes more than 1 CPU h, or the extrapolated B4(193) is above 500 CPU h:
    stop B4 and record the measurement.
  * The r = 4 chain soundness is not done within the phase: stop with B4 values only, Outcome B.
  * Any failed run repeats its error: stop the workflow (the 5.43 lesson).
* **Cost cap.** 150 runner-hours for the whole phase. Measure walk wall time for m = 116 before starting
  m = 117.
* **Parked for later phases.** Parallel walk segments (needed for m ≥ 118). The packed bitonic sort (4.2):
  a dev benchmark of one compare-exchange stage on a 10⁸-bit Nat in the Lean kernel. B5 exploration (4.7).

m ≤ 121 should **not** be started before the B4(193) and walk-parallelization numbers exist. The present
best estimate (about 5,000 CPU h, range 600–5,000 runner-hours) is too uncertain for a 2,000
runner-hour commitment.

## 7. Sources

| Source | Link | Read? |
|---|---|---|
| Our repo: `docs/phase5.42-report.md`, `docs/phase5.43-report.md`, `docs/phase5.43-literature-audit.md`, `BLOCKED.md`, `lean/MCycles/Grid3_11{3,4}Def.lean`, `lean/lake-manifest.json`, `results/phase5.42/verify.py` | https://github.com/Polik9000/Collatz-conjecture | read (Join3.lean and genjoin.py only through the reports, not line by line) |
| Marshall, collatz-m-cycles @ 4c5dfaf: `METHOD.md`, `computed/README.md`, `computed/target7b_push/final_runs.out`, `target7b_referee/used121.json`, `target10_rrise/hard.txt`, `chainr.py`, `chain3.py`, `common.py`, `chain.py`, grid JSONs, `Collatz/MCycleGrid*.lean` | https://github.com/LeeMarshall1113/collatz-m-cycles | read (cloned) |
| Reichelt, collatz-verified-extensions (README, SCALE_PROOF_CHECKPOINT.txt, grep of REPORT.txt) | https://github.com/Chris-Reichelt/collatz-verified-extensions | partly read |
| Abd0r, collatz-m-cycles-launch-gate (README) | https://github.com/Abd0r/collatz-m-cycles-launch-gate | README read; paper not read |
| Merle, collatz-conditional-cycles | https://github.com/ericmerle3789/collatz-conditional-cycles | search snippet only |
| Hercher, "There are no Collatz m-cycles with m ≤ 91", JIS 26 (2023) Art. 23.3.5; corrigendum | https://www.cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html, https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/corrigendum.pdf, arXiv:2201.00406 | search snippets only |
| Bařina, "Improved verification limit for the convergence of the Collatz conjecture", J. Supercomputing 81 (2025) 810 | https://link.springer.com/article/10.1007/s11227-025-07337-0 | search snippet only |
| Angeltveit, "An improved algorithm for checking the Collatz Conjecture for all n < 2^N", arXiv 2602.10466 | https://arxiv.org/html/2602.10466v1 | search snippet only |
| Tan, Heule, Myreen, "cake_lpr: Verified Propagation Redundancy Checking in CakeML", TACAS 2021; STTT 25(2) 2023 | https://research.chalmers.se/en/publication/531575, https://link.springer.com/10.1007/s10009-022-00690-y | search snippets only |
| Alick, collatz-m-cycles-101-lean | https://github.com/justinalick/collatz-m-cycles-101-lean | search snippet only (replayed in Phase 5.41) |
| Simons & de Weger (Acta Arith. 2005), Steiner (1977), Eliahou (1993), Rhin (1987), Baker, Laurent–Mignotte–Nesterenko (1995), Gelfond | — | **not verified in this session**; known only through Marshall's METHOD.md and our earlier audits. The claim "they do not affect the binding shape" (4.4) rests on the structure of Marshall's chain, not on these papers |
| "Wang, m ≤ 95, Integers 2026" | — | not verified (cited by Abd0r only) |
| Batcher bitonic sorter / SWAR | — | standard technique, no paper checked |
