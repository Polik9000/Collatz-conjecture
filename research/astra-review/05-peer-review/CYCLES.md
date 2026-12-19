# Cyklová větev, nezávislý výpočet a mez 122

## Výroky a síla důkazu

Pro $T$ s jedním půlením v lichém kroku označme $m$ počet lichých vstupů se sudým cyklickým předchůdcem. Věty platí pro každou kladnou periodu, nejen nejmenší. Předpoklad X říká, že každý prvek netriviálního kladného cyklu převyšuje $X=2^{71}$. Plyne z projektového hX o dosažení 1. Hraniční rovnost v hX je triviální. Číslo v prvním sloupci je nejvyšší **vyloučené** $m$.

| Mez | Konečné vstupy | Nekonečný konec | Stav |
|---|---|---|---|
| 114 | Historické jádro projektu | Gelfond100 | CONDITIONAL na hX, starší kontrola Lean |
| 117 | G, 21 bodů z původních 118 | Gelfond100 | CONDITIONAL na X, dva recenzované argumenty a třetí výpočet níže |
| 118 | G a první bod H, nebo G a tři body J | Gelfond100 | CONDITIONAL na X, druhá varianta obchází velké nové trojice |
| 119 | G a H | Simons–de Weger | CONDITIONAL na X, oba nové body H zde přepočteny i ostře |
| 120 | G, H a J | Simons–de Weger | CONDITIONAL na X, první nový přepočet v této revizi |
| 121 | G, ostré H, J a první dva body R | Simons–de Weger | CONDITIONAL na X |
| **122** | **G, ostré H, J a R, stačí i zúžených 22 bodů** | Simons–de Weger | **E2 · CONDITIONAL** na X |
| 135 | 29 bodů T | Simons–de Weger | CONDITIONAL na X **a** neúplně ověřenou tabulku T |

