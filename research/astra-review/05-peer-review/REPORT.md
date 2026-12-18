# Nezávislá oponentura čtyř výstupů o Collatzově domněnce

**Závěr pro rozhodnutí o pokračování k 18. 12. 2026.** Projekt získal přezkoumatelné matematické výsledky. Nejsilnější praktický výstup je kratší důkaz mezí pro cykly. Nejslibnější samostatné věty se týkají porovnání rotací, růstu výšek na jedné dráze, zpoždění setkání a zatížení obou konců lichého běhu. Žádný ze čtyř výstupů ani tato oponentura nedokazuje či nevyvrací Collatzovu domněnku.

[Zdroje a SHA](SOURCES.md) · [68 položek tvrzení](CLAIMS.md) · [30 směrů](DIRECTIONS.md) · [Opravy](CORRECTIONS.md) · [Reprodukce](REPRODUCIBILITY.md) · [Literatura](LITERATURE.md) · [Podrobné důkazy](PROOFS.md)

## 1. Co se přesně posuzovalo

Základem je main `3a95b0bc17deb45e6588c5090c756ea249f16805`. Všechny čtyři PR měly stejnou základnu. Při závěrečné kontrole byly stále otevřené a jejich SHA se nezměnily. Jde o nezávislé přezkoušení argumentů po přečtení podkladů. Shoda dvou zpráv se společnou tabulkou, článkem nebo generátorem se počítá jen jako jeden zdroj závislosti.

