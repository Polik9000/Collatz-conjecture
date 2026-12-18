# M | První synchronní setkání a obě míry

[Posuzovaný text X](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/MEETINGS.md) používá $U$ na kladných lichých, $a(v)=v_2(3v+1)$, $c(v)=3v/(3v+1)$, $W_t(q)=\prod_{i<t}c(U^i q)$. Označme $\mu_{z,t}(q)={\bf1}_{U^t q=z}W_t(q)/q$, $h_t(z)=\sum_q\mu_{z,t}(q)$. Případ $t=0$ zahrnuje jen $z$ s váhou $1/z$. Na uspořádaných dvojicích položme

$$\nu_K=\sum_{\substack{y<3^K\ {\rm liché}\\ U^j y\ne y,\ 1\le j\le K}}\mu_{y,K}^{\otimes2}.$$

První rovnost ve stejném čase je $\tau\ge0$. $D_t$ a $L_t$ sčítají přes $i<t$ indikátory různých exponentů a absolutní rozdíly exponentů. Po $\tau$ oba součty stojí. V celém textu $\lambda=\ln(4/3)$, v D–B3 značí jejich $\lambda$ naši $\lambda/2$.

## M2 | Kontrola přenosu

Pro pevný lichý $z$ bez kladného návratu stačí $H_*=\sup_t h_t(z)<\infty$ a následující průměrovaná hypotéza pro každé pevné $0<\eta\le1,\epsilon>0$.

$$
\sum_{\eta K\le t\le K}\mu_{z,t}\left\{\max_{i\le t}|\ln U^i q-\ln z-\lambda(t-i)|>\epsilon t\right\}=o(K). \tag{Cav}
$$

(C) v X ji dává sečtením. Pro $3\mid z$ je při $t>0$ míra nulová. Dokazuji, že v součtu $\sum_{\eta K\le t\le K}\mu_{z,t}^{\otimes2}$ mají výjimky z

