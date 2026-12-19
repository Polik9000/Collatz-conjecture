# Alternative approaches to the Collatz conjecture

**17 December 2026 · Research notes for review · No solution claimed**

The strongest result here is a uniform constraint on the parity word of any hypothetical nontrivial positive cycle. With the published length, verification and logarithmic-form inputs stated in [C1](CYCLES.md), **every nonzero rotation differs in at least 46 positions**. For a half-turn, when defined, the minimum is **86 positions**. The elementary argument uses two visits to the cycle minimum in a comparison of two traversals. It does not impose a coprimality or large-order condition on the rotation. High-distance words remain possible.

The other results concern the cost of periodic descriptions, the distribution of heights on one hypothetical escaping orbit, and an obstruction to short induction proofs. None forces first descent for every positive integer. No nontrivial positive cycle or escaping positive orbit has been exhibited.

## Scope and chronology

* Baseline on `main` was [3a95b0bc17deb45e6588c5090c756ea249f16805](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805), including Phase 5.47. Branch `astra/research-alternatives` adds only this directory.
* [Phase A](PHASE-A.md) contains ten initial proposals, saved locally before the first repository or literature lookup of this task. The [UTC record](PHASE-A.utc) is 2026-12-17 21:25:30 UTC and the [SHA-256](PHASE-A.sha256) begins `56289b40`. They are a process record without independent timestamp certification. The Git commit preserving those bytes was made after opening the repository. Earlier conversation context had already summarized some project history, especially fixed-prime waves and 2-adic measures. Proposal generation was therefore independent of new reading, with that explicit limitation.
* [Phase B](COMPARISON.md) records the historical and literature comparison, including the absent 5.2 report, the older 5.6–5.9 archive, abandoned routes and the distinction between project and literature novelty. No concurrent Astra review was read.
* The four Phase C notes contain proofs, external inputs, falsification attempts and finite checks. The statements are mathematical arguments submitted for review. No new claim is Lean-verified. Existing Lean artifacts were left untouched.

## Phase C at a glance

We use $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ for odd $x$. One parity bit describes the **input** of one shortcut step. Reaching the ordinary Collatz cycle is equivalent to reaching 1 here. A positive nonrepeating trajectory tends to infinity since every bounded set of positive integers is finite. A repeating trajectory is eventually periodic. A large but finite excursion establishes neither obstruction.

| Study | Precise outcome | Status and remaining issue |
| --- | --- | --- |
| [C1 · Rotations and gaps](CYCLES.md) | Every comparison of a primitive cycle with itself that avoids coincident states obeys (1). At fixed order $r$, the leading lower bound for Hamming distance is $r\log_{\log_2 3}n$ up to $O_r(\log\log n)$. For orders tending to infinity the distance divided by $\log n$ tends to infinity. | Elementary finite inequality. Numerical table uses published inputs. The growing-order conclusion also uses C2. The odd-clock extension bounds total absolute valuation differences. |
| [C2 · Periodic pieces](PIECES.md) | For boundedly many binary periodic pieces of periods $o(L)$, without anchor hits and with $\log(x+1)=O(L)$, the initial cleared distance after removing powers of three is at least $2^{L-o(L)}$. This leads to (5) for shifted windows on one orbit. | Uses the $S$-adic Subspace Theorem. Ineffective threshold. Arbitrary high-complexity trajectories remain. |
| [C3 · Height counts](HEIGHTS.md) | On an escaping orbit the lower limiting proportion of odd states below a height is at least $\ln2/\ln3$. If the proportion converges, the all-time height count is logarithmic, slowly varying above logarithmic, or regularly varying with an explicitly linked positive index. | The lower bound needs no parity limit. The classification requires one. The profile argument and its converse do not prove existence of that limit. |
| [C4 · Adaptive descent](POTENTIAL.md) | For every $V(x)=\log_2x+o(\log x)$, and $1<c<\log_2 3$, at least $X^{H_2(c/\log_2 3)-o(1)}$ starts up to $X$ have no strict rank drop by $c\log_2 x$. Smaller corrections allow an extra double-logarithmic obstruction. | Elementary negative result for a class of certificates. Does not preclude a longer search, other ranks or convergence. |

### How the arguments interact

C1 §§1–4 can be checked on their own. Its numerical inputs are the inequality of Lagarias based on Rhin, Bařina's external computation and Hercher's Corollary 29. C2 uses the small-minimum estimate from C1 only when applying its general result to cycles. C1 §5 then uses C2 for growing order. This order of proof avoids circularity. C3 and C4 are independent. In particular no positive-density predecessor theorem, probabilistic independence of Collatz bits, or conjectural bound on the height of a fixed orbit is used.

### Reproducibility

Python 3.12.16, standard library only. Run from the repository root with assertions enabled.

```sh
cd research/astra-review/03-alternatives
sha256sum -c PHASE-A.sha256
python3 verify.py
```

Use `python3 verify.py --write` in that directory only to regenerate [results.json](results.json). The ordinary verification compares a complete recomputation with the saved object and writes no result files. [cycles.py](cycles.py) covers C1 with exact fractions, [experiments.py](experiments.py) covers C2–C4, and [verify.py](verify.py) orchestrates both. The existing suite was also run from the root with `PYTHONPATH=src python3 -m unittest discover -s tests -v`. All 141 tests passed. This used a local copy of the pinned Python sources, tests and required fixtures, without rebuilding Lean or rerunning the large published computations.

