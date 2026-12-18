# Nezávislé odvození a pokusy o vyvrácení

[Zdrojová mapa](SOURCES.md) · [Katalog](CLAIMS.md) · [Opravy a zpoždění](CORRECTIONS.md) · [Minima](CYCLES.md) · [Přežití](SURVIVAL.md) · [Separace](SEPARATION.md)

Konvence v tomto souboru je $T(2x)=x$, $T(2x+1)=3x+2$, $U(x)=(3x+1)2^{-a(x)}$ pro liché $x$, $a=v_2(3x+1)$. Jeden krok $U$ má $a$ kroků $T$. Nechť $\alpha=\log_2 3$, $c=1/\alpha$. V M 5.22 se písmenem $c$ značí $2/\alpha-1$. Pro $j$ vstupů, bez koncového stavu, s $q$ jedničkami platí $2^jT^j(x)=3^qx+R$ a $0\le R\le3^j-2^j$. Při přidání jedničky se $R$ změní na $3R+2^j$, jinak zůstane. Stejná cesta znamená stejnou třídu modulo $2^j$ odečtením identit. Opačný směr plyne indukcí, každým krokem ztratíme nejvýše jeden bit shody. Na libovolných $2^j$ po sobě jdoucích číslech je kód bijekce.

## 1. Jeden společný odhad ve čtyřech větvích

Počítejme na jedné nekonečné neopakující se dráze $f(X)=\#\{i:x_i\le X\}$ přes **všechny** časy. Posun o pevné $j$ je prostý na jejích stavech. Na všech zdrojích by selhal už na $T(3)=T(10)=5$.

Pro $x\le2^j$, $q\le cj-3$ je obraz nejvýše $2^j/27+(3/2)^j\le2^{j-1}$ pro velká $j$. Nad tímto prahem je slov nejvýše $O(2^{jH_2(c)}/\sqrt j)$, protože první binomický člen je podle Stirlinga tohoto řádu při posunu argumentu o $O(1)$ a další poměry jsou nakonec omezeny číslem menším než 1. Tedy při $\beta=H_2(c)$

$$f(2^j)\le f(2^{j-1})+O(2^{\beta j}/\sqrt j),\qquad f(X)\ll X^\beta/\sqrt{\ln(2X)}.$$

Druhá nerovnost vznikne sečtením, např. rozdělením v $j/2$, a dyadickým zaokrouhlením. To potvrzuje B–V. Pro A dejme $p=0.6309$ a práh $pj-2$. Při $j\ge4$ je $1/9+(3/4)^j<1/2$. Zbylá slova mají pomocnou váhu alespoň $((1-p)/p)^2 2^{-jH_2(p)}$. Z $(p/(1-p))^2<3$, $H_2(p)<0.95$ a $7\cdot2^{-0.95}<4$ plyne indukcí explicitních $7\cdot2^{0.95j}$. C používá libovolný pevný práh mezi $1/2$ a $c$ a limitu exponentů. D užívá $p$ bez posunu a dostatečně velké $j$. Obojí funguje.

Pro $x+1=2^Dv$, $1\le v\le Y$ máme $T^D(x)=3^Dv-1$. Pro $j=\lceil\log_2Y\rceil\ge1$ následující slovo určí $v$ modulo $2^j$, protože $3^D$ je liché. Rozdělení u $uj$, $1/2<u<1$, tudíž dává horní mez
$O_u(2^{jH_2(u)}/\sqrt j)+f(3^{D+uj}+(3/2)^j)$.
Případ $Y=1$ je nejvýše jeden výskyt. Pro konkrétní aplikaci dokonce stačí zahodit kongruenci. Pro pevnou konečnou množinu $S$ a pevné celé $r\ge2$ dává [5.24](../../../docs/phase5.24-report.md) $D=d_N\le(2c-1)\eta\ln(3N)/(16r^2)+O(1)$, $\eta<1/32$, tedy $3^D\ll N^{1/1024}$. Platí $(21/20+1/1024)0.95<0.999$. To je celý důvod úspory. Horní mez pro všechny vyšší stavy zde chybí.

## 2. C3, růst počtu stavů podle výšky