G a T jsou položky 117 a 135 v [grids.json](grids.json), převzaté beze změny z [B](https://github.com/Polik9000/Collatz-conjecture/blob/14e1d9ef31a07bca58053071023b9fa5926fb99a/research/astra-review/02-continuation/cycles/tables.json). H obsahuje $(3,3499,3539),(3,5582,5622)$, J obsahuje $(4,74,89),(4,76,91),(4,123,144)$. Ostré H má místo širších mezí hodnoty 3519 a 5604. R obsahuje $(3,2228,2246),(4,201,221),(4,326,349)$. Ostré H, J a R jsou výběr z T. **Výrok E2** tedy zní, že za X musí mít každý netriviální kladný cyklus alespoň 123 minim. Přijímám zde publikovanou diofantickou větu a běžný standard konečné počítačové kontroly včetně GMP. Při přísně formálním čtení jsou všechny použité tabulky samostatné předpoklady až do kontroly termů jádrem. Tato práce nepřidává nový term Lean. Čísla H ani J nepředkládám jako objev maxim ve světové literatuře.

## 1. Rekonstrukce

Pro lokální minima $n_i$ platí $n_i+1=2^{k_i}a_i$ s lichým $a_i$ a $3^{k_i}a_i-1=2^{g_i}n_{i+1}$ s $g_i\ge1$. Obě parity musejí nastat, jinak by se hodnota stále měnila stejným směrem. Pišme $p=\sum(k_i+g_i)$ a $K=\sum k_i$. Vynásobením poměrů sousedních minim

$$
0<\Lambda=p\ln 2-K\ln3=\sum_i\ln(1+(1-(2/3)^{k_i})/n_i)<\sum_i1/n_i.
$$

Z posunutého vzorce s $x_i=\log_2(n_i+1)$ dostaneme
$x_{i+1}\le x_i+0.584963 k_i-1+10^{-6}$,
protože logaritmická oprava je nejvýše $1/(n_{i+1}\ln2)$ a $g_i\ge1$. Dále $k_i\le x_i$. Bod $(r,N,B)$ říká, že první $r$ liché běhy **od každého lichého** $0<n<2^N$ mají součet délek nejvýše $B$. I $x_i=N$ je přípustné.

Začneme-li pod $2^b$, položme $S_0=0$ a předpokládejme, že $S_i$ omezuje shora počet lichých vstupů na prvních $i$ blocích. Pak $x_i\le H_i=b-i+10^{-6}i+0.584963 S_i$. Můžeme nabídnout mez $S_i+\lfloor H_i\rfloor$ pro $S_{i+1}$ a $S_i+B$ pro $S_{i+r}$ u každého bodu s $H_i\le N$. Použijeme nejmenší dostupnou nabídku. Indukce platí pro každou cestu, i když maxima na různých místech nejsou dosažitelná současně.

**Nejdelší oblouk.** Pokud je alespoň $t$ minim pod $2^b$, rozřízněme periodu právě v $t$ z nich, každý oblouk včetně začátku a bez konce. Při $m\le M$ má nejdelší oblouk délku nejvýše $M-t+1$ a každý jiný délku nejvýše $\lfloor M/2\rfloor$. Proto

$$
K\le\max_{i\le M-t+1} S_i+(t-1)\max_{i\le\lfloor M/2\rfloor} S_i. \tag{1}
$$

To stačí v celé tabulce. Není zapotřebí konvexita, monotónnost ani optimalizace přes všechna rozdělení. Rovněž obě původní verze řezu obstály. B použil neklesající obálku až po rekurzi, D výslovně otestoval monotónnost. V obou pak přesun jednotky z kratšího do delšího oblouku nezmenší součet. Přesun se týká číselných horních mezí, ne skutečných úseků orbity.

Je-li (1) menší než dolní hranice daného intervalu pro $K$, je $t$-té nejmenší minimum, existuje-li, alespoň $2^b$. Chybějící pořadí při $m<M$ lze v horní mezi prostě přidat jako nezáporné členy. Pro každou pozici použijeme největší prokázaný práh $b_i$, výchozí 71. Tak dostáváme $X\Lambda<\sum_{i=1}^M 2^{71-b_i}$.

## 2. Šest intervalů

Pro sousedy $a/b>\log_2 3>c/e$, $ae-bc=1$, vyjádříme $(p,K)=u(a,b)+v(c,e)$. Platí $u=pe-Kc\ge1$ a při $K<b+e$ tedy $v\le0$. Proto $\Lambda\ge a\ln2-b\ln3$. Není potřebná nesoudělnost $p,K$. [cuts.py](cuts.py) navrhne sousedy Eukleidovým algoritmem a nezávisle zkontroluje determinant, znaménka i součet jmenovatelů. Počítá logaritmy z $\ln(4/3)$ a $\ln(9/8)$ řadou $\sum_{i\ge1}v^{-i}/i$ pro $v=4,9$. Za prvních 400 členů ztratíme zaokrouhlením dolů méně než 400 jednotek $10^{-225}$ a zbytek je menší než jedna jednotka. Nepoužívá se desetinná aritmetika stroje.

| První $K$ | Ostrá dolní mez $X\Lambda$ do dalšího řádku | Testy $(b,t)$ |
|---:|---:|---|
| 1 | 350 | žádný |
| 4640282259296926456 | 63 | (88,20) |
| 27444133206411171953 | 8 | (88,8) |
| 205632218873398596256 | 0,21 | (74,1), (75,2), (88,3) |
| 7941964418702608664581 | $10^{-7}$ | (120,1) |
| $10^{25}$ | $10^{-82}$ do $K<10^{100}$ | (400,1) |

Například pro 120 ve čtvrtém intervalu jsou pravé strany (1) po řadě 171411391908839105825, 171411528945859909867 a 171406833575860156124. Všechny jsou menší než první $K$. Proto je škálovaný součet nejvýše $1/8+1/16+118/131072=12347/65536<0.21$. Přesné ostatní hodnoty, sousedé a záporné kontroly jsou v [cuts.txt](cuts.txt). Vypuštění 2141 v G nebo prosté zvýšení každé z osmi testovaných mezí o 1 příslušný test rozbije. Netvrdím nutnost jednotlivých bodů pro jiné argumenty.

Pro $K\ge10^{100}$ použijeme od nejmenšího minima $n$ nerovnost $x_{i+1}\le(317/200)x_i$. Potom $K\le G_M\log_2(n+1)$ při $G_M=\sum_{i<M}(317/200)^i$ a $\Lambda<2M\exp(-K\ln2/G_M)$. Pro $M\le118$ je $G_M<0.57\cdot2^{80}$, takže horní mez je pod $\exp(-K/2^{80})$ v rozporu s [Gelfond100](../../../lean/MCycles/Gelfond100.lean). Pro $M\le135$ je $G_M<10^{28}$. [Simons–de Weger v1.44, lemma 12](https://math.deweger.net/papers/%5B35a%5DSidW-3n%2B1-v1.44%5B2010%5D.pdf) dává $\Lambda>\exp(-13.3(0.46057+\ln K))$. Už na levém konci $0.69K/10^{28}>10^{70}$ a $\ln270+13.3(0.46057+\ln K)<4000$, dále má lineární člen větší derivaci. Také by stačila slabší verze z Lagariase s $p\le2K$, protože každý lichý krok násobí nejvýše dvěma. Tím je nekonečný rozsah pokryt.

## 3. Proč vlastní hledání nevynechá porušení

V [rises.cpp](rises.cpp) používám proměnnou aritu a test příslušnosti do krátkého cyklického intervalu. Označme $u_i=2^i3^{-i}$ v binárních zbytcích. Je-li po několika celých blocích součet vzestupů $H$ a sestupů $g$, platí pro počátek
$n=P+2^g u_H(n_{\rm nyní}+1)$ v $\mathbb Z_2$, na začátku $P=-1,H=g=0$. Následující vzestup končící na součtu $i>H$ a sestup délky $t$ tedy přidají k $P$ výraz $2^g u_i(1-2^t)$, dále $H=i,g\gets g+t$. To plyne přímým dosazením blokové rovnice. Pokud $i+g\ge N$, je možné jediné $n=P\bmod 2^N$. Pokud $i+g<N\le i+g+t$, stačí $P+2^gu_i\bmod 2^N$. Tyto kraje se přehrají bez testu klíče, v poslední dvojici zahrnuje druhý kraj přímo tabulka. Zbývající prefixy projdou všechny kladné délky s $i+g+t<N$.

Zbývají-li dva vzestupy a celkový součet je alespoň $B$, máme pro $Y=u_i(1-2^t)$ kongruenci $n\equiv P+2^gY$ modulo nejméně $2^{B+g+t}$. Volíme $w=\min(24,B+1-N)\ge1$. Podmínka $0\le n<2^N$ vyžaduje

$$
(Y-C)\bmod 2^{N+w}<2^{N-g},\qquad C=-\lfloor P/2^g\rfloor.
$$

Interval zasahuje jen přihrádku $\lfloor(C\bmod2^{N+w})/2^N\rfloor$ nebo následující, cyklicky. V každé se projdou **všechny** záznamy. Pro $t\ge N+w-i$ se již $Y$ nemění modulo $2^{N+w}$. Program zahrnuje tento kraj přesně jednou. Malý zbytek a spodních $g$ bitů $P$ určují celé $n$. Simulace z tohoto $n$ ověřuje skutečné délky, i kdyby navržené parametry nebyly pravé. Zvednutí všech $u_i$ do přesnosti $2N+w$ stačí i před dělením $2^g$. Záporný posun doprava je podlahové dělení GMP. Nulový zbytek se zachová, protože $N-g\ge1$. Cílem je nevypustit jediný součet **alespoň** $B$. Zvlášť se vyžaduje dosažení $B$.

Pro uvedená $N\le5582$ jsou délky a klíče v rozsahu typů. Tabulka má méně než 16 milionů řádků, délky v ní jsou pod 5600+24, čítače jsou 64bitové. Velké hodnoty a součiny jsou celá čísla GMP. Přímá kontrola malých případů chrání násobení třemi proti přetečení. Neshoda zastaví běh. Testuje se jen vypsaný rozsah parametrů.

**Výsledek.** Přesná maxima pro tři vzestupy jsou 747, 785, 866, 1203, 1268, 1390, 2159, **3519, 5604** při $N=731,767,845,1185,1244,1371,2141,3499,5582$. Pro čtyři jsou přesně 89, 91 a 144 při $N=74,76,123$. [Svědci a počty](rises.txt) obsahují také 48 úplných kontrol pro $2\le N\le17$ a arity 2–4. Každý svědek se nezávisle přehraje po jednotlivých krocích v Pythonu. Ostatní vstupy G byly přepočteny původním plným programem B. Program B hledal u dvou nových bodů jen možné překročení širšího prahu. Jeho nižší maximum mezi simulovanými kandidáty je očekávané.

## 4. Historická kontrola a další test

Přečetl jsem definice [TwoRiseBound](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleSteps.lean), [ThreeRiseBound](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleSteps3.lean) i [numLocalMin](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/Statements.lean). Přepis 105+13 bodů v D se shoduje včetně pořadí. V [historickém protokolu](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49485262190/job/152379231097) na 35d1fe30a92b3cc29c19496b86e523edb31220db je u závěrečné věty 114 seznam propext, Classical.choice, Quot.sound. Podstrom lean/MCycles má u tohoto sestavení i M SHA 2f9d9d8d83ae58317f602b2ff7db2dd224e48e8d. Shodují se i fasády, nástroj a manifest. Celý adresář lean se liší v dev, README a NOTICE. Historický výpis nenahrazuje nové sestavení a hX zůstává v typu věty.

Doporučuji nejdříve přenést (1) do Leanu pro G a 117. Poté porovnat náklady na J s jediným bodem H pro 118. Tvrdší test je stejné hX a žádná domněnka o tabulkách v typu věty. Výsledky [206](https://rstation.ai/problems/collatz/papers/206/v1) a [247](https://rstation.ai/problems/collatz/papers/247) již pracují s oblouky a rozdělením příspěvků k lineární formě a uvádějí vyšší meze. Srovnávacím cílem je malý ověřitelný důkaz, nikoli rekord.

## 5. Rozšíření z 120 na 122 vyloučených minim

Po dokončení prvního běhu jsem stejnou implementací přepočítal i R. [Výstup](extended.txt) dává přesná maxima $B_3(2228)=2246$, $B_4(201)=221$ a $B_4(326)=349$. Jde o 2 484 564, 66 018 499 a 462 047 978 přehrání kandidátů včetně možných opakování. V kombinaci s **ostrými** H je ve čtvrtém intervalu pro 122 škálovaná horní mez $3087/16384<0.21$. Výpočet prošel pro všech šest intervalů.

Pro 122 stačí z G ponechat dvojice s $N=123$ nebo $N\ge9040$ a trojice s $N=522,845,1371$. Přidáme ostré H, J a R. Celkem $11+3+2+3+3=22$ řádků. Poslední část [protokolu](cuts.txt) vypisuje celý výběr. Zvlášť se počítá dostatečnost této redukce a neúspěch stejného testu pro 123. Není prokázána minimálnost sady. Všech 14 převzatých bodů z G pokrývá spuštěná kontrola B, osm dalších vlastní úplné hledání. Druhá tabulka T pro 135 má také 29 řádků jako nezkrácená varianta pro 122, ale obsah obou sad se liší. V T mám přímo přezkoušeno 11 z 29 řádků včetně tří sdílených s G. Její plné použití zůstává podmíněné.
