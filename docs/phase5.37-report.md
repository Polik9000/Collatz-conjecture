# Phase 5.37 — Smaller-source mergers during an initial Syracuse climb

**Verdict. Collatz remains open.** There is an unconditional obstruction to a uniform merger certificate. Let the first L accelerated odd steps from n all have exponent one. If a smaller positive odd m first joins this segment at step i ≤ L after k steps from m, then

$$k-i>v_3(n) \qquad(3\mid n).$$

Here one can equally use any meeting at the segment and cancel common terminal edges. Consequently no fixed pair of bounds on observation time and excess incoming length works for all positive odd starts, even with arbitrary incoming exponents. The unrestricted target allows both clocks to grow. We also give a progression on which a two-change branch succeeds where the entire elementary family can fail throughout an arbitrarily long climb.

## 1. Scope and prior work

Base main 1b5945600b1b8b789ff472c20fd436708b4dd8f5 includes PR 40. [Phase 2](phase2-report.md) isolates the small canonical source of a paradoxical word and the near-divisibility of its affine remainder. [Phase 4](phase4-report.md) leaves the needed run bound open, and [5.3](phase5.3-report.md) shows that cutting the word does not independently sharpen the full congruence. Archived 5.6–5.9 (PR 8) and [5.10](phase5.10-report.md) distinguish long positive realizations from restrictions on a fixed origin. Here the arithmetic costs concern two positive sources of potentially different lengths. [5.36 §§1–3,6](phase5.36-report.md) estimates total inverse-branch gain under density inputs. Many leaves above n can contribute to one sum. We use no such input.

Use U on positive odds. If every odd n>1 meets an orbit from an odd m<n, strong induction proves all converge to 1 (which is fixed). Conversely under Collatz take m=1 at the hitting time. Removing factors of two proves equivalence with the usual conjecture. The least odd exception, whether escaping or eventually cyclic, would share no component with a smaller odd. Both zero clocks are allowed.