$$
\max_{l\le t}\left|\sum_{i<l}\big(f(a(U^i q),a(U^i r))-\mathbb E f(G,G')\big)\right|\le\epsilon t
$$

hmotnost $o(K)$ pro každé pevné omezené $f$ i pro $f(a,b)=|a-b|$. $G,G'$ jsou nezávislé s pravděpodobnostmi $2^{-j}$ pro $j\ge1$. Při omezení na $\tau=t$ se výjimečná hmotnost může pouze snížit. Tím nevzniká pravděpodobnostní tvrzení v každé vrstvě.

**Plná ternární míra.** V opačném pořadí exponentů položme
$B_m=\sum_{j=1}^m3^{j-1}2^{-G_1-\cdots-G_j}$ a $\rho_m(v)=3^m\Pr(B_m\equiv v\bmod3^m)$. První číslice vynutí dělitelnost $2^{G_1}v-1$ třemi, podíl je kladný lichý, po vydělení zbývá přesně následujících $m-1$ podmínek. Inverze je jednoznačná a z lichosti cíle má předepsaný exponent. Teleskopicky $W_m(q)/q=3^m2^{-\sum a_i}/v$. Tedy $h_m(v)=\rho_m(v)/v$. Jde o nezávislost při sčítání všech slov před kongruencí.

V [Tao, propozice 1.14, (1.26)–(1.27)](https://arxiv.org/pdf/1909.03562#page=11) je v buňce průměr $3^{l-m}\sum_{v'\equiv v\bmod 3^l}\Pr(B_m=v')$. Projekce má zákon $B_l$, takže po dosazení je levá strana přesně $3^{-m}\sum_v|\rho_m(v)-\rho_l(v)|\ll_A l^{-A}$ pro $1\le l\le m$. Sčítá se přes **všechny** zbytky. Pro $R>2\cdot3^l$ je na $\rho_m>R$ hodnota $\rho_m\le2|\rho_m-\rho_l|$, pro $m<l$ je ocas prázdný. Tudíž

$$\omega(R)=\sup_m3^{-m}\sum_{v\bmod3^m}\rho_m(v){\bf1}_{\rho_m(v)>R}\to0.$$

Pro důkaz stačí tato stejnoměrná integrovatelnost. Na $I=[e^{dK},e^{CK}]$ s $e^{dK}\ge3^m$ mají těžké třídy celkovou váhu $\sum_{v\in I}\rho_m(v){\bf1}_{\rho_m>R}/v\ll_C(K+1)\omega(R)$. Na každém dyadickém dílu od $Y$ stačí počet $Y/3^m+1$ a váha $1/Y$. Při dolní hranici pod modulem by tato úvaha bez změny neplatila.

**Pořadí řezů a jediné započtení.** Zvolme $\gamma<\eta/2$ malé vůči $\epsilon\eta/(1+\|f\|_\infty)$, $d=\lambda\gamma/2$, potom $0<\kappa<\gamma$ s $4\kappa\ln2<d$. Blok má $m=\lfloor\kappa K\rfloor$ kroků, ponechme úplné bloky od nuly s koncem do $t-\gamma K$. Pro velké $K$ je jich nejvýše $J=\lceil2/\kappa\rceil$. Mimo výjimku z (Cav) s tolerancí $d$ jsou hranice v $I$ pro pevné dost velké $C$. Ztráta při přechodu na dvojice je nejvýše $2H_*$ krát součet výjimek.

Zapomeňme cíl a přenášejme míru $1/q$ všech lichých zdrojů v $I$, násobenou průběžně $c$ a omezovanou na povolené hranice. Z majoranty $C_j/v$ získáme v dalším řezu $C_j\rho_m(v)/v$. Odstraníme $\rho_m>R_j$, čímž ztratíme nejvýše $C' C_j(K+1)\omega(R_j)$ a získáme $C_{j+1}=C_jR_j$, $C_0=1$. Pro předem dané $\xi>0$ volme postupně $R_j$ tak, aby $C'C_j\omega(R_j)<\xi/J$. Až po volbě všech konstant pošleme $K$ do nekonečna. Společný řez by vyžadoval rychlost nepoužitou v tomto důkazu.

Konkrétní $q$ dosáhne $z$ nejvýše jednou, včetně případu, kdy $z$ později vstoupí do cyklu. Pro stejnou hranici tedy součet finálních vah přes časy nepřevyšuje přenesenou váhu do řezu. Pro odstranění jedné souřadnice partner stojí nejvýše $H_*$. Pro celý pár na začátku daného bloku stačí přímo součin obou majorant, neboť i stejný zdrojový pár patří nejvýše jednomu času. U $z=1$ toto zdůvodnění selže už pro $q=1$. Vypuštění cíle je horní odhad kladných vah, žádná podmíněná nezávislost se nepoužívá.

**Odchylky.** Na každém z $O(K^2)$ dyadických obdélníků je váha dvojice lichých tříd modulo $2^{3m+1}$ nejvýše konstantou krát $C_j^2$ krát její rovnoměrná lichá součinová pravděpodobnost. Stačí rozšířit okraj a použít $Y\ge e^{dK}\ge2^{3m+1}$. Slovo s celkovým exponentem $A\le3m$ určuje jedinou lichou třídu modulo $2^{A+1}$. První exponent vyžaduje $3q+1\equiv2^a\bmod 2^{a+1}$, na této třídě se další lichá čísla mění o $2\cdot3$ na každý krok parametru, tedy bijektivně v dalších binárních číslicích. Indukcí vyjde podíl $2^{-A}$. Zbytek má přesně pravděpodobnost $\Pr(\sum G_i>3m)\le[2(3/4)^3]^m$. U dvou kopií stačí součet chyb. Pro centrované omezené $f$ je pravděpodobnost odchylky nad $\epsilon' m$ v kterémkoli prefixu $O(m e^{-c_{\epsilon',f}m})$ z Hoeffdingovy nerovnosti po součtu přes délky. Konstantní funkci řešíme přímo. Po sečtení obdélníků a bloků jde stále o $o(1)$. Na dobré části se nasčítá nejvýše $\epsilon' K$ a na konci $2\|f\|_\infty((\gamma+\kappa)K+1)$. Volby je učiní dohromady menšími než $\epsilon\eta K$. Celkem zůstává $O_z(\xi K)+o(K)$, pak $\xi\downarrow0$.

