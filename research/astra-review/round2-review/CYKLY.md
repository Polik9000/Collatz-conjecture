# K1 | Co přesně stačí pro 117 a 122

**Verdikt.** Závislost na třech počátečních výškách $74,75,112$ v [X, E-CHECK, K1](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/E-CHECK.md) je správná pro obě uvedené mřížky. [E, CYCLES, §§1–2,5](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CYCLES.md) už dává stejné vyloučené počty minim s pěti výškami. Přínosem K1 je kratší aritmetika. Otázku priority mezi jinými certifikáty nechávám otevřenou.

## Přesná implikace

Uvažujme netriviální kladnou periodu zkrácené mapy $T$, případně s opakováním. V tomto textu $X_0=2^{71}$ odlišuje výpočetní práh od revize X. Fixujme $M=117$ nebo $122$. Stačí následující vstupy.

1. Každý člen této periody je nad $X_0$. Stačí to pro její nejmenší prvek. Silnější hX vyžaduje, aby všechny kladné starty do $X_0$ včetně dosáhly 1. Cyklus obsahující takový start by byl triviální.
2. Pro příslušnou položku [grids.json](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/grids.json) platí každá horní mez $(r,N,B)$. Od libovolného kladného lichého $n<2^N$ má prvních $r$ lichých běhů celkem nejvýše $B$ lichých vstupů. Ve skutečnosti stačí tyto meze na navštívených minimech, přesná maxima nejsou nutná.
3. Pro nekonečný konec stačí příslušná dolní mez na lineární formu uvedená níže.

Pak počet lokálních minim $m$ je aspoň $M+1$, tedy 118, resp. 123. Minimum zde znamená lichý vstup po sudém, počítaný cyklicky s násobností. Obě parity se vyskytnou kvůli ostré monotónnosti při jediné paritě. V [M, NoRhin114](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/lean/MCycles/NoRhin114.lean) má věta no_114_cycle_barina_only hypotézu hX a závěr $\ge115$. Kontroloval jsem typ, nový překlad v Leanu jsem neprováděl.

## Horní strana a pořadí

Předpokládejme $m\le M$. V minimu $n_i$ položme $n_i+1=2^{k_i}a_i$ s lichým $a_i$. Po $k_i$ lichých krocích je stav $3^{k_i}a_i-1=2^{g_i}n_{i+1}$ s $g_i\ge1$. Pro $p=\sum_i(k_i+g_i)$, $K=\sum_i k_i$ dává součin poměrů $n_{i+1}/n_i$ přes periodu

$$
0<\Lambda=p\ln2-K\ln3
=\sum_i\ln\left(1+\frac{1-(2/3)^{k_i}}{n_i}\right)<\sum_i1/n_i.
$$

Pišme $x_i=\log_2(n_i+1)$. Z rovnosti $2^{g_i}n_{i+1}+1=(3/2)^{k_i}(n_i+1)$ je korekce při přechodu na $x_{i+1}$ rovna $\log_2((n_{i+1}+1)/(n_{i+1}+2^{-g_i}))$. Je kladná a menší než $1/(n_{i+1}\ln2)<10^{-6}$. Proto $k_i\le x_i$ a

$$
x_{i+1}\le x_i-1+10^{-6}+(584963/10^6)k_i.
$$

Začněme pod $2^b$. Definujme $S_0=0$ a $H_i=b-i+(i+584963S_i)/10^6$. Je-li $S_i$ horní mez součtu délek prvních $i$ vzestupů, sečtení dává $x_i\le H_i$. Nabídneme $S_i+\lfloor H_i\rfloor$ do pozice $i+1$ a $S_i+B$ do $i+r$ pro každý řádek s $H_i\le N$. V každé pozici vezmeme minimum nabídek. Indukce platí pro každou takovou cestu, i když rovnosti u různých nabídek nelze dosáhnout současně. Rovnost $H_i=N$ opravňuje k použití řádku, protože $n_i+1\le 2^N$.

Je-li aspoň $t$ výskytů minim pod $2^b$, vybereme $t$ z nich a rozřízneme periodu před každým vybraným výskytem. Délky v blocích jsou kladné, součet je $m$. Nejdelší má nejvýše $M-t+1$ bloků, každý jiný nejvýše $\lfloor M/2\rfloor$, i při shodě délek. Tím

$$
K\le C_b(t)=\max_{1\le i\le M-t+1} S_i+
(t-1)\max_{1\le i\le\lfloor M/2\rfloor} S_i.
$$

