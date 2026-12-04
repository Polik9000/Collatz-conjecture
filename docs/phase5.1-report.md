# Phase 5.1 — Continued fractions in the paradoxical census

## Research question and conventions

Does the continued fraction of $\alpha=\log_3 2$ restrict the odd-step ratios of all paradoxical sequences strongly enough to exclude further cases? Use the shortcut map $T(n)=n/2$ for even inputs and $T(n)=(3n+1)/2$ for odd inputs. In $j$ steps, $q$ counts the odd inputs, excluding the endpoint. A paradoxical sequence starts at $n>2$, has $3^q<2^j$, and ends at $T^j(n)\ge n$. Contraction puts $q/j$ strictly below $\alpha$.

## Finite observation and exact calculation

Rozier–Terracol's Table 1 groups the 593 sequences into seven pairs. Reducing the fractions leaves five distinct values. The continued fraction begins $[0;1,1,1,2,2,3,\ldots]$. Its successive convergents include $5/8$, $12/19$, and $41/65$.

| Length and odd count $(j,q)$ | Reduced $q/j$ | Relation to $\alpha$ |
|---|---|---|
| (8, 5) | 5/8 | Lower convergent |
| (27, 17) | 17/27 | Lower semiconvergent |
| (46, 29) | 29/46 | Lower semiconvergent |
| (54, 34) | 17/27 | Same ratio as (27, 17) |
| (65, 41) | 41/65 | Lower convergent |
| (73, 46) | 46/73 | Mediant of 17/27 and 29/46 |
| (92, 58) | 29/46 | Same ratio as (46, 29) |

Indeed $(5+12t)/(8+19t)$ gives $17/27$, $29/46$ and $41/65$ at $t=1,2,3$. Taking the mediant of the first two gives $(17+29)/(27+46)=46/73$. These identities classify the entries of the table. The project's [sequence records](../results/phase3/known_sequences_diagnostics.csv) retain the individual starts, lengths and odd counts.

## Prior art and scope

Olivier Rozier and Claude Terracol explicitly describe the convergent and semiconvergent pattern following Table 1. Their scan to $10^9$ found 593 sequences from 550 distinct starts, all at most 4614. Theorem 5.3 gives further finite exclusions using external computational records. Conjecture 6.1 asserts that no paradoxical sequence starts above 4614 and remains open. See *Paradoxical behavior in Collatz sequences*, Discrete Mathematics 349 (2026), 115167, v5 revised 17 May 2026. [arXiv record](https://arxiv.org/abs/2502.00948) · [v5 text](https://arxiv.org/html/2502.00948v5) · [journal DOI](https://doi.org/10.1016/j.disc.2026.115167)

Tong Niu's *Parity vectors and paradoxical sequences in the accelerated Collatz map* was submitted on 11 May 2026 and withdrawn in v2 on 20 May 2026. The withdrawal notice cites overlap with the earlier census and describes the mediant as a consequence of its data. Rozier–Terracol state the broader pattern explicitly; the particular mediant identity follows by the addition above. The withdrawal concerns duplication and leaves that finite calculation intact. [Niu, arXiv:2605.13886v2](https://arxiv.org/abs/2605.13886v2)

## Why the direction closed and what remains open

A necessary inequality does survive the investigation. For the harmonic mean $h$ of the odd inputs, Rozier–Terracol Corollary 4.3 gives $h\le 1/(2^{j/q}-3)$. With a fixed upper limit on the denominator of the reduced ratio, only finitely many positive ratios below $\alpha$ are possible, so the right side has a finite maximum on that set. As denominators increase, ratios can approach $\alpha$ from below and this argument loses its uniform bound. Nor does a bound on a reduced denominator bound the original length when $(j,q)$ has a common factor.

The missing step is a theorem constraining every future paradoxical ratio or excluding starts beyond the census. Finite membership in these continued-fraction classes establishes neither claim. Even a ratio classification would still need an argument controlling its possible realizations. Phase 5.1 therefore supplies no proof of Conjecture 6.1 or route to deciding Collatz.

**Final status: NO-GO — approach does not provide a new sufficient route.**
