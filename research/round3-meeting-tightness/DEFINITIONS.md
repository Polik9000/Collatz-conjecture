# Rámec auditu a obě časové osy

Výchozí větev vznikla z main na `a1571d1c92f9465448284ff30aa09a93cebcc0e1`. Čísla (1)–(39) patří [kolu 2, V](https://github.com/Polik9000/Collatz-conjecture/tree/3488b653006fc633b8be19d3ae5d76753150ec44/research/round2-inputs). Předchozí definice jsou v [5.28](../../docs/phase5.28-report.md), [5.29](../../docs/phase5.29-report.md) a [5.30](../../docs/phase5.30-report.md). Všechny kroky a hloubky jsou celočíselné. Logaritmy bez indexu jsou přirozené.

## 1. Deterministická dynamika

Na kladných celých číslech je $T(x)=x/2$ pro sudá a $(3x+1)/2$ pro lichá. Na množině $\mathcal O$ kladných lichých čísel je

$$
 a(x)=v_2(3x+1),\qquad Ux=(3x+1)2^{-a(x)},\qquad
 A_t(q)=\sum_{i=0}^{t-1}a(U^i q).
$$

Platí $U^t q=T^{A_t(q)}q$. První z $a(x)$ kroků již obsahuje dělení dvěma. Počet lichých odchodů je $t$. Při běžné mapě s odděleným krokem $3x+1$ je čas $A_t+t$. Vše níže používá čas $U$, pokud není uvedeno jinak. Jednotka znamená $3\nmid x$.

Divergence zde znamená únik do $+\infty$. Na kladných celých stavech je ekvivalentní absenci opakování, protože opakování vede k eventualitě cyklu a každá omezená množina je konečná. Odstranění počátečních půlení a přechod na liché řezy zachová tento rozdíl. Dva starty jsou ve stejné komponentě, pokud po případném odstranění sudých začátků platí $U^i q=U^j r$ pro nějaká $i,j\ge0$. Determinismus dává společný ocas, případně stejný cyklus, a tranzitivitu. U divergentní komponenty $C$ jde vždy o první možnost. Žádné takové $C$ nepředpokládáme bez výslovné podmínky.

**Neperiodický cíl** $z$ znamená $U^jz\ne z$ pro každé $j>0$. Zahrnuje i přísně předperiodický cíl, např. 5. Konečný zákaz návratu je slabší. Pouze garantuje jedinečnost návštěvy v okně dané délky. Cíl volený před limitou je pevný i tehdy, když čas příchodu roste.

## 2. Váhy a jeden cíl

Položme $\lambda=\ln(4/3)$, $\delta=\lambda/2$, $s(q)=\ln q/\lambda$, $c(x)=3x/(3x+1)$ a

$$
 W_t(q)=\prod_{i<t}c(U^i q),\qquad
 \frac{W_t(q)}q=\frac{3^t2^{-A_t(q)}}{U^tq},\qquad
 h_t(z)=\sum_{U^t q=z}\frac{W_t(q)}q .
$$

Prázdný součin je 1. Součin se krátí po jednotlivých krocích, $W_{i+j}(q)=W_i(q)W_j(U^i q)$. Pro rodiče $Uv=z$ má $v=(2^e z-1)/3$ kladný lichý tvar právě při $e\ge1$, $2^ez\equiv1\bmod3$. Tedy $h_0(z)=1/z$ a $h_{t+1}(z)=\sum_{Uv=z}c(v)h_t(v)$. Dělitelnost třemi nevylučuje **zdroj**, ale takový stav nemá rodiče. Zvláště $zh_1(z)$ je postupně $0,1,2$ ve třídách $0,1,2\bmod3$.

Pro $t_z(q)=\inf\{i\ge0:U^iq=z\}$ je $w_z(q)=W_{t_z(q)}(q)$ při konečném čase a 0 jinak. Definujeme $h_t^*(z)$ omezením na $t_z=t$, $H^{(*)}(N)=\sum_{t=0}^N h_t^{(*)}(z)$, $B(N)=\sum_{q\le e^{\lambda N}}w_z(q)/q$ a

$$
 D_z=\lim_{X\to\infty}\frac{2}{\ln X}
 \sum_{\substack{q\le X\\q\in\mathcal O}}\frac{w_z(q)}q .
$$

Všechny zdejší součty zdrojů jsou liché. Koeficient 2 kompenzuje lichý harmonický součet. Přidáme-li všechny sudé starty s počátečními půleními zdarma, stejnému $D_z$ odpovídá faktor $1/\ln X$ díky $\sum_{j\ge0}2^{-j}=2$ a geometrickému zbytku. Nejde o tvrzení o přirozené hustotě. Písmeno $L_M(q)$ ve V znamená první lichou hodnotu $\le M$ včetně času nula, při neúspěchu 1. V auditu jí říkáme značka.

Bez návratu $h_t=h_t^*$. Při nejmenší periodě $p$ v čase $U$ má $z$ po každém úplném oběhu další faktor $\beta=W_p(z)=3^p2^{-A_p(z)}<1$. Proto

$$
 h_t(z)=\sum_{j=0}^{\lfloor t/p\rfloor}\beta^j h_{t-jp}^*(z),\qquad
 G_z=(1-\beta)^{-1}
$$

a $G_z=1$ bez návratu. Pro 1 je $p=1$, $\beta=3/4$, $G_1=4$. Existence $D_z$, směrnice $B/N,H^*/N\to\delta D_z$ a limita $h_t\to G_z\delta D_z$ jsou analytické závěry V. Nevyplývají z geometrického součtu samotného.

## 3. Ternární pravděpodobnost a jediný vnější analytický vstup

Nezávislé pomocné $G_i'$ mají $\Pr(G_i'=a)=2^{-a}$ pro $a=1,2,\ldots$. Pro $n\ge1$ definujeme

