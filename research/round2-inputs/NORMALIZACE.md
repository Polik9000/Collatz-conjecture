# Dva řezy míry prvního zásahu

Značky [B] a [E] v tomto textu označují Valbuenovy rukopisy
[Collatz basin densities](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex)
a [Positive semicontinuous density](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex).
Používám jejich značky rovnic a vět v TeXu. Všechna logaritmická měřítka jsou v přirozeném logaritmu. Píši $\lambda=\ln(4/3)$ a $\delta=\lambda/2$. Konstanta nazvaná $\lambda$ v D–B1 je zde $\delta$.

## 1. Nejprve cíl 5

Zkrácená mapa $T$ půlí sudá a na lichých dává $(3x+1)/2$. Na kladných lichých je $a(x)=v_2(3x+1)$, $U(x)=T^{a(x)}x$. Dráha $5,8,4,2,1,2,\ldots$ nemá návrat do 5. Při prvním zásahu z lichého $q$ po $t$ krocích $U$ uplynulo $A_t=\sum_{i<t}a(U^i q)$ kroků $T$ s právě $t$ lichými vstupy. Pro $c(x)=3x/(3x+1)$ a $W_t(q)=\prod_{i<t}c(U^i q)$ proto
$$
w_5(q)=W_t(q)=\frac{q}{5}3^t2^{-A_t},\qquad
\sigma(q)=w_5(q)/q=3^t2^{-A_t}/5.
$$
To je inverze součinu korekcí v [B], eq:ct-product. Při neúspěchu je váha nula. Čas nula přidává $1/5$. Rodiče jsou $(5\cdot2^{1+2j}-1)/3$, tedy $3,13,53,\ldots$. První z nich je násobek tří, přesto se v hloubce jedna započítá. Vyjde $h_1(5)=3\sum_{j\ge0}2^{-1-2j}/5=2/5$.

Následující rovnosti platí přesně pro celé $N\ge0$ (vlevo filtrujeme lichá $q$)
$$
\begin{aligned}
B(N)&=\sum_{q\le (4/3)^N}\frac{w_5(q)}q,\\
H(N)&=\sigma\{t\le N\}=\sum_{k=0}^N h_k(5)
 =\frac{F_5(N)}5=\frac15\sum_{k=0}^N\rho_k(5).
\end{aligned}
$$
$F_5$ je první zásah v důkazu [B], thm:ct-canonical-identification, nikoli množina maskovaných cílů. Každé $q$ se započte nejvýše jednou právě díky absenci návratu. Identitu s $\rho_k$ dokazuje §2. V limitech nelze z konečných rovností samotných zaměnit filtry.

## 2. Libovolný kladný lichý cíl $z$

Nezávislé $G_i$ mají $\Pr(G_i=a)=2^{-a}$ pro celá $a\ge1$. Definujme
$$
B_k^{\rm ter}=\sum_{i=1}^k3^{i-1}2^{-(G_1+\cdots+G_i)}
\bmod 3^k,\qquad \rho_k(v)=3^k\Pr(B_k^{\rm ter}=v\bmod 3^k).
$$
Platí $\rho_0=1$. Pro každé $k$ se exponenty v definici berou od kořene směrem k předkům. Podmínění na první exponent dává
$$
\rho_{k+1}(v)=\sum_{a\ge1:\,2^av\equiv1\bmod3}3\,2^{-a}\rho_k((2^av-1)/3).
$$
Dělení třemi snižuje přesnost o jeden řád. Každý celočíselný předchůdce je kladný lichý a jeho exponent je přesně $a$, protože $v$ je liché. Rekurze tudíž dává bijekci se slovy čtenými od cíle ke zdroji. V opačném pořadí jde o skutečné exponenty dráhy. Zkrácením součinu jako u 5 dostáváme, i pro periodické cíle,
$$
h_k(z)=\rho_k(z)/z=\sum_{U^k q=z}W_k(q)/q,\qquad
h_{k+l}(z)=\sum_{U^k v=z}\frac{W_k(v)}v\rho_l(v). \tag{1}
$$
Přeskupení konvergentních nezáporných řad je přípustné. Máme $\rho_k\le3^k$. Pro $3\mid z$ je $h_k(z)=0$ při $k>0$, návštěvníci při všech startech tvoří jen dyadický paprsek a $D_z=0$.