Pišme $F(t)=f(e^t)$, lichou část $O(t)$, sudou $E(t)$, $a=\ln2$, $b=\ln(3/2)$, $p(t)=O(t)/F(t)$. Jediný stav bez předchůdce v seznamu je první. Při počítání obrazů dostaneme

$$F(t)=E(t+a)+O(t-b)+{\bf1}_{x_0\le e^t}-R(t).$$

Zde $0\le R(t)\le1$ koriguje vynechanou jedničku v $3x+1$. Integrační délka chyby pro jedno liché $x$ je $\ln(1+1/(3x))$. Součet je konečný dyadickým sečtením §1. Integrace z $-\infty$ dává

$$\int_{t-b}^t O(v)\,dv-\int_t^{t+a}E(v)\,dv=t+O_{x_0}(1). \tag{H}$$

Levá strana nepřevyšuje $bO(t)-aE(t)$, tedy $\liminf p(t)\ge c$ a $F(t)\ge(t-O(1))/b$. U cyklu není zdrojový člen, u useknuté dráhy je navíc koncový člen. To brání přímému použití na konečné tabulky.

**Dále předpokládejme** $p(t)\to p<1$. Z $E(t+a)\le F(t)$ je $F(t+a)/F(t)$ omezené a na každém pevném intervalu posunů tedy poměry $F(t+v)/F(t)$ mají kladné dolní i konečné horní meze. Vyberme podposloupnost s $t/F(t)\to R_0$ a monotónním limitním profilem $g$ v jeho bodech spojitosti pomocí diagonály na racionálních argumentech. Přechodem v počítací identitě, pak limitou zprava mimo spočetné výjimky, máme všude

$$g(v)=qg(v+a)+pg(v-b),\qquad q=1-p.$$

Kritické místo je neomezenost $g$ na celé přímce. Pro pevný bod spojitosti $v$ přiřadíme **jednomu uspořádanému** slovu s $k,l$ kroky hmotnost $q^kp^lg(v+ka-lb)/g(v)$. Konzistence plyne z rovnice, zaměnitelnost z koncového bodu. Vezmeme slabou limitu podposloupnosti podílů kladných kroků v délce $N$. Podmíněně na počtu jde o výběr bez vracení, rozdíl proti výběru s vracením je pro pevné $k,l$ nejvýše $\binom{k+l}2/N$. Hmotnost je tedy $\int r^k(1-r)^l d\nu$. Tato směs je důsledkem rovnice. Žádné skutečné parity jsme nelosovali.

Pro $ka-lb\to0$, $k,l\to\infty$ z iracionality $a/b$ je integrál $(r/q)^k((1-r)/p)^l$ v limitě 1. Kladné hodnoty $P(r)=\ln(r/q)+(a/b)\ln((1-r)/p)$ mají nulovou míru podle Fatouova lemmatu. Na $P\le0$ vytkněme $\exp(\min(k,lb/a)P)$, zbylé exponenty jsou nezáporné a jdou k nule. Dominovaná konvergence vyloučí $P<0$ i oba krajní body. Kořeny tedy odpovídají $qe^{sa}+pe^{-sb}=1$. Konvexita dává jen $s=0$ pro $p=c$, jinak také jediný kladný kořen $\delta$. Na husté množině posunů, tudíž monotonií všude, je $g=A+B e^{\delta v}$, $A,B\ge0$, $A+B=1$, případně jen konstanta 1. Tím je zdůvodněna i spojitost v nule.

Pro $p=c$ dává (H) $R_0=0$ a poměry konvergují k 1. Pro $c<p<1$ položme $d=p\ln3-\ln2$. Z (H) po dělení $F(t)$ a integraci profilu dostáváme $R_0=dA$ (exponenciální člen vypadne podle rovnice kořene). Podél každé posloupnosti s $t/F(t)\to R_0$ proto platí

$$\frac{t+1}{F(t+1)}\to\Phi(R_0)=\frac{R_0}{R_0/d+(1-R_0/d)e^\delta}.$$