$$
 B_n^{\rm ter}=\sum_{i=1}^{n}3^{i-1}2^{-\sum_{j=1}^iG_j'}\pmod{3^n},
 \qquad \rho_n(y)=3^n\Pr(B_n^{\rm ter}=y),\qquad \rho_0=1 .
$$

Jedná se o pořadí od cíle k předkům. První písmeno $a$ připouští právě $2^ay\equiv1\bmod3$ a zbytek míří na $(2^ay-1)/3\bmod 3^{n-1}$. Indukcí na kladném lichém reprezentantu tedy $h_n(y)=\rho_n(y)/y$. Všechny řady jsou nezáporné, s konečným součtem díky $\rho_n\le3^n$. Plný průměr $\rho_n$ je 1, průměr na jednotkách je $3/2$ pro $n>0$.

Tao, propozice 1.14, ve zdejší normalizaci dává pro každé pevné $P>0$, všechna $1\le l\le n$,

$$
 3^{-n}\sum_{y\bmod 3^n}|\rho_n(y)-\rho_l(y)|\le C_P l^{-P}. \tag{T14}
$$

Projekce na $3^l$ totiž zahodí všechny další členy řady. Ve vzorci pro oscilaci se odečítá $3^{l-n}$ krát hrubá pravděpodobnost. Je to průměr přes **všechny třídy**, bez předepsaného součtu exponentů. Neudává chybu v jednom bodě. Nezávislost pomocných písmen se nepředpokládá na žádné pevné dráze.

## 4. První rovnost a společné pokračování

Pro $K\ge1$ položme

$$
 F_K=\{y\in\mathcal O:y<3^K,\ U^iy\ne y\ (1\le i\le K)\},\qquad
 \nu_K(q,r)=\frac{W_K(q)W_K(r)}{qr}
 {\bf1}_{\{U^Kq=U^Kr\in F_K\}},\qquad E_K=\sum_{y\in F_K}h_K(y)^2 .
$$

Jde o konečnou míru na **uspořádaných** dvojicích, $\|\nu_K\|=E_K$. Na její podpoře definujeme $\tau=\min\{t\ge0:U^tq=U^tr\}$, $Z=U^\tau q$ a

$$
 D_k(q,r)=\sum_{i<k}{\bf1}_{\{a(U^iq)\ne a(U^ir)\}},\qquad
 L_k(q,r)=\sum_{i<k}|a(U^iq)-a(U^ir)|.
$$

Po rovnosti oba součty zůstávají stejné. Dva argumenty je odlišují od hustoty a značky. Diagonála $\tau=0$ stojí nejvýše $\sum_{q\in\mathcal O}q^{-2}$. Pro $t\ge1$ rozhodují různí rodiče v čase $t-1$. Platí

$$
 \Phi_t(z)=\sum_{Uu=Uv=z,\ u\ne v}c(u)h_{t-1}(u)c(v)h_{t-1}(v)
 =h_t(z)^2-\sum_{Uv=z}c(v)^2h_{t-1}(v)^2,\quad \Phi_0(z)=z^{-2}.
$$

Při $0\le t\le K$ je přesně
$$
 \nu_K(\tau=t,Z=z)={\bf1}_{F_K}(U^{K-t}z)W_{K-t}(z)^2\Phi_t(z). \tag{F}
$$

Nejdříve se odečtou dvojice se stejným rodičem, pak se připojí společná cesta. Tím je odlišena první synchronní rovnost od jakékoli návštěvy i od průsečíku v různých časech.

## 5. Konstanty a rozsah závěrů

Jen pro divergentní liché stavy definujeme

$$
 W_\infty(z)=\lim_t W_t(z),\quad m(z)=W_\infty(z)D_z,\quad
 b(z)=m(z)^2-\sum_{Uv=z}m(v)^2,\quad
 b_C=\lim_{i\to\infty}D_{U^ix_0}\quad(x_0\in C\cap\mathcal O).
$$

Kladnost součinu, existence limity a její nezávislost na $x_0$ vyžadují důkaz. Koeficient $A=\delta^2\sum_{C\ {\rm divergentní}}b_C^2$ je při prázdném součtu nula. Odlišujeme ho od $A_t(q)$.

M2 odhaduje absolutní hmotnost výjimek před setkáním na $\tau\ge\eta K$ pro pevné $\eta>0$. M3 je slabá konvergence **konečných měr** po dělení $K$ na polopřímkách nezáporných souřadnic. Její převod na rovnoměrný časový zákon po dělení $E_K$ vyžaduje $A>0$. Kladnost při divergenci je zvláštní závěr s využitím (20). Z nulového $A$ by ani po tomto kroku neplynulo vyloučení dalších cyklů.

Zdejší konečné identity jsou elementární. Analytické závislosti a rozsah dřívější formální kontroly oddělují AUDIT a CLAIMS. Norma rozdílu diskrétních měr v tomto kole je $\|\sigma\|_1=\sum_x|\sigma(x)|$, bez faktoru $1/2$.