| Průměr nebo míra | Přepočet |
|---|---|
| Rovnoměrná na všech $3^k$ zbytcích | Hustota $\rho_k$, střední hodnota 1. |
| Rovnoměrná na $2\cdot3^{k-1}$ jednotkách, $k\ge1$ | Hustota téže pravděpodobnosti je $(2/3)\rho_k$. Samotná $\rho_k$ má zde průměr $3/2$. |
| Referenční funkce $\varrho_k$ z [B], eq:ct-fan-mixing-input | Plný průměr $2/3$. Podobné značení neopravňuje k záměně zákonů. |
| Všechna kladná $q$ | $D_z=\lim_{X\to\infty}(\ln X)^{-1}\sum_{q\le X}w_z(q)/q$, pokud existuje. |
| Jen lichá $q$ | Součet dělený $\ln X$ má limitu $D_z/2$. Relativní lichá hustota užívá $2/\ln X$. |

Ve dvou řádcích s hustotami je $w_z(q)$ pro **všechny** kladné starty součin $c(x)$ přes liché odchody před prvním zásahem v $T$, s nulou při neúspěchu. Pro lichý start je to přesně součin po $U$. Je-li $q=2^j q_0$ s lichým $q_0$, úvodní půlení nemůže lichý cíl zasáhnout před $q_0$ a nepřidá žádnou korekci.

Poslední řádek plyne odečtením $\frac12\sum_{q\le X/2} w_z(q)/q$, neboť $w_z(2q)=w_z(q)$ pro lichý cíl. Obráceně se sečtou dyadické posuny lichého součtu s faktory $2^{-j}$ a zbytek od $j>J$ má po normalizaci limsup nejvýše $2^{-J}$. Existuje-li přirozený vážený průměr jako v [E], stejnou logaritmickou limitu dává částečná sumace. Obrácený přechod tím zdůvodněn není.

## 3. První zásah, návraty a limity

Pišme $H^*(N)=\sigma\{t_{\rm první}\le N\}=F_z(N)/z$. Pro cíl bez kladného návratu $H=H^*$. Při nejmenší periodě $r$ v čase $U$ označme $\ell=A_r(z)$ a $\beta=3^r2^{-\ell}=W_r(z)<1$. Potom
$$
H(N)=\sum_{k=0}^Nh_k(z)=\sum_{j=0}^{\lfloor N/r\rfloor}\beta^jH^*(N-rj).
$$
Stačí přiřadit každému výskytu jeho první návštěvu a počet celých návratů. Pro $z=1$ jsou $r=1,\ell=2,\beta=3/4$, tedy faktor $G_1=4$. Už $h_1(1)=1$ obsahuje návrat o váze $3/4$, nová část je $1/4$. V [B] se faktor jmenuje $B_z$, v [E] $G_z$. Pro liché cíle se nepřidává člen $e_z$ z [B] pro sudý cíl.

**Co přesně plyne z primárního důkazu.** [B], prop:ct-weighted-density dává $B(N)/N\to\delta D_z$. Pro druhou limitu [B] používá navíc prop:ct-time-law. Při každém pevném $z,\epsilon>0$ má mezi lichými návštěvníky výjimka z $|t_{\rm první}-\ln q/\lambda|\le\epsilon\ln q/\lambda$ absolutní logaritmickou hustotu nula. Její vážený příspěvek do $z2^{6N}$ je $o_z(N)$. Nad tímto prahem lem:ct-endpoint-tail dává pro počítané první zásahy nejvýše $9(64/81)^N/(8z)$, protože $q\le z2^{A_k}3^{-k}$ a $\mathbb E(3/2)^{G_i}=3$. Pro $0<\epsilon<1$ lze tedy sevřít $H^*(N)$ mezi výškové řezy s logaritmy $\lambda N/(1+\epsilon)$ a $\lambda N/(1-\epsilon)$ až na $o_z(N)$. Po $N\to\infty$ a pak $\epsilon\downarrow0$ vyjde
$$
 B(N)/N,\ H^*(N)/N\to\delta D_z,\qquad
 H(N)/N\to G_z\delta D_z. \tag{2}
$$
Zde $G_z=1$ bez návratu a $G_z=(1-\beta)^{-1}$ jinak. Geometrické dominanci stačí $H^*(N)=O_z(N+1)$ z téhož odříznutí a harmonického součtu. Posun délky průměru z $N$ na $N+1$ je asymptoticky neškodný po této identifikaci.

