# Phase 5.39 — Depth and window growing with p

**Verdict: Outcome C, no-go. Collatz remains open.** Neither divergence nor nontrivial cycles are excluded.

Phase 5.38 refuted every fixed (depth D, window J) rule. This phase asks whether a rule whose depth or window grows like $c\log p$ can close the induction. There are three results.

1. **Theorem C** (exact). This is a quantified and optimized Theorem B. For all $D\ge1$ and $J\ge1$, the least start of an explicit CRT family is a (D,J)-survivor $p_C(D,J)$ with
$$\ln p_C(D,J)\ \le\ D\ln 6+J(2+\lambda)\ln 2+O(1),\qquad \lambda=\frac{\log(4/3)}{\log(3/2)}=0.7095\ldots$$
So every rule with $D(p)\le c_D\ln p$ and $J(p)\le c_J\ln p$, where $1.792\,c_D+1.878\,c_J<1$, has infinitely many counterexamples. No method that certifies the start of the window by Theorem A can go beyond $c_D=1/\ln3$.
2. **Proposition D** (finite computation, exact). Depth is not the bottleneck. For every $J\le 68$ there is a $p$ such that no member of P below p meets the first J returns of p at **any** depth. A rule with window $J(p)\le c\ln p$ therefore fails at some p for every $c<3.778$ ($=69/\ln 85387433$, see §5), whatever its depth.
3. **Proposition E** (exact equivalence). Rules with unbounded depth close the induction exactly when the true P-order delay $J_\infty(p)$ is finite for every p. This holds if and only if Collatz is true. A bound $J(p)=O(\log p)$ that suffices for every p is a logarithmic stopping-time statement, so it is stronger than Collatz.

Together these answer the question. Survivors with $D\ge c\log p$ exist for every c at the windows we can certify (Proposition D), and explicit infinite families exist in the region above (Theorem C). No positive statement for one fixed p was proved. Proposition E shows that, for this type of rule, such a statement is the conjecture itself.

## 1. Base and scope

Base: main `77295aaadce2eb8628354dffd8f26ae1983f2f7a`, the merge of PR #42. Read: [5.38](phase5.38-report.md) §§2–7 (including the remark on r = 0), [5.37](phase5.37-report.md), [5.15 §1](phase5.15-report.md), [5.35 §§1,3](phase5.35-report.md), and the [roadmap](research-roadmap.md). The proofs use exact integer arithmetic throughout. Sources are in the [literature audit](phase5.39-literature-audit.md).

Notation follows 5.38. Here $U(x)=(3x+1)/2^{a(x)}$, P is the set of odd m with $a(m)\in\{2,3\}$, $\kappa(w)=2^{\alpha(w)}w=3m+1$ for the unique $m\in P$ with $U(m)=w$, and $y=U(p)$. The return states are $\rho_j=U^{T_j}(y)$, and $j^*(p)=\min\{j:F^j(p)<p\}$.

**Windows and entries.** The window is $W_J(p)=\{U^s(y):0\le s\le T_J\}$. An entry of depth $r\ge0$ is a member $m\in P$ with $m<p$ and $U^r(m)\in W_J(p)$. Depth $r=0$ is included: it means a window state that is itself a member of P below p. Each state carries the label $\min\{J:s\le T_J\}$. That label is j at $\rho_j$ and $j+1$ inside segment j. $J_D(p)$ is the least label carrying an entry of depth $\le D$, and $J_\infty(p)$ is the same with no depth limit (the **true P-order delay**). A **(D,J)-survivor** is a $p>1$ with $J_D(p)>J$. This is the 5.38 survivor notion with r = 0 stated explicitly. Let $p^*(D,J)$ be the least (D,J)-survivor.

Clearly $J_D$ is nonincreasing in D, so $p^*(D,J)$ is nondecreasing in D and J, and $p^*(D,J)\le p^*(\infty,J)$.

## 2. Depth one is the return map (exact identity)

**Lemma E1.** Let w be odd. If $3\mid w$, no odd m has $U(m)=w$. Otherwise the only $m\in P$ with $U(m)=w$ is $m=(\kappa(w)-1)/3$. Consequently, the first label that carries an entry of depth exactly 1 is $j^*(p)$, and
$$J_1(p)=\min\bigl(j^*(p),\,J_0(p)\bigr).$$

