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
3. **Reimplement the paper's necessary conditions.** Initial step completed: added exact rational remainder calculation, Theorem 2.4 lower/upper bounds, and tests for the adjacent 01-to-10 remainder inequality. Exhaustive checks cover every binary word through length 12 (8,191 words). Next, implement the full parity-vector partial order and the restrictions in Sections 4–5.
4. **Reproduce the paper's large-range verification architecture.** Identify precisely which external stopping-time and maximum-excursion records are used, which range is computationally covered, and which inequalities are proved. Do not describe the paper's 2.8e19 verification as our own.
5. **Study the remaining infinite tail.** The paper's heuristic is that no paradoxical prefix starts above 4,614. A proof of this finiteness/absence would prove Collatz. The research question is whether the remainder bounds and Diophantine approximation estimates can be strengthened into a uniform theorem for all larger starts.
6. **Independent proof review.** Every proposed inequality must be reduced to a standalone lemma with explicit hypotheses, then checked symbolically and by exact computation. Finite tests support a proof; they do not replace it.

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

## Stop conditions and honesty rules

- A finite scan, however large, cannot prove that no larger paradoxical prefix exists.
- A negative mean drift in a 2-adic model is not a deterministic proof for every positive integer.
- A proof of Terras's coefficient stopping time conjecture is not automatically a proof that all paradoxical prefixes are finite.
- A proof that paradoxical prefixes are finite would, by Rozier–Terracol, prove Collatz.
- Any purported Collatz proof must be a complete argument for all positive integers, with every lemma and dependency stated. If a counterexample is found, verify it by exact arithmetic and provide the full trajectory or cycle certificate.