Kdyby dolní limita ležela uvnitř $(0,d)$, posunem o 1 dostaneme menší hodnotu. Při dolní limitě 0 se interval $[0,\epsilon]$, $0<\epsilon<d$, od jisté doby zachová při jednotkovém posunu, jinak lze vybrat podposloupnost ve sporu s $\max_{[0,\epsilon]}\Phi<\epsilon$. Mezi vzorky zvětší monotonie $F$ odhad nejvýše faktorem $1+1/t$. Zbývají tedy přesně $F(t)\sim t/d$ nebo pravidelná variace $f$ s indexem $\delta\le\beta$ podle §1. Pro $p=1$ by $F(t)\ge(1+\epsilon)t/b$ podél posloupnosti podle (H) v $t+b$ vynutilo $aE(t+a+b)\gg_\epsilon F(t)$. Jelikož $E=o(F)$, poměr růstu by překonal libovolné pevné $K>e^{a+b}$ a tatáž výchozí podmínka by se zachovala. To odporuje $F(t)\le e^t$. Tudíž $F(t)\sim t/b$.

Obráceně při poměrech 1 jsou posuny počtů obou parit $o(F)$ a (H) určuje $p(t)$ až na $o(1)$. Při kladném indexu přepišme první identitu jako $O(t)=F(t)-F(t-a)+O(t-a-b)+O(1)$, kde předposlední člen je lichý počet. Po $k$ dosazeních je limitní chyba po dělení $F$ nejvýše $3^{-k\delta}$ a součet míří k $(1-2^{-\delta})/(1-3^{-\delta})$. Také znaménko opravy v Dirichletově identitě C souhlasí po odečtení obrazu lichých vstupů s vynechanou jedničkou. Důkaz nepředpokládá divergenci řady na hranici konvergence. Nejsilnější zbývající mezera je samotná existence limity $p(t)$.

## 3. B–D, C2 a D, DICTIONARY

[Samostatný důkaz](SEPARATION.md) používá nenulové počáteční součty. Zkontroloval jsem též původní argumenty. V B–D a C2 se lze na podposloupnosti zastavit za posledním dílem s kladným limitním podílem. Ztracená délka je $o(L)$. Při vymizení prvního členu z minimálního zápisu se u místa 2 nahradí souřadnice v čase nejvýše $L-\kappa L$ v zachovaném měřítku. Tím se ušetří úměrně délce. Souřadnice musejí zahrnovat celé proměnné sčítance, jinak by se měnily lineární formy. B–M obdobně odřízne změny u konce, kde cena ztracené části $A_j-A_l=o(j)$ plyne z předpokladu výšky na celé první dráze. Pro první zachovanou změnu $i$ bez počátečního členu zbude v exponentu nejvýše $-\sum_{i<t<l}\min(a_t,b_t)+o(j)$. Neomezená velikost kladné změny exponentu se tedy skutečně vyruší.

