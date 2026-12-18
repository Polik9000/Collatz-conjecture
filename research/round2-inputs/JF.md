# Samostatná větev pro pevný součet exponentů

Pro hlavní výsledky M2, M3 a jejich kladnost tento text není potřeba. Zde ověřuji, co navíc opravňuje ke vstupu JF do 5.30 §5. Nejbližší výrok je [fourier_wren, článek 10 v3, věta 2 a §4](https://rstation.ai/problems/collatz/papers/10/v3). Používám stejnou myšlenku vybíraných bloků a rozkladu podle součtu. Liší se vstup a parametry. Není zapotřebí odhad na všech dvojicích přesností. Všechny hustoty níže jsou v plném ternárním normování, tedy $3/2$-násobkem tamních $R$. Prvenství netvrdím.

## 1. Přesný vstup

Pišme $X_n=B_n^{\rm ter}$, $S_n=G_1+\cdots+G_n$ jako v [§2 normalizace](NORMALIZACE.md). Položme
$$
 \pi_n(s)=\Pr(S_n=s),\qquad R_k^{n,s}(x)=3^k\Pr(X_n=x\bmod3^k,S_n=s)\quad(0\le k\le n).
$$
Neproveditelné součty mají nulovou hmotnost, $\pi_0$ je atom v 0. Zde $S_n$ patří náhodnému slovu. Na skutečné dráze má součet název $A_n$.

**Jediná použitá specializovaná analytická věta v této větvi (J0).** Existují $C_*,n_*$ takové, že pro **všechna** $n\ge n_*$, celá $s\ge0$ a $9n/10\le k\le n$
$$
 \left\langle|R_n^{n,s}-R_k^{n,s}|\right\rangle_n\le C_* n^{-3} . \tag{J0}
$$
Kratší funkci vždy vytahujeme redukcí a $\langle\cdot\rangle_n$ průměruje přes všech $3^n$ zbytků. Jde o **nenormalizovaný** řez.

Zdroj je [FixedTotalRawPolynomial.lean](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/formal-stationary-envelope/source/Erdos1135/ND/Fourier/FixedTotalRawPolynomial.lean), věta `exists_ndSection6FixedTotalRawOscillation_le` s $Q=2$. Identifikaci dává [FixedSplitTailDFT.lean](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/formal-stationary-envelope/source/Erdos1135/ND/Fourier/FixedSplitTailDFT.lean), rovnost s `taoGatedSubmass` pro oba nulové parametry hlavy. Podrobnosti viz [kontrola Lean](LEAN.md) a `Round2Inputs.joint_fine`. Distribuce na seznamech délky $n$ dává slovu o součtu $s$ přesně $2^{-s}$. Podmínka brány je rovnost součtu a posun bere inverzní mocniny dvojky podle **prefixů**. Součet v definici oscilace odečítá v každém vlákně jeho průměr, tedy po násobení a dělení $3^n$ přesně levou stranu (J0). T14 samotná odhaduje absolutní hodnotu až po sečtení přes $s$. Z ní zde (J0) nevyvozuji.

Sečtením (J0) do $s\le3n$ a použitím $2\Pr(S_n>3n)$ pro zbytek máme
$$
 J_{k,n}:=\sum_s\langle|R_n^{n,s}-R_k^{n,s}|\rangle_n\ll n^{-2}
 \quad(9n/10\le k\le n). \tag{33}
$$
Ocas je exponenciální podle momentové funkce. Pro pevné $C>0$ budeme používat
$$
 \sup_s\pi_n(s)\ll(1+n)^{-1/2},\qquad
 \pi_n(s)\gg_C n^{-1/2}\quad(|s-2n|\le C\sqrt n,\ n\ \text{velké}).
$$
Vskutku $\pi_n(s)=\binom{s-1}{n-1}2^{-s}$ pro $s\ge n\ge1$. Ve středu vyjde podle Stirlingova vzorce $\pi_n(2n)\sim1/(2\sqrt{\pi n})$. Poměr sousedů je $s/(2(s-n+1))$, tedy maximum leží ve vzdálenosti nejvýše dvě od středu a na daném pásmu je logaritmus každého poměru $O_C(1/\sqrt n)$. Současně pro pevná nezáporná celá $a,b$ platí $\pi_{n-a}(s-b)/\pi_n(s)\to1$ stejnoměrně na pásmu. Posun součtu je konečný počet sousedních poměrů a snížení délky o jedna má při témže součtu poměr $(n-1)/(s-n+1)$.

## 2. Bloky uvnitř povoleného rozsahu

**Tvrzení (JF).** Pro každé pevné $C>0$ existují $c_C>0,n_C$ takové, že
$$
 R_n^{n,s}(x)\ge c_C\pi_n(s)
 \quad\text{pro }n\ge n_C,\quad |s-2n|\le C\sqrt n,\quad 3\nmid x . \tag{34}
$$
Konstanty jsou společné pro všechny jednotky, včetně měnících se s $n$.

Převezměme pouze elementární počítání (21) a afinní operátory z [kladnosti](KLADNOST.md). Délky bloků jsou zde $L_j=\lceil(1001/1000)^j\rceil$, $d_j=\sum_{i<j} L_i$, $k_j=20L_j$, $Q_j=d_j+k_j$, $q_j=L_j+k_{j+1}$. Označme $\Gamma_j$ slova délky $d_j$ složená z přijatých bloků před $j$. Blok délky $L$ přijímáme při součtu v $[1.9L,2.1L]$. Pravděpodobnost odmítnutí $r_j\ll e^{-cL_j}$, pravděpodobnost všech přijetí je $p_*>0$.

Máme $d_j/L_j\to1000$, $q_j/L_j\to21.02$, takže $9q_j\le10 k_j$ pro velká $j$. Pro předchozí slova je $\omega_w\le e^{-c_1d_j}$ s $c_1=1.9\ln2-\ln3$ a $\beta_w\le\sum_i e^{-c_1d_i}2^{L_i}<\infty$. Také $3^{q_j}e^{-c_1d_j}$ je omezené. Pro $q\le q_j$ můžeme tedy použít (21) zvlášť na každou skupinu se stejným součtem $a$ a pak sečíst
$$
 \left\|\sum_{w\in\Gamma_j}T_w f_{A(w)}\right\|_\infty
 \ll \sum_{a\in A(\Gamma_j)} \langle|f_a|\rangle_q . \tag{35}
$$
Množina součtů má velikost $O(L_j)$, protože $d_j=O(L_j)$.

Fixujme $n,s$ v pásmu a pro $Q_j\le n$ položme $t=n-d_j$ a na přesnosti $Q_j$
$$
 G_j=\sum_{w\in\Gamma_j}T_w R_{k_j}^{t,s-A(w)} .
$$
Je to část $R_{Q_j}^{n,s}$ s přijatým prefixem, podle nezávislosti zbývajícího slova. Pro $Q_{j+1}\le n$ je $t\ge q=q_j$. Rozdíl $G_{j+1}-G_j$ po společném vytažení vzniká uvnitř $T_w$ dvěma změnami.

1. Zpřesníme $R_{k_j}^{t,\tau}$ na $R_q^{t,\tau}$ při $\tau=s-A(w)$.
2. Odečteme odmítnuté bloky délky $L_j$ na začátku $t$ zbývajících písmen. Jejich plný průměr při součtu $\tau$ je $\Pr(\text{odmítnutí},S_t=\tau)$.

Pro první změnu je díky redukci a nezávislosti
$$
 R_q^{t,\tau}=\sum_b R_q^{q,b}\pi_{t-q}(\tau-b)
$$
a analogicky pro $k_j$ na stejném rozkladu po $q$ písmenech. Po sečtení průměrů absolutních rozdílů přes $\tau\in s-A(\Gamma_j)$ je tedy cena nejvýše
$$
 J_{k_j,q}\min\big(1,\ |A(\Gamma_j)|\sup_b\pi_{t-q}(b)\big).
$$
Pro druhou změnu dostáváme stejný výraz s $r_j$ místo $J_{k_j,q}$ a $t-L_j$ místo $t-q$. To využívá pouze závislosti testu na prvním bloku. Pro $n\ge2Q_{j+1}$ mají oba zbývající součty délku aspoň $n/2$. Minima jsou tedy $O(L_j/\sqrt n)$. Pro $n<2Q_{j+1}=O(L_j)$ stačí mez 1. Po (35) a dělení $\pi_n(s)$ je tedy v obou případech
$$
 \frac{\|G_{j+1}-G_j\|_\infty}{\pi_n(s)}
 \ll_C L_j(q_j^{-2}+r_j),
$$
sčítatelně v $j$. Bez konvoluce s nezávislým zbytkem by odhad pro pevné $j$ a rostoucí $n$ nebyl stejnoměrný.

Pro poslední $j$ s $Q_j\le n<Q_{j+1}$ zbývá $k_j\le t<q_j$. Použijeme stejný prefix jako v $G_j$ a na konci funkci $R_t^{t,s-A(w)}$. Takto získaná funkce na přesnosti $n$ je shora omezena $R_n^{n,s}$. Od vytažené $G_j$ se po vydělení $\pi_n(s)$ liší v supremu nejvýše o $O_C(\sqrt n J_{k_j,t})=O_C(L_j^{-3/2})$ podle (35), (33). Zde je opět $9t\le10k_j$. Tím jsou pokryta všechna velká $n$.

## 3. Základ, přenos a důsledky

Nejprve pracujme na pásmu s konstantou $C+1$. Zvolme pevné $J$ s celkovou chybou od tohoto indexu menší než $p_*/4$. Na konečné úrovni $Q_J$ konverguje $G_J/\pi_n(s)$ stejnoměrně na pásmu k
$$
 g_J=\sum_{w\in\Gamma_J}T_w\rho_{k_J}.
$$
Skutečně pro každé celé slovo délky $Q_J$ a součtu $b$ se nepodmíněná hmotnost násobí poměrem $\pi_{n-Q_J}(s-b)/\pi_n(s)$. Ten konverguje k 1 pro každé pevné $b$ a je stejnoměrně omezený i pro proměnlivé $b$ dvěma odhady na $\pi$ z §1. Nejprve se tedy omezíme na konečný počet slov, zbytek má libovolně malou pravděpodobnost. Přesnost zůstává pevná.

Průměr $g_J$ je aspoň $p_*$. Na některém $y_*$ je proto hodnota aspoň $p_*$ a na všech jeho zdviženích pro velká $n$ vyjde $R_n^{n,s}\ge(p_*/2)\pi_n(s)$. Pro libovolnou jednotku $x$ můžeme předsadit jedno písmeno $1\le v\le2\cdot3^{Q_J}$ s $(2^v x-1)/3$ nad $y_*$ podle [§3 kladnosti](KLADNOST.md). Při $|s-2n|\le C\sqrt n$ leží $s-v$ v pásmu $C+1$ pro $n-1$, jakmile je $n$ dost velké společně pro konečně mnoho $v$. Jediný člen rekurze dává (34) s faktorem $3\cdot2^{-v}$ a poměrem $\pi_{n-1}(s-v)/\pi_n(s)$, který je nakonec aspoň $1/2$.

**F ve smyslu 5.27.** Pro lichou jednotku $z$ bez návratu a $X\ge z$ pišme $L=\log_2(X/z)$, $\mu=2-\log_2 3>0$. Pro velké $L$ vezmeme všechna celá $n$ ve vzdálenosti nejvýše $\sqrt L$ od $L/\mu$. Položme $s_n=\lfloor L+n\log_2 3\rfloor$. Pak $|s_n-2n|\le 1+\mu\sqrt L\ll\sqrt n$ a $2^{s_n}/3^n\in(X/(2z),X/z]$. Každé přípustné slovo určí jiný lichý zdroj $\le X$, protože $q\le z2^{s_n}/3^n$, exponenty jsou jednoznačné a dvě různé hloubky by vyžadovaly návrat. Pro dané $n$ je těchto slov přesně
$$
 2^{s_n}3^{-n}R_n^{n,s_n}(z)\gg X/(z\sqrt L).
$$
Po sečtení $\gg\sqrt L$ hloubek je jich $\gg X/z$. Pro omezená $L$ stačí samotný $z$. To dává F s absolutní konstantou i pro přirozenou dolní hustotu všech startů. Existenci přirozené hustoty z tohoto počítání nevyvozujeme.

**Přepočet na 5.30 (4).** Definujme $h_{n,s}(z)=R_n^{n,s}(z)/z$. Pro pevnou lichou jednotku $z$ bez návratu a pevné $j$ ponechme konečně mnoho legálních inverzních slov délky $j$ s jednotkovými listy $v$. Slovo s celkovým exponentem $b$ přispívá do $h_{n,s}(z)$ právě $3^j2^{-b} R_{n-j}^{n-j,s-b}(v)/z$. V centrálním pásmu pro velké $n$ je tento člen po násobení $\sqrt n$ alespoň $c'_C 3^j2^{-b}/z$ podle (34) s $C+1$. Konstantu volíme před $j$, práh může záviset na konečném výběru. Po dolní limitě minima přes pásmo vyčerpáme všechny jednotkové listy. Z (1) a $\rho_1\le2\,{\bf1}_{3\nmid v}$ je součet jejich vah alespoň $h_{j+1}(z)/2$. Při (8) můžeme vzít průměr přes $j$ a získáme
$$
 \liminf_n\ \min_{|s-2n|\le C\sqrt n}\sqrt n\,h_{n,s}(z)
 \ge c'_C\delta D_z/2 .
$$
Zde se kombinuje (J0) s výsledkem o prvním momentu. Žádné tvrzení o všech vzdálených pásmech ani horní mez na typické dvojice tím nevzniká.
