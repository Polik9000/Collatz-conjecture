# Phase 5.41 — Audit of the public Lean proof "no Collatz m-cycles with m ≤ 101"

**Verdict for m ≤ 101 (justinalick/collatz-m-cycles-101-lean, commit `d18959450f9acb5c0fa8c54310bc799a636d7db4`): machine-checked modulo the stated hypotheses `hX` (Barina 2^71) and `RhinBound` (SW Lemma 12).**

**Update (machine replay, 2026-12-08).** The workflow [`.github/workflows/lean-audit-m101.yml`](../.github/workflows/lean-audit-m101.yml) builds the audited commit on a GitHub runner ([run 47998344896](https://github.com/Polik9000/Collatz-conjecture/actions/runs/47998344896)). Mathlib comes from its cache, and all 50 `Collatz` modules are compiled from source ("Build completed successfully (3561 jobs)"). The author's axiom audit reports "audited 1173 declarations: only propext, Classical.choice, Quot.sound". `scripts/Statement.lean` passes its `rfl` checks and prints `'main_statement' depends on axioms: [propext, Classical.choice, Quot.sound]`. Our own restatement [`results/phase5.41/lean/Replay.lean`](../results/phase5.41/lean/Replay.lean) writes the map, the odd-step count, the local-minimum count and both hypotheses with independently written definitions and derives the theorem from `Collatz.no_101_cycle_2_71`. It prints `'replay_main' depends on axioms: [propext, Classical.choice, Quot.sound]`. The trusted base is the Lean 4 kernel, including its GMP acceleration of `Nat` operations. No second, independent kernel checker (such as `lean4checker`) was run. The text below is the static audit written before the replay. Its findings stand, and the reservation "not checked by machine" is lifted for m ≤ 101. For m ≤ 111 (§6) it still applies.

* **We could not run the Lean build.** Installing the Lean toolchain manager (elan) was refused twice by this session's permission policy. The download itself worked. Lean, memory and the network were not the problem. Under the stop condition we did a static audit (points 2–5) by reading the code. Every statement below about the Lean code is a reading, not a kernel run. See [BLOCKED.md](../BLOCKED.md).
* **Static audit.** We found no `sorry`, `axiom`, `native_decide`/`Lean.ofReduceBool`, `@[implemented_by]`, `unsafe`, `extern` or `opaque` in `Collatz/`, `Collatz.lean` or `scripts/`. All computations are `decide +kernel`, which adds no axiom. The definitions of T, of an m-cycle (`numLocalMin`) and of the trivial cycle agree with Simons–de Weger and Hercher. The two hypotheses are no stronger than the published sources: `hX` asks for every n ≤ 2^71 to reach 1 (Barina: every n < 2^71; and 2^71 itself is a power of 2), and `RhinBound` is SW Lemma 12 with the same constants, restricted to cycles.
* **Independent check of the new step** (finite computation, exact arithmetic, `results/phase5.41/verify.py`). Our verifier excludes, with its own code, the only residual pair $(q_{43},p_{43}-q_{43})$ at m = 92 from Phase 5.40, and every residual pair $K=t\,q_{43}$ for m = 93…96. The two-rise bounds are recomputed by our own 2-adic algorithm. They agree with brute force for N ≤ 14 and with all 35 values of the Lean table `gridLo`. At m = 92 the chain of minima reaches only 0.105 K, where at least K is needed. Without the two-rise bound the same chain gives 1.557 K, which is the Phase 5.40 obstruction.
* **Not checked independently:** m = 97…101. These need the larger table `gridHi`, with N up to 23 446; our O(N²) algorithm recomputes only part of it (§5.5). The Farey walk between our ceiling U(m) and the Lean Rhin ceiling is also not checked. Our check uses the SW bound U(m) from Phase 5.40 instead of the Lean "stair".
* **m ≤ 111** (LeeMarshall1113/collatz-m-cycles, commit `4c5dfafd793e408578ef41d1608aee876587e40d`): static audit only, points 1–4 (§6). We found no error in what we read. Its headline theorem drops `RhinBound` and proves instead, in Lean, an effective Gelfond-type bound, $|p\log2-K\log3|>e^{-K/2^{80}}$ for $K\ge10^{100}$. That proof, about 2200 lines, was not read in detail. The repository's own axiom record predates this theorem, and its build is documented only in a commit message.

Labels follow CONTRIBUTING.md: **exact identity**, **finite computation**, **heuristic**. A fourth category is used for Lean: **machine-checked modulo stated hypotheses**. This phase can give that label to nothing, because the build did not run. The Lean claims are therefore labelled **claimed by the author, read by us**.

## 1. Build (task 1)

| Item | Value |
|---|---|
| Repository | `https://github.com/justinalick/collatz-m-cycles-101-lean` |
| Commit | `d18959450f9acb5c0fa8c54310bc799a636d7db4` (2026-09-28, the only commit) |
| `lean-toolchain` | `leanprover/lean4:v4.35.0-rc3` |
| Mathlib | `v4.35.0-rc3`, `lake-manifest.json` rev `c55e6e786f49471c72fbddbec5415808896aec1e` |
| `lakefile.toml` | one `require` (mathlib), one `lean_lib`; no custom build scripts, no `extern_lib`, no `moreLeanArgs` |
| Custom tactics or `elab` in `Collatz/` | none (one `elab` command in `scripts/AxiomAudit.lean`, read: it only calls `collectAxioms`) |
| Build | **not run**: installing elan was refused twice by the session's permission policy (install script; official release tarball) |

The repository's CI (`.github/workflows/lean.yml`) runs `lake build`, a grep for forbidden constructs, `scripts/AxiomAudit.lean` and `scripts/Statement.lean`. The README reports about 18 minutes per build on a GitHub runner. We did not see the results of those runs.

## 2. Axioms (task 2)

**`#print axioms`: no output of our own.** The author's `scripts/Statement.lean` prints `#print axioms main_statement`, where `main_statement` is proved by `no_101_cycle_2_71`. `scripts/AxiomAudit.lean` fails unless every declaration in the `Collatz` namespace depends only on `propext`, `Classical.choice` and `Quot.sound`. We read both scripts, and they do what they claim. They were not run.

Grep of the whole repository (`Collatz/`, `Collatz.lean`, `scripts/`) for `sorry`, `axiom`, `native_decide`, `ofReduceBool`, `implemented_by`, `unsafe`, `extern`, `opaque`, `macro`, `syntax`, `elab`:

* `Collatz/Checker.lean:9`: only a docstring that says `native_decide` is not used;
* `scripts/AxiomAudit.lean:8–9, 14`: the docstring and the audit command;
* nothing else.

The finite computations are `decide +kernel` on functions written with `Nat.rec` and `Nat` primitives (`TwoRiseCheck.lean`, `MCycle9x.lean`). The kernel evaluates them, and no axiom is added. The trusted base includes the kernel's GMP acceleration of `Nat` operations (`add`, `mul`, `div`, `mod`, `land`, `xor`, `shiftRight`, `pow`, …). That is standard in Lean 4, but it is a larger trusted base than a pure kernel.

## 3. Faithfulness of the statement (task 3)

```lean
theorem Collatz.no_101_cycle_2_71
    (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) (hR : RhinBound) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 102 ≤ numLocalMin x p
```

* **Map.** `T n = n/2` (n even), `(3n+1)/2` (n odd), on ℕ. This is SW's T and Hercher's C. (exact identity: read)
* **m.** `numLocalMin x p` counts the `i < p` for which `T^i x` is odd and `T^(i+p−1) x` (the cyclic predecessor) is even. In the T-dynamics an odd value rises and an even value falls, so these are exactly the local minima. Their number equals the number of blocks "odd run followed by even run", which is SW's definition of an m-cycle (SW §1.1–1.2, "m sequences, each consisting of an increasing subsequence of odd numbers, followed by a decreasing subsequence of even numbers"). Hercher counts the same way. (exact identity)
* **Zero, negative numbers, trivial cycle.** `0 < x` excludes 0. ℕ has no negative numbers, so the cycles −1, −5, −17 are outside the statement, as they should be. The only positive cycle through 1 or 2 is {1, 2}, and it is excluded by `x ≠ 1 ∧ x ≠ 2`. (exact identity)
* **p not minimal.** If p = j·p₀, the count is j·m₀ ≥ m₀, so the statement for every period p implies the statement for the least period. (exact identity)
* `scripts/Statement.lean` checks with `rfl` that the unfolded definitions equal those used in the theorem. We read it; it was not run.

**Assessment: faithful.**

## 4. Hypotheses compared with the sources (task 4)

| Hypothesis | Lean | Source | Assessment |
|---|---|---|---|
| `hX` | ∀ n, 0 < n ≤ 2^71 → ∃ k, T^k n = 1 | Barina, J. Supercomput. 81 (2025) 810, Sect. 6, Table 10: every n < 2^71 converges (map 3n+1, n/2; reaching 1 does not depend on the map, see 5.40 §2) | **Not stronger.** The only extra case is n = 2^71, which is a power of 2 and reaches 1 in 71 steps (exact identity). It is used only through "every element of a nontrivial cycle exceeds 2^71" (`cycle_gt_of_verified`). |
| `RhinBound` | for every positive cycle ≠ {1,2} with K = `oddCount T x p` ≥ 1: $e^{-13.3(0.46057+\log K)}<p\log2-K\log3$ | SW v1.44, **Lemma 12**: $\Lambda>e^{-13.3(0.46057+\log K)}$, proof: Rhin's Proposition p. 160 with $u_0=0$, $H=u_1=K+L$, $u_2=-K$, plus SW Lemma 8 | **Same constants (13.3 and 0.46057), same strict inequality, same Λ.** See the note below. |

*Why the constant 0.46057 is not too strong* (exact identity plus imported facts). $\log\delta=0.4605607\ldots<0.46057$. SW Lemma 8 gives $K+L<1.000001\,\delta K$, and $\log(1.000001\,\delta)=0.4605617\ldots<0.46057$. So Rhin's $\Lambda>H^{-13.3}$ with $H=K+L$ implies Lemma 12. SW Lemma 8 depends on $X_0$: it needs $(K+L)/K-\delta<10^{-6}\delta$. For a cycle with every element above $2^{71}$ we have $\Lambda=\sum_{\text{odd }x}\log(1+\tfrac1{3x})<K/(3\cdot2^{71})$, so $(K+L)/K-\delta<1/(3\cdot2^{71}\log2)<10^{-21}$. So `RhinBound`, which is restricted to cycles, follows from Rhin's proposition together with `hX`. It is not a stronger statement. The application to multiples of the period ($u_1=jH$, $u_2=-jK$) is covered, because Rhin's proposition does not require coprime coefficients.

*Not re-read:* Rhin's paper itself (Progr. Math. 71 (1987), p. 160). As in Phase 5.40, we import Rhin through SW's application of it. We read the text of SW Lemmas 8 and 12 in v1.44 (2010), pp. 9–11.

`RhinBound` enters only through the ceiling $K<K_{\rm ceil}(m)$: SW Lemma 7 (Theorem 21 with $m_2=m$) against Lemma 12 (`K_lt_of_rhin`, `K_lt_of_rhinOK`). The proof does not use SW Lemma 16 or SW's continued-fraction table.

## 5. The critical point: how m = 92 is closed (task 5)

### 5.1 What Phase 5.40 left open

With $X_0=2^{71}$, Hercher's bootstrap stops at $K\ge q_{43}$. For m = 92 the only pair below the SW ceiling is $(K,L)=(q_{43},p_{43}-q_{43})$. For m ≤ 98 only multiples $K=t\,q_{43}$ survive. The obstruction is the term $3/X_0$, the trivial bound for one minimum outside Hercher's window.

### 5.2 The new argument (described from the Lean code; each step re-derived by us)

Label the local minima $n_0,n_1,\dots,n_{m-1}$ in cyclic order, starting from the **least element** $n_0$ of the cycle, which is a local minimum (`exists_least_rotation`). Put $x_t=\log_2(n_t+1)$, let $k_t$ be the length of the odd run at $n_t$ and $\ell_t$ the length of the even run after it.

1. **Block identity** (exact identity; Hercher Lemma 8). $n+1=2^k a$ with a odd, and $3^k a=2^\ell n'+1$.
2. **One step** (exact identity). $n'+1\le(3^k a+1)/2$ and $2^k\le n+1$ give $n'+1\le(n+1)^\delta$, that is, $x_{t+1}\le\delta x_t$ (Hercher Lemma 20).
3. **Sum** (exact identity). $K=\sum_t k_t$ and $k_t\le x_t$, so $\sum_{t<m}x_t\ge K$.
4. **Two steps** (exact identity). Applying 1 twice gives $4\cdot2^{s}(n_{t+2}+1)\le3^{s}(n_t+4)$ with $s=k_t+k_{t+1}$. Hence
   $x_{t+2}\le x_t+(\delta-1)s-2+6/(n_t+1)$.
5. **Two-rise bound** (finite computation, new). For odd $n<2^N$, $k_t+k_{t+1}\le B(N)$, where $B(N)$ is only slightly larger than N. For example $B(74)=84$ and $B(799)=805$, while the trivial bound is about 2N. With 4 this gives $x_{t+2}\lesssim\delta x_t$: **over two steps the minima grow by the factor δ, not δ²**.
6. **Least element** (exact identity plus Hercher Theorem 21, re-derived). From $2^{K+L}=\prod_{\text{odd }x}(3+1/x)$: $\Lambda=\sum\log(1+\tfrac1{3x})<\sum_{\text{minima}}1/n_t$ (inside one rise the odd values grow at least like $(3/2)^j$). Among the cyclic windows of $m_2$ consecutive minima, take the one with the largest $\sum x$. Its sum is at least $m_2K/m$, and inside it $x$ grows at most by the factor δ per step. Then every window minimum has $x\ge v=m_2K/(mG(m_2))$, $G(j)=\sum_{d<j}\delta^d$. Moreover **at most one** of them has $x<\tau=m_2K/(m(1+G(m_2-1)))$: two such would give a window sum below $\tau(G(d_1)+G(d_2))\le\tau(1+G(m_2-1))$. The $m-m_2$ minima outside the window are $\ge n_0$. So
   $$\Lambda<\frac{m-m_2}{n_0}+\frac{1}{2^{N}-1}+\frac{m_2-1}{2^{M}-1},\qquad N\le v,\ M\le\tau .$$
   For the given shape (K, p), Λ is a known positive number, and this gives an **upper** bound $n_0<U_b$. Hercher uses the same inequality with $n_0\ge X_0$ to get a lower bound for K. Here it is used the other way round: the cycle must contain a **small** minimum.
7. **Chain** (finite computation). From $x_0\le\log_2U_b$ apply 2 and 4–5 to get upper bounds $y_t\ge x_t$. If $\sum_{t<m}y_t<K$, item 3 is contradicted, and the shape is excluded.

**Why this attacks exactly the 5.40 obstruction** (heuristic remark). The extremal profile of Phase 5.40 had one minimum at about $X_0$ and growth $x_{t+1}=\delta x_t$ along the whole cycle, with sum $3.06\cdot10^{20}>q_{43}$. Item 6 confirms that a minimum near $2^{74}$ must exist. Item 5 says that two consecutive rises from a number of N bits cannot both be long, so the growth δ per step is impossible on average. The two-rise bound is a statement about the 2-adic structure of $3^{-k}$, and the continued fraction of $\log_2 3$ plays no role in it. That is why it gives something that Hercher's method cannot.

### 5.3 Our own algorithm for B(N) (finite computation, exact)

Write $n+1=2^k a$, $a<2^A$ odd ($A=N-k$, or $A=1$ if $k=N$), and $n'+1=2^{k'}a'$. Then $3^k a\equiv1-2^\ell\pmod{2^{\ell+k'}}$, so $a\equiv\gamma=3^{-k}(1-2^\ell)$ modulo $2^{\ell+k'}$. The least solution is $<2^A$ exactly when the bits $A,\dots,\ell+k'-1$ of γ vanish. If z is the number of zero bits of γ from bit A upward, then
$$k+k'\le\max\bigl(N,\;k+A-\ell+z\bigr),$$
and only $\ell\le\max(A,s)$ needs to be tried, where s is the lowest set bit $\ge A$ of $3^{-k}$. The cost is about $N^2/2$ operations on integers of 2N bits. This is a different algorithm from the Lean checker (`TwoRiseCheck.lean` uses bit-parallel pattern search); the two share only the 2-adic reformulation.

### 5.4 Results (finite computation, `results/phase5.41/verify.py`, about 7 s)

* §1: items 1, 2 and 4 and the rise inequality of item 6, checked on every odd $n<2^{14}$ (2^11 for the fraction sum).
* §2: own $B(N)$ = brute-force maximum for $1\le N\le14$; own $B(N)$ = the Lean value for **all 35 entries of `gridLo`** (N = 72 … 799).
* §3, m = 92: the residual list of Phase 5.40 is exactly $[(q_{43},p_{43}-q_{43})]$. Item 6 with $m_2=90$, $N=117$, $M=185$ gives $n_0<U_b=2.2470\cdot10^{22}=2^{74.2504}$, the same parameters and value as the Lean certificate (`Collatz/MCycle92.lean`, `certs`). The chain from $x_0\le74.2656$ gives $\sum y_t\le0.1051\,K<K$, so **(q₄₃, p₄₃ − q₄₃) is excluded, and with it every 92-cycle** (given 5.40 Proposition 5.40.1 and the imported lemmas). Control run: without item 5, $\sum y_t=1.557\,K>K$.
* §4, m = 93…96: every residual pair $K=t\,q_{43}$ (t ≤ 2, 3, 4, 6) is excluded. The largest chain sums are 0.167, 0.265, 0.421 and 0.667 K.
* §4, m = 97: with `gridLo` alone the chain gives 1.66 K. This explains why the Lean proof uses the larger table `gridHi` from m = 97 on.

**Conclusion for task 5.** The new argument is mathematically sound in every step we re-derived. It is numerically confirmed by independent code for m = 92–96, so **m ≤ 96 holds as a finite computation under the imported lemmas, `hX` and the SW ceiling**. The imported lemmas are Hercher's Theorem 21 / Lemma 20 / Lemma 8 in the form above, the cycle identity, and Phase 5.40's list of surviving pairs. All our inequalities use rational interval arithmetic.

### 5.5 m = 97…101 (not checked independently)

These need `gridHi` up to N = 23 446, and our Python algorithm takes hours for that. Outside CI, `python3 results/phase5.41/verify.py --grid-hi 2400` recomputes the 73 `gridHi` entries with N ≤ 2400, and all of them agree (§9). The Lean kernel checks the rest (claimed by the author, read by us).

## 6. m ≤ 111 (task 6, static audit only)

| Item | Value |
|---|---|
| Repository | `https://github.com/LeeMarshall1113/collatz-m-cycles`, Zenodo 10.5281/zenodo.23748154 |
| Commit | `4c5dfafd793e408578ef41d1608aee876587e40d` (2026-11-07, 55 commits) |
| Toolchain, Mathlib | the same as for m ≤ 101 (`v4.35.0-rc3`) |
| Size | 1 912 Lean files; the README estimates 9–10 hours of build time and ≥ 16 GB RAM |
| Build | not run (same reason as §1) |

* **Base.** All 50 Lean files of the m ≤ 101 repository are **byte-identical** here (checked with `cmp`), and commit `d189594` is in the history. So §3 and §4 carry over unchanged.
* **Grep** (same patterns as §2): nothing except the same two docstrings. The `lean.yml` workflow is manual-only (`workflow_dispatch`).
* **Two main theorems.**
  1. `Collatz.no_111_cycle_2_71 (hX) (hR : RhinBound)`. The hypotheses are identical to §4. The new ingredients are a three-rise bound, larger two-rise grids and per-shape certificates.
  2. `Collatz.Gelfond.main_statement_111_barina_only (hX)`. **Rhin is replaced** as follows. (a) For $K\ge10^{100}$, `effMeasure100`: $|p\log2-K\log3|>e^{-K/2^{80}}$, proved in Lean by a Gelfond-type argument (`Collatz/Gelfond/`, about 2200 lines: Siegel, Schwarz, Hermite and extrapolation lemmas). (b) For $10^{36}\le K<10^{100}$, a Farey check (`MidRange.lean`) with a 215-digit enclosure of δ, which needs no transcendence input. (c) For $K<10^{36}$, Farey segments of consecutive convergents. If $a/b<\delta<c/d$ and $K<b+d$, then $p/K\ge c/d$, so $\Lambda\ge K\log2\,(c/d-\delta)$, which contradicts SW Lemma 7 (`EffMeasure.lean`, `ceilOK`). The bound in (a) is extremely weak, and any effective irrationality measure implies it (`effMeasure_of_rhinAll` shows this for Rhin's form). Its proof, however, is new, AI-written and unrefereed. We did not read the Gelfond part line by line.
* **Reservations.** (i) `AXIOM_AUDIT.txt` was recorded on 2026-10-24, *before* the Gelfond theorem (commits of 2026-11-05/06). The axioms of `main_statement_111_barina_only` are documented only in the message of commit `ed225a8` ("Clean build at bd80b94 … = [propext, Classical.choice, Quot.sound]"). (ii) `scripts/Statement.lean` does not contain the Barina-only theorem. (iii) The history shows a skeleton "13 sorries, not yet built" (`fecc883`), which was filled in later. The present tree has no `sorry`, but its build is attested only by the author.
* **Assessment:** valid with reservations, not machine-verified by us. Its correctness rests entirely on a Lean build that we could not reproduce.

## 7. Summary of what is established

| Claim | Category |
|---|---|
| Definitions of T, m-cycle and trivial cycle agree with SW/Hercher | exact identity (read) |
| `hX` is no stronger than Barina 2025; `RhinBound` = SW Lemma 12, implied by Rhin + `hX` | exact identity + imported |
| No `sorry`/axiom/`native_decide`/`implemented_by`/`unsafe` in either repository | static (grep and reading) |
| m ≤ 101 from `hX` + `RhinBound` | claimed by the author (Lean), read by us, **not machine-checked by us** |
| Two-rise values `gridLo` (35 values) | finite computation (own code) |
| m = 92 … 96: all residual pairs excluded by two-rise + chain | finite computation under imported lemmas |
| m = 97 … 101 | not checked independently |
| m ≤ 111 (Rhin or Gelfond) | claimed by the author (Lean), read by us |

## 8. Proposal for 5.42

1. **Machine replay** (the cheapest step that changes the verdict). In an environment where elan may be installed, run `lake build` and `lake env lean scripts/AxiomAudit.lean` at `d189594`. Additionally use an independent kernel checker (`lean4checker`, or `nanoda` as in dpalmqvist/kollatz). That turns "with reservations" into "machine-checked modulo `hX`, `RhinBound`". The m ≤ 111 build (about 10 hours) is a separate decision.
2. **A faster two-rise algorithm** for m = 97–101. The z-statistic of §5.3 depends only on the 2-adic digits of $3^{-k}$, so an O(N log N) scan per k is plausible. That would allow an independent recomputation of `gridHi` up to N = 23 446 and close m ≤ 101 independently of Lean.
3. **Write-up.** Phase 5.40 (the obstruction) and 5.41 (an independent confirmation of the way around it) together make a short audit note on "Hercher + Barina + two-rise ⇒ m ≤ 96".

## 9. Optional run of `--grid-hi`

`python3 results/phase5.41/verify.py --grid-hi 2400` (75 s, not in CI): all **73 entries of `gridHi` with N ≤ 2400 are recomputed, and every one equals the Lean value** (finite computation). The remaining 24 entries (N = 2619 … 23 446) were not recomputed. Our algorithm takes time of order N², so the largest entry would take several hours.