*Proof.* $U(m)=w$ means $3m+1=2^bw$ with $b=a(m)$. If $3\mid w$ this is impossible modulo 3. Membership in P forces $b\in\{2,3\}$, and since $2^2\equiv1$ and $2^3\equiv2\pmod 3$, exactly one of them makes $(2^bw-1)/3$ an integer. It is the one with $2^b w=\kappa(w)$.

Now take the states of the window in turn. At $y$ the depth-1 entry is p itself. At a climb site $x_i$ with $i\ge1$ we have $x_i\equiv2\pmod3$, so the entry is $(8x_i-1)/3>(4y-1)/3=p$. At $\rho_j$ the entry is the unique member of P mapping to $\rho_j$, which is $F^j(p)$ (5.38 §3). It lies below p exactly when $j\ge j^*$. The remaining states are the interior climb sites and peaks of later segments. Such a state $x$ in segment j (label $j+1$) satisfies $x+1\ge\tfrac32(\rho_j+1)$ and $x\equiv2\pmod3$, so its depth-1 entry is $(8x-1)/3\ge4\rho_j+1>(8\rho_j-1)/3\ge F^j(p)$. If that entry lies below p, then already $F^j(p)<p$, so $j^*\le j<j+1$, and these states never give an earlier label. ∎

The r = 0 term matters. For example, p = 17 has y = 13 in P, so $J_0(17)=0<j^*(17)=1$. This is the same edge case that broke 5.38 Theorem A, and the verifier checks it on every start rather than filtering it out. A rule of depth 1 is therefore the F route together with entries of the form "a window state lies in P below p".

## 3. Theorem C: the optimized CRT family (task 1, upper estimate)

For a U-exponent word $W=b_1\cdots b_n$, write $S_s=b_1+\dots+b_s$ and $G_s=3^s/2^{S_s}$. Let ℓ be the number of leading 1s.

**Theorem C.** Let $D\ge1$ (so that $p=(4y-1)/3$ is an integer). Let W have $b_{\ell+1}\ge2$ and $b_n\ge2$, with J letters $\ge2$, and suppose
$$G_s\ \ge\ \tfrac43\,(3/2)^D\qquad\text{for every }\ell<s\le n. \tag{G}$$
Then every $y>1$ with U-word W and $y\equiv1\pmod{3^D}$ gives a (D,J)-survivor $p=(4y-1)/3$. These y form one residue class modulo $2^{S_n+1}3^D$, so
$$p_C\ <\ \tfrac43\,2^{S_n+1}3^D .$$

*Proof.* The class of y is the one built in 5.38 §5 (`realize`). The reverse divisions are integral (5.35 §1), and the lifts differ by $2^{S+1}3^D$. Since $\ell\ge D+2$ (forced by (G) at $s=\ell+1$, as $G_{\ell+1}\le(3/2)^\ell\cdot\frac34$), the climb from y has length exactly ℓ. Window $W_J$ is the set of states $s\le n$.

*Depth $r\ge1$ at climb sites.* Here the lag is $r-i\le r\le D\le v_3(y-1)$, so 5.38 Theorem A gives $m>p$.

*Depth $r\ge1$ at a later state $w=U^s(y)$, $s>\ell$.* From $R_s\ge3^s-2^s$ and $2^{S_s}\ge2^s$ we get $w+1\ge G_s(y+1)$. Since $P_b(v)+1\ge\frac23(v+1)$, we get $m+1\ge(2/3)^D G_s(y+1)\ge\frac43(y+1)>p+1$.

*Depth $r=0$.* The state y and the sites $x_i$ with $i<\ell$ have $a=1$, so they are not in P. The peak satisfies $x_\ell=(3/2)^\ell(y+1)-1\ge\frac{3y+1}2>p$. Every later state is at least $G_s(y+1)-1>p$.

*Returns.* $3F^j(p)+1=\kappa(\rho_j)\ge4\rho_j$ and $\rho_j+1\ge G_{T_j}(y+1)\ge2(y+1)$ (as $D\ge1$), so $F^j(p)>p$. Lemma E1 then excludes depth-1 entries at return states as well. ∎