**Kontrola závislosti.** Citace thm:ct-canonical-identification by převzala také uvedený zákon podle výšky zdroje. Ten není zákonem při každé pevné hloubce ani větou thm:ct-inverse-height-clock o nekonečné inverzní cestě. V [E] používá prop:marked opět výjimku podle zdroje a navíc periodicky značené průměry. Ani v jednom případě nevzniká důkaz hodin z pouhé existence $D_z$. Zákon na každé hladině z 5.30 v (2) použit není.

## 4. Jaký předpoklad stačí pro skutečné supremum

**Podmíněná věta.** Pro $\mathcal B_v$ označme množinu všech kladných startů zasahujících $v$ pod $T$, včetně času nula. Nechť pro všechny neperiodické liché jednotky $v$ platí
$$
\underline d_{\log}\mathcal B_v\ \ge c_0/v \qquad(c_0>0\ \text{společné}). \tag{Flog}
$$
Stačí i F z 5.27, jelikož pro lichý cíl jsou návštěvníci pod obyčejnou a zkrácenou mapou stejní a dolní přirozená hustota je nejvýše dolní logaritmická. Pro každý pevný neperiodický lichý cíl pak
$$
h_k(z)\le(2/c_0)\,\underline d_{\log}\mathcal B_z\quad(k\ge1).
$$
Vskutku, v (1) vezměme $l=1$ a hloubku $k-1$. Platí $\rho_1(v)=0,1,2$ ve třídách $0,1,2$. Každé použité $v$ je neperiodické. Dvě různá $v$ ve stejné hloubce jsou nesrovnatelná, protože kladný posun mezi nimi by vynutil návrat $z$. Jejich množiny návštěvníků jsou disjunktní a leží v $\mathcal B_z$. Sečteme dolní limity pro konečnou podmnožinu a pak vezmeme supremum. Pro pevný kořen stačí (Flog) na jeho vlastních jednotkových předcích včetně kořene, s konstantou závislou na kořeni. Pouhá kladnost po bodech tento výpočet nedává.

**Silnější varianta [B].** Při existenci vážených hustot a společném $D_s\ge b_*/s$ na neperiodických lichých jednotkách platí pro každý lichý cíl i s návraty
$$
a_k(z)/z=H^*(k)-H^*(k-1)\le64D_z/b_*,\quad k\ge1.
$$
Seskupme první zásahy podle $y=Uq$. Pro dané $y$ se příspěvky před dělením $z$ rovnají $3\cdot2^{-a(q)}$ krát koeficient prvního zásahu z $y$. Jejich součet je nejvýše trojnásobek tohoto koeficientu. Ze tří po sobě jdoucích přípustných exponentů počínaje 1 či 2 vyjdou $s,4s+1,16s+5$, po jednom v každé třídě modulo tři. Nejvýše jeden je periodický. Zvolme neperiodickou jednotku $s_y$ s exponentem nejvýše 6. Předsazení nezpůsobí dřívější zásah, jinak by $s_y=z$ bylo periodické. Její koeficient je alespoň $3/64$ násobek koeficientu z $y$.

Pro různá $y$ jsou vybraní předci různí. Návštěvníci těchto předků se nepřekrývají, neboť zásah $z$ před návštěvou $s_y$ by učinil $s_y$ periodickým a jinak se první časy sčítají. Na každé větvi se násobí váhy. Tudíž $\sum_y w_z(s_y)D_{s_y}\le D_z$ nejprve pro konečný výběr. Použití společné meze a přechod k supremu dávají tvrzení. Toto je argument prop:ct-first-hit-depth-bound. Na masce bez návratu do $k$ včetně je koeficient právě $h_k$ po dělení $z$. Bez této masky pro periodické $z$ se musí započíst návraty.

V [B] plyne $b_*=3/(128K_{\rm seed}P_0)$ z thm:ct-inverse-linear-basin-floor a lem:ct-packing. Mez používá Mazurův vážený výběr předků a vyvážené splynutí sousedů ze Said Duranovy práce. Nijak nevyužívá zákon inverzních hodin. Nejde o numericky vyhodnocenou konstantu. Odvození suprema zde zůstává vůči (Flog) podmíněné.