| Vstup | Přesné SHA | Co obstálo | Co omezuje závěr |
|---|---|---|---|
| A [#55](https://github.com/Polik9000/Collatz-conjecture/pull/55) | `8bc78db5a7c8fd97c0fdb083c0a48c6ca99e0ddc` | Konečné výčty, nálezy chyb v 5.38–39, mez výšek, ostré body trojic, zpoždění po opravě | A přebírá jednu chybnou rovnost. Rychlost nového formálního ověřovače je model. |
| B [#56](https://github.com/Polik9000/Collatz-conjecture/pull/56) | `14e1d9ef31a07bca58053071023b9fa5926fb99a` | 117–119 vyloučených minim za uvedených předpokladů, složitost slov, oddělení zdrojů, návštěvy i delší zpoždění | U 135 zůstávají hypotézy o tabulce. Ve větě o podprostorech je pevná dimenze. |
| C [#53](https://github.com/Polik9000/Collatz-conjecture/pull/53) | `a10bc884d7d59b132990e15f12fbc605c3e20e1c` | Všechny čtyři hlavní argumenty při přesně uvedených podmínkách. Za zvlášť cenné považuji C1 a C3. | Váha rozdílů nerozhoduje počet změn. Existence limity lichého podílu není prokázána. |
| D [#54](https://github.com/Polik9000/Collatz-conjecture/pull/54) | `b83b6fcdb2755c768a96d250d1077d2b7e6c7b19` | Důkaz o přeživších při libovolné příchozí hloubce, další odvození 117, převody pro běhy a druhé momenty | Převody z A1 a z absolutní Cesàrovy konvergence zachovávají vnější hypotézy. |

Pro přesnost používám $T(x)=x/2$ pro sudé a $(3x+1)/2$ pro liché vstupy. Mapa $U$ přeskočí z jednoho lichého čísla na další, čímž spotřebuje $a(x)=v_2(3x+1)$ kroků $T$. Lokální minimum cyklu je lichý vstup po sudém. Vlna je maximální lichý běh délky aspoň dvě. $P$ jsou kladná lichá čísla s $a=2$ nebo 3. Čas návratů v $P$ počítá odchody z vrcholů, tedy kroky $U$ s $a\ge2$ od $y=U(p)$. Tato rozlišení mění i číselné výsledky.

## 2. Které chyby jsou závažné

1. **Chybná rovnost ve dvou textech.** B má pravdu proti M 5.38 §4 i A, LAG.md. V $P_1(4v+1)=4P_1(v)+5/3$ je poslední člen $5/3$, v obou textech byl 1. Pro $v=1$ vyjde $3$ proti $7/3$. Opravená nerovnost je silnější. [Nové odvození](CORRECTIONS.md) zachraňuje obě věty včetně většího zpoždění z B a kombinuje jejich konečné přenosy.
2. **Nesprávné teleskopování.** Pro $p=13$ dává součin ořezů $1/4$, krajní faktor $1/2$. Závěrečný test poklesu se dokáže přímo dělením krajních identit. A tuto chybu našel správně.
3. **První pokles neznamená trvalý.** Na návratové mapě $97\to73\to125$. Zůstává platný první možný štítek. Cestu do menší hodnoty může rovněž nahradit zásah menšího člena už v čase nula. To nastává u $p=17$.
4. **Záměna existenčních výroků by byla fatální.** U každého konečného rozpočtu můžeme mít jiné číslo, které vydrží. Tvrzení o pozdějším poklesu všech členů v úvodu 5.38 není zdůvodněno. Stejně neoprávněný by byl závěr o jediné věčně přežívající dráze.
5. **Status výpočtu.** Zápis hX jako hypotézy je podstatný, i když se neobjeví ve výpisu axiomů. Tabulky pro 135 mají jinou úroveň kontroly než řádky pro 117. Nenašel jsem chybu, která by sama rušila starší cyklovou implikaci.

Podrobná rozlišení v [katalogu](CLAIMS.md) zahrnují i vyvrácená možná zesílení, která autoři sami odmítli. Počet položek s označením INVALID proto nelze vykládat jako počet chybných výzkumných zpráv.

## 3. Co je nové v této oponentuře

### E1. Zpoždění libovolně hlubokého setkání

[Úplný důkaz a kontrola](SURVIVAL.md). Pro každé dost velké celé $L$ a každé $1\le J\le\lceil(L+2)/60\rceil$ existuje alespoň

$$\frac{2^L}{384\cdot 8^{J+1}}$$

různých $p\in P$ mezi $2^L$ a $2^{L+2}$, jejichž okno do $J$ návratů nezasáhne žádný menší člen $P$ po žádném počtu kroků $U$, ani v čase nula. Výsledek D s dělením 256 a exponentem počtu $253/256$ se zachová. Pro delší okno s dělením 60 vychází slabší počet řádu zdola $2^{19L/20}$. Nelze zaměnit oba exponenty.

Nově se využívá nejmenší zdroj i u krátkých cest, počítá se potřebná ternární přesnost jen do prvního překročení po řezu a pozdní cíle se počítají uvnitř jejich vlastní aritmetické posloupnosti. Zbývající podíl v konečném lemmatu je aspoň $377339/20971520>1/64$. Výrok omezuje jeden druh indukce a neříká, co se stane po konci okna.

### E2. Cykly s nejvýše 122 minimy

[Úplný výpočet a důkaz](CYCLES.md). Přijmeme-li, že každý kladný start do $2^{71}$ dojde do 1, pak za standardního přijetí publikované diofantické meze a provedených konečných kontrol má každý netriviální kladný cyklus **nejméně 123 lokálních minim**. Stačí i předpoklad přímo o minimální výšce cyklu.

| Úroveň | Vyloučený počet minim | Co bylo vykonáno |
|---|---:|---|
| Projekt v Leanu | do 114 | Původní implikace s hX, zkontrolován záznam a zdroje |
| Obě odvození B a D | do 117 | Stačí existující tabulky, B vybírá 21 bodů |
| B s dodatečnými trojicemi | do 119 | Přepočteny i širší meze, navíc nalezena přesná maxima |
| E2 | do 122 | Jiná rekurze, stačí nejdelší oblouk, 22 řádků v redukované sadě |
| B se samostatnou tabulkou T | do 135 | Důsledky ověřeny, úplnou horní mez mám pro 11 z 29 potřebných řádků |

U E2 pokrývá 14 bodů úplná kontrola B, dalších osm vlastní algoritmus. Mezi nimi jsou přesná maxima pro tři běhy 2246, 3519 a 5604 při vstupní velikosti 2228, 3499 a 5582 bitů a pět bodů pro čtyři běhy až po $B_4(326)=349$. Hodnoty mají předchůdce v převzatých datech. Nová je zde konkrétní kombinace důkazu, výběru a přepočtu. Vyšší veřejná tvrzení jsou známa, viz [srovnání](LITERATURE.md). E2 není formální sestavení v Leanu ani tvrzení o světovém rekordu.

### E3 a E4. Změny mezi dvěma drahami

[Úplný důkaz a protipříklad](SEPARATION.md). Pro dvě synchronně nesplynulé dráhy $U$ do času $j$, s pevně omezeným počtem neshod v exponentech, pišme $A_j$ pro celkový počet binárních kroků první dráhy. Stačí, aby její hodnoty **při neshodách** měly $o(A_j)$ bitů. Pak $\log_2\lvert z-y\rvert\ge A_j-o(A_j)$. Odpovídá to konkrétní otázce B §5.3. Při dalších podmínkách lze odstranit i všechny trojky z rozdílu. Pro neomezený druhý start tuto silnější variantu vyvrací rodina s jednou změnou a redukovanou mezerou 10.

V cyklech výsledný argument spojuje B s C1. Kdyby počet změn exponentů při nějaké netriviální rotaci zůstal nejvýše pevné $h$, maximum $M$ by muselo splňovat $n\le(3h/2)\log_2 M+o(n)$ pro nejkratší binární periody $n\to\infty$. Omezit taková maxima zbývá.

### E5. Vážené návraty s rostoucí množinou prvočísel

[Přesná věta, závislosti a důkaz](PRIMES.md). D §4 III žádá třídu rostoucích fondů s kontrolou konstant. Na každém prefixu bez opakování lze použít společnou množinu $S_N$ o velikosti $s=o(\sqrt{\ln N/\ln\ln N})$ s $\ln p\le(\ln N)^C$ pro pevné $C$. Připouštím dokonce výběr po pozorování prefixu. Pro práh $t\ge1$ stojí všechny vlny, u kterých má počátek nebo první následný lichý stav malou vnější část, v součtu plných délek nejvýše řádově

$$ (s+1)^2 t^2 N/\ln N.$$

Malá vnější část u $w$ znamená $\ln(w/[w]_{S_N})\le t\sqrt{\ln w}$. Při $t=1$ dostaneme $o(N)$. Konstantu v Yuově větě sleduji výslovně. Pro společnou množinu všech lichých prvočísel do $(\ln N)^{1/3}$ to například znamená, že na unikající dráze rozhodující váhu nelze vysvětlit ani takovým rozšiřováním seznamu. Žádný rozpor s existencí dráhy z toho neplyne.

## 4. Další výsledky, které mají cenu zachovat

- **C1.** Při přijatých číselných vstupech každé nenulové pootočení nejkratšího paritního slova netriviálního cyklu vyvolá aspoň 46 rozdílů a půlobrat aspoň 86. Ještě zajímavější je důkaz růstu při všech řádech posunu. Chybí důvod, proč by muselo existovat pootočení s málo rozdíly.
- **B–D a C2.** Omezeně mnoho krátce periodických úseků vyžaduje téměř jeden bit počáteční velikosti na krok při vyloučení zásahů příslušných pevných bodů. Proto v paradoxických oknech musí počet běhů růst rychleji než logaritmus délky. Přidání faktoru $\log\log$ v D je podmíněno dalším rukopisem.
- **C3.** Počítání všech stavů pod výškovým prahem zachovává informaci o jednom zdroji. Při existenci limity lichého podílu zbývá logaritmický růst, pomalu se měnící růst nad logaritmem nebo pravidelná variace kladného indexu. [Rekonstrukce](PROOFS.md) zahrnuje i neomezený profil a oba krajní případy.
- **C4.** I po menší opravě logaritmického potenciálu existuje mnoho dlouho neklesajících úseků. To je dolní mez času do prvního poklesu. Celkový čas do 1 je jiná veličina.
- **D–B1 až B3.** Je-li platný řetězec o hustotách a absolutní konvergenci a je-li limitní váha kladná, pak čas synchronního setkání po normalizaci má u příslušných vážených dvojic rovnoměrné rozdělení. To nabízí test na intervalu kladné relativní délky. Žádná známá mez v těchto čtyřech zprávách jej neporušuje.

## 5. Doporučení pro šestého výzkumníka

1. **Krátkodobě** přenést do Leanu nejprve 117 při stejném hX. To umožní porovnat nový důkaz se starým při témže vstupu bez nového velkého hledání.
2. **Pro samostatnou matematickou práci** zadat oddělené revize E1 a E5. U E1 má největší cenu ověřit ternární přesnost po řezu. U E5 přepočítat dimenzionální konstantu a velikost množiny možných hladkých částí. U C1, C3 a E3 porovnat přesná znění s nejbližšími rukopisy ještě před tvrzením o původnosti.
3. **Pro pokus o vyloučení úniku** zachovat dvě linie. U C3 hledat dodatečnou aritmetickou podmínku pro rozložení stavů jedné dráhy. U D přezkoušet F a limitní věty a pak spojit E3 s horní mezí pro tutéž hmotu prvních vstupů. Zásadní by byla mez $o(K)$ v intervalu, kde podmíněná věta nutí kladný násobek $K$.
4. **Nevracet se** k pevnému krátkému oknu, stejnému CRT řezu, nepodložené kladné váze u jediného fondu ani odhadu rychlosti z izolované složky. [Podrobný seznam](DIRECTIONS.md) rozlišuje zastavení konkrétního pokusu a odložení otevřeného cíle.

## 6. Rozsah nezávislosti

Prošlo 141 testů main, samostatný sken 316 394 405 uzlů do délky 80, kontroly A včetně zpoždění pod $10^8$, všech deset kontrol B včetně plných tabulek pro 117–119, kontrola C i oba programy D. Vlastní programy používají odlišné přepočty vybraných tvrzení, zveřejňuji i záporné kontroly a svědky. [Návod](REPRODUCIBILITY.md) odlišuje samotné přehrání od prohledání. Nezopakoval jsem úplný sken fáze 3, všechny historické verifikátory, čistou sestavu Lean, výpočet Bařiny ani každý externí důkaz. Veřejnou prioritu nových formulací nepotvrzuji.

**Pro čtenáře na gymnáziu.** U každého kladného čísla většího než 1 by stačilo dokázat, že se jednou dostane pod vlastní začátek. Pak můžeš použít stejný výsledek na menší číslo a postup musí skončit u 1. Série auditů ukazuje, proč to pro některá čísla nemůžeš zaručit rychle, a omezuje podobu případného protipříkladu. Posun je skutečný. Pořád ale chybí argument, že takový pokles nastane u každého jednotlivého čísla.