Nezávisle počítám maximum součtu těchto obálek všech oblouků přes **všechny** uspořádané rozklady s celkovou délkou nejvýše $M$. Pro $n\ge j$ je $D_0(n)=0$ a $D_j(n)=\max_{1\le i\le n-j+1}(S_i+D_{j-1}(n-i))$. Rozlišení prvního oblouku dokazuje rekurzi, zbylá kapacita smí zůstat volná. Vychází $D_t(M)\le C_b(t)$. Není použita monotónnost ani konvexita $S$.

Když $C_b(t)$ klesne pod levý kraj intervalu pro $K$, všechna minima od pořadí $t$ po seřazení vzestupně jsou aspoň $2^b$. Z výchozích 71 bitů tedy na každém pořadí bereme největší takto dokázané $b_i$. Chybějící pořadí doplníme nezápornými příspěvky. Potom $X_0\Lambda<\sum_{i=1}^{M}2^{71-b_i}$.

## Šest konečných intervalů a nekonečný konec

Interval začíná uvedeným číslem a končí **bez** začátku následujícího, poslední končí bez $10^{100}$. Ve sloupci $L$ je dokázáno $X_0\Lambda>L$. Poslední sloupec je současná přísná horní mez, vždy menší než $L$.

| První $K$ | $L$ | Testy $(b,t)$ | Horní mez |
|---:|---:|---|---|
| 1 | 350 | žádný | $M$ |
| 4640282259296926456 | 63 | (112,20) | $19+(M-19)2^{-41}$ |
| 27444133206411171953 | 8 | (112,8) | $7+(M-7)2^{-41}$ |
| 205632218873398596256 | $21/100$ | (74,1), (75,2), (112,3) | $1/8+1/16+(M-2)2^{-41}$ |
| 7941964418702608664581 | $10^{-10}$ | (112,1) | $M2^{-41}$ |
| $10^{30}$ | $10^{-82}$ | geometrický odhad | $M2^{-329}$ |

Toto jsou výsledky celočíselných srovnání v [cycles_independent.py](cycles_independent.py). Každé $C$ je menší než příslušný první $K$.

| $(b,t)$ | $D_t(117)$ | $C$ pro 117 | $D_t(122)$ | $C$ pro 122 |
|---|---:|---:|---:|---:|
| (112,20) | 68187043059702463 | 68187055992432064 | 68191220122672968 | 68191225271145015 |
| (112,8) | 17136865872236203135 | 17136865877000892988 | 17137915657718213347 | 17137915659615018838 |
| (74,1) | 171407697543605791720 | 171407697543605791720 | 171417339602661142270 | 171417339602661142270 |
| (75,2) | 171407421559163136320 | 171407421559592593707 | 171417529200781933528 | 171417529200952898559 |
| (112,3) | 171406402206371141425 | 171406402207732481383 | 171416902373315400167 | 171416902373857344593 |
| (112,1) | 430591344760641319543 | 430591344760641319543 | 430617722310992653784 | 430617722310992653784 |

**Důkaz dolních mezí.** Pro pravý kraj $R$ vyhledám kladná celá $A,B,C,D$ s $A/B>\log_2 3>C/D$, $AD-BC=1$, $B+D\ge R$. Návrh využívá aproximaci se jmenovatelem do $R-1$ a modulární inverzi. Každou podmínku i $X_0(A\ln2-B\ln3)>L$ pak přímo ověřím. Pro $K<R$ a $\Lambda>0$ rozklad

$$
(p,K)=u(A,B)+v(C,D),\quad u=pD-KC\ge1,\quad v=AK-pB
$$

vynucuje $v\le0$, neboť jinak $K\ge B+D$. Tedy $\Lambda\ge A\ln2-B\ln3$. Krácení $p/K$ není potřeba. V prvních čtyřech certifikátech je $B+D=R$, v posledních dvou je větší. Skript vypisuje všechny čtveřice i rezervy. Hranice pro logaritmy jsou přesné zlomky. Pro $d=2,3$ vezmu 850 členů alternující řady $\sum_{j\ge1}(-1)^{j+1}/(jd^j)$, horní mez přidá člen 851. Pro $a=\ln(3/2)$ a $b=\ln(4/3)$ platí $\ln2=a+b$ a $\ln3=2a+b$. Tím se ověřuje i směr zaokrouhlení koeficientu u $k_i$.

