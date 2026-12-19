# Dvě aplikace na jedinou orbitu

Výchozí soubory jsou [5.15](../../../docs/phase5.15-report.md), [5.24](../../../docs/phase5.24-report.md), [5.27](../../../docs/phase5.27-report.md), [5.28](../../../docs/phase5.28-report.md) a [5.29](../../../docs/phase5.29-report.md). První výsledek má elementární důkaz. Druhý je podmíněn konkrétními externími větami. Jejich důkazy a sestavení zde nebyly nezávisle ověřeny.

## A. Zvětšení výškového rozsahu 5.24

**Tvrzení.** Pro každou kladnou neopakující se orbitu zkrácené mapy $T$ a přesně hloubku $D=d_N$ z 5.24 §1 platí

$$
\#\{0\le t<N:2^D\mid x_t+1,\quad x_t+1\le 2^D N^{21/20}\}
=O_{S,r}(N^{999/1000}).
$$

Mocnina $21/20=1{,}05$ nahrazuje $25/24=1{,}04166\ldots$ při stejném deklarovaném exponentu úspory. Množina $S$ a celé $r\ge2$ jsou pevné před přechodem k limitě. Inspirací je odhad počtu navštívených stavů v [práci 28, rovnice (24)](https://rstation.ai/problems/collatz/papers/28). Její obecný výsledek pro libovolně posunuté intervaly je silnější. Pro tuto konkrétní aplikaci jej nemusíme předpokládat.

**Důkaz.** Pišme $F(X)$ pro počet různých stavů celé této orbity v $[1,X]$. Zvolme $a=6309/10000$. Platí $a\log_2 3<1$ a $H_2(a)<19/20$, kde $H_2$ je binární entropie. Přesné certifikáty jsou

$$
3^{6309}<2^{10000},\qquad
10000^{10000}<2^{9500}6309^{6309}3691^{3691}.
$$

Obě nerovnosti lze ověřit přímo v Pythonu celočíselným umocněním. Slova délky $j$ s více než $aj$ jedničkami mají při Bernoulliho vahách $a,1-a$ každé hmotnost alespoň $2^{-jH_2(a)}$. Takových slov je nejvýše $2^{jH_2(a)}$. Každé určuje jediný zbytek modulo $2^j$ (Terras 1.2–1.3), a tedy nejvýše jedno číslo z $[1,2^j]$. Nejde o předpoklad náhodnosti orbity.

Pro zbývající vstupy $x\le2^j$ dává afinní vzorec $T^j(x)\le 3^{aj}+(3/2)^j$. Skutečně, čitatel zbytku je nejvýše $3^j-2^j$, což plyne indukcí přidáváním jednoho bitu. Pro dost velká $j$ je horní mez nejvýše $2^{j-1}$. Posun o $j$ je na této orbitě prostý, i když původní časy leží daleko od sebe. Dostáváme

$$
F(2^j)\le 2^{19j/20}+F(2^{j-1}).
$$

Geometrický součet a zaokrouhlení na větší mocninu dvou dávají $F(X)\ll X^{19/20}$ s absolutní konstantou. To opakuje odhad na menší škále. Pouhá jednorázová náhrada $F(B)\le B$ by tento exponent nedala.

Podle definic 5.24 je $D\le c\eta\log(3N)/(16r^2)+O(1)$ s $c<1,\eta<1/32$. Proto $2^D\ll N^{1/1024}$. Stačí zahodit kongruenci a dosadit $X=2^D N^{21/20}$. Pak $(21/20+1/1024)19/20<999/1000$. Hotovo.

**Co zůstalo otevřené.** Věta neřeší návštěvy nad touto výškou. Jestliže v alternativě 5.20–22 platí $W\ge cN/8$, pak přinejmenším $cN/16-O_{S,r}(N^{999/1000})$ označených vstupů leží nad novou hranicí. Stejné zesílení by šlo získat z externí (24). Za samostatně užitečný zde považuji krátký důkaz s pevnými racionálními konstantami.

## B. Limita druhých momentů a posunů v 5.28

**Co chybělo.** V §3 fáze 5.28 se oprávněně odmítá odvodit limitu průměru čtverců pouze z limity průměru. V dalším rukopisu Lucase Valbueny je vstup navíc. V [A positive semicontinuous density for the Syracuse stationary law](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex), důsledek `cor:integer`, rovnice `eq:cesaro-absolute`, je uvedena konvergence **průměru absolutních odchylek**. Níže ji označuji (V). Je to preprint s přiloženými formálními materiály. Závěr zachovává všechny vstupy 5.27–28.

### Normalizace a rozsah

Nechť $U$ je mapa od lichého k lichému, $e(x)=v_2(3x+1)$, $U(x)=(3x+1)/2^{e(x)}$. Z nezávislých kladných $a_j$ s hmotnostmi $2^{-a_j}$ sestavme

$$
B_k=\sum_{j=1}^k 3^{j-1}2^{-(a_1+\cdots+a_j)}\pmod{3^k},
\quad \rho_k(y)=3^k\Pr(B_k\equiv y),\quad h_k(y)=\rho_k(y)/y .
$$

Jde o plnou Haarovu normalizaci. Nekonečná řada z rukopisu má přesně tuto projekci. Pro lichý cíl $y$ bez kladného návratu označuje $D_y$ váženou hustotu prvního zásahu z 5.28. Váha z rukopisu je $(q/y)3^o2^{-\tau}$, tedy teleskopicky součin $3v/(3v+1)$ přes liché odchody. Pro sudý zdroj platí $w_y(2q)=w_y(q)$. Má-li plný průměr limitu $D_y$, odečtení sudých členů a částečná sumace dávají $(2/\log X)\sum_{q\le X,\ q\text{ liché}}w_y(q)/q\to D_y$. Tím se shodují oba významy. Faktor za návrat $G_y$ z rukopisu je zde 1. Pro periodické cíle by se nesměl vynechat.

Položme $\lambda=\tfrac12\log(4/3)$ a $A_K f=K^{-1}\sum_{l=0}^{K-1}f(l)$. Pro každý **pevný** neperiodický lichý cíl převádíme (V) do tvaru

$$
A_K|h_l(y)-\lambda D_y|\longrightarrow0. \tag{V}
$$

Ostatní použité vstupy jsou věta z 5.27 §2 včetně předpokladu F, 5.28 §§1–3 a [Valbuena, Collatz basin densities and canonical traces](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex), zejména `ct-cylinder-head-mass` a `ct-masked-energy-cut`. Součet $h_k$ na lichých cílech do $3^k$ je nejvýše $5(k+1)$. Na cílech bez návratu do $k$ je $h_k\le L_*$ a příspěvek do součtu čtverců od cílů nenavštívených žádným zdrojem $\le M$ je nejvýše $5L_*\varepsilon(M)(k+1)$, $\varepsilon(M)\to0$.

### Výsledek B1 pro pohyblivý cíl

Pro divergentní komponentu $C$ (záměrně dovolujeme různé časy setkání) zvolme její lichý ocas $x_i$ nesoudělný se třemi. Nechť $b_C=\lim_i D_{x_i}$ a $G_i(l)=h_{i+l+1}(x_i)$ pro $i+l\ge0$, jinak nula. Z 5.27–28 plyne $G_i\to G_C$ stejnoměrně na $\mathbb Z$, $G_C(-\infty)=0$, $0\le G_C\le L_*d_C$, $b_C\le d_C$ a $\sum_C d_C\le1$. Potom

$$
A_K|G_C-\lambda b_C|\to0,\qquad
A_K G_C^2\to\lambda^2 b_C^2 .
$$

**Důkaz.** Pro pevné $i$ je posun $i+1$ v (V) konečný. Proto

$$
\limsup_K A_K|G_C-\lambda b_C|
\le\|G_C-G_i\|_\infty+\lambda|D_{x_i}-b_C|.
$$

Teprve nyní pošleme $i$ do nekonečna. Druhé tvrzení plyne z omezenosti a rozkladu rozdílu čtverců. Žádná rychlost v (V) společná všem cílům není potřeba. Příklad s dlouhými střídajícími se bloky z 5.28 nesplňuje (V).

### Výsledek B2 pro globální energii včetně rostoucího posunu

Pro pevné reálné $R\ge0$, celé $0\le s\le RK$ a společnou masku položme

$$
E_{K,s}=\sum_{\substack{y<3^K,\ y>0\ \mathrm{liché}\\ U^j(y)\ne y,\ 1\le j\le K+s}} h_K(y) h_{K+s}(y).
$$

Pak za stejných vstupů

$$
\sup_{0\le s\le RK}
\left|\frac{E_{K,s}}K-\lambda^2\sum_{C\ \mathrm{divergentní}} b_C^2\right|\to0 . \tag{B}
$$

Pro $s=0$ jde přesně o $E_K$ z 5.28. V tomto případě stačí B1 a dominovaná konvergence v její větě 2. Pro obecný posun je nutná kontrola konců a masky.

**Důkaz.** Nejprve na pevné divergentní větvi jsou všechna $x_i$ pro $0\le i<K$ pod $3^K$ pro dost velká $K$, neboť $x_i+1\le(3/2)^i(x_0+1)$. Oba činitele jsou $G_i(l),G_i(l+s)$ pro $l=K-1-i$. Nahradit je limitními profily stojí po vydělení $K$ nejvýše $2B K^{-1}\sum_{i<K}\|G_i-G_C\|_\infty=o(1)$ pro společnou mez $B$ na tomto ocase. Na druhý činitel použijeme

$$
K^{-1}\sum_{l<K}|G_C(l+s)-\lambda b_C|
\le \frac{K+s}{K} A_{K+s}|G_C-\lambda b_C|=o_R(1).
$$

Konvergence je stejnoměrná, protože všechny délky vpravo jsou alespoň $K$ a nejvýše $(1+R)K$. Po rozkladu rozdílu součinů dostáváme $\lambda^2b_C^2$.

Pruh $K\le i<K+J$ stojí nejvýše $JB^2/K$. Pro $i\ge K+J$ je **první** činitel nejvýše $\sup_{l\le-1-J}G_C(l)+\sup_{i\ge K}\|G_i-G_C\|_\infty$. Druhé činitele přes ponechané cíle mají součet nejvýše $5(K+s+1)$, protože $3^K\le3^{K+s}$. Pošleme nejdříve $K$ a potom $J$ k nekonečnu.

Nyní fixujme $M$. Sjednocení drah zdrojů $\le M$ je až na konečně mnoho stavů disjunktním sjednocením konečně mnoha divergentních ocasů. Periodické stavy po dostatečném čase vyřadí maska, zbylé konečné části mají po normalizaci příspěvek $O_M(1/K)$. Na doplňku použijeme Cauchyho–Schwarzovu nerovnost. Maska je podmnožinou obou jednotlivých masek. První součet čtverců omezuje $5L_*\varepsilon(M)(K+1)$ a druhý $5L_*(K+s+1)$. Po vydělení $K$ dostáváme $O_R(\sqrt{\varepsilon(M)})$. Zbývající řada konverguje díky $\sum_C b_C^2\le1$. Necháme $M$ růst až nakonec. To dokazuje (B).

**Důsledek pro 5.29.** Pro pevný divergentní stav $z$ a dvojici různých jednotkových rodičů $u,v$ s $Uu=Uv=z$ plyne z (V) a omezenosti

$$
K^{-1}\sum_{t=1}^K c(u)c(v)h_{t-1}(u)h_{t-1}(v)
\longrightarrow\lambda^2 c(u)c(v)D_uD_v,\qquad c(u)=3u/(3u+1).
$$

Při součtu přes rodiče lze pro $t\ge2$ použít dominantu z 5.29 §4, zvlášť se vynechá člen $t=1$. Tím se určí Cesàrova limita toku jako $\lambda^2 V(z)$ v notaci 5.29 §5. Nevyplývá bodová konvergence v $t$.

**Dosah.** Výsledek uzavírá otázku existence druhého momentu v 5.28 pouze při přijetí silnějšího externího vstupu. Dává také přesnou hodnotu pro lineárně rostoucí posuny. Pokud existuje divergentní komponenta, její příspěvek je za F kladný. Z (B) neplyne nulovost pravé strany, zákaz jiných cyklů ani řešení Collatzovy domněnky. Pro $s/K\to\infty$ se tento důkaz zastaví u faktoru $(K+s)/K$.

### Výsledek B3 pro čas prvního synchronního setkání

Další důsledek používá přímo [5.29 §1](../../../docs/phase5.29-report.md). Při stejných vstupech pišme $A=\lambda^2\sum_C b_C^2$. Je-li $J_{K,t}$ váha dvojic z $E_K$, které se poprvé synchronně setkaly nejpozději v čase $t$, pak

$$
\sup_{0\le u\le1}\left|K^{-1}J_{K,\lfloor Ku\rfloor}-Au\right|\longrightarrow0.
$$

Skutečně, v označení citovaného oddílu je $P(t)=\sum_{l<t}\sum_C G_C(l)^2$. B1 a sčítatelná majoranta $L_*^2d_C^2$ dávají $P(t)=At+o(t)$. Také $\sup_{t\le K}\lvert J_{K,t}-P(t)\rvert=o(K)$ podle 5.29. Chybu $P(t)-At$ na konečném počátečním úseku vydělíme $K$, na zbytku ji po volbě úseku omezíme libovolně malým násobkem $t\le K$. Zaokrouhlení stojí nejvýše $A/K$. Případná změna konvence na ostrou nerovnost nemá vliv, protože jeden čas stojí stejnoměrně $o(K)$ podle 5.29.

Pokud $A>0$, po dělení celkovou vahou $E_K$ proto čas prvního synchronního setkání dělený $K$ konverguje v rozdělení k **rovnoměrnému zákonu na $[0,1]$**. Jde o páry vážené maskovanou energií. Netýká se to dvou rovnoměrně vybraných kladných celých čísel. Při $A=0$ tato normalizace z argumentu neplyne.
