# Why the independent rise filters cover every violation

[Code](rises.cpp) and [driver](replay.py). Use Linux with 64-bit unsigned long, GCC and GMP. The driver compiles in a temporary directory. The goal is to simulate every start that can attain or exceed the supplied value $B$, plus some false positives. For the two extra inequalities an upper test alone suffices. A maximum in the output is a maximum over the starts actually simulated. Equality to $B$ and coverage imply the full maximum. See [output](rises.txt).

**Proof for two rises.** Let $n=2^ka-1<2^N$, $a$ odd, $D=N-k$, $l=v_2(3^ka-1)$ and $h$ the next rise. The case $k=N$ is the single Mersenne start, played directly. Otherwise $a<2^D$. With $c=3^{-k}$ in the 2-adics, $a\equiv c-2^lc\bmod 2^{l+h}$. All inverses are generated downwards by multiplying by 3. Precision $N+63$ is retained.

If $l<D$ and $k+h\ge B$, bits starting at $D$ of the difference must vanish through a width of $l+B-N$. For $w=\min(18,B+1-N)$, the width-$w$ substring of $c$ at $D-l$ therefore equals the substring at $D$ or that substring minus one, modulo $2^w$, allowing both borrows. For each target, intersect shifted bit masks or their complements to find every matching position from 1 through $D-1$. Check the difference itself up to $\min(63,l+B-N)$ bits. A retained hit determines $a\bmod 2^D$, hence the only start. Negative GMP shifts use floor division.

If $l\ge D$, $a=c\bmod2^D$. Write $c=a+2^DH$. Then $3^ka-1=-2^D3^kH$ in the 2-adics. When the low 63 bits of $H$ show $z=v_2(H)$, one has $l=D+z$ and $h=v_2(1-3^k(H/2^z))$. Compute the argument modulo $2^{63-z}$ using unsigned arithmetic. Only a **nonzero** residue proving $k+h<B$ may be discarded. Unresolved cases are simulated.

**Proof for three rises.** Let $k,l,h,s,j$ be the successive odd, even, odd, even, odd lengths, $H=k+h$, $u_i=2^i3^{-i}$. Twice substituting the preceding congruence gives
$$n\equiv A-2^l G\pmod{2^{H+l+s+j}},\quad A=u_k-1-2^l u_k,\quad G=u_H(2^s-1).$$
For $k=N$, play $-1\bmod2^N$. For $k+l\ge N$ play $u_k-1\bmod2^N$. For $k+l<N$ and $H+l\ge N$ play $A\bmod2^N$. Each follows by truncating the displayed identity.

For the rest $H+l<N$ and a putative total at least $B$, the modulus has at least $N+l+w$ bits with $w=\min(w_0,B+1-N)$ since $s\ge1$. We take $w_0=22$ for the core and 25 for the two extra points. The start has zero bits in the window from $N+l$ of width $w$. Therefore $\lfloor G/2^N\rfloor$ modulo $2^w$ equals $\lfloor A/2^{N+l}\rfloor$ or that value **minus** one, by the borrow into the window. Here the floors refer to finite integer representatives at sufficient precision. List fields for $2\le H<N$ and $1\le s\le N+w-H$. Beyond that endpoint the shifted term vanishes modulo $2^{N+w}$ so both the key and start are unchanged. Look up both targets for every $k,l$, retaining every collision with $H>k,\ H+l<N$. The precision $2N+w$ suffices; simulate the displayed residue modulo $2^N$. The simulator computes actual rises and does not trust the guessed lengths.

**Controls.** 32 brute-force maxima for $2\le N\le17$ agree for both arities. All 21 selected core values were attained, including the endpoints 647476 and 2141. A direct simulator uses the block equation, whereas the small oracle advances one shortcut step at a time. This C++ check is separate from Lean and uses the same basic modular identities as Marshall and Join3. No claim of independent discovery of these identities.

**Limit.** Passing detects no violation within the stated domains under the coverage argument and ordinary program correctness. It is not a formal proof of GMP or a verification of Bařina's computation. No four-rise result is certified by this program.

## Two loose bounds

[Direct parity replay](witnesses.py) independently reconstructs the starts in [Marshall’s data](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/computed/target7b_push/b3_new_g0.json) and follows individual steps. The [witnesses](witnesses.txt) give lower bounds 3519 and 5604. The exhaustive exclusion in [rises.txt](rises.txt) only needs to reach 3539 and 5622. A value of `max_tested` **below** an attained witness is expected when the filter skips numbers below the exclusion threshold. These two loose tests therefore certify intervals, not exact maxima. The upstream maxima fall inside both intervals.