| Finite check | Actual range and result |
| --- | --- |
| Arithmetic thresholds | Rational logarithm enclosures and strict rational comparisons for three length ranges, with separate half-turn checks |
| Rational cycles | 6,315 primitive positive words through length 12, 63,382 shifts, 4,326 half-turns, 24,675 valuation rotations, plus 806,784 gapped comparisons on lengths up to 6 |
| Moving anchors | 49,152 prefix transports, 32 anchor-hit words, 512 zero jumps and 255 one-piece extremizers |
| Height cuts | 98,304 finite cuts, 21,000 iterated odd counts and a separate control where the endpoint can be above the cutoff |
| Delayed drops | Three complete dyadic intervals, all 256 selected quartet words at length 16, and ten explicit congruence examples through $d=14$ |

The rational cycles exercise the mechanism even when the common denominator is large. The only integer words among them are the two rotations of the trivial cycle. The programs do not estimate the probability of divergence. Their finite successes do not verify the infinite proofs.

## Phase D. Decisions and questions for further work

**Recommend C1 first.** It has a clean quantitative prediction, an elementary central proof, and a comparison with an existing order-restricted theorem. It needs independent checking of the two-minima cut, small-length arithmetic, and transfer between clocks. A higher mismatch bound alone cannot exclude generic-looking cyclic words.

**Recommend C2 together with C1.** The leading cost in (3) and its use for shifts merit verification against the growing-dictionary literature. The fixed dimension is the obstacle. Avoid promoting a general complexity statement already available in stronger effective forms.

**Recommend C3 as a separate project.** Its value is an exact distinction between time sampling and ordering the states by size. Work on this direction only with an observable that can rule out a regime or detect failure of the parity limit. A regularity assumption alone cannot furnish a contradiction.

**Retain C4 as a test for proposed proofs.** Apply it before investing in adaptive local rank searches. Further searching the same budgets for these ranks is unlikely to advance convergence.

| Research question | Test for resolution |
| --- | --- |
| 1. Can the weighted odd-clock obstruction be made unweighted? | Find a fixed $K$ forcing $\sum_i\min(K,\lvert a_i-a_{i+h}\rvert)\to\infty$ uniformly in nonidentity odd rotations, or give a rigorous obstruction to that inference from the present inequalities. |
| 2. Can one make the growing-order theorem effective? | For each integer $C>0$, exhibit computable $R(C),N(C)$ forcing $s(h)>C\log_2 n$ for $n>N(C)$ and shift order above $R(C)$. |
| 3. Can the sharp cost survive increasing piece count? | Establish (3) for $k\le\log\log L$ and periods at most $\sqrt L$, or construct a sequence of positive windows with the same exclusions and a fixed exponential deficit. |
| 4. Can one control oscillations in height counts? | Under escape, prove $\limsup p(t)-\liminf p(t)=0$, or derive a strict, quantified gap from the integer dynamics that refutes this regularity approach. |
| 5. Can arithmetic exclude a positive index? | Exclude all $\delta\in(0,H_2(\ln2/\ln3)]$ in C3 by a further proved constraint on one orbit. A computation on unrelated initial integers would not meet this criterion. |
| 6. Is the lower obstruction for ranks stronger? | Exhibit $\epsilon>0$ and infinitely many strict-drop delays beyond $(\log_2 3+\epsilon)\log_2 x$ for every bounded correction, or prove an upper restriction on a specified construction. |
| 7. Is there a direct contradiction for cycles? | Combine the mismatch lower bound with a proved upper bound for at least one nonzero shift of every putative cycle. No such upper bound has been obtained here. |

## České shrnutí pro gymnázium

Představ si, že si při každém kroku zapisuješ jen jedničku pro liché číslo a nulu pro sudé. Po lichém kroku rovnou vydělíme dvěma, protože $3x+1$ je vždy sudé. Kdyby se čísla vracela pořád dokola, dostal bys kruhový řetězec nul a jedniček.

Polož přes sebe dvě kopie tohoto řetězce a jednu pootoč. Když se kopie po mnoho kroků shodují, rozdíl obou výchozích čísel musí být dělitelný velkou mocninou dvojky. Například deset shod za sebou vyžaduje rozdíl dělitelný 1 024. Dvě různá malá čísla takový rozdíl mít nemohou. Nový argument využívá místa, kde jedna nebo druhá kopie prochází nejmenším číslem cyklu.

S využitím dříve publikovaných mezí vychází pro každý jiný kladný cyklus než $1,2$ nejméně **46 rozdílů při jakémkoli nenulovém pootočení** v rámci jedné nejkratší periody. Při pootočení o polovinu sudé periody jich musí být aspoň **86**. To pořád dovoluje řetězce se spoustou rozdílů. Zbývá zjistit, zda by některé pootočení muselo mít naopak rozdílů málo.

U případné dráhy unikající do nekonečna jsem také zkoumal, kolik navštívených čísel se vejde pod zvolenou hranici. A ukázal jsem, proč některým pokusům o důkaz nestačí hledat pokles jen krátkou dobu. Dlouhé čekání na pokles se může objevit i u konečného úseku. **Collatzova domněnka zůstává otevřená.**
