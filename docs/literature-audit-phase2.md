# Literature and novelty audit: Phase 2

**Audit date:** 1 December 2026. An independent literature reviewer (a
separate agent) did the search; the primary author checked every claim used
below against the reviewer's notes.

**Scope:** focused, not exhaustive. Each item says how the source was
accessed:
- **read**: full text, statement located;
- **secondary**: quoted by another source;
- **not accessed**.

**Bottom line**
- The conditional generating function (Investigation A) **is already in the
  literature**, in a 2025 preprint.
- No source checked states the start bound `n < 2^j` (milestone 1)
  **explicitly for all `j`**. It is **implicit**, for large `j` with a
  non-explicit constant, in Lagarias (1985), Theorem E and its proof.
- No novelty is claimed for either result beyond what is stated below.

## 1. Conditional remainder sums and generating function

**Status: KNOWN (preprint; not peer reviewed).**

The source is S. Riche, *Partial sums of the 3x+1 accumulation term*,
Cambridge Open Engage working paper, 2025: v2 DOI
10.33774/coe-2025-f00x5-v2 and v3 DOI 10.33774/coe-2025-f00x5-v3. Read
(v2, full text).

- **Normalization.** Riche's `E(v_k)` equals our `R(v)`.
- **The sum identity.** Eq. (2.2) gives
  `sum_{q(v)=i} R(v) = sum_{p<i} C(k,p)(2^k - 3^p)`, which is exactly our
  Theorem A.1.
- **The generating function.** §2.2 gives the bivariate function
  `xy/((1-x-3xy)(1-2x-2xy))`. Taking its `x^k` coefficient and rescaling
  gives our `F_j`.
- **The unconditional mean** `j/4` is R–T Lemma 2.5.

**Sources checked that do not contain the identity:**
- Rozier–Terracol v5 (read in full). They write that "much work remains to
  be done to better specify the distribution of the remainder E with respect
  to the parameters j and q".
- Halbeisen–Hungerbühler 1997 (read).
- Lagarias 1990 (pp. 33–35, 44–49 read).
- Terras 1976 (read).
- Kontorovich–Lagarias (searched).
- Lagarias's annotated bibliographies and his 2021 overview (searched).

**Not accessed:** Wirsching, LNM 1681 (1998). It studies exactly these
affine maps and could contain an equivalent computation.

**Second moment.** No source found. The literature reviewer independently
derived the unconditional mean of `E_j^2`,
`[14*5^j - 4^j(3j+14)]/4^(j+1)`. It agrees exactly with our second-moment
generating function at `z = 1` for every `j <= 24`; a test is in
`tests/test_remainder_stats.py`.

**Verdict.** Theorem A.1 is a known identity. Theorem A.2 is a routine
extension, and we make no novelty claim for it.

**Side finding.** Halbeisen–Hungerbühler 1997, Lemma 4, already contains the
monotonicity of R–T Lemma 2.3 (`01 -> 10` decreases the remainder). R–T do
not cite it.

## 2. Start bound `n < 2^j` and at most one paradoxical start per word

**Status: implicit in the literature. No explicit, all-`j` statement was
found in the sources checked.**

- **Terras 1976** (read).
  - Prop. 1.7: `T^k n < n` iff `ρ_k/(1-λ_k) < n`. This is our Step 0.
  - Thm 1.9 (non-effective) and Thm 2.2, Cor. 2.3, Thm 2.10 give thresholds
    only for first coefficient crossings (`τ(n) = k`).
  - He never states `n < 2^k`.
- **Lagarias 1985**, Amer. Math. Monthly 92 (read, §2 of the CECM edition).
  - Theorem E: for an effectively computable `k_0`, all elements of the
    class `S(v)` of an admissible `v` with length `k >= k_0` have stopping
    time `k`, except possibly `n_0(v)`.
  - The proof bounds `ρ_k` and `ε_k` using only `C_k < 1`. So it shows, for
    `k >= k_0`, that `C_k(n) < 1` and `n >= 2^k` imply `T^k(n) < n`.
  - `k_0` is not computed.
- **Garner 1981**, Proc. AMS 82: not accessed (HTTP 403).
- **Rozier–Terracol** (read): `n < 2^j` is not stated.
- **Niu**, arXiv:2605.13886 v1 (read; withdrawn in v2). States the
  equivalence `paradoxical iff n <= R/(2^j-3^q)` but does not observe
  `R/(2^j-3^q) < 2^j`.

**Verdict.** Theorem 2.1 is an explicit version, valid for all `j`, of an
inequality implicit in Lagarias's proof of Theorem E. It follows in a few
lines from R–T Theorem 2.4 and Lemma B.1. We label it **PROVEN** and do
**not** claim it as a substantive new result.

The near-cycle criterion (Theorem 3.1) combines Theorem 2.1 with the
Böhm–Sontacchi cycle equation. No source states it in this form; it is an
elementary reformulation and is presented as such.

## 3. Diophantine inputs

- **Ellison**, *On a theorem of S. Sivasankaranarayana Pillai*, Sém. Théorie
  des Nombres de Bordeaux 1970–71. The scan header says exposé 12; Numdam
  and EuDML index it as exp. no. 10 (Numdam STNB_1970-1971____A10_0). Read.
  - Theorem 3: `|2^x - 3^y| > 2^x e^{-x/10}` for all positive `x, y` with
    `x ∉ {1,…,11,13,14,16,19,27}`.
  - R–T Lemma B.1 (`|2^j - 3^q| > 2.56^q/2` for `q > 12`) is derived from
    it. We use Lemma B.1 as published.
  - We check its inequality exactly on the contracting side for
    `13 <= q <= 3000`.
