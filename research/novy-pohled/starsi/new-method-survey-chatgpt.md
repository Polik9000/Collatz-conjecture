# A proposed Lean proof strategy for excluding Collatz cycles with at most 121 minima

**Independent methods survey · 13 December 2026 · Polik9000/Collatz-conjecture**

## 0. Shrnutí česky pro gymnazistu

Představ si, že se při opakování Collatzova pravidla jednou vrátíš na začátek. Čísla by pořád dokola stoupala a klesala. Místo, kde se klesání změní ve stoupání, je místní minimum. Známou smyčku přes jedničku a dvojku vynecháváme. Projekt už v Leanu ověřil, že každá jiná smyčka by musela mít aspoň **115 minim**. Vychází přitom z Bařinova výpočtu, že všechna kladná čísla až po danou hranici dojdou k jedničce. Tento předpoklad zůstává i v mém návrhu.

Cílem je posunout dolní hranici na **122 minim**. Dosavadní postup připomíná porovnávání dvou telefonních seznamů. Při zdvojnásobení rozsahu úlohy má každý seznam zhruba čtyřikrát víc řádků. Porovnání každého řádku s každým tak vyjde asi šestnáctkrát dráž. I při velmi rychlém porovnávání by jediný velký bod tabulky zabral jednomu jádru odhadem **180 až 225 let**. V původní zprávě je při převodu na roky chyba. Oprava nic nemění na tom, že tato cesta je příliš drahá.

**Našel jsem slibnou cestu.** Využívá nápad z listopadové práce, která zatím neprošla odbornou recenzí. Můžeme si dovolit méně přesné odhady pro dvě stoupání za sebou, pokud je umíme použít i pro mnohem větší čísla. Pro celou skupinu možných délek prvního stoupání pak stačí prohledat zápis jediného čísla ve dvojkové soustavě. Když se hledaný vzor nikde neobjeví, můžeme celou skupinu vyloučit najednou.

Navrhl jsem devět nových řádků tabulky. Přepočet s přesným zaokrouhlováním ukazuje, že **pokud všechny platí**, stačí i dosavadní tabulka pro tři stoupání. V nejtěsnějším případě odhad dosahuje přibližně 88 % hranice, pod kterou musíme zůstat. U prvního řádku prošlo v Pythonu všech 19 dílčích kontrol asi za osm sekund. Samotné meze v dalších osmi řádcích jsem netestoval. Také bude potřeba upravit odhad pro mimořádně dlouhé smyčky.

Šanci dokončit celý důkaz v limitu 2 000 hodin na výpočetních strojích odhaduji na **55 %**. Je to můj úsudek. Zatím nevíme, kolik času a paměti zabere stejná operace v jádře Leanu. Doporučuji v další fázi nejprve ověřit první řádek, zkusit nejtěžší díl posledního řádku a změřit spotřebu. **Důkaz pro 121 minim zatím nemáme.** Ani jeho dokončení by samo o sobě nevyřešilo celou Collatzovu hypotézu.

## 1. Verdict

**Outcome A for the survey.** Nine proposed two-rise bounds, five rational comparisons and a stronger large-height estimate give a checkable route to $m\le121$ under the 2,000 runner-hour budget in the central estimate, with a successful small Python pilot and explicit tests that can reject the projection before a full build.

**Evidence key for the whole report, including §0**

- **E — exact identity** also covers exact inequalities and deductions on paper, with hypotheses as stated. Proposed lemmas still need Lean proofs.
- **F — finite computation** covers exact finite tests, rounded displays of their results, observed timings and source or log observations. A reported computation by another author is marked as such. Dates, identifiers and published bounds are source metadata.
- **H — heuristic** covers cost transfers, asymptotics used as forecasts, approximate numerical roots, suggested budgets and subjective chances. A threshold chosen as a stop rule is a planning choice.
- **M — machine-checked modulo stated hypotheses** is used here only for the existing audited theorem in §2. No new Lean build was performed.

A label applies to the whole paragraph, formula, code block or table it introduces unless a column or sentence says otherwise. The Czech summary uses the labels of the corresponding results below. Section 7 gives the reading record and links for each source group.

## 2. What changed since 9 December?

**F · Scope.** I checked the public project and upstream revisions, the earlier audit, indexed papers and repository results for local minima, $m$-cycles, Lean and effective log bounds through 13 December. I found **no comparable audited kernel exclusion above 114**. This is a bounded search. A different cycle-length lower bound, a native computation or an unaudited announcement cannot establish that record.