- U $r$ pevných lichých běhů stačí nejvýše $2r-1$ konstantních dílů včetně vnitřních nul. Jejich pevné body jsou 0 a $-1$. Délka až do posledního lichého vstupu včetně je tedy pro $x<2^N$ nejvýše $N+o(N)$ a $x=2^N-1$ dává nejméně $N$ lichých. Pro okno $[j,\lfloor Cj\rfloor)$ jedné neperiodické dráhy je vstupní logaritmus nejvýše $(\alpha-1)j+O(1)$. Pro $C>\alpha$ to vylučuje omezeně mnoho krátkých periodických dílů.
- U posunu $h$ tvoří úseky shody díly s periodou nejvýše $h$, neshody jednotlivé bity. Je-li $N/B_0\to\infty$, $B_0=1+h+\log_2(x+1)$, rozdělíme od $\lceil\sqrt{NB_0}\rceil$ na disjunktní intervaly $[j,2j)$ končící do $N$. V kterémkoli je $h=o(j)$ a vstupní výška nejvýše $(\alpha-1+o(1))j$ bitů. Nejmenší počet neshod v těchto intervalech musí růst nade všechny meze, jinak C2 dá spor na vybrané posloupnosti. Intervalů je $\frac12\log_2(N/B_0)+O(1)$. To dokazuje (5) v C2 při zákazu zásahu pevného bodu.
- V paradoxickém okně $T^j(n)\ge n>2$, $\Lambda=j\ln2-q\ln3>0$, máme $q>j/2$ a $\Lambda\le j/(3\min_{t<j}x_t)$ násobením skutečných poměrů. Stačí polynomiální dolní mez z Lagariase. Začněme v minimu o $O(\log j)$ bitech. U švu přesun z $x_j$ na $n$ nezvětší výšku. Nesmí se přes něj použít afinní věta. Rozdělíme každou stranu zvlášť do kusů po nejvýše $r$ konstantních bězích. Pro pevné $r$ existuje $C_r\ge1$ takové, že každý kus měří nejvýše $2H$, $H=\log_2(x+1)+C_r$, jinak spor s B–D na rostoucích délkách. Na konci je nová $H$ nejvýše $3H$. Při $k$ lichých bězích je kusů nejvýše $(2k+2)/r+2$, takže $j\ll_r(\log j)3^{(2k+2)/r+2}$. Nejprve $j\to\infty$, poté libovolné pevné $r$ dává $k/\ln j\to\infty$.
- Pod dodatečnou větou A1 z [Weaver 15 v2](https://rstation.ai/problems/collatz/papers/15/v2) stojí s jednoprvkovým slovníkem $(2)$ všech $q$ lichých vstupů i každý suffix nejvýše $k$ placených dílů. Poslední exponent se může dokončit za oknem. Není návštěva 1 ani 2. Od nejmenšího lichého vstupu máme nejvýše $O(L(k)\log j)$ lichých odchodů, kde $L(k)=\exp(C_*(k+1)/\ln(k+2))$. Tím $\log n\le\log x_j\ll L(k)\log j$. Druhé použití od prvního lichého vstupu dává $j/2<q\ll L(k)^2\log j$. Logaritmování nejprve dává $k\gg\log j$, dosazení zpět $k\gg\log j\log\log j$. V 5.8 má slovník $(1,2)$ fáze $-5,-7$. Za $E$ chybných trojic je cena nejvýše $2(E+1)+3E$ včetně posledního skutečného exponentu každé série. Pokud $E<J/2$, zbývá alespoň $J$ odchodů, a použití A1 dává stejnou inverzi pro $E$. Při dosažení 1 je závěr přímý ze střídání. To jsou podmíněné přenosy. Pro asymptotiku stačí slabší Lagariasova konstanta, takže není nutné přebírat nejostřejší tvrzení o lineární formě.

## 4. C1, rotace a zarovnání

Nechť $n$ je **nejmenší** perioda kladného cyklu, $u$ počet lichých vstupů, $m_0$ minimum, $\Delta=n\ln2-u\ln3$. V uzavřeném porovnání dvou oběhů se v každém sloupci posouvá jedna nebo obě souřadnice. Za mezeru nebo různé souběžné bity účtujeme 1. Na žádném vrcholu se nesmějí indexy shodovat modulo $n$. Každá souřadnice vykoná přesně $n$ kroků.

U $D=\log_2(y/x)$ je celková variace nejvýše $\alpha e+2\Delta/\ln2$, kde $e$ je součet ceny. Hlavní část přírůstku jedné souřadnice je $0,-1$ nebo $\alpha-1$, na bezplatném kroku se vyruší. Kladné opravy se na každé souřadnici sečtou na $\Delta/\ln2$. Ve vrcholech s $x=m_0$ a $y=m_0$ jsou hodnoty $A,-B$ pro $A,B\ge0$. Dvě spojovací cesty spotřebují dohromady nejméně $2(A+B)$. Lepší řez tedy dává počáteční logaritmus větší hodnoty plus jedna nejvýše

$$H=\log_2(m_0+1)+\alpha e/4+\Delta/(2\ln2).$$

Po $t$ sloupcích je větší hodnota plus jedna nejvýše $2^H(3/2)^t$. V následující shodě délky $l$ máme $2^l\mid x-y$ podle rozdílu konců. Bez diagonály jde o nenulový rozdíl, takže $t+l+1\le\alpha t+H+1$. Po přidání fiktivního kroku na konci je pro počet sloupců $L$

$$n+1\le L+1\le(H+1)\sum_{j=0}^e\alpha^j.$$

Při společném lichém jmenovateli $q$ stačí místo $x+1$ použít čitatel plus $q$. V číselných závěrech bereme výhradně celá čísla.

[Meze z literatury](LITERATURE.md) dávají $\Delta\ge(\ln3)n^{-13.3}/1200$, $m_0<400n^{14.3}$ a ze vzájemné různosti $\Delta\le(1+\ln n)/3$. Pro $n\ge2^{42}$ tedy stačí $H\le10+15\log_2 n+\alpha e/4$. Po dělení $n$ pravá strana při pevném $e$ klesá derivací. Při menších $n$ a přijatých výpočtech Bařiny a Herchera máme $n>217932000000$. Pro sousedy uvedené v C1 je determinant 1, součet jmenovatelů přes $2^{42}$ a horní zlomek převyšuje $\alpha$ o více než $2^{-83}$. Pak $n/u$ je alespoň horní zlomek, $\Delta/u>2^{-83}\ln2$, $m_0<2^{83}$ a $\Delta<1$. Nezávislé celočíselné dosazení viz [cuts.py](cuts.py) a [protokol](cuts.txt). U půlobratu se opakuje cena po půloběhu, takže stačí použít týž řez a jen polovinu sloupců s polovinou ceny.

| Dolní práh délky | Obecné zarovnání | Pevná rotace | Půlobrat při sudém $n$ |
|---|---:|---:|---:|
| Hercher a Bařina pro netriviální cyklus | 45 | 46 | 86 |
| $2^{42}$ | 47 | 48 | 92 |
| $2^{100}$ | 133 | 134 | 262 |

Pevná rotace zachovává počet jedniček, takže vzdálenost je sudá. V obecném případě to vyvracejí malé racionální cykly.

Při posunu $h$ řádu $r$ má posloupnost $D_i$ průměr nula a rozsah nejvýše polovinu variace. Při $s=O(\log n)$ neshodách tedy mají první pevně mnohé násobky posunu od minima obě hodnoty o $O(\log n)$ bitech. Pro pevné $r$ rozdělíme v $r$ násobcích na stejně dlouhé oblouky, každému podle geometrické meze přísluší nejméně $\log_\alpha n-\log_\alpha\log_2 n-O_r(1)$ neshod. Stačí uvažovat $s\le r\log_\alpha n$, jinak závěr už platí. Pro $r\to\infty$ a domnělé $s\le C\log_\alpha n$ vezměme pevné $J>C+1$. Každé dva z prvních $J$ řezů jsou od sebe $n^{1-o(1)}$, jinak vzdálenost $\le n^{1-\epsilon}$ dává krátký posun s nejvýše $Js$ neshodami trojúhelníkovou nerovností, což vylučuje §3. Součet přes $J$ oblouků dává spor. Tím i jednotně $s\ge(2-o(1))\log_\alpha n$.

Na lichých hodinách srovnáme bloky $10^{a_i-1}$. Po kratším bloku čeká první souřadnice na lichém místě, druhá pokračuje po sudých. V žádném okamžiku nevzniká diagonála. Cena je sudé $W=\sum|a_i-a_{i+h}|$. Pro přenos rostoucího řádu mají délky úseků $h$ bloků průměr $hn/u\le2h$ a variaci $W$, tedy jsou nejvýše $2h+W/2$. Úseky shody mají právě takto omezenou periodu, každý výjimečný blok lze rozdělit na nejvýše dva konstantní díly. Pro $h\le n^{1-\epsilon}$ a $W=O(\log n)$ máme $O(\log n)$ dílů, a na některém z řádově $\log n$ disjunktních zdvojujících se intervalů od $n^{1-\epsilon/2}$ jen omezený počet. To odporuje C2. V pevném řádu má oblouk aspoň $u/r\ge n/(2r)$ sloupců. Při půlobratu si půlky vymění role. Vše platí pro **váhu** $W$. K počtu změn viz užší důsledek (3) v [SEPARATION.md](SEPARATION.md).

## 5. C4, první pokles potenciálu

Pro $V(x)=\log_2 x+o(\log x)$ a $1<C<\alpha$ zvolme pevná $l,k$ s $C/\alpha<\rho=l/k<1$. Při $k\mid m$ je přesně $\binom kl^{m/k}$ slov s $l$ jedničkami v každém bloku délky $k$, každé s jedním startem v $[2^m,2^{m+1})$. Potom $\log_2 x_i\ge m+(\alpha\rho-1)i-\alpha k$ do času $m$ a v čase $m$ alespoň $\alpha\rho m$. Protože všechny logaritmy jsou mezi $m-O_k(1)$ a $O(m)$, chyba je jednotně $o(m)$. První minimum $V$ do $m$ má čas $i_*=o(m)$. Pro $C<C'<\alpha\rho$ nedojde ani od $m$ do $\lfloor C'm\rfloor$ k poklesu proti minimu, neboť se v kroku ztratí nejvýše jeden bit výšky. Z posunutého počátku $y=x_{i_*}$ tedy první ostrý pokles nastane až po $C\log_2 y$. Jeden nový počátek má nejvýše $2^{o(m)}$ původů, sečteme-li nejvýše dva předchůdce na krok. Volba největšího násobku $k$ pod $\log_2 X/(1+\epsilon)$ dává dolní limitu exponentu počtu takových $y\le X$ aspoň $H_2(C/\alpha)$ po $\epsilon\downarrow0$ a aproximaci racionálními $\rho$ shora. Změna minima je nutná, protože chyba může hned v prvním kroku převážit růst.

Pro opravu $o(\log_2\log_2 x)$ použijme $x=2^m-1$, kde $3^m\equiv-7\bmod2^d$, $2^{d-2}\le m<2^{d-1}$, $d\ge5$. Hodnota $v_2(9^{2^j}-1)=j+3$ plyne postupným umocňováním na druhou. Mocniny 9 tak pokrývají přesně třídu 1 modulo 8, potřebné sudé $m$ získáme přičtením periody. Po $m$ lichých krocích máme $3^m-1$, po třech půleních hodnotu $-1\bmod2^{d-3}$, tedy dalších nejméně $d-3$ lichých. Od $m+d$ dál máme $\log_2 x_t\ge\log_2 x+\alpha(m+d-3)-t$. Při absolutní chybě $E_m$ na $[2^{m-2},2^{4m}]$ vydrží tato rezerva do $\lfloor\alpha(m+d-3)-2E_m-2\rfloor$, celý testovaný úsek v rozsahu skutečně leží podle jednostupňových mezí. Počáteční minimum má $i_*=o(\log m)$ z přesného stoupání. Tím vychází limsup v C4 (11) alespoň $\alpha$, pro omezenou chybu dokonce dolní mez $\alpha(\log_2 y+\log_2\log_2 y)-O_V(1)$ na posloupnosti. Důkaz nepokrývá delší rozpočet, funkci celé minulosti ani univerzální horní mez.

## 6. D, přežití neomezené příchozí hloubky

Původní argument jsem kontroloval před zesílením v [SURVIVAL.md](SURVIVAL.md). Se značením tamní věty dává D pro $r=1+\lceil(L+2)/256\rceil$, $K=\lfloor L/2\rfloor$ nerovnost $3^K8^r<X$ pro velká $L$. Rozdíl dvou různých sklonů je nejméně $2^{-k-3r}$, což již přebije afinní zbytek. Proto může D vynechat minimalitu u krátkých cest. Cena všech tříd modulo $3^K$ při převodu zpět je $O(3^K)=o(X/8^r)$. Záporný řez i součet jsem přepočítal, včetně třídy s nuceným zdvojením. Shodný výpočet a detailní nezávislý důkaz jsou v lemmech 1 a 2.

Při pozdním zásahu z nejmenšího zdroje $s>\sqrt X$ máme $T^K(s)\ge s$. Poměrná chyba je nejvýše $\exp(K/(3\sqrt X))$. Proto počet lichých vstupů překročí $0.61K$ a počet zdrojů je $O(X2^{-0.03K})=O(X^{0.985})$, včetně malých. Z nich může každý zasáhnout mnoho cílů. Rozložit sjednocení na jednoduché disjunktní cesty a smazat posledních $K$ stavů každé konečné cesty stojí nejvýše $O(KX^{0.985})$ a zajistí prostotu posunu. Všechny cíle leží do $Y=O(X^{1+1/1280})$. Dělení slov na vzácná a klesající dává na zbytku $O(Y2^{-0.03K}+(3/2)^K)$ cílů. Oba exponenty $0.985$ a $1+1/1280-0.015$ jsou přísně pod $253/256$. Závěr D tedy obstál i s rostoucím parametrem. Kdyby se odstranily první stavy, prostota by obecně selhala.

## 7. D, druhé momenty a doba setkání

**Podmínky.** Přijímáme všechny vstupy [5.27](../../../docs/phase5.27-report.md) až [5.29](../../../docs/phase5.29-report.md), včetně F, a (V) z D s kontrolou masek. [Původ a normalizace](LITERATURE.md) jsou důležité. Pro pevný neperiodický lichý cíl $y$ jde o průměr **absolutních odchylek** $h_l(y)=\rho_l(y)/y$ od $\lambda D_y$, $\lambda=\ln(4/3)/2$. Samotná konvergence průměru nestačí, třeba střídání 0 a 2 nemá druhý moment rovný čtverci průměru.

1. Na lichém ocasu divergentní komponenty $C$ je $G_i(l)=h_{i+l+1}(x_i)$ s nulovým doplněním jako v 5.28. Pro pevné $i$ je posun ve (V) konečný. Horní limita průměrné absolutní odchylky $G_C$ od $\lambda b_C$ je tedy nejvýše $\|G_i-G_C\|_\infty+\lambda|D_{x_i}-b_C|$. Až teď necháme $i$ růst. Omezenost profilů dává konvergenci průměrů čtverců k $\lambda^2 b_C^2$.
2. U společné masky $y<3^K$, $y$ liché bez návratu do $K+s$ včetně, $0\le s\le RK$ pro pevné $R$, berme součin $h_K(y)h_{K+s}(y)$. Prvních $K$ stavů pevného ocasu je pod prahem pro velká $K$ růstem nejvýše $(3/2)^i(x_0+1)$. Na nich záměna obou faktorů za $G_C(K-1-i)$ a jeho posun o $s$ stojí po dělení $K$ nejvýše konstantu krát průměr stejnoměrných chyb. U posunutého profilu je chyba nejvýše $(1+s/K)$ krát průměr absolutních odchylek délky $K+s$. To konverguje stejnoměrně. Dalších $J$ členů stojí $O_C(J/K)$. Dále první faktor vymizí v postupné limitě $K$, poté $J$, protože profil mizí vlevo. Druhé faktory mají součet nejvýše $5(K+s+1)$.
3. Pro pevné $M$ sjednocení drah zdrojů do $M$ pokrývá až na konečně mnoho stavů konečně mnoho disjunktních ocasů a periodické body, které nakonec vyřadí maska. Doplněk po Cauchyho–Schwarzově nerovnosti stojí $O_R(\sqrt{\varepsilon(M)})$ podle odhadu maskované energie u prvního faktoru a celkové maskované meze u druhého. Společná maska je oběma podřízena. Teprve po $K$ necháme růst $M$. Z $\sum d_C\le1$, $0\le b_C\le d_C$ dostaneme limitu $A=\lambda^2\sum b_C^2$ pro celý součet dělený $K$. Stejná absolutní konvergence pro dva pevné rodiče a majoranta z 5.29 §4 od $t=2$ dává průměr toku $\lambda^2 V(z)$ po oddělení $t=1$.
4. V 5.29 je kumulativní váha prvního synchronního setkání $J_{K,t}$ do času $t$ rovna $P(t)=\sum_{l<t}\sum_C G_C(l)^2$ s chybou $o(K)$ stejnoměrně pro $t\le K$. Z bodu 1 a majoranty $L_*^2d_C^2$ je $P(t)=At+o(t)$. Konečný začátek a zbytek odhadnutý $\epsilon t$ dávají $\sup_{0\le u\le1}|J_{K,\lfloor Ku\rfloor}/K-Au|\to0$. Rovnoměrný zákon po normalizaci celkovou vahou vyžaduje **$A>0$**. Pro $A=0$ by šlo o dělení dvěma mizícími hodnotami.

Žádný z bodů neprokazuje $A=0$. Maska záměrně zahazuje cykly. Vnějším větám zůstává status uvedený v [katalogu](CLAIMS.md).