[Monks](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf) proves every infinite arithmetic progression meets every component of the positive shortcut map T. [Monks et al.](https://arxiv.org/abs/1204.3904) prove, for example, that every forward T-orbit hits 2 modulo 9, and every divergent orbit or nontrivial cycle hits 20 modulo 27. A common even state can be divided down to a common odd state. The size of an element hitting a progression has no required comparison with the initial n. For induction within a progression one must return to a smaller member in the chosen order.

## 2. A lower bound on the difference of the two clocks

On the climb write x_i(t)=(3/2)^i(t+1)-1, evaluated as a real affine function. It gives the actual U orbit through i at t=n. Each backward letter b acts by P_b(y)=(2^b y-1)/3. A compatible forward word with sums B_j has source (2^{B_k}y-R)/3^k, where R is the sum of 3^{k-1-j}2^{B_j} over 0≤j<k. Integrality at the leaf gives each reverse division by reduction modulo successive powers of three. A positive odd integral predecessor stays positive odd and replays its exact exponent.

Cancel shared terminal edges; this preserves k-i. With k≤i even reversing k ones leaves x_{i-k}(n)≥n, and every other reverse choice is at least as large by monotonicity on the positive baseline. Thus d=k-i>0. If i=0 and 3 divides n, no positive inverse edge exists. Otherwise the first reverse edge differs from the actual edge and has b>1.

Apply the same reverse word formally to x_i(t), and call the resulting leaf F(t). At t=0 the baseline obtained by undoing i ones successively is x_{i-1}(0),...,x_0(0)=0. All the baseline *inputs* are positive. The changed first edge strictly increases the result, and every following edge through step i preserves strict comparison by monotonicity. Hence the formal value after i reversals is positive. It is an integer: its difference between t=n and t=0 is 2^{S-i}n with S the sum of these i letters. The value at n is an actual integer. For j further reversals the difference becomes 2^{S_{i+j}-i}n/3^j, with S_r the reverse prefix total. If d≤v_3(n), all these differences are integers. Starting with a positive integer, an integral P_b output is again positive. Thus F(0)≥1.

On the other hand x_i(-1)=-1 and every P_b maps negatives to negatives. So F(-1)<0. Its affine slope F(0)-F(-1)>1 now gives F(n)>n, a contradiction. The evaluations at 0 and -1 are formal comparisons, not purported U-orbits of positive integers.

For any L,D≥1 impose n=-1 modulo 2^{L+1} and n=0 modulo 3^D by CRT. Every positive lift has at least L initial exponent-one steps and admits no merger on that segment with k-i≤D. This defeats any finite collection of fixed word pairs. One may even choose a lift below 2^{L+1}3^D. The source varies with L,D. Infinite divisibility by three and an infinite exponent-one prefix cannot hold at a positive integer.

**Additional cost at a fresh late site.** For i≥1 put E=sum(b-1) over the k inverse letters. A reverse edge multiplies y+1 by (2/3)(2^{b-1}y+1)/(y+1). For y≥1 the final fraction is at least (3/2)^{b-1}, by (2^a+1)/2≥(3/2)^a for integers a≥0 (induction). Comparing with x_i(n)+1 gives E<d whenever m<n. For the first i reversals shadow x_i(-1)=-1. Their formal outputs are negative integers: their differences from the true outputs are 2^{S_j-j}3^{i-j}(n+1)/2^{i-j}, which are integers since 2^{i+1} divides n+1. In magnitudes q the rule is (2^b q+1)/3. The first changed edge gives 3≤q_1≤2^{b-1} (integrality forces odd b≥3). Subsequent integral magnitudes stay odd and ≥3, since only q=1,b=1 can yield 1. Each such step grows by a factor at most 2^{b-1}(7/9). Therefore

$$3(9/7)^{i-1}\le 2^E\le 2^{d-1}.$$

This bounds the site index for *all* fresh branches of bounded lag, including at unit starts. It gives a finite exact cylinder enumeration for each lag cap. At a fresh i use i shadow steps from -1 to -q, then d reverse edges. The final leaf is (p(n+1)-Q)/3^d, p=2^{d+E}. Begin Q=q and update Q to 2^b Q+3^j at extra step j+1. For i=0 begin at Q=1. The unique compatible residue is n=Q/p-1 modulo 3^d. Test positivity and the strict size comparison on that progression. The verifier checks these formulas by forward iteration. With lag at most seven the enumeration gives 1,028 of 2,187 ternary residues at sufficiently large starts with a sufficiently long prescribed climb. The count takes a union across fresh sites; it is not a density for unrestricted trajectories.

## 3. Exact elementary coverage and a branch outside it

At a site x define z=4^h x+(4^h-1)/3. Then 3z+1=4^h(3x+1), hence U(z)=U(x). Write c=(4^h+2)/3, so z+1=4^h x+c. The complete elementary test is divisibility by 3^l and 2^l(z+1)<3^l(n+1). The inverse seed is 2^l(z+1)/3^l-1. The even positive quotient (z+1)/3^l makes this a positive odd integer, including l=0; undoing each letter gives exactly exponent one. At x=n this removes precisely the union of the single classes n=-c/4^h modulo 3^l restricted as follows. Put A=2^l4^h-3^l. For A<0 all positive odd lifts work since c≤4^h. For A>0 keep n≤floor((3^l-2^l c-1)/A). Equality A=0 is the empty reduction h=l=0. This includes the smaller parent (2n-1)/3 for n=2 mod 3. Direct descent is tested separately. The supplied h=1,l=4 gives U(324t+283)=486t+425=U^5(256t+223); substitution yields four ones then a three, including 223,335,503,755,1133,425.

Here is a survivor calculation uniform over the length L of a prescribed climb. On that climb z+1=4^h(3/2)^i(n+1)-2(4^h-1)/3. For h≥1 this is at least (2/3)4^h(3/2)^i(n+1). Reduction forces l≥i+3h since 4>(3/2)^3. If i>v_3(h), the valuation of z+1 is exactly v_3(h), impossible. Indeed v_3((4^h-1)/3)=v_3(h), by factoring powers of three (or LTE). Otherwise integrality with l≥i+3h imposes a single class on n modulo 3^{3h} after division by 3^i. For h=0, undoing at most i steps returns at best to n when 3 does not divide n+1. At i=0 and h=0,l=0 there is equality.

Consider n=1731 modulo 2187 on the binary climb cylinder, L≥7. For h=1 only i=0 can work and 4n+2 is a unit. For h=2 only i=0 can work and v_3(16n+6)=6 throughout the class. But (16n+6)/(n+1)>(3/2)^6 for n≥1731. For h≥3 the fraction of this CRT class lost, in upper natural density relative to the class, is at most

$$2187\sum_{h\ge3}(1+v_3(h))27^{-h}\le2187\sum_{h\ge3} h27^{-h}<0.36.$$

To justify the infinite union at finite X, m+1≥(z+1)^{log_3 2} since 3^l≤z+1. Thus n≤X implies h=O(log X). Each congruence costs its density times the number of inputs plus O(1), with O(log X log log X) such pairs, for fixed L and binary modulus. This proves a lower relative density exceeding 0.64 of inputs escaping every elementary test at x_0,...,x_L. Direct comparisons x_i<n fail throughout that climb.

Yet every n=2916t+1731, t≥0, merges at U(n)=4374t+2597 with m=2048t+1215<n by the forward word (1,1,1,1,1,2,3). Substitution or the remainder formula gives the identity; at t=0 the smaller path is 1215,1823,2735,4103,6155,9233,6925,2597. Translating m by 2048 preserves all seven exponents (total ten) and translates the endpoint by 2048·3^7/2^{10}=4374. All the CRT inputs above lie in this progression since n=3 modulo 4 and 1731 modulo 729. Arbitrarily long prescribed climbs show this side branch can save a start with no direct descent within the same horizon. In contrast the larger source in [5.35 §4](phase5.35-report.md) starts with exponent five for k>0, and with (1,3) for k=0, reaching (9n+5)/16<n. Those examples already have direct descent.

## 4. Refining a surviving class at the first exit

Write n+1=2^s u with odd u and s≥2. The first s-1 exponents are one. At the next step the new odd site is y=(3^s u-1)/2^b with b=v_2(3^s u-1)≥1; the actual step exponent is b+1. Thus the exact direct reduction test at this exit is 3^s u-1<2^b(2^s u-1). If b is even then y=2 modulo 3 and the immediate inverse gives the additional test 2y-1<3n. Each test compares with the original start.

Both outcomes occur among starts with arbitrarily high prescribed ternary divisibility. Require u=2^{-s} modulo 3^D. To force a direct drop, also impose 3^s u=1+2^b modulo 2^{b+1} with b large enough that 2^b(2^s-1)>3^s. For the other outcome impose 3^s u=-1 modulo 2^{H+2} for any H≥1. CRT gives infinitely many positive odd u in each case. The latter choice has b=1, y=(3^s u-1)/2>n, and y=1 modulo 3. Since 2^{H+1} divides y+1, the exit is followed by at least H more rising steps. This refutes the proposed repair of always descending at the first exit or immediately restarting with a smaller start. Other incoming words at the exit are still available.

## 5. Remaining inference

The divisible-by-three cylinders rule out a uniform lag, including after any prescribed finite number of climb sites. Each actual initial climb ends because v_2(n+1) is finite. At its end there is no proved transition to a smaller source or to another unresolved state of strictly smaller rank. A later merger or one of unbounded lag is entirely compatible with the theorem. The nested binary classes of a fixed positive start eventually keep that start as their least representative; at 1 the orbit is fixed. Neither vanishing cylinder density nor mutual recursion between unresolved classes supplies a rank. The negative limit -1 of the example climbs is no positive counterexample.

[Replayable verifier](../results/phase5.37/verify.py). Run with Python 3 and assertions enabled. All theorems here are unconditional; only the displayed finite census uses enumeration.