| Source and date | Finding | Evidence |
|---|---|---|
| [Project, merge of #47](https://github.com/Polik9000/Collatz-conjecture/commit/94aaef673ed207e0387b21613e010cb4b2f70d7d), 13 Dec | Read-only baseline `94aaef673ed207e0387b21613e010cb4b2f70d7d`. Phase 5.43 is present. The old [green audit job](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49115383035/job/151140255236) is for `490473d5dcb3f7190afd7ae63902f5687de3273a`. | **M** for `Collatz.no_114_cycle_barina_only` under `hX`. I read the successful audit output and its three axioms. The build was incremental. |
| [Marshall](https://github.com/LeeMarshall1113/collatz-m-cycles/commit/4c5dfafd793e408578ef41d1608aee876587e40d) | Main still `4c5dfafd793e408578ef41d1608aee876587e40d` of 7 Nov. [lean-no-rhin](https://github.com/LeeMarshall1113/collatz-m-cycles/commit/ed225a86fa6576bccb54ea057bcf109c39196575) also dated 7 Nov. No newer main commit found. | **F** source inspection. README reports Lean 111. Its headline import chain cycles at this pin. The project already works around that. Marshall reports computations for 121, 127 and 133. |
| [visvirial, 10 Dec](https://github.com/visvirial/collatz-conjecture-lean/commit/58a0c4dc82d9ac865f3c862c6aed110401810077) | The two-adic argument saves a factor in a lower bound. Under its $2^{40}$ descent premise, a cycle with at most 117 minima must have at least 6,586,818,670 odd steps. Arbitrarily large step counts remain possible under this conclusion. | **F** statement read. No build or axiom audit by me. |
| [Formal Conjectures update](https://github.com/google-deepmind/formal-conjectures/commit/22de7b419ee3f1c702c48dfdb851f696a3615c8f) and [Google Research](https://github.com/google-research/google-research/tree/b53e741d3a3c95db4c4346e893f1094a3d7ad599/collatz_mcycles), 10 Dec | The linked Hercher formalization concerns 91. The associated 6 Dec paper and project also describe 100 via Hensel windows with a native path. The metadata update does not increase the bound. | **F** source reports only. The project distinguishes its trust regimes. |
| [Sadeghi, Ma and Pasumarthi, 10 Dec](https://hexagonmath.org/pdf/2612.01142v1) | A new explicit homogeneous exponent 4.235 is relevant to the ceiling. At the hardest small denominator it is far too weak (§4c). | **F** preprint statement, unaudited. |
| [u/freelan_lab, 22 Nov, §5.1](https://rstation.ai/problems/collatz/papers/206/v1) | Important earlier lead. A whole interval of first rises can share one modular inverse. The author reports a computer-assisted 166 result using several additional ingredients. | **F** unrefereed computational claim. I used the block idea, checked the argument needed here separately, and imported no numerical result from the supplement. |

**M · Precise baseline.** The printed dependencies of `no_114_cycle_barina_only` were `propext`, `Classical.choice` and `Quot.sound`. Its explicit premise is `∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1`. The endpoint $2^{71}$ follows by halving even if the computational result is phrased with a strict cutoff. The quantifiers range over all positive $x,p$ with $T^p x=x$, $x\ne1,2$. Minimal period is unnecessary. The conclusion is $115\le\mathrm{numLocalMin}(x,p)$. The proposed new lower bound is **122**, with exactly the same premise and exclusions. Bařina's computation itself is an external input.

**F · Provenance.** The cycle `Collatz → Collatz.Gelfond.Main → Collatz.NoRhin → Collatz` can be seen in the pinned imports. Use the project's corrected entry points. The upstream computed README has older headline numbers than its root README. Its three- and four-rise runs use an analytic cutoff with Rhin input. I did not infer a kernel theorem from those logs. I made no repository changes, started no Actions jobs, accessed no Actions cache and ran no builds. All new numerical work was small local standard-library Python.

## 3. Where the cost comes from

### 3.1 The inequality that has to close

**E · Conventions.** Use $T(n)=n/2$ for even inputs and $(3n+1)/2$ for odd ones. Write $K$ for the odd input count in the period, $m$ for the number of cyclic starts of odd runs, $n_0$ for the least element, and $n_t$ for consecutive local minima starting there. Put $x_t=\log_2(n_t+1)$, $k_t=v_2(n_t+1)$, $\delta=\log_2 3$ and $\Lambda=p\log 2-K\log 3$. Logs without a base are natural. Then

$$
K=\sum_{t<m} k_t\le\sum_{t<m}x_t,\qquad
0<\Lambda=\sum_{u\ {\rm odd\ input}}\log(1+1/(3u))<m/n_0 .
$$

Indeed each odd run starting at $n$ has successively at least $(3/2)^j n$ at its odd inputs. Summing the resulting geometric series bounds its contribution by $1/n$. This also explains why the least rotation matters. Write $B_r(N)\le B$ for a bound on the sum of $r$ consecutive rises starting at $n+1\le 2^N$. The integer relations in `AllPairs` and `AllTriples` can quantify over more tuples than actual consecutive maximal runs. In particular do not insert extra parity assumptions on the intermediate quotients.

**E · Recurrence.** In the pinned code `MCycleSteps` and `MCycleSteps3` give $x_{t+1}\le\delta x_t$ and, for $r=2,3$ and $x_t\le N$,

$$
x_{t+r}\le x_t+(\delta-1)B-r+2^{-60}.
$$

The respective errors $6/(n_t+1)$ and $14/(n_t+1)$ fit because of `hX`. Set $U=2^{60}$, $D=1584962501/10^9$, and start with $Y_0/U\ge x_0$. Minimize over the single step $\lceil D Y_{t-1}\rceil$ and each applicable candidate

$$
Y_{t-r}+\lceil (D-1)BU\rceil+1-rU,\qquad
t\ge r,\quad rU\le Y_{t-r}\le NU .
$$

`gridB` takes the first applicable row. Order rows by increasing $N$ and remove any row with a later, smaller $B$ to implement the minimum. The existing Lean grids are already ordered. A strict ratio $\rho=\sum_{t<m}Y_t/(U K_{\min})<1$ contradicts $K\ge K_{\min}$. This is the use of `chain3_sound` and `chainSum3_eq`, independent of how an upper bound on the starting minimum was obtained.

### 3.2 Which rows actually matter?

**F · Published grid versus request.** Marshall's `grid7b.py` takes the $N$ values on its command line. `run7b.py` combines 155 two-rise and 126 three-rise rows. In `final_runs.out` the $m=121$ run reports 334,036 survivors before the chain. I reconstructed the limiting trajectories from the JSON tables without enumerating those shapes. The log's `maxN` records the **requested** ceiling, which may fall between two rows.

| $m=121$ on the full grid | Requested $N_3$ → row used | Requested $N_2$ → row used | Ratio |
|---|---|---|---|
| $K=H=27444133206411171953$, $p=43497921996957973433$ | 35,573 → (36,078, 36,106) | 986,681 → (1,039,710, 1,039,730) | 0.996289 |
| $K=Q=205632218873398596256$, $p=325919355854421968365$ | 37,667 → (38,243, 38,271) | 1,005,719 → (1,039,710, 1,039,730) | 0.134554 |

**F.** For $H$ the first entry above is selected at $t=42$ from $Y_{39}$ and the second at $t=56$ from $Y_{54}$, with zero-based minima. Removing just the last three-rise row raises the $Q$ ratio to about 0.213225. The limiting $H$ trajectory never uses it. Thus **38,243 is a grid choice**. Even the smaller 36,078 is a cutoff in a particular grid family. There is no lower bound of this size on a general proof.

**F · Reconstructed cutoffs.** I tested nested prefixes, minimizing the three-rise endpoint first with all two-rise rows, then minimizing the two-rise endpoint with that three-rise prefix. The test uses rational intervals through $K<10^{36}$, the integer recurrence above, and an upper enclosure of the starting log in units of $1/256$ (§5.2). The first failing shorter three-rise prefix already fails at $H$. The surviving prefix passes every interval tested. This is a sufficient interval test conditional on the supplied tables. It does not certify their entries. The $\rho$ column is the worst ratio of the shortened grid. The last column is **H**, CPU-hours for the *largest three-rise point alone*.

| $m$ | Last $(N_3,B_3)$ | Last $(N_2,B_2)$ | $\rho$ | Previous $N_3$ prefix, full $B_2$ | CPU-h, H |
|---:|---:|---:|---:|---:|---:|
| 115 | (3499,3519) | (647476,647493) | .989741 | 1.004219 | 110–138 |
| 116 | (5582,5604) | (647476,647493) | .989732 | 1.004095 | 710–893 |
| 117 | (8903,8929) | (647476,647493) | .989659 | 1.003865 | 4,592–5,782 |
| 118 | (13393,13417) | (971691,971708) | .931049 | 1.004336 | 23,518–29,608 |
| 119 | (21351,21375) | (971691,971708) | .931066 | 1.004209 | 151,902–191,238 |
| 120 | (34035,34064) | (971691,971708) | .930962 | 1.003916 | 980,830–1,234,819 |
| 121 | (36078,36106) | (1039710,1039730) | .996289 | 1.475540 | 1,238,398–1,559,086 |

**F · Sensitivity to individual rows.** On each of those two prefixes, delete one row, recompute at $H$ and retain deletions giving $\rho\ge1$. The following are the complete lists for that test. Indices start at 1. They do not say that the other rows can all be dropped together.

- $P=$ (325,340), (2228,2246), (3499,3519), (5582,5604), (8903,8929), (14197,14227), (22633,22660), (36078,36106).
- $R=$ (310,324), (498,512), (805,824), (1306,1326), (2122,2141), (3300,3320), (5266,5289), (8399,8425), (13393,13417), (21351,21375), (34035,34064).
- $V=$ (5613,5626), (9040,9054), (14558,14573), (60821,60836), (403213,403231), (647476,647493).
- $W=$ (21314,21327), (34330,34345), (971691,971708).

| $m$ | Three-rise deletions | Two-rise deletions |
|---:|---|---|
| 115 | $P[2..3]$ | $V[1..6]$ |
| 116 | $P[1..4]$ | $V[2..6]$ |
| 117 | $P[1..5]$ | $V[4..6]$ |
| 118 | $R[1..9]$ | $W[1..3]$ |
| 119 | $R[1..10]$ | $W[2..3]$ |
| 120 | $R[1..11]$ | $W[3]$ |
| 121 | $P[1..8]$ | (60821,60836), (97951,97965), (151960,151978), (247533,247549), (384012,384028), (647476,647493), (1039710,1039730) |

**F.** With all of Marshall's original rows the $H$ ratios for 115 through 121 are approximately .062845, .099607, .157874, .250224, .396595, .628588 and .996289 under the generator-style rounding. I reconstructed 115 separately because the inspected final log lacks that entry. Adding the 11 later `target13_m128` two-rise points through 5,888,465 lets the first three difficult intervals close with a three-rise prefix ending at 13,393. With only the project's three-rise rows through 2,141, the same extension still gives about 8.51 at $H$. Section 4g replaces the expensive exact extension by longer, looser bounds.

### 3.3 Cost correction and a second obstruction

**F/H.** Phase 5.42 gives 1,689 and 9,297 CPU seconds at 845 and 1,371. Its §8 comparison count, roughly $2.8\cdot10^{17}$, is plausible. The conversion to about $2\cdot10^5$ CPU-years is inconsistent with its own timing. The two quartic extrapolations give

$$
\frac{1689(38243/845)^4}{365\cdot24\cdot3600}=224.70,\qquad
\frac{9297(38243/1371)^4}{365\cdot24\cdot3600}=178.48
$$

CPU-years, rounded (**H**). That is 1.56–1.97 million CPU-hours, or 391,000–492,000 runner-hours even with ideal four-core utilization for this one point. The crude cubic alternative $N^3/6$ calls at 1.1 ms gives about 2.85 million CPU-hours. Both models ignore memory growth. A full grid, proof of its other rows, shape checks and retries cost extra. At 113 the project reports 9,290 shapes and a full 52 CPU-hour build. At 114 it reports 14,785 shapes, about 300 s per large check module, and roughly 74 runner-hours including failed attempts. The old walk is itself a material cost.

**E/F · The existing ceiling stops working.** Put $G(j)=\sum_{i<j}D^i$, $G_c(m)=\lfloor G(m)\rfloor+1$ and $L=0.6931471803<\log 2$. In `EffMeasure.tailOK` the test requires

$$
2m\le V(L-G_c(m)/2^{80}),\qquad V=\min(\lfloor L_{\rm start}/G_c(m)\rfloor,1024),\quad V\ge1 .
$$

| $m$ | 115 | 116 | 117 | 118 | 119 | 120 | 121 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Value at $V=1024$, F | 564.25 | 479.12 | 344.19 | 130.34 | −208.62 | −745.85 | −1597.34 |
| Required | 230 | 232 | 234 | 236 | 238 | 240 | 242 |

**E.** At 118 the cap is too small. From 119 the coefficient is negative for every positive $V$. Increasing `Kceil` alone cannot fix either issue. Any proposal that retains only `hX` must account for the infinite tail. Section 4g gives an explicit repair.

## 4. Candidate methods

**H · Common yardstick.** A chance is my estimate of completing an audited $m\le121$ theorem with the original `hX` in roughly 2,000 runner-hours, assuming a competent Lean implementation. Human proof-development time is separate. A runner-hour is the elapsed hour of one virtual machine summed across jobs, including idle cores. CPU-hours measure processor work. A probability near zero describes this specific route and budget. The candidates share components and their chances cannot be added.

### 4a. A packed certificate for sorting and merging

**Idea and origin.** Combine the exact `Join3` window lemma with an externally routed Beneš permutation network (Nassimi–Sahni). Represent all queries and fields as tagged records and route the unsorted canonical input into sorted order. Check the permutation through the switches, then test adjacent lanes in parallel. This saves the dense cross product if the routing itself fits.

**E · What must be certified.** In §§4a–b use $K'=k_0+k_1$ to distinguish the local variable called `K` in `Join3` from the period count. For $1\le k_0<N$ let $A_0=N-k_0$, $w\le B+3-N$ and $c_j=3^{-j}\bmod 2^{W_0}$ at sufficient checked precision. Use the original upper limit on $\ell_0$ and the original high-$k_1$ fallback. For each query insert both $h$ and $(h-1)\bmod 2^w$, where $h=$ `hq`. Insert each field $y=$ `yf` for $2\le K'<N$, $1\le\ell_1\le N+w-1-K'$. The last position represents the saturated tail. Each real record includes its key, tag and coordinates. Pad with a distinct dummy tag and index, at the end of the order. Recompute or validate canonical input ranges and keys. Sortedness by itself cannot detect an omitted query.

**E · Packed permutation.** For lane width $f$ and a layer with displacement $t$ bits, validate a switch mask $A$ as a subset of the bit-zero positions of the permitted lower partner lanes. The fixed partner pattern must be disjoint, aligned and in range. Apply

$$
Z=(X\mathbin{\mathrm{xor}}(X\gg t))\mathbin{\&}\big(A(2^f-1)\big),\qquad
X'=X\mathbin{\mathrm{xor}} Z\mathbin{\mathrm{xor}}(Z\ll t).
$$

A lane extraction lemma gives identity or exchange at each pair, hence a permutation regardless of the generator. Fixed shuffles can be absorbed in the prescribed pairing schedule. Existence of a routing need never be trusted. Check the actual certificate. Provide a separate proof of correct packing or expand one switch bit per pair with validated masks.

**E · Sortedness and matches.** Keep one high guard bit clear in every comparison lane of $b$ data bits. Let $O$ have the low bit of each compared lane set, $G=2^b O$, and $L_0,R_0$ be aligned vectors of left and right neighbours excluding the end. Then

$$
((G+R_0-L_0)\mathbin{\&}G)=G
$$

is equivalent to nondecreasing order. Each lane value before masking lies between 1 and $2^{b+1}-1$, so there is no cross-lane borrow. The guard bits of $((R_0\mathbin{\mathrm{xor}} L_0)+G-O)$ indicate unequal lanes. Apply this equality test also to the key projection only. A zero equal-key mask at query-to-field boundaries certifies disjointness. Actual inputs have matches.

**E · Avoid a false negative.** Sort equal keys with queries first and decreasing $k_0$ within queries, decreasing $K'$ within fields. For a packed ascending integer comparison, encode a fixed-width index $u$ as $2^j-1-u$ in its $j$-bit subfield. Order the subfields from most to least significant as dummy flag, key, tag, complemented index and remaining coordinates. Mask out all but the key for the adjacent equality test. Intersect the equal-key guard bits with the aligned query and field tag masks, excluding padding. At the tag boundary compare the smallest $k_0$ with the largest $K'$. If the latter is no larger, the entire group is ineligible. Otherwise require a checked list of all such boundaries, verify the full equal-key runs on both sides, and process every eligible cross pair in each marked group. Deduplicate only by the full $(k_0,\ell_0,K')$ test key. Reapply the cap and `tOK`. Keep `k1Loop` for $K'\ge N$, the $k_0=N$ case, and the original high-$\ell_0$ proof. A successful disjointness test without these side cases would be insufficient.

**E/F · Size.** With $M$ records the network takes $O(M\log M)$ lane operations plus input generation, surviving pairs and fallback. For $w=O(\log N)$ and short scans, $M=\Theta(N^2)$ and the routing moves $O(N^2\log^2 N)$ bits. A bitonic sorter would add another logarithm. At $N=38,243$, $w=31$ there are 732,353,391 fields and at least 731,244,403 queries before duplication. Thus $M\ge2,194,842,197$, already above $2^{31}$. Padding to $2^{32}$ needs 63 layers. Even one bit per switch costs 16.91 GB. Illustrative 96-bit records occupy 26.34 GB unpadded and 48 GiB padded, before scratch space. A more generous lane would cost more.

**H · Lean and risk — 5%.** The masks admit ordinary `Nat` proofs. A monolithic vector exceeds RAM. Tiling needs certified exchanges between tiles, checks of the seams and a plan for repeatedly reading the data. A scalar fallback at 30–75 µs per unpadded record costs 18–46 CPU-h per pass or about 1,152–2,881 CPU-h for 63 passes, before group work and validation. The figures illustrate scale. GMP throughput for routing remains unmeasured. Phase 5.42's list-based `Join4` took roughly 512 s versus 65 s at 325. Even a packed route risks failing on data movement and skewed groups. I would test it only if a reusable exact three-rise checker were the main objective.

### 4b. Algebraic pruning and wider 2-adic windows

**Idea and origin.** Start with the project's field/query congruence and its valuation cap. Discard a short prefix of whole field blocks by a size lemma, then spend some of the unused chain margin on a longer congruence. This can save most calls to the expensive final test. An indexed join or a proof of absence per bucket would still be needed to save most comparisons.

**E · Filter.** The two defining relations give $2^{k_1}a_1\le3^{k_0}a$ and $2^{k_2}a_2\le3^{k_1}a_1$ with $a_2\ge1$. Thus $2^{k_2}\le3^{K'}2^{N-K'}$. Because $3^5<2^8$, **all** blocks with $8K'\le5(B-N)$ are safe. At the top point this removes only $K'\le17$. For larger blocks use

$$
A_0=N-k_0,\quad
\ell_0\le A_0+v_2(c_{k_0}\gg A_0),\quad
k_1\le A_0+v_2\big(((c_{k_0}(1-2^{\ell_0}))\bmod 2^{W_0})\gg A_0\big)-\ell_0 .
$$

Check that the scanned words are nonzero and the precision is adequate. The first excluded set bit yields the contradiction to the small odd cofactor. The last two tests are inherited from `genjoin.py`. Section 5.3 measures them and the additional size lemma separately.

**F/H · Scale.** Suppressing the extra low-bit scans, the eligible cross count is
$E_0=\sum_{a=1}^{N-1}a((a-1)a/2+(a-1)(w-1))$. At 38,243 and $w=31$ this is 267,909,137,265,688,422 (**F**). Independent uniform keys would give $2E_0/2^{31}\approx249.51$ million raw hits, about 76 CPU-hours at a fixed 1.1 ms per hit (**H**). This is a poor predictor of exact survivors. At 845 there were 174,768 raw hits, of which 166,835 came from $k_0\le10$. The size lemma plus cap and deduplication left 5,390 tests in the indexed region. There is no measured survivor fraction at 38,243.

**E/F.** For $w=64$ one needs $B\ge N+61$, which weakens the bound. Applying $B\gets\max(B,N+61)$ only above 2,141 gives $\rho_H\approx0.99638$ on the full grid. Widening even the small rows gives about 3.97 and fails. The uniform estimate at the top drops to 0.029 raw hits (**H**). Structured collisions can dominate that estimate.

**H · Lean and risk — 1% alone.** All inequalities fit the current natural-number checker. A direct scan still takes $\Theta(N^4)$ field comparisons and wider lanes make each scan larger. With no routing improvement keep the §3.3 million-CPU-hour scale. Useful as an optimization inside 4a, weak as an independent solution.

### 4c. An effective measure for the log ratio

**Idea and origin.** In the Simons–de Weger approach, compare a lower bound $C K^{-\alpha}$ on $\Lambda$ with an upper bound decreasing exponentially in $K/G_c$. This reduces the largest odd count requiring a finite check. A uniform irrationality exponent needs an effective prefactor and a usable height range. A bound for $|\delta-p/K|$ has to be multiplied by $K\log 2$ before comparison.

**H · Same test for each candidate.** For comparability solve $K=G_c(121)\log_2(4\cdot121 K^\alpha/C)$ for its large root. The factor 4 gives a conservative benchmark. The tail argument below uses the sharper factor 2. At height $H$ use the same linear form throughout.

| Input read | $\alpha$ | $C$ | $\log_{10}(C H^{-\alpha})$ | Approximate large root |
|---|---:|---|---:|---:|
| Rhin via Simons–de Weger, Lemma 12 | 13.3 | $\exp(-0.46057\alpha)$ | −261.19 | $3.361\cdot10^{27}$ |
| Sadeghi–Ma–Pasumarthi, 10 Dec, Thm 1.2 | 4.235 | $\exp(-0.46057\alpha)$ | −83.17 | $1.068\cdot10^{27}$ |
| aiXiv 2612.00003, 1 Dec, homogeneous claim | 4.054323765 | $\log(4/3)$ | −79.35 | $1.020\cdot10^{27}$ |

**E/F · Obstruction.** The last two entries are unrefereed claims used for sensitivity only. They are the strongest directly applicable numerical examples I found with practical all-height constants. At $H$ the actual positive gap is about $1.012430974\cdot10^{-20}$ by rational enclosure. The $j=85$ upper test has leading term $36/2^{71}\approx1.524659305\cdot10^{-20}$ even before adding its positive tail. No valid lower estimate for this very pair can exceed its true gap. A better generic measure alone cannot remove that case from this test.

**H · Cost, Lean and risk — 0% as a stand-alone repair.** Evaluation of a fixed inequality uses arithmetic on $O(\log K)$-bit integers plus log enclosures. There is no dependence on the three-rise $N$ in the inequality. The same hard row remains, costing about 1.24–1.56 million CPU-hours at 36,078 on the shortened grid, or the §3.3 estimate at 38,243. Baker and Laurent–Mignotte–Nesterenko provide important context. Transplanting a full transcendence proof into Lean would require substantial work. The small Gelfond parameter change in 4g serves a different, necessary purpose.

### 4d. A larger verified starting range

**Idea and origin.** Follow the least-element and continued-fraction methods of Eliahou, Simons–de Weger and Hercher. Compute how high the floor $X$ would have to be to discard every interval that the chosen rise bounds fail to close. This isolates the cost of obtaining a stronger premise.

**F · Sufficient thresholds for this particular interval screen.** Of 198 intervals below $10^{36}$, 57 survive the initial $2^{71}$ floor at 121. For each remaining failure use the strict bound $n_0<U_b$ from §5.2 and take $\max(\lceil U_b\rceil-1)$. Above $10^{36}$ the same final Farey bound as in 4g gives $x_0\le346$ up to $10^{100}$. Even a one-step chain there has sum below $10^{36}$. The repaired tail is still needed.

| Available chain | Failed intervals | Sufficient integer $X$ | $\log_2 X$ | Factor over $2^{71}$ | Convenient power |
|---|---:|---:|---:|---:|---:|
| One step only | 57 | 389093444778373337257671322 | 88.33025 | 164,787.48 | $2^{89}$ |
| Existing Lean two-rise grid | 7 | 50115758326265209548385609 | 85.37347 | 21,224.85 | $2^{86}$ |
| Both Lean grids through 114 | 3 | 348291374434489188390499 | 78.20464 | 147.51 | $2^{79}$ |

**E.** These are sufficient floors for these enclosures. Smaller floors may work after refining the intervals. For $115\le m<121$ keep a successful $j$ if $j\le m$. Otherwise replace it by $m$. Both $G(j)/j$ and $(1+G(j-1))/j$ are averages of nondecreasing sequences. The same exponents stay admissible, the first numerator drops to zero and the tail does not increase. The shorter chain sum is bounded by the longer one.

**F/H · Cost, Lean and risk — 0% under the original premise alone.** Bařina's live page reported $2075\cdot2^{60}$, about $2^{71.02}$, and about 5 s per $2^{40}$ numbers on a modern GPU. Linear extrapolation from there to the lowest entry above gives about $4.37\cdot10^8$ GPU-hours. Cost scales as $O(X/2^{40})$ work units in this model, independent of $N$. It would remove new checks at 38,243. An assumed larger floor changes the theorem. A proof of that floor within the original trust standard would need its own verification.

### 4e. External generation and a small checker

**Idea and origin.** Follow the reflection pattern of a proved Boolean checker with an untrusted generator. A SAT alternative could encode violating rise data and check a refutation, along with a proof that every violating tuple maps to that encoding. A specialized certificate can instead describe which inverse window to check and have Lean recompute it.

**E/H · Size and time.** A full SAT encoding needs justified limits on the long descents and intermediate quotients, a bridge from the arithmetic to CNF and a theorem connecting checker acceptance to unsatisfiability. No actual LRAT trace was generated. As a scale scenario only, one 16-byte hint per record of 4a would be about 35 GB at 38,243. With $T$ scalar touches, cost is $O(T)$ plus arithmetic and CNF generation. At the project's 30–75 µs list-step scale, 100 touches per record would give about 1,829–4,573 CPU-hours. Neither a lower bound on LRAT length nor a benchmark of any LRAT checker follows. An encoding without explicit records could behave differently.

**E/F · Custom format.** In 4g, the fixed grid and block schedule are part of the checked input. One byte per set-bit offset for 171 blocks means **171 bytes of variable hints** before headers, proof terms or fallback. Supplying the inverses themselves would cost about 179 MB as raw binary. The tiny format wins because Lean can recompute and check each inverse. It bypasses the 38,243 point. Its cost is included in 4g.

**H · Lean and risk — 3% for generic SAT.** A fully kernel-reduced checker and a sound arithmetic encoding preserve the intended category after a clean audit. A solver's exit code, a bare hash, an external HOL4/CakeML check by `cake_lpr`, or Lean's native decision path is insufficient under this project's rules. The central risk is the size and formal bridge of the encoding. The specialized path is counted only in 4g.

### 4f. Splitting work into independent modules

**Idea and origin.** The project's staged builds already demonstrate dependency reuse. Separate mathematical lemmas, finite data, per-block decisions and final assembly. Shard by disjoint ranges with a theorem checking complete coverage. This limits losses from timeouts and makes the heavy nodes independently measurable.

**F/H · Cost and limits.** The assumed public Linux runner has 4 CPUs, 16 GB RAM, 14 GB SSD and a 6-hour job limit. With the old checker even ideal balancing costs $T_{\rm CPU}(N)/4=\Theta(N^4)$ runner-hours. At 38,243 the single point needs at least about 65,000 six-hour jobs under the faster extrapolation. Extra shards cannot improve the aggregate enough. In the new design 171 leaf checks feed nine row theorems. The 114 base proof, finite interval lemmas and large-height argument can be built independently of those leaves. Each leaf should import only the small checker and its prerequisites. Keep one heavy process per runner until measured otherwise.

**H · Lean and risk — 0% alone.** Reserve time for startup, serialization, artifact transfer and a final audit. Use deterministic inputs, pinned dependencies, fresh builds of all theorem-bearing modules and an explicit, checked union of all ranges. A digest helps identify identical outputs but does not prove a theorem. Never introduce a hypothesis for a shard's result. Check the final theorem and printed axioms in the same dependency tree. Cap peak disk use and stop on real build errors. Resource-limit changes are admissible. Memory retention, cold imports and repeated rebuilds can destroy a nominal speedup. Section 6 gives operational limits for a future independent run.


### 4g. Recommended route — nine two-rise bounds with shared inverses

**Idea and origin.** Keep every three-rise result needed from Phase 5.43 and buy more two-rise steps at increasing scales. A first rise can vary over an entire interval while the checker scans only one inverse, as in u/freelan_lab §5.1. I adapt that idea to the stronger `TwoRise.AllPairs` interface with equal-size blocks and a movable odd window. I also replace individual shape enumeration by five Farey comparisons, four chain sums and a modified Gelfond tail. These are proposed adaptations to this repository. I make no priority claim for the underlying techniques.

#### 4g.1. The finite target

**E/F.** For $N=20s$ require **only** $B_2(N)\le N+2s+w$, initially $w=80$. The following choices come from following the chain until it loses its last two-rise row, rounding the next request upward, then repeating. The second column is the upper bound to prove. The third is the actual request from the $H$ run of §5.1. The last column gives the number of untested computational blocks after the local pilot. **Every new row still needs Lean verification.**

| $N$ | Proposed $B$ | $H$ request | $t$ | Untested blocks |
|---:|---:|---:|---:|---:|
| 1,000,000 | 1,100,080 | 999,567 | 49 | 0 |
| 1,650,000 | 1,815,080 | 1,643,070 | 51 | 19 |
| 2,720,000 | 2,992,080 | 2,704,822 | 53 | 19 |
| 4,480,000 | 4,928,080 | 4,455,075 | 55 | 19 |
| 7,380,000 | 8,118,080 | 7,337,815 | 57 | 19 |
| 12,140,000 | 13,354,080 | 12,086,585 | 59 | 19 |
| 20,000,000 | 22,000,080 | 19,898,219 | 61 | 19 |
| 33,000,000 | 36,300,080 | 32,767,439 | 63 | 19 |
| 54,400,000 | 59,840,080 | 54,001,622 | 65 | 19 |

**F.** The two-rise grid for 111 has 105 entries. Only 40 of them are needed to reproduce these four sums, alongside the 13 three-rise entries for 114. The executable block below specifies the subset. Each old row must be discharged by membership in the existing proved grids. Full grids give identical ratios. The proposed top $N_2$ is large, but this design needs 19 scans there, independent of how many choices of $k$ lie in each block. It needs no new $B_3$ at 38,243 or even at 2,142.

#### 4g.2. Why one mask can certify a block

**E · Proposed soundness lemma.** Fix $s\ge1$, $N=20s$, $w=80$, $B=N+2s+w$. Use the exact quantifiers of `TwoRise.PairCond`. For each $1\le k\le N$, suppose $t$ is odd, $2^kt\le2^N$, $\ell\ge1$, and $h,t'$ are naturals with

$$
3^kt+2^\ell=2^{\ell+h}t'+1.
$$

We must prove $k+h\le B$. This includes $h=0$ and does not assume $t'$ odd. The relation implies $t'\ge1$.

1. For $k\le s$, $2^h\le 2^ht'=1+(3^kt-1)/2^\ell\le3^kt\le2^{N+k}$. Thus $k+h\le N+2s$.
2. Otherwise write $k=is+j$ uniquely with $1\le i\le19$, $1\le j\le s$ by dividing $k-1$ by $s$. Put $a=is$, $b=N-a+s=(21-i)s$, $W=b+w$, $C=3^a$ and $T_0=3^jt$. Since $j>0$, $T_0<4^j2^{N-a-j}=2^{N-a+j}\le2^b$. The relation becomes $C T_0+2^\ell=2^{\ell+h}t'+1$.
3. Suppose $k+h>B$. Then $h\ge N+2s+w-a-j+1\ge b+w+1$. For the checked inverse $0\le I<2^W$, $CI\bmod 2^W=1$, this implies $T_0\equiv I(1-2^\ell)\pmod{2^W}$.
4. Require a supplied $z$ with $b\le z\le b+31$ and bit $z$ of $I$ set. Then $z+49\le W$. If $\ell>z$, reduction modulo $2^{z+1}$ identifies the low bits of $I$ with those of $T_0<2^b$. Bit $z$ contradicts this. This is `TwoRise.bit_false` with exponent $a$ and cofactor $T_0$.
5. For $1\le\ell\le z$, write $[I]_u=(I\gg u)\bmod 2^{49}$. The relation $I\equiv T_0+2^\ell I$ and $T_0<2^z$ give $[I]_{z-\ell}=[I]_z$ or $([I]_{z-\ell}+1)\bmod 2^{49}=[I]_z$. The carry into bit $z$ is at most one. This is precisely `TwoRise.window_borrow` with $A=z,E=49$. The word $[I]_z$ is odd, so it and its predecessor have identical upper 48 bits. Use `high_bits_of_pred` with its bit index zero.
6. Consequently bit $z-\ell$ of the following natural must be set by `testBit_matchMask`.

```lean
TwoRise.matchMask (2^z - 1) 48 (I >>> 1) (I >>> (z+1))
```

**E.** Requiring that mask to equal zero gives the contradiction. Its domain is precisely positions $0,\ldots,z-1$. It includes $\ell=z$ and $\ell=1$, omits the self-match $\ell=0$ and covers windows straddling $b$. The strict inequality for $T_0$ uses $j\ge1$ even at $k=N$. The proof uses no independence assumption on inverse bits. Combine all blocks and the small range into `TwoRise.AllPairs N B` and invoke `twoRiseBound_of_allPairs`.

**E · Inverse generation.** Use precision doubling for an odd $C$ (Newton–Hensel, Dumas). With precision $v$ and $Cx\equiv1\bmod 2^v$, the update $x(2-Cx)$ squares the error because $1-Cx(2-Cx)=(1-Cx)^2$. For the next precision $v'=\min(2v,W)$, put $M=2^{v'}$ and compute

$$
x'\ =\ x\big(M+2-(((C\bmod M)x)\bmod M)\big)\bmod M .
$$

This arrangement avoids natural-number underflow. Use `Nat.shiftLeft` and bit masks for powers of two and low bits. Start at $x=v=1$. The loop may be ordinary structurally recursive code with fixed fuel. **Check the final inverse equation and range independently.** Those checks alone suffice for soundness even if the generator is wrong. The largest proposed precision needs 26 doublings. Use shared intermediate values and a closed Boolean decision with `decide +kernel`. Large literals and a proof object per bit are unnecessary.

**E/H · Rejection policy.** Missing set bit, insufficient precision, wrong inverse, or a nonzero mask means no certificate for that block. It does not exhibit a cycle or disprove the proposed bound. First try another legal offset. Then use $w=128$ and increase the compared width to 96 with the same 32 offsets, or use 64 bits and 64 offsets. Generally require $z+1+r\le W$ for $r$ compared bits. Raising precision alone while testing the identical old window cannot repair a match. If splitting, recompute $a,b$ and prove coverage and slack for the new interval. Never discard an inconvenient block.

#### 4g.3. Replace the walk by a covering argument

**E · Five Farey tests.** Take $a/b<\delta<c/d$, $cb-ad=1$ and $K<b+d$. Since $p/K>\delta$, necessarily $p/K\ge c/d$. Otherwise $bp-aK$ and $cK-dp$ are positive integers and $K=d(bp-aK)+b(cK-dp)\ge b+d$. This also works for unreduced $p/K$. In the equality case $(p,K)$ is a positive multiple of $(c,d)$ since $\gcd(c,d)=1$. In the strict case $dp-cK\ge1$. With $\delta_+$ the checked upper enclosure, both cases imply

$$
\Lambda > L\min(c-d\delta_+,1/d)=g .
$$

Use `farey_den_bound_div` or the displayed determinant proof. Take the enclosures from `LogTwoThreeBounds80` and `LogTwoThreeBounds215`. Section 5.1 regenerates the particular neighbours by rational arithmetic. Only the five selected pairs, their signs, determinant and endpoint inequalities need to enter Lean. The choice of search algorithm is immaterial.

**F · Cut points and bounds.** Let

$$
\begin{aligned}
A&=4640282259296926456,& H&=27444133206411171953,\\
J&=77692117359936589403,& Q&=205632218873398596256,\\
E&=7941964418702608664581 .
\end{aligned}
$$

For the first four pairs $d$ is respectively $A,H,J,Q$, and $b+d$ is the next cut point. They agree with the zero-based entries 37, 39, 41 and 43 of `fareySegs`. For the last pair $b+d\ge10^{100}$. Its $d$ may exceed the lower endpoint $E$. The minimum formula works on the whole indicated range. The first pair also handles $K<A$ because equality to $c/d$ would force $K\ge A$.

| Odd count $K$ | Lower bound, rounded for display | Upper-bound test | Consequence | $\rho$ at 121, F conditional on new rows |
|---|---:|---|---|---:|
| $1\le K<A$ | $2^{71}L/A>352$ | $121/n_0$ | impossible | — |
| $[A,H)$ | $2^{71}g\approx63.67755$ | $(j,u,v)=(82,72,115)$ | $n_0<2^{71}$, impossible | — |
| $[H,J)$ | $2^{71}g\approx23.90535$ | $(85,112,178)$ | $x_0\le72$ | .880854959 |
| $[J,Q)$ | $2^{71}g\approx8.03850$ | $121/n_0$ | $x_0\le75$ | .493169218 |
| $[Q,E)$ | $2^{71}g\approx0.210163$ | $121/n_0$ | $x_0\le81$ | .295325248 |
| $[E,10^{100})$ | $g>7.04\cdot10^{-101}$ | $121/n_0$ | $x_0\le346$ | .482573892 |

**E · Justification of the starting bounds.** First use `no_114_cycle_barina_only`, so $115\le m\le121$ in the remaining contradiction. In the two rows with triples, `lambda_lt_two` at the least rotation, $X_0=n_0$, $K_p=d$, gives

$$
\Lambda<\frac{121-j}{n_0}+\frac1{2^u-1}+\frac{j-1}{2^v-1}
$$

because $j\le115$, $u\cdot121G(j)\le jd$ and $v\cdot121(1+G(j-1))\le jd$. The code compares each lower bound with this upper bound evaluated at the stated power of two. The other rows use §3.1. Since $n_0$ is an integer, $n_0<2^y$ implies $n_0+1\le2^y$. In each remaining interval start the chain at $Y_0=yU$ and use the **left** endpoint as $K_{\min}$, including $E$ in the last interval.

**E/F.** The least-rotation and chain part of `shape_false3` can be reused as a separate lemma with these two inequalities as inputs. Use `K_le_sum_logb` and sum only over the actual $m$. Nonnegativity bounds this prefix by the common 121-term sum. This does not turn the given orbit into one of period 121. The largest comparison is exactly

$$
27871071287670340450252267540498334713
<
31640931348966300055707180824294064128 .
$$

Dropping the last new row gives a worst ratio of about 1.342551. Using $w=128$ on all nine gives about 0.88085746. These are exact-rational chain tests with rounded displays. They say nothing by themselves about validity of the nine rows.

#### 4g.4. The infinite tail, without a new hypothesis

**E · Proposed adaptation, unbuilt.** The old bound $\exp(-K/2^{80})<|\Lambda|$ does **not** imply the stronger bound with $2^{84}$. Prove the latter only for $K\ge10^{100}$. This avoids modifying the existing middle-range theorem or interpreting a numerical improvement as an axiom.

1. In a fresh namespace copy the parameter argument needed from `Gelfond/Params.lean` under its licence. For the bit length $b\ge333$ from `bitlen`, prove $10^{15} b^6\,2^{85}\le 2^b$. The base case has a factor about $3.32\cdot10^{44}$ to spare (**F**). Use the existing `six_step` inequality $(b+1)^6\le2b^6$ for induction.
2. Since $2^b\le2K$, this gives $10^{15} b^6\le K/2^{84}$, the required replacement for `D_ge`. In `ext_ok` and `fin_ok` the exponential parameter is controlled by its nonnegativity and the upper bound $\exp(-10^{15} b^6)$. Re-establish those hypotheses for the new parameter and retain the other estimates. Reconstruct `setup_exists'` with the same $L,M,h_0,J$ choices as upstream and the new auxiliary $\delta_{\rm aux}$.
3. Use `gelfond_core` in the same manner as the project's `Gelfond100.lean` when $K\le p\le2K$. Outside that range use `one_third_le_abs_lam_of_range` and $\exp(-K/2^{84})<1/3$. This is a new theorem obligation. None of the original dependencies should be edited in place.
4. For $K\ge10^{100}$, `cycle_ctx` gives $K=vG_*$ with $0<G_*\le G_c(121)=2723767020263957232542592$ and $v>1024$. Combine $0<\Lambda<2m/2^v$ with the proposed lower bound. Taking logs yields
   $v(\log 2-G_*/2^{84})<\log(2m)\le2m$.
   Yet $1024(L-G_c(121)/2^{84})\approx565.588>242$ (**F**). This excludes the entire remaining tail.

**E · Dependency check.** The only extra analytic ingredient required here is a proof of the stronger parameter specialization. The five finite tests cover all smaller $K$, so neither the original `ceilOK 121` nor a new assumption about Rhin or a recent preprint is used. If the specialization fails to formalize, the original $2^{80}$ argument still covers the tail for 115–117.

#### 4g.5. Resource model and how it can fail

**E/F.** For fixed block count, let $M(n)$ be the cost of multiplying $n$-bit naturals. A conservative bit-cost bound per row is $O(19(M(N)\log N+rN))$ for $3^a$, doubling and the $r$-bit scan, plus checker overhead. There are at most 52 products in doubling and one final inverse check per block, apart from exponentiation and masks. Across nine rows $\sum N=136,770,000$ and $\sum_{N,i}W=1,429,260,180$ bits. The largest inverse has 54,400,080 bits or about 6.8 MB. A power $3^a$ can be larger. No query-by-field matrix is constructed. The estimate covers a proof that bypasses the old point. Computing its exact $B_3$ is a separate task.

**H · Memory.** Holding the equivalent of 200–400 maximum-width inverse payloads would take roughly 1.36–2.72 GB. Actual peak RSS remains unknown. Imports, larger products, GMP workspaces and kernel expression retention may dominate. The pinned kernel has a size guard with a conservative byte estimate on `Nat.pow`, and shifts need admissible counts. Use ordinary closed naturals and check both the actual numeral limit and the full process high-water mark. Phase 5.43 used `LEAN_NAT_MAX_SIZE=2147483648`. That setting alone cannot guarantee successful reduction or memory use.

**F/H · Time.** The 1,000,000 pilot took about 7.92 CPU s in CPython for all 19 blocks. The slowest block took about 0.625 s. I have **no Lean measurement** of this checker. With $p$ a cost exponent and $q$ the unknown ratio of Lean runner time to local Python CPU time, budget $q\cdot7.92\sum(N/10^6)^p/3600$ serialized compute hours. For a stress test take $q=10$. These are scenarios with no claim that Python bounds kernel speed.

| $p$ | Projected local CPU-h, all blocks | At $q=10$, serialized runner-h | Slowest block at $q=10$ |
|---:|---:|---:|---:|
| 1.585 | 2.264 | 22.64 | 0.98 h |
| 2 | 10.299 | 102.99 | 5.14 h |

**H.** Allow 120 runner-hours for the old base, 80 for new mathematical modules and audit, and 15 min startup/transfer per leaf, or 42.75 hours. The scenarios total about **265–346 runner-hours per pass**, or **531–692 including a full second pass**. Neither the old cold base nor these reserves have been measured here. In the quadratic scenario the slowest job already threatens the timeout while aggregate time is comfortable. Even a blanket 5 compute hours per leaf would cost 1,097.75 hours including overhead for one pass, and twice that would breach the limit. No fourfold parallel discount is needed for the central estimate.

**H · Break-even tests.** With the quadratic exponent, the first-pass allowance of 900 hours permits an aggregate multiplier $q$ of about $(900-242.75)/10.299=63.8$. The 4.5-hour leaf cutoff permits only $q\approx4.5\cdot3600/(0.625\cdot54.4^2)=8.76$ on the slowest leaf. For exponent 1.585 that leaf limit rises to about 46.0. So the quadratic scenario at $q=10$ would trigger the stop rule. A measured slowdown at the largest width is more informative than a fast average on small inputs.

**H · Lean and risk — 55%.** Positive evidence is the precise fit to existing bit lemmas, nine explicit targets, substantial chain margin, a one-row pilot and a short parameter repair on paper. Against that, 152 blocks are untested, the largest input is 54.4 times the pilot width, and kernel reduction may retain large values or duplicate work. The proposed result qualifies as a costed survey route. It has not yet passed the resource gates or proof audit.

### 4h. Comparison and ranking

**H.** For a reproducible decision score I use $1000\,pI/C$, where $p$ is the subjective success probability as a fraction, $I=1$ for the same final exclusion and $C$ is an illustrative runner-hour planning cost. Keeping impact fixed avoids credit for merely completing a subtask. Where costs are unresolved I use the stated comparison scenario, rounded, so scores are for triage only. For 4a and 4e the proxy assumes one heavy process and adds room for validation. For 4b and 4f it is the optimistic legacy point alone. No GPU-to-runner conversion is assumed. The custom certificate and scheduling for 4g are counted once.

| Rank | Method | Cost for 121, H | Lean feasibility | Chance | Main risk | Score |
|---:|---|---|---|---:|---|---:|
| 1 | 4g shared inverses + finite cover + tail | 531–692 runner-h with replay, $C=700$ | Direct `Nat` and existing lemmas, new proofs required | 55% | Kernel time, memory, failed windows | .786 |
| 2 | 4a packed routed merge | 1,152–2,881 CPU-h scalar routing proxy alone, $C=3000$ | Feasible in tiles in principle | 5% | Routing data and coverage | .0167 |
| 3 | 4e generic SAT/LRAT | 1,829–4,573 CPU-h illustrative touches, $C=5000$ | Needs kernel checker and encoding proof | 3% | Trace size unknown | .0060 |
| 4 | 4b stronger filter alone | About 391,000+ runner-h for original top scan, $C=391000$ | Local lemmas straightforward | 1% | Dense scan survives | .000026 |
| 5= | 4c stronger general log measure alone | Same limiting smaller point, at least about 310,000 runner-h at ideal utilization | Constant proof is substantial | 0% | True gap already too small | 0 |
| 5= | 4d larger floor alone | About 437 million GPU-h even with existing grids | Changes premise unless independently proved | 0% | Missing verified range | 0 |
| 5= | 4f scheduling alone | About 391,000–492,000 runner-h for original top point | Standard module boundaries | 0% | Total work | 0 |

**H.** The relative order of 4a and generic 4e is very uncertain. The decision to pilot 4g first does not depend on resolving it.


## 5. Small experiments and reproduction

**F · Scope.** I used standard Python 3.12 arithmetic locally. No new packages, Lean jobs, large shape enumeration or large three-rise generation were used. The runs, including validation repeats, stayed well inside the 30 CPU-minute allowance. Timings describe this environment. I tested the first proposed two-rise row only. Sections 5.1–5.6 contain all numerical inputs and condensed reproduction code. Run the Python blocks in order with assertions enabled. Sections 5.2, 5.3 and 5.6 each reuse §5.1. The two bit tests in §§5.4–5.5 are self-contained.

### 5.1. Five neighbours and four integer chains

**F.** This is the short independent check of the conditional arithmetic. The 215-digit integer is the pinned upper endpoint, with lower endpoint one unit smaller. There are 514 candidate pairs in the auxiliary search. The proof only needs `R5`. The four ratio columns are ordered by $H,J,Q,E$.

| Maximum $m$ | New rows assumed | Worst $\rho$ |
|---:|---:|---:|
| 115 | 3 | .698964094 |
| 116 | 4 | .726352855 |
| 117 | 5 | .754858488 |
| 118 | 6 | .784074185 |
| 119 | 7 | .814641365 |
| 120 | 8 | .847055331 |
| 121 | 9 | .880854959 |

**F · Optional extension.** A tenth row at 90,000,000 and an eleventh at 149,000,000, using the same formula, give conditional worst ratios .917359374 for 122 and .956496455 for 123 with the adjusted bootstrap below. These are arithmetic projections with *no* inverse checks on either extra row and no budget claim. They should wait for a successful 121 audit.

```python
from fractions import Fraction as F
from math import ceil
D = F(1584962501,10**9)
L = F(6931471803,10**10)
digits = ("158496250072115618145373894394781650875981440769248106045575265454109822"
          "779435856252228047491808824209098066247505916734371755244106092482214208"
          "395062169829949365759223858523444158253630274768530697805168759955447373")
hi = F(int(digits),10**215)
lo = hi - F(1,10**215)
h80 = F(int(digits[:81])+1,10**80)
G = lambda j: (D**j-1)/(D-1)

def rows():
    a,b,c,d = 1,1,2,1
    while b+d < 10**100:
        if F(a+c,b+d) < lo:
            a,b = a+c,b+d
        else:
            assert F(a+c,b+d) > hi
            yield a,b,c,d
            c,d = a+c,b+d
    yield a,b,c,d

R = list(rows())
A,H,J,Q = 4640282259296926456,27444133206411171953,77692117359936589403,205632218873398596256
R5 = [next(r for r in R if r[3]==d) for d in (A,H,J,Q)] + [R[-1]]
E = 7941964418702608664581
assert L*2**71 > 121*A
for (a,b,c,d),stop,y,(j,u,v) in zip(R5,[H,J,Q,E,10**100],[71,72,75,81,346],
                                    [(82,72,115),(85,112,178)]+[(0,0,0)]*3):
    hi0 = hi if y==346 else h80
    assert b+d >= stop and c*b-a*d == 1 and F(a,b)<lo and hi0<F(c,d)
    gap = L*min(c-d*hi0,F(1,d))
    tail = 0
    if j:
        assert u*121*G(j)<=j*d and v*121*(1+G(j-1))<=j*d
        tail = F(1,2**u-1)+F(j-1,2**v-1)
    assert gap > F(121-j,2**y)+tail
assert 10**15*333**6*2**85 <= 2**333 and 334**6 < 2*333**6
assert 1024*ceil(G(121)) < 10**100
assert 1024*(L-F(ceil(G(121)),2**84)) > 242

g2 = {77:84,85:91,121:127,125:130,137:143,193:197,200:206,315:322,322:328,
      354:362,519:526,570:577,835:842,1010:1018,1344:1352,1789:1798,
      1968:1976,2881:2895,3169:3178,3485:3494,4639:4651,5103:5113,
      5613:5626,7471:7483,8218:8231,9040:9054,12032:12043,13235:13248,
      14558:14573,19377:19395,21314:21327,23446:23458,37763:37775,
      60821:60836,97951:97965,151960:151978,247533:247549,384012:384028,
      403213:403231,647476:647493}
g3 = {79:88,122:135,203:216,325:340,498:512,522:539,731:747,767:785,
      845:866,1185:1203,1244:1268,1371:1390,2141:2159}
ns = [1000000,1650000,2720000,4480000,7380000,12140000,20000000,33000000,54400000]
U = 2**60
def total(y,m,f,g,trace=None,D=D,U=U):
    assert int(y*U)==y*U
    Y = [int(y*U)]
    for t in range(1,m):
        z = ceil(D*Y[-1])
        for r,grid in ((2,f),(3,g)):
            if t<r: continue
            x = Y[-r]
            B = min((v for n,v in grid.items() if x<=n*U),default=None)
            if B is not None and x>=r*U:
                alt = x+ceil((D-1)*B*U)+1-r*U
                if alt < z:
                    z = alt
                    if trace is not None:
                        n = min(n for n,v in grid.items() if x<=n*U and v==B)
                        trace[t] = r,(x+U-1)//U,n,B
        Y.append(z)
    return sum(Y)

for m in range(115,122):
    for w in (80,128):
        f = g2 | {n:n+n//10+w for n in ns[:m-112]}
        z = [F(total(y,m,f,g3),k*U) for y,k in zip([72,75,81,346],[H,J,Q,E])]
        assert max(z)<1
        if w==80: print(m,*(round(float(x),9) for x in z))
assert total(346,121,{}, {}) < U*10**36
def worst(m,ns0,w=80):
    f = g2 | {n:n+n//10+w for n in ns0}
    return max(F(total(y,m,f,g3),k*U) for y,k in zip([72,75,81,346],[H,J,Q,E]))
print("sensitivity",float(worst(121,ns[:-1])),float(worst(121,ns,128)))
for m in (122,123):
    assert L*2**71>m*A and 1024*(L-F(ceil(G(m)),2**84))>2*m
    assert 1024*ceil(G(m)) < 10**100
    for (_,_,c,d),y,(j,u,v) in zip(R5,[71,72,75,81,346],
                                   [(82,70,111),(85,108,170)]+[(0,0,0)]*3):
        tail = 0
        if j:
            assert u*m*G(j)<=j*d and v*m*(1+G(j-1))<=j*d
            tail = F(1,2**u-1)+F(j-1,2**v-1)
        assert L*min(c-d*(hi if y==346 else h80),F(1,d))>F(m-j,2**y)+tail
    print(m,float(worst(m,(ns+[90000000,149000000])[:m-112])))
```

### 5.2. Grid, individual deletions, floor and widening tests

**E/F.** In each successive interval $[d,b+d)$ of `R`, $p/K\ge c/d$ and $K\ge d$ give $\Lambda>L(c-d\delta_+)$. The intervals start at 1 and abut because the next upper denominator is $b+d$. For $d<10^{36}$ the 80-digit upper bound suffices. For each admissible $j$, the code tries integer exponents $u,v$ as large as allowed up to 400, then takes the best positive-denominator estimate of $U_b$. A zero numerator with positive denominator immediately disposes of that interval. Calculating the bit length of $\lceil U_b\rceil^{256}-1$ gives the upward log rounding exactly. A separate Decimal trace approximates the generator-style $2^{64}$ rounding and is used only for matching logs (**H** for that reproduction). No proof depends on those Decimal values.

**F.** The inputs below are the combined upstream JSON tables `old2, old3`, the Lean grid `lean2` and the later JSON extension `extra`. The smaller Lean three-rise grid is `g3` above. The $j$ cap is 115 in the prefix comparison, unrestricted up to 121 for the floor test. The cut points and critical rows are in §3.2 and the floor results in §4d. A failing shorter prefix at $H$ and a passing selected prefix on every interval suffice for these comparisons.

```python
old2 = {
    70:76,72:84,73:84,74:84,75:84,76:84,77:84,85:91,
    94:100,103:109,113:120,114:120,115:121,116:122,117:124,118:124,
    119:125,120:126,121:127,122:128,123:129,125:131,137:143,151:158,
    166:174,182:188,187:194,188:196,189:196,190:196,191:197,193:199,
    194:200,195:201,196:206,200:206,220:226,242:249,266:274,293:299,
    301:308,304:310,306:313,310:318,314:321,315:322,322:328,354:362,
    390:398,429:435,471:478,483:491,487:495,501:512,519:526,570:577,
    627:634,690:699,759:766,775:782,799:805,835:842,918:929,1010:1018,
    1111:1120,1222:1231,1344:1352,1478:1486,1626:1634,1789:1798,1968:1976,2164:2174,
    2381:2392,2619:2629,2881:2895,3169:3178,3485:3494,3834:3843,4217:4228,4639:4651,
    5103:5113,5613:5626,6174:6183,6792:6806,7471:7483,8218:8231,9040:9054,9944:9959,
    10938:10952,12032:12043,13235:13248,14558:14573,16014:16028,17615:17627,19377:19395,21314:21327,
    23446:23458,25791:25805,28371:28387,31209:31225,34330:34345,37763:37775,41540:41554,45695:45712,
    50265:50278,55292:55308,60821:60836,66903:66923,73593:73609,80952:80972,89047:89063,97951:97965,
    102849:102862,107992:108006,113392:113406,119062:119077,125016:125031,131267:131286,137831:137847,144723:144739,
    151960:151978,159559:159576,167537:167561,175914:175932,184710:184726,193946:193962,203644:203661,213827:213848,
    224519:224536,235745:235761,247533:247549,259910:259925,272906:272921,286552:286568,300880:300900,315925:315942,
    331722:331741,348309:348326,365725:365742,384012:384028,403213:403231,431438:431455,461639:461660,493954:493972,
    528531:528553,565529:565548,605117:605134,647476:647493,692800:692817,741297:741316,793188:793206,848712:848732,
    908122:908142,971691:971708,1039710:1039730}
old3 = {
    70:80,73:85,76:87,79:88,82:95,86:95,90:102,94:105,
    98:113,102:115,107:119,112:124,117:130,122:135,128:140,134:144,
    140:152,147:159,154:166,161:177,169:180,177:189,185:198,194:208,
    203:216,213:225,223:238,234:245,245:259,257:269,269:284,282:296,
    296:308,310:324,325:340,341:357,358:372,375:392,393:406,412:429,
    432:448,453:467,475:491,498:512,522:539,548:564,575:598,603:621,
    633:653,664:681,697:712,731:747,767:785,805:824,845:866,887:903,
    931:947,977:992,1025:1042,1076:1092,1129:1146,1185:1203,1244:1268,1306:1326,
    1371:1390,1439:1461,1510:1532,1585:1605,1664:1683,1747:1767,1834:1854,1925:1947,
    2021:2040,2122:2141,2228:2246,2339:2359,2455:2473,2577:2597,2705:2728,2840:2860,
    2982:3004,3131:3151,3287:3309,3300:3320,3499:3519,3709:3732,3932:3953,4168:4190,
    4419:4440,4685:4708,4967:4990,5266:5289,5582:5604,5917:5940,6273:6296,6650:6671,
    7050:7075,7474:7505,7923:7947,8399:8425,8903:8929,9438:9462,10005:10031,10606:10632,
    11243:11268,11918:11943,12634:12663,13393:13417,14197:14227,15049:15075,15952:15980,16910:16935,
    17925:17956,19001:19031,20142:20168,21351:21375,22633:22660,23991:24018,25431:25458,26957:26983,
    28575:28602,30290:30317,32108:32135,34035:34064,36078:36106,38243:38271}
lean2 = {
    70:76,72:84,73:84,74:84,75:84,76:84,77:84,85:91,
    94:99,103:107,113:120,114:120,115:120,116:120,117:124,118:124,
    119:124,120:125,121:127,122:128,123:128,125:130,137:143,151:158,
    166:174,182:186,187:194,188:196,189:196,190:196,191:196,193:197,
    194:199,195:200,196:206,200:206,220:224,242:249,266:274,293:299,
    301:308,304:310,306:313,310:318,314:321,315:322,322:328,354:362,
    390:398,429:435,471:478,483:491,487:495,501:512,519:526,570:577,
    627:634,690:699,759:766,775:782,799:805,835:842,918:929,1010:1018,
    1111:1120,1222:1231,1344:1352,1478:1486,1626:1634,1789:1798,1968:1976,2164:2174,
    2381:2392,2619:2629,2881:2895,3169:3178,3485:3494,3834:3843,4217:4228,4639:4651,
    5103:5113,5613:5626,6174:6183,6792:6806,7471:7483,8218:8231,9040:9054,9944:9959,
    10938:10952,12032:12043,13235:13248,14558:14573,16014:16028,17615:17627,19377:19395,21314:21327,
    23446:23458,37763:37775,60821:60836,97951:97965,151960:151978,247533:247549,384012:384028,403213:403231,
    647476:647493}
extra = {
    142591:142606,227256:227273,360191:360209,579108:579125,1478908:1478927,1600000:1600019,2344024:2344044,2540000:2540021,
    3715201:3715221,4015000:4015020,5888465:5888484}
from decimal import Decimal as Dec, getcontext
from functools import lru_cache
getcontext().prec = 110
G = lru_cache(None)(G)

def room(m,d,c,limit=115,q=D):
    gap = L*(c-d*h80)
    best = m/gap
    for j in range(1,min(m,limit)+1):
        a,b = (G(j),G(j-1)) if q==D else ((q**j-1)/(q-1),(q**(j-1)-1)/(q-1))
        u = min(400,j*d//(m*a))
        v = min(400,j*d//(m*(1+b)))
        if min(u,v)==0: break
        left = gap-F(1,2**u-1)-F(j-1,2**v-1)
        if left>0: best = min(best,(m-j)/left)
    return best

def cases(m,limit):
    for a,b,c,d in R:
        if d>=10**36: break
        assert F(a,b)<lo and F(c,d)>h80 and c*b-a*d==1
        if L*(c-d*h80)*(2**71+1)>=m: continue
        ub = room(m,d,c,limit)
        if ub>2**71+1:
            yield d,F((ceil(ub)**256-1).bit_length(),256),ceil(ub)-1

def cut(g,n): return {a:b for a,b in g.items() if a<=n}
def drop(g,n): return {a:b for a,b in g.items() if a!=n}
for m in range(115,122):
    pts = list(cases(m,115))
    assert pts[0][0]==H
    def rho(f,g,t=1):
        return max(F(total(y,m,f,g),d*U) for d,y,_ in pts[:t])
    a = next(n for n in sorted(old3) if rho(old2,cut(old3,n))<1)
    g = cut(old3,a)
    b = next(n for n in sorted(old2) if rho(cut(old2,n),g)<1)
    f = cut(old2,b)
    assert rho(f,g,None)<1
    print(m,a,b,float(rho(f,g,None)),float(rho(old2,cut(old3,a-1))))
    print([n for n in g if rho(f,drop(g,n))>=1],[n for n in f if rho(drop(f,n),g)>=1])
    q = F(158496250072116,10**14)
    up = room(m,H,43497921996957973433,m,q)
    z = F(ceil(Dec(ceil(up)).ln()/Dec(2).ln()*2**64),2**64)
    tr = {}
    print(total(z,m,old2,old3,tr,q,2**64)/(H*2**64),tr[42],tr[56])
    print("old tail",float(1024*(L-F(ceil(G(m)),2**80))))
for f,g in [({},{}),(lean2,{}),(lean2,g3),(old2,old3)]:
    fail = [x for d,y,x in cases(121,121) if total(y,121,f,g)>=d*U]
    print(len(fail),max(fail,default=0))
for lim in (0,2141):
    wide = {n:max(b,n+61) if n>lim else b for n,b in old3.items()}
    print("wide",float(rho(old2,wide)))
for g in (g3,cut(old3,13393),old3):
    print("extra",float(rho(old2|extra,g,3)))
for d,y,x in pts[:3]:
    for g in (old3,drop(old3,38243)):
        tr = {}
        print(d,float(F(total(y,121,old2,g,tr),d*U)),max(v[1] for v in tr.values() if v[0]==3))
```

### 5.3. Exact small join counts

**F.** The code enumerates fields into a dictionary and queries that index using both possible keys. `Pairs` counts the comparison space before hashing. `Tests` counts distinct capped $(k_0,\ell_0,K')$ reaching the final test in the indexed range. `Pruned` also applies $8K'\le5(B-N)$. Counts exclude the high-$K'$ fallback and do not claim that surviving triples violate the bound. The integer $W$ in this diagnostic supplies extra precision. The actual proof must check its own width conditions.

| $N$ | $w$ | Pairs | Raw hits | Tests | Pruned hits | Pruned tests |
|---:|---:|---:|---:|---:|---:|---:|
| 79 | 12 | 6,557,187 | 4,705 | 2,400 | 3,311 | 1,949 |
| 122 | 16 | 36,169,475 | 4,709 | 1,718 | 1,284 | 752 |
| 203 | 16 | 251,836,563 | 17,167 | 6,822 | 7,687 | 4,902 |
| 325 | 18 | 1,579,354,164 | 36,241 | 11,496 | 11,601 | 7,618 |
| 522 | 20 | 10,138,518,709 | 82,487 | 20,166 | 18,975 | 12,433 |
| 845 | 24 | 68,196,827,831 | 174,768 | 19,276 | 8,100 | 5,390 |

```python
def v2(x):
    assert x>0
    return (x&-x).bit_length()-1
def run(N,B,prune=False):
    w=B+3-N;M=(1<<w)-1;W=2*N+2*w+64
    U=1;cs=[1]
    for _ in range(N): U=(U+(-U*pow(2**W,-1,3)%3)*(1<<W))//3;cs.append(U)
    idx={};E=hits=todo=early=0
    for K in range(2,N):
        L=N+w-1-K;c=cs[K]&((1<<L)-1)
        for l in range(1,L+1):
            f=(((c<<l)-c)>>(N-1-K))&M
            idx.setdefault(f,[]).append(K)
    for k in range(1,N):
        A=N-k;c=cs[k];u=A+v2(c>>A)
        assert u+A-1+w<=W
        E+=u*((A-1)*A//2+(A-1)*(w-1))
        for l in range(1,u+1):
            cap=A+v2(((c-(c<<l))% (1<<W))>>A)-l
            h=(( (c>>l)-c)>>(A-1))&M
            found=set()
            for f in (h,(h-1)&M):
                for K in idx.get(f,()):
                    if K>k and (not prune or 8*K>5*(B-N)):
                        hits+=1
                        early+=int(k<=10)
                        if K-k<=cap:found.add(K)
            todo+=len(found)
    return w,E,hits,todo,early
for n in [79,122,203,325,522,845]:
    print(n,run(n,g3[n]),run(n,g3[n],True)[2:4])
```

### 5.4. Packed comparisons and switches

**F.** All 37,440 vectors of lengths 2 through 5 over three-bit keys agreed with scalar checks for adjacent order and inequality. For four lanes, both partner spacings and all four switch choices passed 32,768 additional layer comparisons. This tests the local arithmetic. It does not test a tiled full-scale network.

```python
from itertools import product
def inspect(A,w):
    n=len(A);f=w+1;O=sum(1<<(i*f) for i in range(n-1));G=O<<w
    X=sum(u<<(i*f) for i,u in enumerate(A))
    D=(X>>f);L=X&((1<<(f*(n-1)))-1)
    return (((G+D-L)&G)==G, ((D^L)+G-O)&G==G)
for n in (2,3,4,5):
    for A in product(range(8),repeat=n):
        order,diff=inspect(A,3)
        assert order==(list(A)==sorted(A))
        assert diff==all(x!=y for x,y in zip(A,A[1:]))
print(sum(8**n for n in range(2,6)))
# A layer on four packed 3-bit lanes with all allowed switch settings.
for a in product(range(8),repeat=4):
    x=sum(v<<(3*i) for i,v in enumerate(a))
    for step,partners in [(1,[0,2]),(2,[0,1])]:
        for sel in range(4):
            b=list(a)
            bits=0
            for j,i in enumerate(partners):
                if (sel>>j)&1:
                    b[i],b[i+step]=b[i+step],b[i]
                    bits |= 1<<(3*i)
            t=3*step
            z=(x^(x>>t))&(bits*7)
            assert x^z^(z<<t)==sum(v<<(3*i) for i,v in enumerate(b))
```

### 5.5. Shared inverse windows and rejection controls

**F.** For $N=20,40,80$ the first-offset rule accepted 16, 18 and 18 of 19 blocks respectively. The other blocks produced real mask matches. For $N=160,320,640,1280,2560,5120,10240,20480,38240$ every block passed. These small sizes test a deliberately loose bound. Through 1,280 I cross-checked inverses by modular exponentiation and every mask bit by direct comparison. Extending the domain by one plants the self-match, and flipping an inverse bit fails the inverse equation. Negative return codes distinguish no set bit from a hit.

**F.** At $N=1,000,000$ all 19 passed. The first run used 7.92 CPU s, the slowest block about 0.625 s and the process peak about 8,480 KiB. A repeat of the code below gave the same offsets in 6.72 CPU s. A combined replay of the six Python blocks also passed, taking about 57 CPU s overall and 7.35 CPU s for that row. The cost model uses the slowest of the three row timings. This demonstrates the proposed finite test in Python. The window lemma and the closed Boolean reductions still require Lean proofs.

```python
import time
def mv(C,W):
    x=1; v=1
    while v<W:
        v=min(W,2*v); M=1<<v
        x=(x*(M+2-((C&(M-1))*x&(M-1))))&(M-1)
    assert C*x & ((1<<W)-1)==1
    return x
def mask(z,X,P,r):
    m=(1<<z)-1
    for _ in range(r):
        m&=X if P&1 else ~X
        X>>=1;P>>=1
    return m
def block(s,i,w=80,r=48,compare=False):
    a=i*s;b=(21-i)*s;W=b+w;C=3**a
    U=mv(C,W)
    v=U>>b & ((1<<(w-r))-1)
    if not v: return -1
    z=b+(v&-v).bit_length()-1
    X=U>>1;P=U>>(z+1)
    M=mask(z,X,P,r)
    if compare:
        assert U==pow(3,-a,1<<W)
        assert M==sum(1<<l for l in range(z) if ((X>>l)^P)&((1<<r)-1)==0)
    # planted hit at the original position, and reject bad inverse
    assert (mask(z+1,X,P,r)>>z)==1
    assert C*(U^1)&((1<<W)-1)!=1
    return z-b if M==0 else -2
if __name__=='__main__':
    t=time.process_time()
    for s in [1,2,4,8,16,32,64,128,256,512,1024,1912]:
        c=time.process_time()
        vals=[block(s,i,compare=s<=64) for i in range(1,20)]
        print(20*s, sum(x>=0 for x in vals),min(vals),max(vals),round(time.process_time()-c,5))
    print('cpu',time.process_time()-t)

# Optional reproduction of the only proposed full row tested locally.
start=time.process_time()
offsets=[]
durations=[]
for i in range(1,20):
    tic=time.process_time()
    offsets.append(block(50000,i))
    durations.append(time.process_time()-tic)
print(offsets,time.process_time()-start,max(durations))
assert offsets==[2,1,0,4,0,0,3,2,0,1,1,0,0,0,3,0,1,0,1]
```

### 5.6. Scale calculations

**F/H.** The counts are finite arithmetic. The uniform-hit model, numerical fixed points of the asymptotic comparisons and all timing extrapolations are heuristic. The results appear in §§3.3, 4a–c and 4g.5.

```python
from math import exp, log, log10
for n in [3499,5582,8903,13393,21351,34035,36078,38243]:
    print(n,[t*(n/k)**4/3600 for t,k in [(9297,1371),(1689,845)]])
n=38243
for w in (31,64):
    nq=n*(n-1)//2
    nf=(n-2)*(n-1)//2+(n-2)*(w-1)
    pairs=sum(a*((a-1)*a//2+(a-1)*(w-1)) for a in range(1,n))
    print(nq,nf,2*nq+nf,pairs,2*pairs/2**w)
for alpha,C in [(13.3,exp(-.46057*13.3)),(4.235,exp(-.46057*4.235)),
                (4.054323765,log(4/3))]:
    x=100*ceil(G(121))
    for _ in range(40):
        x=ceil(G(121))*(log(4*121/C)+alpha*log(x))/log(2)
    print(alpha,log10(C)-alpha*log10(H),x)
for p in (1.585,2):
    print(7.92*sum((n/1e6)**p for n in ns)/3600,.625*10*54.4**p/3600)
print(sum(209*(n//20)+19*80 for n in ns))
```

## 6. Recommended Phase 5.45 assignment

**One direction.** Prove the block lemma of §4g.2, measure closed kernel reductions and, only if they fit, assemble `no_121_cycle_barina_only`. Keep the original $T$, `Reaches` and `numLocalMin` definitions. Take the verified 114 result as the lower base. Recheck the upstream and project pins after the concurrent preprint work finishes. Use a separate future budget. No part of that budget was consumed by this survey.

**H · Gates and stop rules**

1. **First measurable milestone, at most 12 runner-hours.** Prove a Boolean block check sound for the full `PairCond` relation. Validate a small passing case and a rejecting case, then reproduce all 19 offset successes at $N=10^6$ with `decide +kernel`. Export `TwoRise.AllPairs 1000000 1100080`. Record wall time, process CPU, peak RSS, generated file size, imported modules and the printed axioms. A wrong inverse, out-of-range offset and missing block must each fail. An accepted negative control stops the run immediately.
2. **Resource pilot, at most 40 cumulative runner-hours.** Measure a middle width and at least the largest-width block $i=1$ and a high-exponent block $i=19$ of the 54,400,000 row. Include a middle $i$ where both operands are large. Measure cold imports. Stop scaling if a leaf takes over 4.5 hours, peak RSS exceeds 12 GiB, the workspace exceeds 12 GB, or the cold job cannot fit within six hours. First try reducing retained intermediate terms or changing the multiplication schedule. Retry only after identifying a cause.
3. **Mathematical gate before mass execution.** Independently prove the strengthened tail, the rational cover with inclusivity at $A,H,J,Q,E,10^{100}$, and the four chain comparisons as an implication from the exact list of nine row propositions. Recheck every old row by membership. Test rejection of a gap in the cover and of a dropped last row. No assumed row or external log bound may survive in the final theorem.
4. **Budget gate.** Reforecast from measured widths with cold startup, dependency generation, the base build, failures, storage and an independent replay. Require a conservative first-pass estimate below 900 runner-hours, reserve 900 for replay and 200 for investigation, with the pilot charged inside these totals. Enforce an absolute 2,000 runner-hour cap. Use small independent jobs and a checked aggregation tree. Exit immediately on non-timeout build errors. Rescheduling a timed-out leaf unchanged is not a recovery strategy.
5. **Completion criterion.** Check the whole dependency tree, run independent small arithmetic controls, scan for `sorry`, new `axiom` declarations, `native_decide`, `implemented_by` and `unsafe`, and require a successful clean build and `#print axioms` with only `propext`, `Classical.choice` and `Quot.sound`. Verify the theorem type also, since an extra premise would not appear in that axiom list. Document all failed runs and total runner-hours.
6. **Fallback.** If the large widths or parameter repair fail, target 115, 116 and 117 with the first three, four and five proposed rows respectively. The existing tail coefficient suffices for those values and the same finite cover works. Even 117 then stops at $N_2=7,380,000$. Under the same quadratic, tenfold and overhead assumptions its five rows cost about 1.9 serialized compute hours plus 23.75 startup hours and the common 200-hour allowance, roughly 226 hours for one pass. If the block checker itself fails, the original 115 prefix is the first fallback worth timing. Its largest three-rise row alone costs an estimated 110–138 CPU-hours.

**Decision.** Fund the proof and measurement pilot first. Do not commit the full allowance on the strength of the Python timing. The decisive evidence is a sound block theorem plus a measured largest-width kernel job.

## 7. Sources and reading record

**F · Access through 13 December 2026.** A statement that I read source means inspection of the named text, code or data. It does not imply a replay, a complete proof audit or endorsement of a preprint. The links below pin repository files wherever a revision was used.

### 7.1. Project evidence

- **Read.** [Phase 5.42 report](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/docs/phase5.42-report.md), especially §§3–5, 8 and 10, [Phase 5.43 report](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/docs/phase5.43-report.md), [9 Dec audit](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/docs/phase5.43-literature-audit.md) and [BLOCKED items 4, 7 and 11](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/BLOCKED.md). Sources for the timings, prior speed criterion, limitations and failed runs. I recalculated the quartic timing conversion.
- **Inspected code.** [Join3.lean](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/lean/MCycles/Join3.lean), [genjoin.py](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/lean/scripts/genjoin.py), [gen_m.py](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/lean/scripts/gen_m.py), [independent 5.42 verifier](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/results/phase5.42/verify.py) and [5.43 verifier](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/results/phase5.43/verify.py). I used the window and fallback interfaces and wrote separate small arithmetic checks. I did not run the project verifiers.
- **Read definitions and proof entries.** [Grid3_113Def](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/lean/MCycles/Grid3_113Def.lean), [Grid3_114Def](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/lean/MCycles/Grid3_114Def.lean), [NoRhin114](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/lean/MCycles/NoRhin114.lean), [Gelfond100](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/lean/MCycles/Gelfond100.lean), [toolchain](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/lean/lean-toolchain), [staging script](https://github.com/Polik9000/Collatz-conjecture/blob/94aaef673ed207e0387b21613e010cb4b2f70d7d/lean/ci/stage.sh). I inspected the [existing 114 audit log](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49115383035/job/151140255236), including the theorem's dependency list. No fresh build.

### 7.2. Marshall and the inherited Alick framework

- **Read.** [README](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/README.md), [METHOD](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/METHOD.md), [computed README](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/README.md), [later grid notes](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target13_m128/NOTES.md). Marshall credits Justin Alick's chain, bootstrap and Lean base. I used the pinned versions of those sources. The upstream [root import](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz.lean), [Gelfond entry](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/Gelfond/Main.lean) and [NoRhin](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/NoRhin.lean) show the circular import cited in §2.
- **Read relevant source and theorem signatures.** [TwoRiseCheck](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/TwoRiseCheck.lean), [TwoRiseCheck2](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/TwoRiseCheck2.lean), [TwoRiseCheck3](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/TwoRiseCheck3.lean), [ThreeRiseCheck](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/ThreeRiseCheck.lean), [MCycleSteps](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleSteps.lean), [MCycleSteps3](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleSteps3.lean), [MCycleChain](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleChain.lean), [MCycleChain3](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleChain3.lean), [MCycleChain3D](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleChain3D.lean) and [MCycleWalk](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleWalk.lean). These are the interfaces used in §§3–5.
- **Read parameters and proof structure.** [EffMeasure](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/EffMeasure.lean), [Gelfond/Params](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/Gelfond/Params.lean), [80-digit bounds](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/LogTwoThreeBounds80.lean) and [215-digit bounds](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/LogTwoThreeBounds215.lean). I checked the current tail formula and how the auxiliary exponential is used. I did not re-prove the transcendence core.
- **Read and extracted grid definitions.** [Grid103](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleGrid103.lean), [Grid108](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleGrid108.lean), [Grid109](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleGrid109.lean), [Grid110](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleGrid110.lean), [Grid111](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleGrid111.lean), [Grid3_111](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleGrid3_111.lean) and [gen111](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/research/scripts/lean127/gen111.py). The Lean two-rise table differs from some JSON values even at equal $N$.
- **Inspected generator, chain and log.** [grid7b](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target7b_push/grid7b.py), [run7b](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target7b_push/run7b.py), [b3join](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target7b_push/b3join.py), [chain3](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target7_threerise/chain3.py), [common](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target1a/chain/common.py), [chain](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target1a/chain/chain.py) and [final_runs.out](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target7b_push/final_runs.out). Shape counts are taken from the log.
- **Parsed data.** [grid_own](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target1a/chain/grid_own.json), [b2_extra](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target7_threerise/b2_extra.json), [grid3_p0](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target7_threerise/grid3_p0.json), [grid3_p1](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target7_threerise/grid3_p1.json), the [target7b_push tables](https://github.com/LeeMarshall1113/collatz-m-cycles/tree/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target7b_push) `b2_new_g0…g3` and `b3_new_g0…g1`, and [b2_new_g13](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target13_m128/b2_new_g13.json). I used the numerical bounds as data in conditional tests. I did not verify every witness or recompute any large maximum.

### 7.3. Current search and computational leads

- **Read selected sections, especially §5.1 and Lemma 5.1.** [u/freelan_lab, *No Collatz cycles with at most 166 local minima*, 22 Nov, v1](https://rstation.ai/problems/collatz/papers/206/v1). The source of using one inverse over a block with extra slack. The paper describes more ingredients for 166. I did not run the supplement or rely on that exclusion.
- **Inspected.** [visvirial change](https://github.com/visvirial/collatz-conjecture-lean/commit/58a0c4dc82d9ac865f3c862c6aed110401810077) and [Cycle40TwoAdic](https://github.com/visvirial/collatz-conjecture-lean/blob/f8da0034eed03690085894f827430633a28395be/Collatz/Cycle40TwoAdic.lean), including the claim relating 117 blocks to the odd count. No independent build.
- **Read abstract, repository claims and checker policy.** [Sadeghi, Ma and Pasumarthi, 6 Dec](https://hexagonmath.org/2612.00599v1), [Google Research README](https://github.com/google-research/google-research/blob/b53e741d3a3c95db4c4346e893f1094a3d7ad599/collatz_mcycles/README.md) and [axiom-check script](https://github.com/google-research/google-research/blob/b53e741d3a3c95db4c4346e893f1094a3d7ad599/collatz_mcycles/lean4/scripts/check_axioms.sh). The distinction between checker soundness and evaluation of concrete instances matters here. Also inspected the [Formal Conjectures commit message](https://github.com/google-deepmind/formal-conjectures/commit/22de7b419ee3f1c702c48dfdb851f696a3615c8f).
- **Read README-level claims only.** [Abd0r, 126](https://github.com/Abd0r/collatz-m-cycles-launch-gate/blob/ecdc2950075b7fd415601faf3f5713fe6462df6d/README.md), [Reichelt/Daley, 130](https://github.com/Chris-Reichelt/collatz-m130-k23-records/blob/805ba3ef5342cab52f725ab7944cf4a8d321fac4/README.md), [Reichelt extensions, 137](https://github.com/Chris-Reichelt/collatz-verified-extensions/blob/a6e392bf820b0eaafd8e65eba11bfb487ecb7028/README.md). These are computational leads. I did not find the requested kernel audit there.

### 7.4. Cycle and logarithm literature

- **Secondary evidence.** R. P. Steiner, *A theorem on the Syracuse problem* (1977 meeting, proceedings published 1978). I read the entry in [Lagarias's bibliography, item 147](https://websites.umich.edu/~lagarias/doc/3x%2B1bib.pdf) and the account in Simons–de Weger. I did not inspect the original proceedings. The result concerns one local minimum.
- **Abstract read.** [Shalom Eliahou, *The 3x+1 problem: new lower bounds on nontrivial cycle lengths* (1993)](https://www.sciencedirect.com/science/article/pii/0012365X9390052U). The 17,087,915 bound counts shortcut steps. The distinction from local minima is essential.
- **Read selected original passages.** [Simons and de Weger, *Theoretical and computational bounds for m-cycles of the 3n+1-problem* (2005)](https://doi.org/10.4064/aa117-1-3), [author PDF](https://deweger.net/papers/%5B35%5DSidW-3n%2B1-ActaArith%5B2005%5D.pdf). Introduction, Lemma 12 and bibliography. The original article excludes through 68. Later numerical revisions should be distinguished from that article.
- **Secondary evidence.** [G. Rhin, *Approximants de Padé et mesures effectives d'irrationalité* (1987), bibliographic entry 7](https://www.mathnet.ru/links/f704712c574c0a386fe7eab4ccb97f38/mzm_8686_refs_eng.htm). I checked the reference and the formulation used by Simons–de Weger. I did not read the original chapter, pp. 155–164.
- **Read relevant theorem and correction.** [Christian Hercher, JIS 26 (2023), article 23.3.5](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html) and [2026 corrigendum](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/corrigendum.pdf). The correction addresses the derivation in Theorem 21. The proposal uses the explicit two-exponent Lean inequality, without assuming the erroneous intermediate step.
- **Abstract and introductory material read, live range checked.** [David Bařina, *Improved verification limit for the convergence of the Collatz conjecture* (2025)](https://doi.org/10.1007/s11227-025-07337-0) and [project status](https://pcbarina.fit.vutbr.cz/). I did not reproduce the verification. The live page is dynamic. The theorem target stays at the published bound.
- **Background only.** [A. Baker, *Linear forms in the logarithms of algebraic numbers* (1966)](https://doi.org/10.1112/S0025579300003971), bibliographic record checked. [Laurent, Mignotte and Nesterenko (1995)](https://doi.org/10.1006/jnth.1995.1141), indexed abstract and reference in Simons–de Weger checked. [M. Waldschmidt's introduction to transcendence](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/IntroductionTranscendance.pdf), historical context for Gelfond read. I did not verify these original arguments in full. The numerical tail uses Marshall's explicit parameter proof.
- **Read statements and selected passages.** [Sadeghi, Ma and Pasumarthi, *Effective simultaneous Padé measures for 1, ln 2, ln 3*, 10 Dec, Theorem 1.2](https://hexagonmath.org/pdf/2612.01142v1) and [aiXiv 2612.00003, 1 Dec, all-height bounds](https://aixiv.online/abs/2612.00003), including the homogeneous inequality. Both used only for the comparison in §4c. Neither has been independently audited here.

### 7.5. Algorithms, reflection and resource limits

- **Read relevant passages.** [Nassimi and Sahni on Beneš routing](https://www.cise.ufl.edu/~sahni/papers/benesSetup.pdf), introduction. [J.-G. Dumas, Newton–Raphson inversion modulo prime powers](https://arxiv.org/pdf/1209.6626), Algorithm 2. The lane implementation and the proposed block schedule are my adaptations.
- **Read abstract or introductory sections.** [G. Gonthier, *Verifying the Four Colour Theorem*](https://nuprl-web.cs.cornell.edu/KB/show.php?ID=627), abstract. [Cruz-Filipe et al., *Efficient Certified RAT Verification*](https://arxiv.org/abs/1612.02353), abstract and introduction on hints, Coq and ACL2 checkers. [SAT Competition 2025, cake_lpr](https://satcompetition.github.io/2025/downloads/checkers/cakelpr.pdf), description of the HOL4/CakeML trust boundary. [Lean BVDecide API](https://lean-lang.org/doc/api/Lean/Elab/Tactic/BVDecide.html), native evaluation note. I did not benchmark these checkers.
- **Inspected implementation and official limits.** Lean [v4.35.0-rc3 kernel type checker](https://github.com/leanprover/lean4/blob/v4.35.0-rc3/src/kernel/type_checker.cpp) and [runtime integer operations](https://github.com/leanprover/lean4/blob/v4.35.0-rc3/src/runtime/mpz.cpp), relevant primitive reductions and size checks. GitHub [hosted runners](https://docs.github.com/en/actions/reference/runners/github-hosted-runners) and [Actions limits](https://docs.github.com/en/actions/reference/limits), public Linux specifications and job timeout. These may change before a future implementation.