**Od $10^{30}$ včetně.** Z $x_{i+1}\le(317/200)x_i$ plyne při startu v nejmenším minimu $n$ nerovnost $K\le G_M\log_2(n+1)$, kde $G_M=\sum_{i=0}^{M-1}(317/200)^i$. Přesné porovnání $400G_{135}<10^{30}$ dává $n\ge2^{400}$ z celočíselnosti. Tím je zdůvodněn řádek šest bez rekurze pro 400. Číslo 135 zde pouze zvětšuje konstantu.

**Od $10^{100}$ včetně.** Jelikož $n+1\le 2n$, platí $\Lambda<2M\exp(-K\ln2/G_M)$.

- Pro 117 stačí [M, Gelfond100, effMeasure100](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/lean/MCycles/Gelfond100.lean), tedy $|\Lambda|>\exp(-K/2^{80})$ v tomto rozsahu. Platí $G_{118}<0.57\cdot2^{80}$ a $(\ln2/G_{118}-2^{-80})10^{100}>9\ln2>\ln270$. Tím se pokryje i faktor $2M$.
- Pro 122 používám [Simons–de Weger v1.44, lemma 12](https://math.deweger.net/papers/%5B35a%5DSidW-3n%2B1-v1.44%5B2010%5D.pdf), $\Lambda>\exp(-13.3(0.46057+\ln K))$. Počet lichých kroků je $K$, součet lichých a sudých je $p$ v konvenci s jedním půlením. Při opakování primitivní periody se levá strana násobí počtem opakování, pravá klesá. Máme $G_{135}<10^{28}$, takže na hranici $K\ln2/G_{135}>10^{70}$, zatímco $\ln270+13.3(0.46057+\ln K)<4000$. Stačí $\ln10<4\ln2$. Dále je $\ln2/G_{135}>13.3/K$. Dolní i horní mez se tedy v celém rozsahu vylučují. Tuto publikovanou nerovnost přebírám.

**Pokusy o porušení.** Výměna sousedů, porušení determinantu a zvýšení pravého kraje na $B+D+1$ kontrolou neprojdou. Medianta má při jmenovateli $B+D$ skutečně menší kladnou formu než horní soused. Podlahu nelze o jednotku snížit u $2^{74}-1$. Záměna $\le$ za $<$ při povolení řádku (4,74,89) zhorší $S_4$ a pro 122 selže test (74,1), zatímco 117 se ještě podaří. V pátém intervalu je $122/2^{40}>10^{-10}$, ale $122/2^{41}<10^{-10}$. Odstranění kteréhokoli jednoho řádku při nezměněných testech poruší kontrolu v příslušné mřížce. Zvýšení $M$ o 1 selže v obou případech na (74,1). Z toho nelze usuzovat na globální minimálnost ani na existenci cyklu.

## Oddělená kontrola vstupních řádků

**Vlastní úplná kontrola dvou maxim.** [rises_small.py](rises_small.py) nepoužívá filtry B ani E. Je-li skóre prvních $r$ běhů aspoň $N$, nemohl se v prvních $N$ paritách objevit sudý vstup po skončení $r$-tého běhu. Jinak by se do nich muselo vejít aspoň $N$ lichých vstupů a jeden sudý. Paritní slovo začíná jedničkou a má nejvýše $2r-2$ změn. Projdu každou volbu jejich pozic. Inverze $k$ jedniček je $y\mapsto(2/3)^k(y+1)-1$, inverze $k$ nul je $y\mapsto2^ky$. V obou případech výsledek má správné vstupní parity, v prvním případě lze jednotlivé liché kroky obrátit v $\mathbb Z_2$, protože 3 je jednotka. Po $N$ bitech závisí výsledek na koncovém stavu násobkem $2^N$ s lichým jmenovatelem, takže koncový stav smíme zvolit 0. Získáme přesně jednoho zástupce v $[0,2^N)$, lichého a tudíž kladného. Skutečné skóre spočtu od něj i za koncem slova. Start $2^N-1$ sám dává aspoň $N$. Nepokryté starty proto nemohou překonat zjištěné maximum.

| $r,N$ | Počet slov | Maximum | Dosahující lichý start |
|---|---:|---:|---:|
| 2,123 | 7504 | 128 | 3696646529531279744299245390545944575 |
| 3,79 | 1505583 | 88 | 554195698888403223107583 |

Pro $2\le N\le14$, $2\le r\le4$ souhlasí všech 39 maxim s hrubou simulací po krocích. Svědci vyvracejí o jednotku nižší meze. Volitelný test na [X, replay.txt](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/replay.txt) ověřuje pořadí všech 22 řádků a u 11 trojic a čtveřic dosahující start dvěma způsoby. To osvědčuje dolní stranu. U dvojic je ve výpisu jen maximum z testovaných hodnot. Součet počtů 565 211 933 pochází z protokolu X. Tak velké hledání jsem neopakoval.

**Statická kontrola úplnosti filtrů pro 122.** První místo, na němž by se z pouhého protokolu stala neplatná dedukce, je nahrazení maxima přes navštívené kandidáty maximem přes všechny starty bez důkazu pokrytí. Zkontroloval jsem tento argument i jeho realizaci ve zdrojích pro parametry X.

- [B, two](https://github.com/Polik9000/Collatz-conjecture/blob/14e1d9ef31a07bca58053071023b9fa5926fb99a/research/astra-review/02-continuation/cycles/rises.cpp). Pišme $n=2^ka-1$, $D=N-k$, $c=3^{-k}$ v $\mathbb Z_2$. Při $k=N$ je jediný start. Jinak $0<a<2^D$. Pro mezeru $l$ a druhou délku $h$ je $(3^ka-1)/2^l\equiv-1\bmod 2^h$, tedy $a\equiv c-2^lc\bmod 2^{l+h}$. Pro $l<D$, $k+h\ge B$ musí být od pozice $D$ nulových alespoň $l+B-N$ bitů rozdílu. V šířce $\min(18,B+1-N)$ se tedy okno $c$ od $D-l$ shoduje s oknem od $D$ nebo s jeho předchůdcem modulo mocninu dvou podle výpůjčky. Maska zahrnuje obě možnosti i krajní pozice $1,D-1$. Přímý test až 63 bitů nul je nutná podmínka. Pro $l\ge D$ je $c=a+2^DH$, $l=D+z$ s $z=v_2(H)$ a $h=v_2(1-3^kH/2^z)$. Odmítnutí nastává jen při určeném $z<63$, nenulovém zbytku modulo $2^{63-z}$ a $k+h<B$. Neurčité případy se simulují. Přesnost $N+63$ stačí, posuny jedničky mají rozsah 1 až 63 v 64bitovém bezznaménkovém typu.
- [E, visit](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/rises.cpp). Při dosavadních součtech lichých $H$, sudých $g$ a aktuálním minimu $v$ držíme $n=P+2^g(2/3)^H(v+1)$, zpočátku $P=-1$. Dosazení blokové rovnice pro nový součet $i>H$ a mezeru $t$ přidá k $P$ výraz $2^gY$ s $Y=(2/3)^i(1-2^t)$. Při $i+g\ge N$ je zdroj určen $P$ modulo $2^N$, při $i+g<N\le i+g+t$ stačí přičíst první člen aktualizace. Před poslední dvojicí se zbývající možnosti projdou rekurzí. V poslední dvojici je při celkovém skóre aspoň $B$ kongruence $n\equiv P+2^gY$ platná modulo $2^{B+g+t}$ díky poslednímu lichému běhu. Po oddělení spodních $g$ bitů dostaneme pro $C=-\lfloor P/2^g\rfloor$ nutně $(Y-C)\bmod 2^{N+w}<2^{N-g}$, kde $w=\min(24,B+1-N)$, protože $t\ge1$. Interval protíná nejvýše dvě sousední přihrádky šířky $2^N$, včetně přechodu přes nulu. Seznam zachovává kolize. Všechna $t\ge N+w-i$ dávají stejný zbytek a stačí první takové $t$. Skutečné délky ověří simulace. Přesnost $2N+w$ postačí před dělením, pravý posun GMP používá podlahu, nulový rozdíl má bitovou délku 1 a $N-g\ge1$. V daném rozsahu $N\le5582$ se délky vejdou do 16 bitů, počet řádků $\sum_{i=1}^N(N+w-i)$ do znaménkového 32bitového indexu.

V argumentech filtrů pro tyto řádky jsem nenašel ztrátu kandidáta. U zbývajících 19 z 21 horních mezí pro 117 a 21 z 22 pro 122 se spoléhání na dřívější výpočet v tomto auditu neodstraňuje. K1 proto ponechávám jako implikaci. Neověřuji hX, správnost kompilátoru ani GMP, nezavádím výsledek pro tabulku T se 135 minimy.