- **Rhin 1987**, Progr. Math. 71, pp. 155–164. Secondary: quoted as R–T
  Prop. 6.3 and applied by J. L. Simons, arXiv:2205.10582 ("p. 160").
  The statement is `|u0 + u1 log 2 + u2 log 3| >= H^{-13.3}` for
  `H = max(|u1|,|u2|) >= 2`. Used only in the conditional §6 of the report.
- **Laurent 2008**, Acta Arith. 133, Cor. 2. Secondary, quoted verbatim in
  Bennett–Patel–Siksek, arXiv:1603.08901, Prop. 5.1. It is a fully explicit
  but asymptotically weaker alternative to Rhin.

## 4. Bibliographic data verified

- **Rozier and Terracol**, Discrete Math. 349(10) (2026) 115167, DOI
  10.1016/j.disc.2026.115167. arXiv:2502.00948 v5 (17 May 2026). The Lean
  blueprint "Collatz Map Basics" numbers lemmas after an earlier arXiv
  version; we cite v5 numbering.
- **K. Knight**, *Collatz high cycles do not exist*, Discrete Math. 349(3)
  (2026) 114812, DOI 10.1016/j.disc.2025.114812. Not read.
- **D. Barina**, J. Supercomputing 81 (2025), article 810, DOI
  10.1007/s11227-025-07337-0, verification to `2^71`. Read. The abstract
  mentions four new path records while §6 lists five.
- **E. Roosendaal**, delay records (ericr.nl/wondrous). Accessed.
  - The list now ends at N = 46,645,791,847,966,786,687 (about 4.66e19).
  - We recomputed `d_Col(N) = 2480`, and 2456 for the record
    28,019,077,177,231,758,495 used by R–T (exact integer simulation,
    `results/phase2/delay_record_check.txt`).
  - Because 2480 < 2510 (R–T's lower bound `j0 + q0` on the `Col`-delay of
    any paradoxical start above `10^9`), R–T's Theorem 5.3 argument would
    extend their range from 2.8e19 to about 4.66e19. This holds **only if**
    the external record list is complete and correct up to N, which we have
    not verified. We record it as an observation, **not** a result.

## 5. Work citing Rozier–Terracol; conditional finiteness

- **No work found** weakens R–T's Conjecture 6.2 hypotheses
  (`d_T(n) <= α log n`, `M_T(n) <= n^β`).
- Works citing R–T:
  - Niu (withdrawn);
  - Fernández & Ibáñez, arXiv:2607.24844 (Christoffel words; overlaps
    Halbeisen–Hungerbühler Lemma 5);
  - Tavares, arXiv:2608.27617 (cites R–T only in its bibliography);
  - a Lean formalization blueprint.
- The m-cycle literature (Simons–de Weger 2005; Hercher 2023, cited by
  Barina) excludes cycles with a bounded number of odd runs. This is the
  analogue of the open route in §7 of `docs/phase2-report.md`. We did not
  read Hercher.

## References

1. O. Rozier, C. Terracol, *Paradoxical behavior in Collatz sequences*,
   Discrete Math. 349 (2026) 115167; arXiv:2502.00948v5.
2. S. Riche, *Partial sums of the 3x+1 accumulation term*, Cambridge Open
   Engage (2025), DOI 10.33774/coe-2025-f00x5-v3 (preprint).
3. R. Terras, *A stopping time problem on the positive integers*, Acta
   Arith. 30 (1976) 241–252.
4. J. C. Lagarias, *The 3x+1 problem and its generalizations*, Amer. Math.
   Monthly 92 (1985) 3–23.
5. L. Halbeisen, N. Hungerbühler, *Optimal bounds for the length of rational
   Collatz cycles*, Acta Arith. 78 (1997) 227–239.
6. J. C. Lagarias, *The set of rational cycles for the 3x+1 problem*, Acta
   Arith. 56 (1990) 33–53.
7. W. J. Ellison, *On a theorem of S. Sivasankaranarayana Pillai*, Sém.
   Théorie Nombres Bordeaux (1970–1971), Numdam STNB_1970-1971____A10_0.
8. G. Rhin, *Approximants de Padé et mesures effectives d'irrationalité*,
   Progr. Math. 71, Birkhäuser (1987) 155–164 (secondary).
9. M. Laurent, *Linear forms in two logarithms and interpolation
   determinants II*, Acta Arith. 133 (2008) 325–348 (secondary).
10. D. Barina, *Improved verification limit for the convergence of the
    Collatz conjecture*, J. Supercomput. 81 (2025) 810.
11. K. Knight, *Collatz high cycles do not exist*, Discrete Math. 349 (2026)
    114812.
12. J. L. Simons, arXiv:2205.10582.
13. Niu, arXiv:2605.13886 (withdrawn; author initials not recorded).
14. R. P. Steiner, *A theorem on the Syracuse problem*, Proc. 7th Manitoba
    Conference on Numerical Mathematics (1977) 553–559 (not accessed; standard
    citation for the non-existence of 1-cycles, used for the attribution of
    Prop. 4.1).
15. G. Wirsching, *The Dynamical System Generated by the 3n+1 Function*,
    LNM 1681, Springer (1998) (not accessed).