**Neomezený test.** Platí
$\ln(z/q)=t\ln3-\ln2\sum a_i-\ln W_t(q)$.
Odchody se před zásahem neopakují, jinak by se opakoval i $z$. Proto $0\le-\ln W_t\le(1+\ln t)/3$. V (Cav) stačí nyní začátek, a tak $\sum a_i/t$ leží v každé pevné toleranci kolem 2 až na hmotnost $o(K)$. Na dvojicích použijeme omezený výsledek pro obě $\min(a,B)$ a pro absolutní rozdíl ořezů. Součet neodečtených kladných ocasů po dělení $t$ je nejvýše $2(2-\mathbb E\min(G,B))$ plus libovolná pevná tolerance. To platí i jako chyba každého prefixu. Stejnou mez má chyba střední hodnoty. Nejprve zvolíme dost velké pevné $B$, pak malé tolerance a nakonec $K\to\infty$. Užití samotné omezené verze bez kontroly celkového součtu by nestačilo.

## M4 | Který směr řezů se přidává

Na návštěvnících pevného neperiodického $z$ nechť $t=T_z(q)$, $\sigma(q)=W_t(q)/q$, $B(N)=\sigma(\ln q\le\lambda N)$ a $H(N)=\sigma(t\le N)$. V X je (T) nerovnost $\limsup(B-H)/N\le0$.

1. Pro $t\le K$ lze zahodit $\ln q>6K$. Z $q\le z2^{A_t}3^{-t}$, $A_t=\sum a_i$, a momentu $\mathbb E(4/3)^G=2$ plyne v jedné vrstvě horní mez $z^{-1}6^K(4/3)^{-(6K-\ln z)/\ln2}$. Exponent klesá, neboť $6\ln(4/3)>\ln6\ln2$. Součet je $o(1)$.
2. Pro $0<d<1$ použijme stejný přenos v jedné souřadnici na $[e^{dK},e^{8K}]$. Až na $\sigma$-hmotnost $o(K)$ platí pro každé pevné $\zeta>0$

   $$|\ln U^l q-\ln q+\lambda l|\le\zeta K \tag{5}$$

   až do prvního výstupu včetně, nejvýše do zásahu a času $K$. Skutečně na začátku bloku uvnitř pásu otestujeme všech $m$ prefixů i při dřívějším zásahu. Pro $G-2$ je logaritmus momentové funkce $O(s^2)$ kolem nuly. Pro obě znaménka a dost malé pevné $s>0$ tedy pravděpodobnost chyby $>\zeta' m$ v některém prefixu klesá exponenciálně. Použijeme i řez $A_m\le3m$ jako výše. Cena se platí vahou **na začátku** bloku, nikdy menší vahou za zásahem. Řezy $\rho_m$ se uplatní pouze na dokončených úsecích s hranicí v pásu. Zahrnutím posledního neúplného bloku činí odchylka součtu nejvýše $2\zeta'K$, logaritmická oprava před výstupem nejvýše $Ke^{-dK}/3$. Horní výstup je nemožný z $U(v)\le2v$. Toto je důvod, proč platí odhad také pro samotný krok opuštění.