**Optimal words.** Let $a(D,J)$ be the least $a$ with $3^{a+J+1}2^D\ge2^{a+2J+2}3^D$. Then $W=1^{a}2^{J}$ satisfies (G), and it minimizes $S_n$ among all words satisfying (G) with J letters $\ge2$. Indeed, $G_n\le3^n/2^{n+J}=(3/2)^{a'}(3/4)^J$, where $a'$ is the number of 1s. Hence $a'\ge a(D,J)$ and $S_n\ge a'+2J$. The bound is attained: $G$ decreases along the final block of 2s, so the binding prefix is the last one. The defining inequality reads $(3/2)^{a-D}(3/4)^{J+1}\ge1$, so $a(D,J)=\lceil D+(J+1)\lambda\rceil$ (λ is irrational). Therefore
$$\ln p_C(D,J)\le\bigl(D+2J+(J+1)\lambda+2\bigr)\ln2+D\ln3+\ln\tfrac43 .$$
The 5.38 word $1^{\ell}2(12)^{J-1}$ satisfies (G) as well. It costs 3 bits per return instead of $2+\lambda=2.71$.

**Corollary C1 (rules with logarithmic depth and window).** Fix $c_D,c_J\ge0$ with $c_D\ln6+c_J(2+\lambda)\ln2<1$. Then there are infinitely many p that are $(\lceil c_D\ln p\rceil,\lceil c_J\ln p\rceil)$-survivors.

*Proof.* Take $J=\lfloor\theta D\rfloor$ with $\theta=c_J/c_D$, and let $D\to\infty$; when $c_D=0$, fix D = 1 and let $J\to\infty$. Then $\ln p_C\le D(\ln6+\theta(2+\lambda)\ln2)+O(1)$, and both $c_D\ln p_C\le D$ and $c_J\ln p_C\le J$ hold eventually. ∎

Along the ray $J=D/2$ the verifier finds $D/\ln p\to0.365$ and $J/\ln p\to0.183$ at D = 80. This point is on the boundary $1.792\cdot0.365+1.878\cdot0.183\approx1.00$.

**Ceiling of the method (exact).** Any certificate that clears the depth-D entries at y through Theorem A needs $3^D\mid y-1$, so $D<\ln p/\ln3$. The family above pays $3^D$ for y and $2^{D}$ for the climb that protects the later states, which gives the slope $1/\ln6$. Making $\rho_1\equiv1\pmod{3^D}$ instead of climbing (attempt 2 in §6) costs $3^D$ again. The climb is not slack in this family: $\rho_1\equiv z(1)\equiv-\tfrac12\pmod{3^{\ell+1}}$, and $P_2(-\tfrac12)=-1$ is the fixed point of $P_1$. So the cheapest inverse path at $\rho_1$ is the climb itself, and only its height protects the state.

## 4. Depth-free survivors and the equivalence (task 2)

**Proposition D** (finite computation, exact). For each $J\le68$, the value $p^*(\infty,J)$ exists and is the entry of the census below. Examples: $p^*(\infty,J)=9$ for $J\le2$, $=41$ for $3\le J\le14$, $60073$ at J = 20, $360361$ at J = 30, $1501353$ at J = 40, and $85387433$ at J = 68. Such a p is a (D,J)-survivor for **every** D. Hence for each of these J, no depth function D(p) rescues a rule with $J(p)\le J$ at that p.

Each certificate is a complete check. Every member of P below p is followed to 1, and none meets the window. The census does this with shared tails (§5). For $J\le14$ the verifier repeats the check by plain forward iteration of every smaller member of P.

For logarithmic windows the relevant quantity is the record ratio. $J_\infty(85387433)=69$ refutes every rule with $J(p)\le c\ln p$ and $c<69/\ln 85387433=3.778$. Smaller records refute larger c only at small p: $J_\infty(41)=15$ gives $c<4.04$.

**Proposition E** (exact). The following are equivalent:
(i) every positive integer reaches 1;
(ii) $J_\infty(p)<\infty$ for every $p\in P$, $p>1$;
(iii) $p^*(\infty,J)\to\infty$ as $J\to\infty$.
For a constant $C>0$, the inequality $\ln p^*(\infty,J)\ge J/C$ for all J is equivalent to $J_\infty(p)\le C\ln p+1$ for all $p>1$ in P.

*Proof.* (i)⇒(ii): if p reaches 1, then $F^j(p)=1<p$ for some j, so $J_\infty\le j^*<\infty$. (ii)⇒(iii): below any bound there are finitely many p, each with a finite delay. (iii)⇒(i): suppose some orbit does not reach 1. By 5.38 §2 some member of P does not reach 1. Let $p_0$ be the least such. Every smaller member of P converges, so none lies in the component of $p_0$. Then $J_\infty(p_0)=\infty$, and $p^*(\infty,J)\le p_0$ for all J. For the quantitative form, $J_\infty(p)\ge J+1$ is equivalent to "p is an $(\infty,J)$-survivor". ∎

So for an unconditional proof, letting D grow does not help. A rule with unbounded window is the conjecture itself, and a logarithmic window is a stopping-time bound of Lagarias–Weiss type for the delay that allows merging. That statement is open even under heuristics (§5).

## 5. Census of the true P-order delay (task 3, heuristic)

**Algorithm (exact).** Members of P are processed in increasing order. A map `best[v]` holds the least depth $r\ge0$ from an already processed member to the value v. Each orbit is walked until it reaches a known value, and improvements are propagated forward. The invariant $\text{best}[U(v)]\le\text{best}[v]+1$ makes this exact. The window of p is scanned *before* p is inserted, so every value read refers to members strictly below p. On every start the run checks Lemma E1 ($J_1=\min(j^*,J_0)$) and Theorem A at site 0 (an entry at y of depth $\ge1$ has depth $>v_3(y-1)$). For $p<1500$ it compares every quantity with brute force.

| limit X | ln X | max $j^*$ (F only) | max $J_\infty$ (any depth) | first entry at that record: depth | deepest first entry |
|---|---|---|---|---|---|
| $10^5$ | 11.5 | 31 (60169) | 30 (60169) | 0 | 51 |
| $10^6$ | 13.8 | 41 (889833) | 39 (939497) | 6 | 86 |
| $10^7$ | 16.1 | 52 (8842233) | 52 (8842233) | 1 | 127 |
| $10^8$ | 18.4 | 71 (85387433) | 69 (85387433) | 2 | 181 |

Records of $J_\infty$ (p, delay, depth of the first entry): (9,3,0), (41,15,1), (937,18,0), (10617,20,1), (60073,27,6), (60169,30,0), (360361,37,3), (939497,39,6), (1501353,44,0), (1859241,51,1), (8842233,52,1), (12374185,57,0), (17895561,58,1), (19171705,62,1), (85387433,69,2). The F records below $10^8$ are the 5.38 list extended by 45, 51, 52, 57, 58, 62, 63, 71 (at 1117065, 1859241, 8842233, 12374185, 17895561, 19171705, 61807593, 85387433).

| depth bound D | max $J_D$ below $10^8$ | $p^*(D,J)$ for J = 10, 20, 30, 40 |
|---|---|---|
| 1 | 70 | 41, 13449, 360361, 889833 |
| 2, 4 | 69 | 41, 13449, 360361, 889833 |
| 8, 16, ∞ | 69 | 41, 60073, 360361, 1501353 |

At site 0, among the 12 499 999 starts $p\equiv1\pmod8$ below $10^8$: 1 760 316 have an entry at y of positive depth (all with lag $>v_3(y-1)$); 4 687 499 have $y\in P$ (r = 0); the remaining 6 052 184 (48%) have **no** member of P below p entering y at any depth.

*Heuristic reading (not a proof).* The record ratio $J_\infty/\ln p$ rises slowly, from 2.7 to 3.8 over these decades. That is consistent with a bounded limsup of the kind the Lagarias–Weiss branching model predicts for stopping times, but nothing here bounds it. In the worst cases depth almost never helps. Beyond D = 1 the record window shrinks by at most two returns, and from D = 8 on nothing changes. Deep first entries (depth up to 181) occur at starts with short windows, not at records. A naive count makes the 48% plausible. Words of length r with $2^S<\frac43 3^r$ number about $2^{1.505r}$, against $3^r=2^{1.585r}$ residues. So the expected number of small entries at one state is a convergent sum, and a positive fraction of states have none. Whatever closes the induction has to come from the window: from the descent of the orbit itself, not from side branches.

## 6. Attempts at a positive statement (task 2) and where each stopped

1. **Converse of Theorem A:** "if $v_3(y-1)=d$, then some member of P below p enters y at depth $d+O(1)$". This fails outright. For 48% of $p\equiv1\pmod8$ below $10^8$, no member of P below p enters y at any depth.
2. **Shorter climb through ternary protection of $\rho_1$.** The class of $\rho_1$ is forced, $\rho_1\equiv-\frac12\pmod{3^{\ell+1}}$ (§3), and it is the most vulnerable direction. Imposing $\rho_1\equiv1\pmod{3^D}$ instead costs $3^D$ per protected state. The slope then gets worse ($1/\ln9$), not better, than $1/\ln6$.
3. **A window $O(\log p)$ for every p with unbounded depth.** By Proposition E this is a logarithmic bound on the merged stopping time. It implies Collatz, and no tool here controls a single fixed orbit.

Per the stop rule this phase ends with Outcome C. Construction (Theorem C) and certificates (Proposition D) answer question 2 on the negative side. The positive side is reduced exactly to the conjecture.

## 7. Experiments

| item | value | kind |
|---|---|---|
| Theorem C survivors checked exhaustively (depth $\le D$, r = 0 included) | (D,J) = (1,1): 233; (1,4): 5033; (2,3): 37801; (3,3): 159913; (4,2): 44713; (5,2): 459433; (6,1): 1786537; (8,2): 61008553; (10,1): 2031757993 | exact |
| minimality of $S=a(D,J)+2J$ | closed form $a=\lceil D+(J+1)\lambda\rceil$ for $D,J\le11$; exhaustive over words in $\{1,2,3\}^n$ for $D\le2$, $J\le2$ | exact |
| depth-free survivors by brute force | $p=9$ ($J\le2$), $p=41$ ($J\le14$) | exact |
| Lemma E1 by brute force | all w < 3000; $J_1$ for all $p<1500$ | exact |
| census | §5 table, limits $10^5$–$10^8$ | finite computation; growth reading heuristic |

**Note on the 5.38 verifier.** Its `check_survivor` searches only entries with $r\ge1$. Theorem B(2) also claims r = 0, and its proof covers that case only implicitly. The 5.39 verifier tests r = 0 explicitly for the Theorem C family, which contains the 5.38 words. No error was found, so no older file is changed.

## 8. Pro studenta (česky)

Chceme dokázat Collatzovu hypotézu indukcí: u každého „vrcholového“ čísla p stačí v jeho rodině najít menší číslo z P. Ptali jsme se, jestli stačí hledat jen kousek: D kroků zpět (hloubka) a J návratů dopředu (okno), kde D a J smějí růst jako c·log p. Výsledek je záporný. Sestrojili jsme nekonečně mnoho čísel, u kterých to selže, kdykoli jsou obě konstanty malé (přesně: 1,79·c_D + 1,88·c_J < 1). Navíc existují konkrétní čísla, u kterých ani libovolně hluboké hledání nepomůže. Pro p = 85 387 433 se do prvních 68 návratů nepřipojí žádné menší číslo z P, ať hledáme jakkoli hluboko. Hloubka tedy skoro nic nepřináší a všechno závisí na tom, jak dlouho trvá, než orbita klesne. Ukázali jsme, že pravidlo, které funguje pro všechna p, je přesně ekvivalentní samotné Collatzově hypotéze. S oknem velikosti c·log p je to dokonce silnější tvrzení o době zastavení. Hypotéza zůstává otevřená.

[Replayable verifier](../results/phase5.39/verify.py). Run it with Python 3 and assertions enabled, e.g. `python3 results/phase5.39/verify.py [census_limit]`. The default limit is $10^6$ (about 5 s). The tables use $10^7$ (about 30 s) and $10^8$ (several minutes, about 5 GB of memory). The 5.37 and 5.38 verifiers and the 109 repository tests (`PYTHONPATH=src pytest`) pass on this branch.
