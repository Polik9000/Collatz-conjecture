# Nezávislá oponentura PR #62

**Verdikt.** Na revizi [3488b653006fc633b8be19d3ae5d76753150ec44](https://github.com/Polik9000/Collatz-conjecture/tree/3488b653006fc633b8be19d3ae5d76753150ec44/research/round2-inputs) přijímám M2, M3 a zvlášť implikaci divergence $\Rightarrow A>0$ jako matematické důsledky publikované T14. Nenašel jsem nutnost opravy (25)–(30). Uvádím i nezávislou cestu přes součtovou majorantu Q3, nyní s doloženým vstupem, a přesněji rozepisuji místa, kde by oslabený argument selhal. Značky a normy jsou v [DEFINITIONS](DEFINITIONS.md). Čísla bez písmen označují rovnice V.

## 1. Kontrola od zdrojů k hladině

### Rozsah vstupu a chyby přenosu

V [PRENOS](../round2-inputs/PRENOS.md) souhlasí (3) s (1.26), (1.27), (1.29) Taa včetně celé normalizace. T14 netvrdí ani existenci $D_z$, ani nic o jediné divergentní dráze. Pro přímou cestu (3)–(30) stačí exponent 3. Pro silnější závěry tohoto kola užívám všechny pevné exponenty.

Pro úplnost uvádím vlastní kontrolu všech nákladů, které se později násobí nebo sčítají.

* Liché třídy modulo $2^{L+1}$ mají přesný podíl $2^{-A}$ pro každé slovo s celkovým exponentem $A\le L$. Jedna inverze vynutí lichou třídu modulo $2^{a+1}$ a přenese volné bity násobením třemi, což je bijekce na vyšších bitech. Indukce platí i pro doplněk sjednocení takových slov. Pro $m\le R/100$, $L=\lceil3R/100\rceil$ a $s(q)\in[R/2,10R]$ je spodní výška mnohem větší než perioda. Součet $1/q$ z každé vrstvy $[Y,2Y)$ na špatných třídách je nejvýše konstantou krát jejich podíl.
* Ze $\mathbb E e^{uG}=e^u/(2-e^u)$ je logaritmus centrovaného momentu $O(u^2)$ pro malá $|u|$. Volba $u=\pm cR^{-1/3}$ pro malou konstantu $c$ a sjednocení přes prefixy dává cenu $O(R^2 e^{-c'R^{1/3}})$ včetně vrstev pro odchylku součtů od $2j$ nad $\lambda R^{2/3}/(2\ln2)$. Dobrá slova se vejdou pod $L$. Z přesné identity $s(U^jq)=s(q)-j-(\ln2/\lambda)(A_j-2j)-\ln W_j/\lambda$ dostaneme nejprve dolní mez $R/3$, potom $-\ln W_m\le R e^{-\lambda R/3}/3$. To je (4).
* Na $J\subset[R/3,11R]$ stojí chyba harmonického součtu v jedné liché ternární třídě $O(e^{-\lambda R/3})$ proti integrálu s krokem $2\cdot3^m$. Součet s $\rho_m$ má chybu exponenciálně malou, protože $\ln3/100<\lambda/3$. Totéž s $|\rho_m-\rho_l|$ a T14 dává cenu $O_P(Rl^{-P})$. V (6) rozdíl obou měr na společném intervalu má dané znaménko díky úplné inverzi (1). Mimo interval stačí dva krajní pruhy a špatné prefixy. Přechod k neopravené váze stojí zanedbatelně podle (4).
* V (7) necháme naopak oba pruhy uvnitř rozšířeného $J$. Mimo něj platíme pouze špatné zdroje, uvnitř platí bodová majoranta. Zachování značky předpokládá, že každý z dosavadních stavů je nad $M$. Bez této kontroly by pouhá rovnost konců značku nezachovala. Všechny značky se přenášejí jediným zobrazením do prostoru opatřeného normou $\ell^1$, nikde se chyba nenásobí počtem značek.

Pro posun $j\le R/1000$ je společná obrazová souřadnice $I-l$ při délkách $l+j,l$, $l=\lfloor R/10000\rfloor$. Cena je $O(R^{2/3})$ včetně změny ternární hustoty. Složením omezeně mnoha posunů se řád nezmění. Událost návštěvy začínající dost pozdě testuje na společném obraze shodný interval časů. U prvního zásahu pevného $z$ je navíc třeba $s(z)<R/3$ k vyloučení dřívější návštěvy na dobrém prefixu.

### Oba řezy a značka

Po dělení $\delta R$ dává předchozí posun časového rozdělení prvních zásahů z $I_R=[R,2R)$ přesně aproximaci (9) směsí posunů o $R,2R$ s chybou $O(R^{-1/3})$. Na dyadických měřítkách je sčítatelná. Celková hmotnost proto má limitu. Dílčí intervaly mezi pevnými dyadickými děleními mají stejnou směrnici posunem, pak stačí monotónnost a zjemnění dělení. Tím se limita identifikuje s $D_z$.

Po iteraci od pevného $R_0$ k $R=2^nR_0$ je chyba $O(R_0^{-1/3})$, posuny tvoří rovnoměrnou síť $R-R_0+jR_0$, $0\le j<2^n$. Po dělení časů $R$ dávají pro každý atom počáteční konečné míry spojitou rovnoměrnou limitu na $[1,2]$, stejnoměrně v mezi distribuční funkce. Nejprve $n\to\infty$, pak $R_0\to\infty$. Na úplných vrstvách po první dyadickou hranici nad $20N$ je součet neškálovaných chyb $o(N)$ geometrickým součtem po odříznutí pevného začátku. Zbytek je zanedbatelný. Při hloubce $k$ a cíli $v$ stojí $A_k\ge6k$ nejvýše

$$
 \frac{3^k}{v}\frac{3^k}{(3/2)^{6k}}=\frac{(64/81)^k}{v},
$$

protože $\mathbb E(3/2)^G=3$. Pro $q>z2^{6N}$ a $k\le N$ lze ve jmenovateli použít $6N$ a sečíst $9^k$. To ověřuje (8) včetně časového řezu $H^*$. Společná limita marginál sama o sobě neudává společné rozdělení.

Pro (11) vezměme $S=s(M)$. Ze startů v $[1.001S,1.002S)$ se dobré dostanou pod hranici do $\lceil0.003S\rceil$. Pro pevné písmeno značky a délku je nanejvýš $2^{\lceil.03S\rceil}$ možností slova, každé určí nejvýše jeden start. Po násobení $e^{-1.001\lambda S}$ je i se součtem přes časy příspěvek exponenciálně malý. Při přenosu na 4000 dílů $[4S,8S)$ je dolní rezerva alespoň $.001S-\lfloor S/10000\rfloor-S^{2/3}-O(1)>0$ i během prefixů. Po normalizaci, iteraci dyadických rozšíření a zahrnutí neúplné vrstvy vychází $O((\ln M)^{-1/3})$ pro maximální hmotnost včetně neúspěchu. Konstanty jsou společné pro všechny značky. Prah může záviset na $M$.

### Účet v (14)–(19) a uniformita (13)

V [HLADINY](../round2-inputs/HLADINY.md) je klíčem následující dvojí využití jednoznačnosti návštěvy.

1. Pro $R\le20t$, $d=\lfloor R/1000\rfloor$ máme $2d\le m<3d\le t$. Z dobré vrstvy $I_R$ míříme do $[R-5d,2R)$ pro velké $R$ s $R^{2/3}<d$. V (7) pak v (5) za $\rho_m\mapsto\rho_d$ platíme $O(R^{-2})$ i při libovolném testu zbývající dráhy s vahou do 1. Po rozbalení $d$ kroků má nový zdroj $q'$ čas $n=t-m+d\in[t-2d+1,t-d]$. Z $Ux\le2x$ je každý stav tohoto prefixu nad $s=R/2$, tedy značka sedí. Nad $s(q')\ge4R$ by bylo $q'>v2^{6d}$ a součet stojí $O(R(64/81)^d)$. Při průměru přes $m$ se každý nový zdroj započte nejvýše jednou, protože koncový cíl nemá návrat do $t$. Proto přichází faktor $1/d$, který pohltí normalizace $\delta S$ při $S=R/2,R,2R$. To dává (14), bez dalšího násobení délkou okna.
2. Pro $S\le t/10$ přeneseme test z $I_{2S}$ do $I_S$ posuny o $S,2S$. Výsledná okna leží v $[t/2+6S,t-S]$, tedy uvnitř $[t/2+4S,t]$ a mimo $[t-S/50,t]$. Je-li původní okno prázdné, horní mez platí rovněž. Adicita časové míry dává rozdíl $P_S-P_{2S}$ v (16) až na $O(S^{-1/3})$. Po dyadickém součtu zbývá $P_{S_0}+O(S_0^{-1/3})$. Každá škála figuruje v (14) nejvýše třikrát. Nad $t/10$ po $40t$ je omezeně mnoho škál. Aplikovat samotnou mez $p_S\le C$ na každé malé škále by ponechalo faktor $\log t$.

Pro $y\le4^t$ stojí $s(q)>20t$ exponenciálně málo, neboť $20\lambda>\ln4+6\ln2$. Pro $y>4^t$ stačí $3^t/y$. Malé zdroje pod pevným prahem mají omezený součet. Tím dostáváme společnou mez na masce i bez výškového řezu. Pro pevné $M$ a při vynechání $s(q)<2S_0$ se každé potřebné $p_S$ i $P_{S_0}$ se značkou omezí její plnou normalizovanou hmotností z (11) pro všechna dost velká $S_0$. To dává (13) v pořadí supremum přes $y,b$ s konečným zákazem návratu, limsup v $t$, potom $S_0\to\infty$. Náhradu dyadického řezu libovolným větším zajišťuje monotónnost. V (18) je naopak $z$ pevný, takže $P_{S_0}=0$ nakonec pro každé pevné $S_0$ a všechny zdroje pod ním též vypadnou. Toto zdůvodnění nelze použít na pohyblivý $z$.

V (19) je společný čas ze stavu $v$ přesně $t-m$. Pro $d=\lfloor t/10000\rfloor$ je na $t/128\le s(v)\le22t$ normová chyba $O(td^{-3})$, jelikož $3^{3d}<e^{\lambda t/128}$. Nad rozsahem by $s(q)>20t$. Pod ním za oba rozklady délek $p=m,d$ stojí $q>v2^{6p}$ nejvýše $O((1+t)(64/81)^p)$, jinak $s(q)\le t/128+18d\ln2/\lambda<(t-2d)/64$. Stačí (18) v obou hloubkách, stejnoměrně v $m$, protože menší hloubka roste alespoň jako $t-2d$. Absolutní odhad před součtem dává i (31). Průměr je přesně $[H(t-d)-H(t-2d)]/d$. Po (8) dostáváme (12), bodovou limitu při pevném cíli.

U pevného periodického cíle lze při (14)–(18) používat test první návštěvy, neboť přidané vysoké prefixy ji nemohou obsahovat a čas je pak jedinečný. Geometrická konvoluce s $\beta^j$ dává pro úplné hladiny (18) s mezí $t/128$ rozdělením v $t-jp=t/2$. V (19) stačí změnit $10000,128$ na $20000,256$. Pak se vrátí faktor $G_z$, u prvních zásahů odpadá odečtením $\beta h_{t-p}$. Tento dodatek není nutný pro M3.

## 2. M2 a kontrola dodatků

**Lokální krok.** Podle [SETKANI §1](../round2-inputs/SETKANI.md) stačí příslušný první moment, omezený partner a stejnoměrná integrovatelnost. Poslední plyne z (3), protože pro $B>2\cdot3^l$, $m\ge l$, je $\rho_m{\bf1}_{\rho_m>B}\le2|\rho_m-\rho_l|$ a pro $m<l$ není ocas. Počítání v (23) opravdu vyžaduje $3^m\le e^{dK}$. Volba $4\kappa\ln2<d$ pokrývá to i binární periodu $2^{3m+1}$, $m=\lfloor\kappa K\rfloor$.

Rozepisuji přenos kvůli možné chybě v násobnosti.

1. Pro pevný neperiodický $z$ se každé $q$ započte za všechny časy nejvýše jednou. Zdroje $\ln q>6K$ stojí $o(1)$ podle ocasu v §1. Nad $e^{8K}$ se ostatní nedostanou. Na předchozích hranicích úplných bloků v $[e^{dK},e^{8K}]$ přenášíme váhu včetně korekce jen do aktuální hranice. Z majoranty $C_j/v$ dostaneme $C_j\rho_m(v)/v$. Odříznutí $\rho_m>B_j$ na nové hranici stojí nejvýše $O(C_j(K+1)\omega(B_j))$ s $\omega$ z (23). Zvolíme $C_0=1$, pak postupně $B_j$ a $C_{j+1}=C_j B_j$, pro pevný počet hranic a celkový rozpočet $\xi K$. Zbývající váha nepřesáhne 1. Při jednostranné výjimce se platí nejvýše $2\sup_t h_t(z)$ za obě pořadí a partnera. Při odhadu na přeživších dvojicích se po zapomenutí cíle použije přímo $C_j^2/(vw)$.
2. V každém povoleném bloku mají výjimky maximálních centrovaných součtů nad pevný násobek $m$ exponenciálně malý podíl. Pro ohraničenou funkci dvou písmen to plyne stejným rozvojem momentu jako v §1 a součtem přes prefixy. Doplněk $A_m>3m$ je také exponenciálně malý. Násobek $O(K^2)$ pro dyadické obdélníky nevadí. Nezávislé třídy slouží k hornímu odhadu po zapomenutí cíle. Zpětné podmínění na rovnost by nezávislost nezaručovalo.
3. Pro jednotlivce tak dostáváme (24) do prvního výstupu včetně. Test i posledního nedokončeného bloku lze provést celý od povoleného začátku. Korekce před výstupem je $O(Ke^{-dK})$. Odtud $\ln q>\lambda t+\theta K$ znemožní dosažení pevného cíle při dost malých $d,\zeta$ mimo chybu $o(K)$, kde nejprve $K\to\infty$ a pak $\xi\downarrow0$. Pruh šířky $\theta K$ a pak $\theta\downarrow0$ dávají $o(N)$ pro rychlé příchody přes hranici $\lambda N$.
4. U téže míry $\sigma=w_z(q)/q$ je $B-H$ přesně cena pomalého rozdílu minus cena rychlého. Pro kontrolu pomalého stačí $\limsup (B-H)/N\le0$, která už plyne z (8). Sjednocení po pevné síti mezi $t$ a $s(q)$ pak dává $|\ln q-\lambda t|\le\theta K$ mimo $o(K)$. To je správný směr M4. Pro $t\ge\eta K$ a $\gamma<\eta/2$ zvolíme $d,\zeta,\theta<\lambda\gamma/4$. Před $t-\gamma K$ nelze vystoupit spodem. Poslední část má logaritmy mezi nulou a $O((\gamma+\theta+\zeta)K+1)$ díky $Ux\le2x$. Tím platí maximální hodiny v průměru přes časy.
5. U dvojic se na konci vypustí méně než $(\gamma+\kappa)K+1$ písmen. Konstanty zvolíme malé proti požadované toleranci krát $\eta$. Pro $|a-b|$ má každý součet exponentů podělený $t$ limitu 2 v absolutní míře výjimek podle hodin, přesné identity a $-\ln W_t\le(1+\ln t)/3$ z různosti odchodů. Ořízneme každé písmeno na $B$. Součet obou kladných přebytků přes celý čas omezuje chybu všech prefixů. Po omezené verzi zbývá v poměru nejvýše $2(2-\mathbb E\min(G,B))$ až na libovolnou toleranci a totéž pro střed. Necháme $B$ růst. Dostáváme (22) i pro tento test.

Pro jednotlivé hloubky v §6 V má (31) správnou normu na společném zbytku. Pro hodiny se na zdrojích z $[t/64,20t]$ použije (4) až do $m<3\lfloor\alpha t\rfloor$, $\alpha\le1/50000$. Podepsané chyby na odstraněném prefixu se liší od chyby na jeho konci o $O(t^{2/3})$. Na zbylé dráze je to tentýž test. Pro centrovanou funkci omezenou v absolutní hodnotě $B'$ ztrácí odstranění a přidání prefixu nejvýše $(m+d)B'$. Zvolíme $4\alpha B'<\epsilon/2$. Odchylka na původní dráze pak vynutí odchylku s poloviční relativní tolerancí u každé kratší předlohy takového zbytku. Po přenosu a průměru přes $d\asymp_\alpha t$ různých časů v $[t/2,t]$ je cena $o_z(1)$. Součinové míry mají chybu nejvýše součet norem faktorů krát normovou chybu jednoho. Neomezený test se ořízne jako výše. Šlo by o chybu, kdyby se pomocí (31) přenášel sám nepozorovaný prefix.

[SLABSI](../round2-inputs/SLABSI.md) nahrazuje v (14) přesun hustoty maximem (32) až po průměrování, s nejvýše jedním $m$ na $v$. [JF](../round2-inputs/JF.md) zavádí (J0) při pevném součtu. [POSUNY](../round2-inputs/POSUNY.md) mění horizont a používá společnou masku obou časů. Žádný z těchto tří dodatečných závěrů zde není premisou. Nezávisle necertifikuji jejich plný rozsah, zejména neodvozuji JF z T14. Rovněž nepoužívám alternativní momentovou hypotézu (I) z [VSTUPY](../round2-inputs/VSTUPY.md).

## 3. Prostorová těsnost a nekonečné součty

**Přímá cesta V k (25).** Při $A_K<6K$, $y\le3^K$ musí $q\le2^{6K}$. Každý zdroj se počítá jednou. Zbytek stojí nejvýše $(64/81)^K\sum_{y\le3^K}1/y$. Odtud $\sum_{y\le3^K}h_K(y)\le5(K+1)$ a po aplikaci společné meze na masce $E_K=O(K)$. Zdroje s $s(q)<R_0$ v některé souřadnici mají cenu $O(1+R_0)$ včetně partnera.

Fixujeme $M$. Konečně mnoho malých startů dává konečné části a konečně mnoho společných divergentních ocasů. V každé zastoupené divergentní komponentě vyberme bod až za všemi vstupy těchto startů a jejich posledními návštěvami $[1,M]$. Nechť $B_M$ pokryje všechny konečné části, cykly, vybrané body a $[1,M]$. Při $Z>B_M$ platí jedna z možností.

* Do setkání žádná souřadnice neprošla bodem $\le M$. Budoucnost je totožná, takže obě značky souhlasí, včetně selhání.
* Jedna již prošla. Bod $Z$ je za vybraným bodem jejího divergentního ocasu. Pokud by obě prošly malým bodem, obě musely projít vybraným bodem ve stejném čase, neboť vzdálenost od něho k $Z$ je jednoznačná. To porušuje minimalitu $\tau$. Druhá neprošla a již neprojde, proto má značku 1.

Na vysokých zdrojích v konci $y$ tedy stačí cena $3h_K(y)\sup_b h_K^{b,R_0}(y)$. Po součtu a dělení $K$ vezmeme nejprve limsup v $K$, potom $R_0\to\infty$ při pevném $M$. Z (13) zbývá $O((\ln M)^{-1/3})$. Teprve pak zvětšujeme $M$ a užíváme monotónnost v řezu $B\ge B_M$. Žádná efektivní rychlost v $B$ takto dána není. Samotná koncentrace koncového $y$ by druhý případ neřešila.

**Záporný test oslabení.** Na časech $1\le t\le K$ položme jednotkovou hmotnost v $Z=t$. Každý pevný příspěvek při $t\to\infty$ mizí, všechny normalizované konečné hlavy mají limitu 0, jednotlivé časy stojí 1 a celkem je cena $K$. Mimo každou konečnou hlavu přesto zůstává po dělení $K$ limita 1. Dokonce lze připsat souřadnice $\lfloor 2t/3\rfloor,\lfloor 4t/3\rfloor$ s přesnými typickými poměry v limitě. Jde o protipříklad k přechodu z těchto slabších údajů, bez dynamiky, značek ani harmonické bilance.

**Přenos přes všechny rodiče.** U pevného neperiodického $z$ se návštěvníci různých rodičů nepřekrývají, protože druhé dosažení $z$ by dalo návrat. Start $z$ má nulovou hustotu. Pro $M\ge z$ vyberme rodiče, přes něž přijdou všechny liché starty $\le M$ s kladným časem příchodu. Zůstane-li návštěvník některého vynechaného rodiče, nemohl před příchodem do $z$ projít hodnotou $\le M$ ani v čase nula. Celý zbytek má tedy značku $z$ a stojí v horní relativní logaritmické hustotě $O((\ln M)^{-1/3})$ podle (11). Konečné větve se násobí $c(v)$. To dává (27). Pro nezáporné vektory $(c(v)h_{t-1}(v))_{Uv=z}$ konvergují složky i celková hmotnost k odpovídajícím limitám podle (12), (27). Výběrem konečné hlavy proto konvergují v $\ell^1$, a tím i součty čtverců. To dokazuje (28).

**Tok na divergentním stromě.** Pro $1/2<r<\log_3 2$ má nejvýše $2^{kH_2(r)}$ slov parity délky $k$ nad $rk$ jedniček, jak plyne z binomického rozvoje s parametrem $r$. Každé určí nejvýše jeden start v $[1,2^k]$ stejnou indukcí na bitech pro $T$. Zbylé starty v tomto intervalu mají po $k$ krocích stav nejvýše $3^{rk}+(3/2)^k<2^{k-1}$ pro velká $k$ z afinního rozvoje. Na jedné neopakující se dráze jsou obrazy různé. Pro počet jejích stavů do $2^k$ tedy $F_k\le 2^{kH_2(r)}+F_{k-1}$. Protože $H_2(r)<1$, po dyadickém součtu je řada reciprokých hodnot konečná. To dokazuje $W_\infty>0$ a $W_\infty(x_i)\to1$. Silnější intervalový odhad #59 nepotřebujeme.

Z (27) máme $\sum_{Uv=z}m(v)=m(z)$, tedy $m(x_i)$ neklesá, je nejvýše 1 a má stejnou limitu jako $D_{x_i}$. Při různých počátcích v $C$ dostaneme po posunu totožný ocas. Konečný výběr po jednom bodě z různých komponent má disjunktní návštěvníky. Nejdříve posuneme body, potom vezmeme supremum přes konečné výběry a dostaneme $\sum_C b_C\le1$.

Při součtu $b$ na prvních $d$ patrech stromu pod pevným divergentním $y$ zůstává od $m(y)^2$ odečíst $\sum_{U^dv=y}m(v)^2$. Součet prvních mocnin je $m(y)$. Pro pevné $M$ a dost velké $d$ už žádný takový $v$ nemá předka $\le M$, neboť konečně mnoho malých startů má nejvýše po jednom čase zásahu $y$. Všichni návštěvníci daného $v$ sdílejí značku $L_M(v)$. Z (11), nejprve pro toto $M$ a potom $M\to\infty$, vyjde $\sup_{U^d v=y}D_v\to0$. Zbytek čtverců mizí. Stromy pod postupujícími $x_i$ jsou vnořené a jejich sjednocení je právě lichá část $C$. Přechod monotónním vyčerpáním dává (29). Nelze takto odčítat patra stromu s cyklem.

## 4. Kladnost a druhý důkaz těsnosti

### Kontrola (20) a (21)

[Kladnost ve V](../round2-inputs/KLADNOST.md) lze použít i k nezávislé kontrole posledního přechodu. Pro další výzkum potřebujeme zkontrolovat právě normu v (21). U slova $w$ délky $d$ čteného od cíle nechť $S_i$ jsou součty, $A=S_d$, $\omega_w=3^d2^{-A}$, $\beta_w=\sum_{i=1}^d3^{i-1}2^{-S_i}$. Jeho operátor $\mathcal T_w$ přenese funkci na třídách modulo $3^k$ na třídy modulo $3^{k+d}$ po prostém zobrazení $x\mapsto\beta_w+\omega_w x$, násobí ji $\omega_w$ a mimo obraz ji nuluje. Jeho plný průměr je $2^{-A}$ krát původní. V součtu přes všechna slova je průměr zachován.

Při pevném $A$ jsou $b_w=2^A\beta_w$ různé. Pro $d\ge2$ dává $v_2(b_w-3^{d-1})$ poslední písmeno, pak stačí vydělit a pokračovat, při délce 1 rozhoduje součet. Při pevném výstupu $Y$ jsou tedy celočíselné vzory $(2^A Y-b_w)/3^d$ různé a pro $\beta_w\le B$ leží v intervalu délky $B/\omega_w$. V jedné třídě modulo $3^k$ je nejvýše $1+B/(3^k\omega_w)$ vzorů. Pro rodinu s $\omega_w\le\Omega$ a nejvýše $L$ celkovými součty tak platí

$$
 \left\|\sum_w\mathcal T_w f\right\|_\infty
 \le L(B+3^k\Omega)\langle |f|\rangle_k . \tag{R}
$$

To je počítací lemma z dodatku A.3 fourier_wren, zde odvozené s plným průměrem $\langle\cdot\rangle_k$. Platí i pro prázdné slovo přímo.

Pro bloky délky $i=1,2,\ldots$ ponecháme součty mezi $1.9i$ a $2.1i$. Odmítnuté pravděpodobnosti jsou exponenciálně malé a přijaté kladné. Jejich přijatý součin $p_*$ je kladný. Pro předchozí přijaté bloky celkové délky $d_j=j(j-1)/2$ je $\omega\le e^{-c_1d_j}$, $c_1=1.9\ln2-\ln3>0$, a $\beta\le\sum_i e^{-c_1d_i}2^i<\infty$ ze skládání afinních zobrazení. Pro $k_j=\lceil j^{3/2}\rceil$, $k\le j+k_{j+1}$ je v (R) faktor $O(j^2)$ včetně počtu součtů. Přenesená $\rho_{k_j}$ má průměr aspoň $p_*$. Rozdíl dvou takto vybraných po sobě jdoucích hustot po zdvižení má supremum $O(j^2(k_j^{-3}+e^{-cj}))$ podle (R), T14 a průměru odmítnuté části. Mezi hloubkami $d_j+k_j$ a $d_{j+1}+k_{j+1}$ proběhne stejný odhad bez odmítnuté části při ponechání jen prvních $j-1$ bloků. Plná hustota tento příspěvek převyšuje nebo se mu rovná. Díky sčítatelnosti stačí začít s chvostem pod $p_*/2$ a vybrat třídu s hodnotou aspoň $p_*$. **Všechna** její zdvižení pak mají dolní mez $p_*/2$.

Z třídy $y_*$ na úrovni $q$ dosáhneme libovolné jednotky $y$ jedním zpětným písmenem $a\le2\cdot3^q$ splňujícím $2^ay\equiv1+3y_*\bmod 3^{q+1}$. Platí $v_3(4^m-1)=1+v_3(m)$ rozkladem geometrického součtu a postupným umocněním na třetí, tedy dvojka generuje jednotky. V konečně mnoha malých hloubkách na každé jednotce existuje jednotkový předek, protože trojice $v,4v+1,16v+5$ pokryje tři třídy. Výsledkem je (20) s jedním $\alpha>0$ bez numerické hodnoty. Dává $D_z\ge\alpha/(\delta z)$ pro neperiodické jednotky. V každé divergentní komponentě je jednotka, takže monotónností $m$ máme $b_C>0$. Přímý důkaz (30) tuto kladnost nepotřebuje.

### Sčítatelná majoranta pro jednotlivý čas

Zde spojuji [5.29 §5](../../docs/phase5.29-report.md) a [Q3](../astra-review/round2-review/SETKANI.md) s kontrolovanou (12), (20). Z kladnosti operátoru přenosu a $h_n\ge(\alpha/2)h_1$ pro $n\ge1$ plyne

$$
 h_{n+k-1}(v)\ge(\alpha/2)h_k(v)\qquad(k,n\ge1).
$$

Necháme-li $n\to\infty$ při pevném $v,k$, vyjde $h_k(v)\le(2\delta/\alpha)D_v$ pro všechna neperiodická $v$ a všechna $k\ge1$. Žádná společná rychlost konvergence není potřeba. U periodických $v$ na konečné masce stačí absolutní mez z §1. To uzavírá vstup Q3a s $d_v^*=D_v$ pro neperiodické, $d_v^*=1$ pro periodické a společným $L_*$.

Definujme $R(z)=\sum_{Uu=Uv=z,\ u\ne v}d_u^*d_v^*$. Ověření $\sum_z R(z)\le3$ lze formulovat pomocí posledního společného úseku před vstupem do cyklu. Z každé dráhy odřízneme všechny body **po** prvním cyklickém bodě. Pokud jsou oba rodiče neperiodičtí a různí, dva starty z jejich návštěvních množin se na těchto zkrácených drahách poprvé protínají v $z$. Jakýkoli dřívější průsečík by vynutil shodu rodičů. Na obou zkrácených drahách je společná část jediný koncový úsek, případně nekonečný ocas. Obdélníky návštěvníků pro všechny takové uspořádané trojice jsou tedy disjunktní. Na konečné kolekci použijeme dvakrát lichou míru $2/(q\ln X)$ pro $q\le X$, s individuálními vahami $w\le1$. Limitou a supremem je součet nejvýše 1. Při jednom periodickém rodiči je druhý poslední neperiodický stav před cyklem. Jeho návštěvníci jsou disjunktní přes všechny takové vstupy a cyklický rodič je jednoznačný. Každé pořadí stojí nejvýše 1. Dva různí periodičtí rodiče téhož bodu neexistují.

Pro $t\ge2$ zákaz návratu konce implikuje zákaz návratu do $t-1$ pro oba rodiče. Pro $t=0,1$ stačí $z^{-2},4z^{-2}$. Dostáváme

$$
 \nu_K(\tau=t,Z=z)\le g(z):=5/z^2+L_*^2R(z),\qquad \sum_z g(z)<\infty. \tag{Q}
$$

V Q3b je uvedena majoranta po součtu a dělení $K$. Verze (Q) je přímo v jejím důkazu. Není výsledkem tohoto kola sama o sobě. Nyní je dostupná bez dodatečné domněnky o vstupu Q3a a dává druhý důkaz (25). Pro (27) lze alternativně použít $h_{t-1}(v)\le L_*D_v$, disjunktnost a tedy $\sum_{Uv=z}D_v\le1$, pak (12) v rekurzi. To zkracuje důkaz za cenu použití (20).

## 5. M3, kraje a míra pozdních dvojic

Pro pevný divergentní $z$ máme $U^sz+1\le(3/2)^s(z+1)$, takže pro všechna $s\le K$ platí ostrý řez od jistého $K(z)$ a návrat nenastane. V (F) součin při $t,K-t\to\infty$ směřuje k $\delta^2 b(z)$ podle (28) a kladného součinu. U přísně předperiodického $z$ zbývá po překročení periody pouze pevně mnoho možných časů $K-t$ menších než vstupní doba do cyklu. Periodický $z$ vypadne úplně. Přesná konvergence je tedy stejnoměrná v každém uzavřeném vnitřním okně pro každý pevný $z$. Na krajích šířky $\epsilon K$ stačí pro každý pevný $z$ cena $O_z(\epsilon K+1)$. Nemusí platit stejná limita v jednotlivém koncovém čase.

Riemannovy součty při konečném řezu v $z$, $\epsilon\downarrow0$, potom (25) a (29) dávají časovou limitu $A\,du$ včetně obou krajů. Alternativně (Q) dává přímo konvergenci v $\ell^1(z)$ pro každý sled $t,K-t\to\infty$. Na $\tau\ge\eta K$ přeneseme lokální M2 pro konečně mnoho neperiodických $z$ a zbytek kontrolujeme (25). Společné pokračování přidá faktor nejvýše 1. Průměry jsou $1-\sum_{a\ge1}4^{-a}=2/3$ a $4-2\sum_{i\ge0}4^{-i}=4/3$. Na doplňku má časová marginála po dělení $K$ hmotnost nejvýše $A\eta+o(1)$. Pro libovolný omezený spojitý test použijeme stejnoměrnou spojitost na kompaktním okolí limitního úseku, kontrolu výjimek a pak $\eta\downarrow0$. Tak dostáváme přesně

$$
 \frac1K(\tau/K,D_K/K,L_K/K)_*\nu_K\ \Longrightarrow\
 A\int_0^1\delta_{(u,2u/3,4u/3)}\,du . \tag{30}
$$

Na hranici pruhu $a\le\tau/K\le b$ jsou jen dvě časové roviny, každá má v limitě nulovou hmotnost. Sevření indikátoru spojitými rampami šířky $\epsilon$ stojí nejvýše $4A\epsilon$ v limitě. Proto

$$
 \nu_K\{aK\le\tau\le bK\}=A(b-a)K+o(K),\qquad 0<a<b<1. \tag{L}
$$

Totéž platí pro otevřené konce. Monotónnost a konečná síť dávají stejnoměrnost konvergence normalizovaných distribučních funkcí času, též při $A=0$. Síť funguje i pro pravoúhlé distribuční funkce trojice, protože každá limitní marginála je bez atomů a hmotnost mimo pevné okolí úseku mizí. Slabá konvergence zde neznamená konvergenci v totální variaci k Lebesgueově míře. Teprve $E_K/K\to A>0$ dovolí dělit $E_K$ a získat uvedený pravděpodobnostní zákon.

**Co by stačilo pro spor.** Nezávislé $o(K)$ v (L) i na jediném pevném netriviálním pruhu by dalo $A=0$, a tedy žádný únik. Vyřazení výjimek M2 je přípustné, odhad pouze na nich žádný rozpor nedává. Jiné cykly jsou samostatná otázka.