3. Pro $\ln q>\lambda t+\delta K$ zvolme $d,\zeta<\min(1,\delta/3)$. Podle (5) nelze odejít spodem ani dorazit do pevného $z$. Takové rychlé zásahy mají hmotnost $o(K)$. Harmonická váha pásu $\lambda N<\ln q\le(\lambda+\delta)N$ je nejvýše $\delta N+O(1)$. Po $\delta\downarrow0$ tedy $F_N=\sigma(t\le N,\ln q>\lambda N)=o(N)$ bez (T).
4. Přesná bilance je $B-H=S_N-F_N$ pro $S_N=\sigma(t>N,\ln q\le\lambda N)$. Podmínka (T) je nyní ekvivalentní $S_N=o(N)$. Pro $t\le K$ s $\lambda t-\ln q>\delta K$ se mezi $\ln q/\lambda$ a $t$ vejde bod $\lfloor iK/J\rfloor$ s $1\le i\le J$, $J>2+2\lambda/\delta$ pevné. Konečný součet mezí $S_N$ spolu s bodem 3 dává $|\ln q-\lambda t|\le\delta K$ mimo $o(K)$.
5. Pro $\eta K\le t\le K$ volme $0<\gamma<\eta/2$, pak $d,\delta,\zeta<\lambda\gamma/4$. Až do $\lfloor t-\gamma K\rfloor$ nemůže nastat ani první dolní výstup podle (5). Chyba vůči profilu je do té doby nejvýše $(\delta+\zeta)K+\ln z$. Na konci stačí $0\le\ln U^i q\le(\lambda\gamma+\delta+\zeta+\gamma\ln2)K+O_z(1)$ a obdobná mez očekávané výšky. Pro dost malé $\gamma$ vzhledem k $\epsilon\eta$ máme (Cav). Teprve M2 potřebuje omezení partnera.

**Výhrada k výrazu „slabší“ v X, úvod a §5.** Implikace M4 je správná. (T) samo požaduje kontrolu i pro $t$ libovolně větší než $N$. Z formálního $o(1)$ v každém čase v (C) ji nelze získat prostým součtem. Například abstraktní vrstvy s jediným zdrojem $q=2t+1$ váhy $1/q$ mají omezené hmotnosti a každá výjimka má hmotnost $o(1)$, ale $H(N)=O(\ln N)$, $B(N)\sim\lambda N/2$. Naopak pokud jsou $q$ všechna lichá čísla v pásu $\lambda t<\ln q\le\lambda(t+1)$ jen pro $t=2^j$, s vahou $1/q$, dostaneme (T) a omezenost, i kdyby v každé takové vrstvě celý vnitřní profil selhával. Oba modely testují výroky o mírách, nejsou to dráhy $U$. Striktní logické uspořádání (C) a (T) na skutečných drahách se tím nedokazuje.

V aplikaci 5.28 §3 dávají lichá vážená hustota $D_z$ a obyčejná Cesàrova stopa $B(N)/N,H(N)/N\to\lambda D_z/2$. **Žádný další předpoklad oproti této sadě** tedy nevzniká. Ještě příměji, [Valbuena, ct-time-law](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex) při přijetí svého výroku dává $S_N=o(N)$ pro $\ln q\le(1-\delta)\lambda N$ z nulové logaritmické hustoty výjimek. Zbytek stojí $O(\delta N+1)$. Dokonce po horním řezu z bodu 1 dává rovnou bod 4 s relativní tolerancí $\delta/6$. Přínosem je přenos na vnitřní profil a páry při slabších potřebách než úplná sada pro 5.30. Nevzniká bodový zákon všech vrstev.

## M3 | Globální limitní míra

Zde odděluji tři postačující vstupy.

- Lokální M2 pro každý pevný neperiodický lichý cíl.
- Lokalizace prvního stavu $z_*$ z 5.29 §3, tedy $\lim_{B\to\infty}\limsup_K\nu_K(z_*>B)/K=0$.
- Slabá konvergence první souřadnice $\tau/K$ při míře $\nu_K/K$ k $A\,du$ na $[0,1]$. D–B3 dává dokonce stejnoměrnou konvergenci distribučních funkcí.

Na konečné množině cílů periodické $z_*$ vypadnou, neboť i konečný stav by se vrátil v zakázaném čase. Pro ostatní je příspěvek při $\tau=t$ nejvýše lokální součin, následné společné pokračování přidá $W_{K-t}(z_*)^2\le1$ a masku. Po konečném součtu a limitě lokalizace máme na $\tau\ge\eta K$ mimo hmotnost $o(K)$ libovolnou pevnou přesnost pro

