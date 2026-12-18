# Q | Nezávislá oponentura patnácti výsledků syntézy

**Závěr pro koordinátora.** V označených matematických implikacích jsem při zachování jejich vstupů nenašel protipříklad ani kruhovou závislost. Doporučuji dvě věcné úpravy výkladu u R3 a M4. M2–M4 ponechat s explicitními analytickými vstupy, S2 s odhadem původních zdrojů a K1 s výpočetním prahem i doložením tabulek. H2 řeší soustavu rovnic. S1 dává rodiny konečných oken. Žádný z patnácti výsledků nevylučuje veškeré netriviální cykly ani únik jediného kladného startu.

Vyšel jsem ze [zadání Q](https://github.com/Polik9000/Collatz-conjecture/blob/fb81e2a99ba154734cca9e01ee817cf6e86436e2/research/astra-review/06-synthesis/prompts/00-review.md) a z [příloh X](https://github.com/Polik9000/Collatz-conjecture/tree/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis). [Protokol vstupů a pokusů o vyvrácení](PLAN.md) uvádí úplná SHA sedmi revizí. Při založení větve i při závěrečné kontrole ukazovala main na M, 3a95b0bc17deb45e6588c5090c756ea249f16805. X, E a ostatní podklady jsem četl jako samostatné objekty. Žádné výsledky souběžných větví druhého kola jsem nepoužil.

## Co přidává tento posudek

- [Q1 a Q2 v části o rotacích](ROTACE.md). U volných dílů lze v R1 snížit koeficient z $\log_2 3$ na $\log_2(3/2)$, případně účtovat jen největší přebytek v koncových úsecích. Pokud za předpokladů R2 pokryjeme všechny neshody pevným počtem intervalů, jejich sjednocení má v dolní limitě aspoň $\log_3 2$ všech lichých pozic. Tato mez se týká pokrytí i při nesynchronních délkách dělení. Pro počet samotných neshod platí odlišná mez R2.
- [Q3 v části o setkáních](SETKANI.md). Z existence vah prvních zásahů a společné meze (Q3a) odvozuji $\sum_z\sup_{K\ge1}\nu_K(z_*=z)/K\le5\pi^2/8+3L_*^2$. Důkaz odděluje dvojice předchůdců podle příslušnosti k cyklu. Dává přímou podmíněnou cestu k M3 bez samostatného předpokladu lokalizace. Zahrnuje výchozí diagonálu i případ dlouhé periody, kterou konečná maska ještě nevidí.
- [Nezávislá kontrola K1](CYKLY.md). Vedle certifikátů pro šest intervalů a všechny rozklady délek oblouků jsou zde dva přesné přepočty maxim pomocí inverze paritních slov. U dalších řádků odděluji horní meze od dosahujících svědků.

## Konvence a rozhodnutí po tvrzeních

Na kladných celých číslech je $T(x)=x/2$ pro sudé, $T(x)=(3x+1)/2$ pro liché. Na lichých je $a(x)=v_2(3x+1)$ a $U(x)=(3x+1)/2^{a(x)}=T^{a(x)}x$. První mapa měří bity, druhá liché vstupy. V H a S je $c=\log_3 2$, $\beta=H_2(c)$ pro binární entropii v bitech. V R a M je $\alpha=\log_2 3$. V M je $\lambda=\ln(4/3)$ a $z_*$ první společný stav ve stejném čase. V K píšu $X_0$ pro práh $2^{71}$. Ostatní značky jsou lokální.

Druhý sloupec uvádí postačující minimum používané v uvedeném důkazu, případně slabší variantu než v X. Logická nutnost všech předpokladů v každém možném důkazu se netvrdí. Slovo **platí** zahrnuje běžné matematické věty jmenované v příslušném řádku. U podmíněných aplikací rozlišuji ověření převodu od přijetí vstupu. Odkaz v prvním sloupci vede na samostatný důkaz.

| Výrok | Co stačí | Verdikt a místo rozhodujícího kroku | Nejbližší výsledek, dopad a hranice |
|---|---|---|---|
| [R1](ROTACE.md) | Kladný úsek $T$, $O(1)$ dílů, pravidelné periody $o(L)$, vyloučený zásah příslušné reference na vstupu, věta o podprostorech | **Platí.** Vyčištění i koncové fáze opravňuje dělitelnost před členem. Nulové členy lze vyhodit, nulové prefixy by zničily E3(1). Při příliš velkém startu je výšková verze triviální. | C2 má pouze pravidelné díly a silnější informaci o trojkách. Lokální cena Q1 má obdobu v 276. Vstup do R2. |
| [R2](ROTACE.md) | $N/B\to\infty$, $B=1+h+\log_2(X_0+1)$, $h\ge1$, žádná rovnost stavů s posunem $h$ v použitých oknech, R1 | **Platí.** Minimum počtu neshod v disjunktních oknech roste. Jen v hypotetické porušující podposloupnosti je počet dílů pevný. Dostáváme $d_N(h)/\log_2(N/B)\to\infty$. | stgoa dává logaritmickou mez. Věta 9 z 15 dává více při uvedeném omezení součtu exponentů, i pro pomalé $N/B$. Plné zahrnutí neověřeno. Vstup do R4. |
| [R3](ROTACE.md) | Primitivní kladný cyklus, $0<h<u$, pro lineární důsledek navíc omezené $d$ a $\ln m=o(u)$ pro minimum $m$ | **Nerovnost platí.** Za vzorcem (R3) v X doplnit původ omezení minima. Nulový součet podepsaných rozdílů vylučuje jedinou osamocenou změnu lineární velikosti při omezeném $d$. | stgoa už vyvozuje velkou změnu. Zde jiná konečná mez. R2, R4 ani K1 nepoužívají tuto asymptotickou větu. |
| [R4](ROTACE.md) | Rodina primitivních cyklů $u\to\infty$, krátké posuny jako v důsledku R2, pevné $C$. Stačí $\log_2(m+1)=u^{o(1)}$ | **Platí.** Rozdíl dvou různých posunů má nejvýše $2C\log_2u$ neshod. Součet kruhových mezer dává $u^{o(1)}$ posunů včetně nuly. | Princip rozdílů již u stgoa. Pořadí kvantifikátorů v R2 dovoluje každou malou mocninu. Přesný půlobrat zůstává otevřený. |
| [M2](SETKANI.md) | Pevný lichý cíl bez kladného návratu, omezené $h_t$, průměrované (Cav), stejnoměrná integrovatelnost z Tao 1.14 | **Podmíněný přenos platí.** Řezy postupně, každá cesta jen jednou, pár před řezem v součinové majorantě. Pro absolutní rozdíl navíc součet exponentů z profilu. | 5.30 dává silnější lokální vstup. Závěr má výjimky hmotnosti $o(K)$ v součtu. Vstup do M3, žádný zákon každé vrstvy. |
| [M4](SETKANI.md) | Tentýž typ cíle, Taova integrovatelnost a jednostranné (T). Omezení partnera až pro M2 | **Implikace platí.** V úvodu X a §5 nahradit „slabší“ formulací „postačující pro průměr“. Rychlé příchody jsou malé bez (T), pomalé přes řez vyžadují zvláštní kontrolu. | Při převzetí 5.28 §3 je (T) automatické. Také ct-time-law řeší malé pozdní zdroje. Odpadá samostatné (C) z 5.30. |
| [M3](SETKANI.md) | Lokální M2 pro relevantní cíle, lokalizace a první marginála $A\,du$ z D–B3 nebo přímá cesta Q3 | **Podmíněně platí.** Společná limita leží na $(u,2u/3,4u/3)$. Převod na pravděpodobnost jen pro $A>0$. Samotný průměr neurčuje druhý moment. | D–B3 už dává čas. Přibývají dvě souřadnice. Na třídě $D_\tau\le\tau/2$ nejsou dvě protichůdné meze. |
| [M1](SETKANI.md) | Všechny kladné liché dvojice, první synchronní rovnost přesně v $t>0$, $D_t\le(1-\epsilon)\log_\alpha t$, pevné $0<\epsilon<1$ | **Platí.** Poslední krok je změna, počet náhrad a harmonický součet dávají $\exp(-c_\epsilon t^\epsilon)$ i bez masky. | Oproti E3 a 5.32 je podstatný součet přes oba zdroje s rovností na konci. Příliš úzké pro rozpor s M3. |
| [H1](VYSKY.md) | Jeden pevný kladný start, navzájem různé stavy $T$, všechny časy pod výškovým řezem. V růstové větvi $p_->c$ pro kladný exponent | **Platí.** Znaménko derivace průměru je opačné k $Q_p$. Jeden pozdní velký poměr $F(t)/t$ stačí k trvalé dolní mezi při požadované eventualitě parity. V lineární větvi $p_->c$ automaticky. | C3 při existenci limity poskytuje více. Zde i oscilace. Ostrost koeficientů při společné limitě nezaručuje realizaci. Vstup do H3. |
| [H2](VYSKY.md) | Pro $0<s\le\beta$ jen homogenní bilance pro pevné moduly, $p=P(s)$ a $q=p(2/3)^s$ | **Existence modelu prokázána.** Budoucnost kóduje dvojkovou, minulost trojkovou složku. Podmínění bity zachová ostatní Haarovy míry. | Oproti výškové bilanci C3 dostáváme společný model. Jeho realizace jednou dráhou ani rostoucí přesností z toho neplyne. |
| [H3](VYSKY.md) | Pevná dráha H1 s $\limsup F(t)/t=\infty$. Bez předpokladu limity $p(t)$ | **Platí.** Z tříčástového počtu slov a derivace včetně $s'(t)$ plyne $\limsup t[P(\beta)-p(t)]\ge3P'(\beta)/2$. | Úspora $3/2$ už v 28, (24). Za silnější (S32) by horní limita byla nekonečná. Tuto verzi H3 ani S1 nepotřebují. |
| [P1](PRVOCISLA.md) | Pevný $n,C$, různost vstupů do $N$, jeden společný seznam $s\le c_0\sqrt{z/\ln z}$ lichých prvočísel s $\ln p\le z^C$, $z=\ln N$, Yu 1 | **Platí s citovanou větou.** Pro obě orientace plné $k$, včetně posledního přesahu. Faktor $(s+1)\ln(s+2)$ platí současně pro $t\ge1$ i na malé pevné hranici $c_0$. | E5 měl kvadratický faktor a malé $o$. V 138 již stejný řád v počtu stavů. Zbývá opačný odhad váhy, seznam pro každou vlnu by měnil otázku. |
| [S1](OKNA.md) | $J\ge1$, $j=L-3(J+1)\ge\beta L-\tfrac32\log_2 L+C$ pro dost velké $L$, E1 včetně konečného součtu | **Platí.** Aspoň $2^j/384$ startů. Společný modul pro krátké příchody, tři části a rozestupy pro dlouhé. Blok navíc chrání poslední stav před časem nula. | Posun oproti E1. V 178 odlišné kvantifikátory. Start se mění s horizontem. Základ S2. |
| [S2](OKNA.md) | Zdrojový odhad (R) jen pod $2^{L+1}$ s pevnými $0<\delta<10^{-3}$, $\gamma>0$ a argumenty S1 | **Podmíněně platí.** Pro nějaké $\epsilon>0$ stačí $j\ge(\beta-\epsilon)L$. Nejprve zvlášť mezera $L-10<k\le L+\lfloor\delta L\rfloor$. | 28 v3 (R17) stačí. Ověřen i převod ze zdrojové (R4). Samotná (24) tento vstup nedává. |
| [K1](CYKLY.md) | Všechny stavy netriviální periody nad $2^{71}$, příslušné horní meze 117 nebo 122, odpovídající odhad lineární formy pro $K\ge10^{100}$ | **Implikace ověřena.** Výšky 74, 75, 112 stačí. Od $10^{30}$ se 400 řeší přímo. Počty minim aspoň 118, resp. 123. | E2 už dosahuje stejné meze. K1 zkracuje odvození. Není z něj nový formální výsledek pro 122 ani závěr pro mřížku 135. |

## Přesná místa, kde by silnější čtení selhalo

1. **R3, věta za nerovností.** Odhad variace a rekurze samy nedávají malou výšku minima. Uvést použitý odhad lineární formy už zde. Z $D=\max_i|a_i-a_{i+h}|$ vyplývá existence aspoň jedné velké změny. Při omezeném počtu neshod musí být velká i některá opačná změna. O jedinečnosti extrémního exponentu vzorec nerozhoduje.
2. **M4, porovnání (C) a (T).** Vrstvové $o(1)$ v (C) nelze bez kontroly ocasu sčítat až do nekonečna. (T) právě kontroluje i pozdní malé zdroje, které mohou mít čas libovolně větší než řez. Oba abstraktní příklady v důkazu oddělují formální tvrzení o míře. Nejsou to protipříklady na Collatzově dráze. Pro aplikaci se dvěma stopami z 5.28 tento problém odpadá.
3. **M3, S2 a K1, hranice přenosu.** Bez (V) nebo jiné kontroly druhého momentu není v předloženém odvození určena konstanta $A$. Bez (R) chybí u S2 odhad počtu původních zdrojů pro zásahy po čase $T$. U K1 samotný svědek pro maximum zaručuje jen dolní stranu. Ve všech třech případech je následující implikace pro odpovídající vstup platná.

## Závislosti a míra ověření

- **Vnitřní důkazy.** E3(1) je znovu odvozeno z věty o podprostorech. R1 vede na R2 a přes výšku minima na R4. R3 na této cestě neleží. H3 a S1 sdílejí počítání slov, které je dokázáno přímo v části H3 i pro konstantní bariéru. S1 nepotřebuje závěr H3 a H3 nepoužívá závěr S1. E1 je znovu rozebráno včetně výpočtu. P1 i K1 mají vlastní vstupy.
- **Setkání.** M1 je samostatné. M4 nahrazuje (C) jeho průměrovanou verzí. Ta s omezením partnera stačí pro M2. Původní M3 užívá [5.27](../../../docs/phase5.27-report.md) až [5.29](../../../docs/phase5.29-report.md) a D–B3. Alternativa Q3 potřebuje (Q3a), vážené hustoty pro neperiodické liché cíle a (V) na divergentních stavech. Pro totožnost $A'=A$ používá ještě mizení hustot předků pevného cíle. Převzetí samostatného JF, rostoucího posunu D–B2 ani zákona v každé vrstvě z [5.30](../../../docs/phase5.30-report.md) zde není zapotřebí.
- **Použité matematické věty.** [Evertse, květen 2011, věta 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf), [Tao, arXiv 1909.03562v7, propozice 1.14](https://arxiv.org/pdf/1909.03562#page=11), [Yu 1999, věta 1](https://doi.org/10.4064/aa-89-4-337-378) a [Simons–de Weger v1.44, lemma 12](https://math.deweger.net/papers/%5B35a%5DSidW-3n%2B1-v1.44%5B2010%5D.pdf). Kontroloval jsem formulace a dosazení. Jejich důkazy zde nepřezkumuji od základů. U Yuova článku se přímé PDF nepodařilo otevřít. Pro kontrolu jsem použil indexované strany a přepis uvedený v části P.
- **Převzaté rukopisy.** Valbuena [hustoty a stopy](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex) a [absolutní konvergence](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex), oba na a7275d5a73814d3d9a400c6fe6577de9542b03a3. Hranice kontroly je v částech M2–M4 a Q3. Důkaz celé externí teorie hustot, formální sestavení a všechny závislosti F, vážené stopy a meze prvního zásahu zůstávají mimo tento verdikt.
- **Srovnání po výrocích.** [stgoa na 07a0b5f](https://github.com/stgoa/collatz/tree/07a0b5f833b023ce847e7eae05e54e1b0eabada7/areas/cycles/results), [15 v2](https://rstation.ai/problems/collatz/papers/15/v2), [218 v3](https://rstation.ai/problems/collatz/papers/218/v3) a [276 v2](https://rstation.ai/problems/collatz/papers/276/v2) jsou rozlišeny podle hodin a rozsahu v R. [28 v3](https://rstation.ai/problems/collatz/papers/28) řeším v H a S, [178 v1](https://rstation.ai/problems/collatz/papers/178/v1) v S, [138 v1](https://rstation.ai/problems/collatz/papers/138) a [182 v1](https://rstation.ai/problems/collatz/papers/182) v P. Plný entropický důkaz (R4) článku 28 a jeho silnější větu (S32) nepovažuji za nezávisle ověřené. Uvedená srovnání nejsou důkazem světového prvenství žádného z výsledků.

## Reprodukce a záporné kontroly

Testováno v Pythonu 3.12.16 se standardní knihovnou, bez optimalizace vypínající kontroly. Z kořene větve s tímto posudkem stačí pro plně samostatnou část spustit

~~~sh
cd research/astra-review/round2-review
python3 controls.py
python3 cycles_independent.py
python3 rises_small.py
~~~

Pro test původních svědků lze ve stejném adresáři přidat následující příkazy, pokud je X v místním klonu. Alternativou je uložit přímo [původní replay.txt](https://raw.githubusercontent.com/Polik9000/Collatz-conjecture/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/replay.txt) bez změny konců řádků a předat jeho cestu jako jediný argument. Program kontroluje identifikátor blobu.

~~~sh
replay=$(mktemp)
git show f4b26d01663b07e8b0d1300859fa0c939275557b:research/astra-review/06-synthesis/replay.txt > "$replay"
python3 rises_small.py "$replay"
~~~

**Nezávislost.** Před čtením původních implementací jsem napsal a spustil vlastní [aritmetiku K1](cycles_independent.py) a základ [malých kontrol](controls.py). Číselné tabulky jsou explicitní vstup z X, včetně pořadí. Po přečtení implementací jsem navíc napsal [inverzi paritních slov](rises_small.py) a rozšířil malé testy o nové důsledky. Kód nic neimportuje z X. Při oddělené reprodukci jsem spustil také X/checks.py a X/cycles.py. Druhý výstup se shoduje po bajtech s X/cycles.txt. Opakování téhož programu nepovažuji za nezávislou kontrolu.

| Oblast | Konečný výsledek vlastního běhu | Co kontrola rozliší |
|---|---|---|
| R | 54 789 prefixů, 4 206 nulových oprav, 169 vyřazených rozkladů | Posun fáze, společný jmenovatel, nulový člen oproti nulovému prefixu. Slova délky do 11 pro cenu koncových úseků. |
| H | 954 konečných řezů, 66 s korekcí liché větve, 517 selhání po vynechání koncové opravy | Obě hrany konečné dráhy. Smíšené moduly až 2160 s racionálním modelem převážení. Chybná váha selže. Počty s bariérou do délky 13 porovnány s přímým výčtem. |
| M | 4 148 uspořádaných prvních setkání v kladném čase. Přesná ternární projekce do 81 | Průměr hustoty 1 na celé grupě a $3/2$ při přenesení stejné hustoty jen na jednotky. Periodický cíl poruší jediné započtení. |
| Q3 | Všech 3 413 zobrazení na označených množinách velikosti 1 až 5 | Disjunktnost uvnitř každé ze tří tříd. Po rozšíření cyklické souřadnice na celý prostor se ve 3 260 grafech dvě třídy překryjí. I bez rozšíření existuje příklad na čtyřech stavech. |
| P | 3 521 vln, 585 návratů ve stejné skupině, 22 cílů 1 | Kladný zbytek, společná mocnina, ponechané podíly. Vynechání $2^g$ selže již od 3. |
| S | 997 záporných protějšků přes liché absolutní hodnoty 7 až 1999, 157 přípustných zásahů, ztráta $894465/4194304$ | Tato konečná suma je součástí důkazu S1. U 510 slov test přesnosti, při liché inverzi nelze ztratit poslední ternární číslici. Vynechání pomocného bloku selže u $p=57$. |
| K | Obě mřížky, všech šest intervalů, dva nekonečné odhady, 39 malých maxim, $B_2(123)=128$ a $B_3(79)=88$ | Záměna sousedů, posun řezu, podlaha, rovnost výšky a vypouštění řádků. V protokolu X ověřeno 11 svědků pro dolní stranu. |

**Co kontrolováno nebylo.** Žádný nový rozsáhlý běh C++, žádný výpočet prahu hX, žádné nové sestavení Leanu. Z velkých tabulek nejsou vlastním úplným hledáním pokryty horní strany 19 řádků pro 117 a 21 řádků pro 122. Tabulka 135 se v K1 nepoužívá. Mimo explicitní konečné části důkazů jsou malé testy pouze pokusy o odhalení chyby. Z četností v tabulce neodvozuji žádnou asymptotiku, typičnost jedné dráhy ani pravděpodobnost pravdivosti domněnky.

## Stručně pro středoškoláka

Mezi dvěma lichými čísly na dráze počítáme, kolikrát se dělilo dvěma. Posuneme-li tento seznam o krátký kus a porovnáme ho s původním, na případné nekonečné neopakující se dráze musí rozdílů postupně přibývat. Navíc je nelze všechny schovat do několika krátkých úseků. To pořád dovoluje dlouhé části, které se shodují.

U dvojic drah lze lépe omezit, kde se poprvé potkají, pokud platí uvedené odhady vah. U cyklů stačí k témuž číselnému omezení méně výpočtů s výškami. A když pro každou větší délku najdeme nový start, který nějakou dobu odolává, pořád nám může chybět jediný start, který by odolával navždy. Právě proto z těchto výsledků dosud neplyne řešení Collatzovy domněnky.
