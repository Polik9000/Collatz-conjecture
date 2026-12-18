# Extra lag at the ternary fixed point

**PIVOT.** [5.38, Theorem A](../../../../docs/phase5.38-report.md) ruled out lag at most $D$. One can gain one unconditionally, two for $D\ge2$, and a computable extra margin using only tiny stopping times. The direction of this gain is **against** short merger certificates, not towards proving descent by them.

**Local correction.** In 5.38 section 4 the second identity in the size argument has constant 1 where direct substitution gives $5/3$. For example at $v=1$ the left side is 3 and the printed right side is $7/3$. The needed lower comparison still holds, with slack $2/3$. The historical file is unchanged.

## Theorem W — elementary proof

Let $U$ be the odd-to-odd map, $P=\{m\text{ odd positive}:v_2(3m+1)\in\{2,3\}\}$. For odd $y>1$ with $D=v_3(y-1)\ge1$ put $p=(4y-1)/3$ and $x_i(t)=(3/2)^i(t+1)-1$. Use $0\le i\le v_2(y+1)-1$, so $x_i(y)$ is on the initial climb. If $m\in P$, $m<p$ and $U^r(m)=x_i(y)$ for $r\ge1$, then
$$r-i\ge D+2+\mathbf1_{D\ge2}.$$

Read backward letters $b_1,\ldots,b_r$ using $P_b(v)=(2^bv-1)/3$. The last letter is 2 or 3. Cancel the initial reverse ones while $i>0$, preserving the lag. Cancellation cannot use the last letter. If $i>0$ now, $x_i(y)\equiv-1\bmod3$ so $b_1$ is odd and at least 3. Let $v_j(t)$ be the result after $j$ reversals, $v_0(t)=x_i(t)$, $L(t)=v_r(t)$ of slope $A>0$.

For $i>0$ and $1\le j\le\min(i,r)$ one has $v_j(t)\ge4x_{i-j}(t)+1$ at $t=1,y$ by $P_3(v)=4P_1(v)+1$, $P_1(4v+1)=4P_1(v)+5/3$ and comparison on the positive baseline. Thus $r<i$ is impossible. At $j=i$ the shadow $v_i(1)$ is a positive odd integer, at least 5 for $i>0$, and 1 for $i=0$. In fact, for $i\le j\le i+D$ within the word,
$$v_j(y)-v_j(1)=2^{b_1+\cdots+b_j-i}3^{i-j}(y-1)$$
is an even integer. So these shadows are odd integers and remain positive. An integral reverse step between positive odd integers replays exactly under $U$. In particular a shadow ending at 1 there forces all preceding shadows back through index $i$ to be 1 with all those letters 2.

Since every reverse letter maps $-1$ to at most $-1$, $L(1)\le2A-1$. If $L(1)\ge5/3$, then $A\ge4/3$ and $L(y)>p$. If $r\le i+D$, the only unresolved case is $L(1)=1$, forcing $i=0$ and all letters 2, hence $A=(4/3)^r\ge4/3$ and $m\ge p$. This rederives the input lemma. If $r=i+D+1$, the final letter applied to an odd positive integer gives 1 or at least $7/3$. Equality to 1 again forces all letters 2 and $i=0$.

For $r=i+D+2$, put $u=v_{i+D}(1)$. If $u\ge3$, the least possible final shadow is $P_2(P_1(3))=17/9>5/3$. If $u=1$, then $i=0$ and the first $D$ letters are 2. The remaining two have slope at least $8/9$, so $A\ge(4/3)^D8/9\ge128/81$ for $D\ge2$, and $L(1)\ge P_2(P_1(1))=1/9$. For $y\ge19$, $L(y)\ge1/9+(128/81)(y-1)>p$. ∎

**Sharp examples.** $57\to43\to65\to49$ gives $(D,i,r)=(1,0,3)$, and $265\to199\to299\to449\to337\to253$ gives $(2,0,5)$. Here $p=65,337$ respectively. Both pass through $p$ and count under 5.38's definition. They do not prove sharpness for a separate first-entry restriction excluding $p$. At depth zero $y=13,\ p=17$ gives a smaller member in the window, so the positive-depth restriction cannot be removed.

## A finite amplification — proof with a reproducible computation

For integer $e\ge1$ let $H_e=\lfloor(10/3)(3/2)^e\rfloor$. Suppose every positive odd number through $H_e$ reaches 1 within $T_e$ odd steps. Choose $t_e$ so $(4/3)^{t_e}(2/3)^e\ge5/3$. Then for $D\ge T_e+t_e$ one has **$r-i>D+e$**.

Indeed only $r=i+D+f,\ 1\le f\le e$ remains. Put $u=v_{i+D}(1)$. Later shadows need not be positive, so we avoid assuming positivity after this step.

Read **forward** from $L(1)$. Each map $v\mapsto(3v+1)/2^b$ sends $v+1$ to at most $(3/2)(v+1)$ when $v\ge-1/3$. For $v<-1/3$ its output is negative. Thus $\max(1,v'+1)\le(3/2)\max(1,v+1)$ for all real $v$. Since $L(1)<5/3$ this gives $u+1\le(8/3)(3/2)^e$ and $u\le H_e$. Therefore $v_i(1)=U^D(u)=1$, forcing $i=0$ and at least the first $D-T_e$ reverse letters to be 2. Hence $A\ge(4/3)^{D-T_e}(2/3)^e\ge5/3$.

To compare even a possibly negative $L(1)$ with $p$, use the intercept at zero in the **unshifted** variable. With $i=0$, $L(t)=At-C$ where $C/A=\sum_{j=1}^r 3^{j-1}2^{-\sum_{h=1}^j b_h}$. For $s=D-T_e$ initial twos this is at most
$$1-(3/4)^s+(3/4)^s\big((3/2)^{r-s}-1\big).$$
The remaining length is at most $T_e+e$. Thus $C/A\le1+(3/2)^{T_e+e}$. It suffices that $y\ge5(1+(3/2)^{T_e+e})$. As $y\ge1+2\cdot3^D$, $D\ge T_e+t_e$ and $t_e\ge e+1$, this holds: $2\cdot3^D\ge6\cdot3^{T_e+e}$ and $T_e+e\ge1$. Consequently $L(y)\ge(5/3)(4y/5)>p$, a contradiction. ∎

[deeper.py](deeper.py) gives [nine finite thresholds](deeper.txt), for example $e=10,\ H_e=192,\ T_e=45,\ t_e=16$, and $e=30,\ H_e=639170,\ T_e=189,\ t_e=45$. For $D\ge234$ this proves lag at least $D+31$. [test.py](test.py) compares forward trajectories and a separate reverse search. The reverse cutoff follows from $U(v)+1\le(3/2)(v+1)$. [Results](results.txt) include 20,237 strict hits and 1,327 independent negative tests.

**Open hypothesis.** A positive proportional gain $r-i\ge(1+c)D-O(1)$ would follow from $T_e=O(e)$ over all $e$. That sufficient input would itself be a logarithmic stopping-time theorem. A narrower test would bound only the shadows actually compatible with the climb. [5.39](../../../../docs/phase5.39-report.md) still has to protect every later site of a growing window. The lag gain here alone does not improve the entire CRT region.