$$D_\tau/\tau\to 1-\sum_{j\ge1}4^{-j}=2/3,\qquad
L_\tau/\tau\to4-2\sum_{j\ge0}4^{-j}=4/3.$$

Pro každou omezenou spojitou funkci použijme stejnoměrnou spojitost na kompaktním okolí úsečky a omezenost na zbytku. Oblast $\tau<\eta K$ stojí po normování nejvýše $A\eta+o(1)$. Dostaneme po $\eta\downarrow0$

$$K^{-1}(\tau/K,D_K/K,L_K/K)_*\nu_K\Rightarrow A\int_0^1\delta_{(u,2u/3,4u/3)}\,du.$$

Při $A>0$ lze normalizovat na pravděpodobnost a dostaneme rovnoměrné marginály na $[0,2/3]$ a $[0,4/3]$. Při $A=0$ nikoli. Pro $aK<\tau\le bK$, $0<a<b\le1$, zůstává hlavní člen $A(b-a)K$ na pevném okolí $2/3$, kdežto $D_\tau\le\tau/2$ nese $o(K)$. Pro spor by horní i dolní odhad musely platit na stejné množině při $A>0$.

**Kontrola zdroje konstanty.** V [D, B1 a B3](https://github.com/Polik9000/Collatz-conjecture/blob/b83b6fcdb2755c768a96d250d1077d2b7e6c7b19/research/astra-review/04-literature/ORBIT-RESULTS.md) je potřebná absolutní Cesàrova konvergence (V). [Valbuena, cor:integer a eq:g](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex) má $g(z)=(\lambda/2)G_z zD_z$ a $G_z=1$ právě bez návratu. Vydělení $z$ převádí $\rho_k$ na $h_k$. Přechod z plného průměru na liché využívá $w_z(2q)=w_z(q)$ pro lichý cíl, odečtení sudých a částečnou sumaci. Absolutní konvergence v rukopisu vychází z dolní polospojitosti obálky s hodnotou $g$ a ze znaménkové stopy přes identitu $|x-g|=x+g-2\min(x,g)$. Samotná znaménková stopa k tomu nestačí.

Při převzetí 5.27–29 jsou na pevném divergentním ocase $x_i$ funkce $G_i(l)=h_{i+l+1}(x_i)$ pro $i+l\ge0$ (jinak nula) stejnoměrně blízké limitě $G_C$ při $i\to\infty$ a $D_{x_i}\to b_C$. Pro $l=0,\ldots,K-1$ použijme (V) s **pevným** posunem $i+1$. Horní limita průměrné absolutní odchylky $G_C$ od $\lambda b_C/2$ je nejvýše $\|G_i-G_C\|_\infty+\lambda|D_{x_i}-b_C|/2$. Teď lze poslat $i\to\infty$. Omezenost dává i druhý moment. Majoranta $L_*^2 d_C^2$ je sčítatelná z $\sum_C d_C\le1$, a tak

$$P(t)=\sum_{l<t,\ l\ge0}\sum_C G_C(l)^2=At+o(t),\qquad A=\lambda^2\sum_C b_C^2/4.$$

Z 5.28 §4 a 5.29 §1 je $\sup_{t\le K}|\nu_K(\tau\le t)-P(t)|=o(K)$. Chyba $o(t)$ je po dělení $K$ stejnoměrná rozdělením na pevný začátek a zbytek. To dokazuje požadovaný vstup. Převzaté jsou profilová aproximace včetně F, lokalizace, hustoty, mez první návštěvy, součet $5(K+1)$ a odříznutí cílů bez malého předka (ct-cylinder-head-mass, ct-masked-energy-cut). Vstupy rukopisů včetně dalších výsledků o hustotách ani jejich formální sestavení zde neprohlašuji za nezávisle dokázané. JF ani věta o posunech D–B2 pro rostoucí posun nejsou nutné. U 5.30 §§1–2 alternativní cesta k (C) oprávněně nahrazuje nejednotkový list $q$ číslem $4q+1$, čímž se změní poslední zpětný exponent o 2 a váha se vydělí čtyřmi. Její vstup o nekonečné inverzní cestě se v M4 nepoužívá.

## M1 | Nepodmíněná hmotnost řídkých změn

Pro $t>0$ a $\tau=t$ poslední krok mění exponent, neboť stejná větev je prostá. Položme $H=\log_2(1+\max(q,r))$, $\alpha=\log_2 3$. Před setkáním dělí na shodném úseku délky $l$ od času $i$ číslo $2^l$ nenulový rozdíl vstupů. Z růstu $U(v)+1\le3(v+1)/2$ máme $i+l+1\le\alpha i+H+1$. Po $d=D_t$ změnách je $t\le(H+1)\sum_{j<d}\alpha^j$. Pro $d\le(1-\epsilon)\log_\alpha t$ je tedy $H\gg t^\epsilon$, pro pevný limit $d$ dokonce $H\gg_d t$.

V $2^k\le r=\max(q,r)<2^{k+1}$ dá volba míst a kladných náhrad nejvýše $\binom td\binom{k+1+2t}d$ slov při pevném $q$, neboť součet exponentů z $r$ je nejvýše $k+1+2t$. Zpětně je pro dané slovo a cíl nejvýše jedno $r$. Po obou orientacích je vrstva v míře $1/(qr)$ omezena

$$2(1+(k+1)\ln2)2^{-k}\sum_{d\le(1-\epsilon)\log_\alpha t}\binom td\binom{k+1+2t}d.$$

Logaritmus všeho kromě $2^{-k}$ je $O(\ln t\ln(k+2t))=o(k)$ stejnoměrně pro $k\gg t^\epsilon$ (zde $\ln t=O_\epsilon(\ln k)$). Geometrický ocas dává $\exp(-c_\epsilon t^\epsilon)$, při pevném limitu změn exponenciální pokles. Stačí i bez masky a bez korekcí. Součet přes $\tau\ge\eta K$ je $o(1)$. Při pouhé rovnosti v čase $t$ by prošel pár $(1,1)$, takže podmínka prvního setkání je podstatná. Oproti 5.32 jde o součet přes oba zdroje, oproti E3 se připouští skutečná rovnost v posledním kroku. Žádné tvrzení o běžných dvojicích se z této úzké třídy neodvozuje.

## Q3 | Přímá kontrola lokalizace a alternativní důkaz M3

Následující argument jsem doplnil pro oddělení skutečně potřebných vstupů. Zpřesňuje kontrolu prostorového ocasu i pro stavy, které později vstoupí do cyklu. Využívá rozklad přes různé předchůdce z [5.29 §4](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.29-report.md), ale sčítá přímo přes všechny stavy ještě před výběrem divergentních komponent.

### První místo setkání má sčítatelnou majorantu

Pro neperiodický lichý $v$ předpokládejme existenci

$$D_v=\lim_{R\to\infty}\frac{2}{\ln R}
\sum_{\substack{q\le R\ {\rm liché}\\q\ \rm navštíví\ v}}\frac{W_{T_v(q)}(q)}q,$$

kde $T_v$ je čas první návštěvy. Budeme potřebovat společný odhad pro $k\ge1$ a $v$ bez návratu v časech $1,\ldots,k$,

$$h_k(v)\le L_*d_v^*,\qquad d_v^*=
\begin{cases}D_v&v\text{ neperiodický},\\1&v\text{ periodický}.\end{cases} \tag{Q3a}$$

V [tao-basin-densities, ct-first-hit-depth-bound, ct-finite-return-cylinder-bound](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex) není na výšku $v$ žádný řez. Toto je zde externí předpoklad. Odhad pouze pro $v<3^k$ by pro další krok nestačil. Definujme

$$R(z)=\sum_{\substack{Uu=Uv=z\\u\ne v}}d_u^*d_v^*.$$

Tvrdím, že $\sum_z R(z)\le3$. K důkazu rozdělme uspořádané dvojice předchůdců do tří tříd.

1. Oba předchůdci jsou neperiodičtí. Označme množinu všech lichých návštěvníků $v$ jako $P_v$. Obdélníky $P_u\times P_v$ pro všechny tyto trojice $(z,u,v)$ jsou disjunktní. Skutečně pokud by dvojice zdrojů patřila i k $(z',u',v')$, při $z=z'$ jsou neperiodičtí předchůdci na každé cestě jednoznační. I kdyby se $z$ opakovalo, další předchůdce při návratu už je periodický. Při $z\ne z'$ musí oba cíle na cestách ležet ve stejném pořadí, ledaže leží na stejném cyklu. V něm však dvě první vstupní hrany z neperiodických stavů na jedné cestě nejsou možné. V témže pořadí obě cesty z dřívějšího cíle sledují totožné pokračování. Nemohou přijít do pozdějšího poprvé přes různé neperiodické předchůdce. To dokazuje disjunktnost i pro různé časy návštěv. Na každé konečné rodině obdélníků použijeme součin dvou měr $2/(q\ln R)$ na lichých $q\le R$ o hmotnosti $1+o(1)$. Váhy $W$ je jen zmenší. Limitou a supremem přes konečné rodiny vyjde příspěvek nejvýše 1.
2. Je-li $u$ periodický, je $z$ na témže cyklu a $u$ je jeho jediný cyklický předchůdce. Pak $v$ je neperiodický a hrana z $v$ je prvním vstupem do cyklu. Množiny $P_v$ těchto vstupů přes **všechny** cykly jsou disjunktní, takže $\sum_v D_v\le1$. Každé $v$ určuje $z$ i $u$.
3. Pro periodické $v$ využijeme opačné pořadí. Třída se dvěma různými periodickými předchůdci je prázdná.

Při $\tau=t\ge1$ dá poslední krok přes dvojici $u\ne v$ do $z$ přesně součin $c(u)h_{t-1}(u)c(v)h_{t-1}(v)$, násobený následným $W_{K-t}(z)^2$ a indikátorem koncové masky. Různost v $t-1$ vylučuje každou dřívější synchronní rovnost. Na masce se žádný z předchůdců nevrátí do $t-1$, jinak by se v témže počtu kroků vrátil koncový stav. Pro $t\ge2$ už tedy stačí (Q3a), pro $t=1$ máme $h_1(z)^2\le4/z^2$ přímo z ternární číslice. Čas 0 má nejvýše $1/z^2$. Pro první společný stav $z_*$ tudíž platí

$$\sup_{K\ge1}\frac{\nu_K(z_*=z)}K
 \le 5/z^2+L_*^2 R(z),\qquad
\sum_{z\ {\rm liché}}\sup_{K\ge1}\frac{\nu_K(z_*=z)}K
 \le 5\pi^2/8+3L_*^2. \tag{Q3b}$$

Tím je dokázána i lokalizace s horním supremem místo horní limity. Přirozená hustota spočetného sjednocení nikde nevystupuje.

### Limita bez předchozí znalosti rozložení časů

K předchozím dvěma vstupům přidejme pouze pro každý pevný **divergentní** lichý stav $v$ vztah

$$\frac1K\sum_{k=0}^{K-1}|h_k(v)-(\lambda/2)D_v|\to0.\tag{V}$$

Pro $3\mid v$ je $D_v=0$ a kladné hloubky mají nulovou hmotnost. Pro neperiodickou jednotku jde o přesně přepočtenou rovnici eq:cesaro-absolute z výše odkazovaného rukopisu. Zde ji předpokládám. Pro $\tau=t\ge2$ při pevném divergentním $z$ označme součet přes různé předchůdce před společným pokračováním $\Phi_t(z)$. Na každém pevném páru lze podle (V) v průměru absolutních chyb nahradit obě $h_{t-1}$ hodnotami $(\lambda/2)D$. Rozklad rozdílu součinů využívá omezenost obou činitelů. Součet umožní majoranta $(L_*^2+\lambda^2/4)R(z)$, čtená po dvojicích.

Položme $W_\infty(z)=\lim_j W_j(z)$ a $m(z)=W_\infty(z)D_z$. Pro všechna $0\le t\le K$ maska na pokračování z pevného divergentního $z$ nakonec projde, neboť $U^{K-t}z+1\le(3/2)^K(z+1)<3^K$ pro velká $K$. Nahrazení $W_{K-t}^2$ limitou stojí po dělení $K$ jen Cesàrovu chybu z omezené konvergentní posloupnosti. Tedy příspěvek v $aK<t\le bK$ po dělení $K$ má pro $0\le a<b\le1$ limitu

$$ (b-a)\frac{\lambda^2}{4}\sum_{Uu=Uv=z,\ u\ne v} m(u)m(v),$$

protože $W_\infty(u)=c(u)W_\infty(z)$. U pevného periodického $z$ maska nakonec všechny časy vyloučí. U přísně předperiodického zbude nejvýše pevný počet posledních časů, tedy nula v limitě. Přes $z$ sčítáme podle (Q3b). Diagonála po dělení $K$ mizí. Výsledkem je první marginála $A'\,du$, kde

$$A'=\frac{\lambda^2}{4}\sum_{z\ {\rm divergentní}}\sum_{Uu=Uv=z,\ u\ne v}m(u)m(v).$$

Pro pevný divergentní $z$ z definice $D_z$ plyne $B(N)/N\to\lambda D_z/2$ a z (V) totéž pro $H(N)/N$. Máme tedy (T). M4 a M2 s Taovou oscilací dávají zbývající dvě souřadnice M3, neboť nedivergentní stavy už v limitě nenesou hmotnost. Tento krok nevyžaduje (V) na přísně předperiodických stavech.

### Kdy je $A'=A$

Stačí navíc, aby na předcích každého pevného divergentního $y$ platilo $D_v\to0$ pro $v\to\infty$. To zajišťuje například ct-fixed-basin-boundary v témže rukopisu o hustotách, protože relativní lichá vážená hustota je nejvýše dvojnásobek plné nevážené logaritmické hustoty. Z $h_t(z)=\sum_{Uv=z}c(v)h_{t-1}(v)$ na divergentních stavech dostaneme průměrováním od $t=2$ podle (V) zákon $D_z=\sum_{Uv=z} c(v)D_v$. Pro přehození stačí (Q3a) a $\sum_{Uv=z}D_v\le1$ z disjunktnosti návštěvníků. Tedy $m(z)=\sum_{Uv=z}m(v)$.

Součet přes různé předchůdce v $A'$ je $m(z)^2-\sum_{Uv=z}m(v)^2$. Součtem přes prvních $l$ pater stromu pod $y$ dostaneme $m(y)^2-\sum_{U^lv=y}m(v)^2$. Zbytek je nejvýše $m(y)\sup_{U^lv=y}D_v\to0$ (prázdný součet bereme jako nulu), neboť každý předek má jedinou hloubku a v omezené výšce je jen konečně mnoho stavů. Podél pevného divergentního ocasu $x_i$ tyto stromy po zahrnutí všech hloubek rostou na celou lichou komponentu, kde se dovolují i různě dlouhé příchody. Přitom $m(x_i)$ neklesá a je nejvýše 1. Podle [prvního počítacího odhadu H1](VYSKY.md) je na příslušné dráze $T$ součet reciprokých hodnot konečný, a tedy $W_\infty(x_i)\to1$. Proto i $D_{x_i}\to b_C=\lim_i m(x_i)$ a součet za komponentu je $b_C^2$. Tím $A'=A$.

Tato cesta využívá principy 5.28–29 a D–B3, ale lze při ní vynechat profilovou aproximaci, rozklad podle malých předků a samostatný předpoklad prostorové lokalizace. Její vstupy zůstávají silné. Například už (Q3a) pro $k=1$ dává na neperiodických jednotkách $D_v\ge 1/(L_*v)$, tedy při znalosti příslušných přirozených hustot i dolní mez typu F. Neprokazuji tím nezávislost na této aritmetice ani prvenství argumentu.
