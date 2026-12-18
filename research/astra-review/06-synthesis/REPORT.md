# Co po pěti výzkumech víme o Collatzově domněnce

**Závěr k 18. prosinci 2026.** Projekt má několik přesných matematických výsledků, které stojí za nezávislou odbornou kontrolu. Nemáme důkaz domněnky, skutečný protipříklad ani metodu, u které by zbývalo pouze provést konečný výpočet. Doporučuji jedno omezené kolo další práce. Za nejslibnější pro vysvětlení jediné možné unikající dráhy považuji výškový přístup. Pro samostatný matematický text bych nejdřív prověřil nevážené neshody rotací a dlouhá okna bez setkání. Nejspolehlivěji měřitelným technickým cílem je Lean pro 117 minim.

[Strategické rozhodnutí](DECISION.md) · [Všech 68 tvrzení](CLAIM-MAP.md) · [Všech 30 směrů](DIRECTIONS.md) · [Plány a zadání](ROADMAP.md) · [Oponentura E1–E5](E-CHECK.md) · [Nové důkazy a testy](NEW-RESULTS.md) · [Prameny](SOURCES.md) · [Stav](STATUS.md)

## 1. Co by přesně znamenalo vyřešit problém

Na kladných číslech užíváme
$$
T(x)=\begin{cases}x/2&x\text{ sudé},\\(3x+1)/2&x\text{ liché}.\end{cases}
$$
Na lichých je $a(x)=v_2(3x+1)$ počet dělení dvěma a $U(x)=(3x+1)/2^{a(x)}$ další lichá hodnota. Jeden krok $U$ odpovídá $a(x)$ krokům $T$. Například ze 7 se dostaneme přes 11, 17, 26, 13, 20, 10, 5 na 8. Na lichých hodinách vidíme jen 7, 11, 17, 13, 5 a pak 1. Počty změn v obou zápisech se tedy mohou zásadně lišit.

Pokud dráha nikdy nepřijde do 1, jsou přesně dvě možnosti. Opakuje nějaké číslo a od té chvíle obíhá cyklus. Nebo se žádná dvě čísla neopakují. V každém konečném intervalu pak má jen konečně mnoho členů, takže nakonec opustí každý takový interval. To je zde význam úniku do nekonečna. Nemusí být monotónní. Samotná neomezenost celé rodiny konečných drah nic z toho nedokazuje.

Stačí též ukázat, že pro **každé** $n>1$ existuje $j\ge1$ s $T^j(n)<n$. Kdyby existoval nejmenší protipříklad, menší hodnota už by dosáhla 1. Proto takový protipříklad není možný. Stejně funguje setkání s dráhou menšího kladného zdroje, i kdyby se obě dráhy sešly v různých časech vysoko nad začátkem. Opačná implikace v obou případech používá dosažení 1.

Důležitý rozdíl ukazuje rodina $x=2^m-1$. Prvních $m$ vstupů je lichých, neboť $T^i(x)+1=3^i2^{m-i}$ pro $0\le i\le m$. Umíme tedy pro každé $m$ dodat stále delší růst. Jeden kladný start, který by takto rostl navždy, by ale musel mít $x+1$ dělitelné všemi mocninami dvou. Stejnou logickou chybu by bylo snadné udělat u komplikovanějších oken a inverzních stromů.

## 2. Rozsah syntézy

Výchozí [M](https://github.com/Polik9000/Collatz-conjecture/tree/3a95b0bc17deb45e6588c5090c756ea249f16805) je stav po 5.47. Nové větve A–E jsou samostatné přírůstky ke stejnému základu. [Soupis](INPUTS.tsv) zachycuje všech 91 přidaných souborů včetně příloh. Podrobnost čtení závisela na využití jednotlivých výsledků. Zvlášť jsem rekonstruoval sporná odvození a E1–E5, kontroloval primární matematické vstupy a cíleně opakoval výpočty tam, kde to ovlivňuje závěr. Historické testy mají vlastní [protokol E](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/REPRODUCIBILITY.md).

| Větev | Podstatný přínos | Co zůstává k ověření či opravě |
|---|---|---|
| A [#55](https://github.com/Polik9000/Collatz-conjecture/pull/55) | Audit historie, konkrétní protipříklady k mezikrokům, zpoždění, tabulky stoupání. | Sama opakuje jednu chybnou afinní rovnost. Historické logy vyžadují správnou interpretaci. |
| B [#56](https://github.com/Polik9000/Collatz-conjecture/pull/56) | Více minim v jednom řezu, 117–119, řídkost, díly slov, separace, oprava zpoždění. | U 135 odlišit důkaz z tabulky od důkazu tabulky. |
| C [#53](https://github.com/Polik9000/Collatz-conjecture/pull/53) | C1 rotace, C2 krátké periody, C3 výšková klasifikace, C4 zpoždění poklesu potenciálů. | Rozlišit oba druhy ceny. V C3 se pro úplnou klasifikaci předpokládá limita. |
| D [#54](https://github.com/Polik9000/Collatz-conjecture/pull/54) | Samostatná aplikace pro 117, ochrana před libovolnou příchozí hloubkou, přenosy z literatury na druhé momenty a čas setkání. | A1, externí analytický řetězec a normalizace v přesném rozsahu. |
| E [#57](https://github.com/Polik9000/Collatz-conjecture/pull/57) | Porovnání důkazů, katalog, opravy, vlastní E1–E5. | Samostatná kontrola zde. U E2 je nadále nutný výchozí práh. |

Rozdělení původních 68 položek činí 34 VERIFIED, 20 CONDITIONAL, 7 INCOMPLETE, 3 INVALID, 3 UNVERIFIED a 1 EMPIRICAL. Kategorie se vztahují k přesným formulacím. Například důkaz implikace z hypotetického úniku je matematickým výsledkem, i když se neví, zda takový start existuje. Několik položek navíc popisuje různé části téže věty. Mechanické sčítání by zkreslovalo sílu projektu.

## 3. Mapa podstatných výsledků M a jejich pokračování

| Oblast | Co stojí na důkazu nebo vymezeném výpočtu | Co z toho nelze zatím odvodit |
|---|---|---|
| Fáze 1–4 a 5.3, A01–A07b, B07 | Afinní rovnice pro paritní slova, výčty paradoxických oken, konečnost pro pevný počet běhů. B dává růst počtu běhů rychlejší než $\ln j$. | Mez pro všechny délky a všechny počty běhů. Týž kongruenční řez uprostřed nic nepřidává. Samostatnou 5.2 neberu za ověřený vstup. |
| 5.4–5.14, A08–A11, E5 | U pevného unikajícího startu má alespoň $2\log_3 2-1$ času v dolní limitě připadnout na liché běhy délky aspoň dvě. Pevný fond téměř hladkých počátků nese mizivou váhu. Identita pro opakování 110 brání nekonečnému opakování na kladném startu. | Dolní mez pro veškerou váhu není dolní mezí pro hladkou podmnožinu. Model 5.5 ukazuje slabost samostatných nerovností. |
| 5.15–5.24, A12–A14, B10, C3, D04 | Řídkost navštívených stavů, sčítatelnost převrácených hodnot, přebytek, dlouhá okna a alternativa přechodů či koncentrace. Zesílení do upravené výšky $N^{21/20}$. | Vysoké návštěvy mohou nést potřebnou hmotu. Čtverce příspěvků samy neomezují jejich součet. |
| 5.25–5.26, A15 | Velká vlákna předchůdců a aritmetika společné koncové hodnoty. | Strom různých předků není jedna pevná nekonečná rostoucí dráha. |
| 5.27–5.36, A16–A17, B08–B09, D05–D08 | Přesné konečné rozklady, první synchronní shoda, vyčíslení nových větví. Za externích vstupů lokalizace, profil a limitní čas. | Kladné přírůstky nemusejí mít divergentní součet. Horní odhad pro málo změn neomezuje páry s lineárním počtem změn. |
| 5.37–5.39, A18–A21, B11, C4, D02, E1 | Přesné překážky rychlé indukce a dolní odhady čekání. Některé původní mezikroky potřebovaly opravu. | Existence pozdního zásahu pro každý start a nekonečné přežívání jediného startu jsou obě mimo dosah těchto dolních mezí. |
| 5.40–5.47, A22–A24, B01–B04, D01, E2 | Výpočty několika sousedních stoupání, historická formální věta do 114, nové konečné implikace, výkonnostní měření. | Libovolně mnoho minim ani unikající dráhy se tím nevylučují. |
| C1–C2, B05–B08, E3–E4 | Vynucená složitost časových slov, separace přes nenulové prefixy, konkrétní protipříklad k odstranění výškové podmínky. | Drahá rotace stále může patřit hypotetickému cyklu. Chybí mechanismus vynucující levnou rotaci. |

### Co opravňuje spojit různé výsledky

1. **C2 a E3 → R1 → R2 → R4.** Volné úseky s mnoha nulami se účtují odděleně od periodických. Tím lze pracovat s počtem odlišných lichých exponentů, aniž bychom předem omezili jejich velikost. Primárním výstupem je značná řídkost výjimečných rotací.
2. **C3 a B10 → H1. S1 a pohyblivá váha → H3.** Výšková identita drží i bez limity. Porovnání s exponenciálně váženým průměrem rozliší režimy oddělené od kritického podílu. Bariéra pro paritní slova kontroluje okraj přípustného růstu.
3. **5.28–5.30 a D → M2–M4.** Průměrování přes časy umožní použít každý zdroj u pevného cíle nejvýše jednou. Taova oscilace kontroluje výjimečně těžké ternární třídy. Výsledek porovnává váhy na obou stranách prvního setkání.
4. **5.4 a E5 → P1.** Přiřazení všech významných prvočinitelů podle podílu na výšce snižuje ztrátu v počtu prvočísel. Společný fond může růst až po malý pevný násobek uvedené hranice.
5. **D02 a E1 → S1.** Záporný cyklus $-5,-7,-10$ zajišťuje nejen konstrukci kandidátů, ale i rozestupy mezi pozdními cíli. S2 přidává výslovně podmíněné zlepšení z literatury.

## 4. Rozpory, opravy a nezávislost důkazů

Skutečné spory jsou dobře lokalizovatelné. Podrobné opravy obsahuje [E, CORRECTIONS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CORRECTIONS.md).

- V 5.38 pro $p=13$ dává součin ořezů $1/4$, navržené krajní faktory $1/2$. Lze dělit celé identity pro dvě sousední hodnoty. Samotné ořezy nelze takto teleskopovat.
- Pro $P_b(v)=(2^bv-1)/3$ platí $P_1(4v+1)=4P_1(v)+5/3$. M a LAG v A nesou stejnou chybu. B ji opravuje, výsledná nerovnost získá rezervu. U $D=v_3(y-1)\ge1$ a kladné příchozí hloubky platí $r-i\ge D+2+{\bf1}_{D\ge2}$. Pro $r=0$ selže na $p=17,y=m=13$. Silnější prahy $D\ge234$ pro přídavek větší než 30 a $D\ge244$ pro větší než 32 nejsou ve sporu.
- Návratová mapa v 5.39 má $97\to73\to125$. První pokles neznamená trvalé setrvání pod 97. Argument pro první index lze opravit. Opravit je třeba i prázdné minimum, nulové koeficienty a zaokrouhlení hraniční konstanty. V 5.36 patří do úvodu supremum.
- $B_4(20)=32$ vylučuje univerzální přirážku 10. U obecných zarovnání s mezerami neplatí přenos sudosti ceny binární rotace. V obou případech jde o zamítnutá rozšíření.
- Výčet 593 oken z 550 zdrojů do milionu a výčet 588 oken délky do 80 měří jiné množiny. Ani 38 oken do sedmi běhů není třetí měření téže množiny. U posledního přebírám podmínku úplnosti původního skenu.
- D a B používají u 117 společné tabulky. Doplňují se důkazy, počet kontrol téhož programu nepřidává nezávislé vstupní soubory. D přidává k druhému momentu oproti M hypotézu (V). Tím mizí zdánlivý spor mezi nemožností odvodit druhý moment z prostého průměru a podmíněným odvozením v D.

## 5. Nejslibnější pokusy o vyloučení úniku

### Výšky jedné dráhy

V [H](HEIGHTS.md) znamená $F(t)$ počet různých stavů pod $e^t$ včetně za celou dobu a $p(t)$ podíl lichých mezi nimi. To se liší od otázky, kolik lichých bylo mezi prvními milionem kroků. C3 při existenci limity poskytuje lineární růst v $t$, pomalu se měnící počet nad lineárním růstem, nebo pravidelnou variaci s kladným indexem jako funkci výšky $X=e^t$.

H1 při $\liminf p>\log_3 2$ oddělí první větev od růstu s rovnoměrnou exponenciální dolní mezí v $t$ i bez existence limity. V druhém případě nemůže dolní limita překročit přibližně 0,7445685. H3 vynutí i určité poklesy pod tuto mez. Pokud se spodní podíl dotýká $\log_3 2$, chybí závěr o kladném exponentu. Při různých mezích také neznáme přesnou pravidelnou variaci.

Přidání zbytků modulo 3 nebo 9 se nabízelo jako cesta k rozporu. H2 dává přímo konzistentní rozdělení i pro **všechny pevné moduly současně**. Příčina spočívá v odlišném zákoně minulých a budoucích parit. Převážení přemístí právě jeden bit mezi nimi. Takové řešení homogenních rovnic nezajišťuje celočíselnou realizovatelnost s kladným počátkem. U rostoucího modulu bych zkusil porovnat předpokládanou hmotnost třídy s počtem skutečných zástupců v témže výškovém pásmu. Chybí řízení souhrnné chyby s rostoucí přesností.

Samostatný časový test 5.22 míří na horní hustotu návštěv $-1\bmod2^{d_N}$ menší než $(2\log_3 2-1)/16$. I úspěch odstraní jen alternativu koncentrace. Zůstanou přechody mezi různými běhy. Výškový režim H1 neopravňuje sám k dosazení hranice pro čas $N$.

### První setkání a požadovaný spor

V [M](MEETINGS.md) je $\nu_K$ přesně míra uspořádaných dvojic s předepsaným společným koncem, násobená korekcemi a převrácenými hodnotami zdrojů. $\tau$ je čas první synchronní shody, $D_\tau$ počet míst s různým exponentem před ní. Při předpokladech M3 označme $A$ limitní energetickou konstantu. Pro spor je nutné $A>0$ při úniku.

| Množina uvnitř $K/3<\tau\le2K/3$ | Co vychází ve stejné váze | Co test rozhodl |
|---|---|---|
| Všechny dvojice | $AK/3+o(K)$ za D–B3 | Kladný hlavní člen při úniku a příslušných vstupech. |
| Nejvýše $(1-\epsilon)\log_{\log_2 3}\tau$ změn | $o(1)$ už podle M1 | Ani velmi přesná separace na této části nemůže vynutit spor se součtem na celku. |
| Nejvýše $\tau/2$ změn | $o(K)$ za M2 a lokalizace | Také zde je předpovídaný hlavní člen nulový. |
| Odchylka $D_\tau/\tau$ od $2/3$ menší než 0,01 | $AK/3+o(K)$ za M3 | Právě zde by nezávislá horní mez $o(K)$ vedla ke sporu. Takovou mez nemáme. |

Číslo $2/3$ vychází z pravděpodobnosti rozdílu dvou nezávislých geometrických exponentů, protože $\sum_{j\ge1}4^{-j}=1/3$. V M2 se limitní četnost odvozuje přenosem váhy na bloky. Nezávislost exponentů na dané unikající dráze jsme nepředpokládali. M4 nahrazuje individuální zákon hodin v této aplikaci porovnáním dvou skalárních součtů, vedle omezenosti vrstev. Další externí vstupy pro globální lokalizaci a kladnou energii zůstaly.

Praktická překážka je hlubší než velikost výpočetní tabulky. Po fixaci prvního cíle mají všechny páry stejné pokračování. U skutečně unikajícího pevného cíle může toto pokračování zachovávat kladný násobek příchozí váhy. Je nutné prokázat něco neslučitelného právě s touto vazbou. Samotný počet změn v příchozí části ani malá cena několika neshod nestačí.

### Prvočísla na obou koncích

[P1](PRIMES.md) zlepšuje E5 z kvadratické ztráty v počtu $s$ prvočísel na řád $(s+1)\ln(s+2)$. Přípustný je malý násobek $\sqrt{\ln N/\ln\ln N}$ při stanovené velikosti prvočísel. Dokonce i poté, co zvolíme společný seznam podle dráhy, musí velká část váhy mít na obou koncích velký faktor mimo něj. Kdyby se podařilo nezávisle vynutit velkou váhu s malým faktorem na jednom konci při stejných parametrech, obě nerovnosti by se střetly. Existence přechodu mezi dvěma po sobě jdoucími běhy tuto reverzní nerovnost nedává.

## 6. Cykly, přesná velikost výsledku a jeho budoucnost

Místní minimum je lichý vstup po sudém v kruhovém zápisu. Jedno minimum může zahajovat velmi dlouhou sérii růstu. Počet minim se proto zásadně liší od délky cyklu. Předpoklad hX říká, že každý kladný start až do $2^{71}$ včetně dosáhne 1. Z něj plyne slabší X, že každý člen případného netriviálního kladného cyklu je větší než $2^{71}$.

| Vyloučeno až do | Cyklus by měl alespoň | Důkazní základ |
|---:|---:|---|
| 114 | 115 minim | Historický Lean `no_114_cycle_barina_only` na M, s hX. Původní čisté sestavení popisuje [5.44](../../../docs/phase5.44-report.md). |
| 117 | 118 minim | X, 21 mezí G a Gelfond100. Několik odvození. Vhodný nejbližší formální cíl. |
| 118 | 119 minim | X, G s jednou další trojicí H nebo se třemi malými čtveřicemi J. Ještě postačuje Gelfond100. |
| 119 | 120 minim | X, G a obě H. Zde se používá odhad Simons–de Weger. |
| 120–121 | 121–122 minim | X, doplněné tabulky E a týž silnější koncový odhad. Mezistupně. |
| **122** | **123 minim** | X, 22 přehrávaných řádků a publikovaná nerovnost. Vlastní aritmetika a rozbor pokrytí v [E-CHECK](E-CHECK.md). |
| 135 | 136 minim | X a 29 řádků T. Nezávisle pokryto jen 11 z 29. Aritmetika implikace ověřena. |

Číslo 122 je nejsilnější mez s takto prověřenými vstupy v této sadě. Neprezentuji ji jako světový rekord. V [literatuře](SOURCES.md) jsou vyšší deklarované meze. Pro projekt by byl cenný kratší a snadno nezávisle ověřitelný certifikát. K1 zmenšuje počet různých počátečních výšek v rekurzi na tři. O úspoře času rozhodne sestavení.

Proč tento postup zatím nemíří k nekonečnu? Horní mez na počet lichých kroků při malém minimu obsahuje geometrický součet rostoucí s počtem minim. Při pevném počtu lze v dost velkém rozsahu porovnat exponenciální a polynomiální odhad. Při rostoucím počtu se práh také vzdaluje. Konečná tabulka nedává jejich potřebný jednotný vztah.

Jiný útok zkoumá přímo strukturu všech možných cyklů. [R2–R4](ROTATIONS.md) dávají pro cyklus s $u$ lichými vstupy a každý pevný $C>0$ nejvýše $u^{o(1)}$ posunů s nejvýše $C\log u$ odlišnými exponenty. To znamená méně než $u^\epsilon$ pro každé pevné $\epsilon>0$ od jistého místa. Může ale zůstat třeba jediná výjimečná nenulová rotace. I kdybychom ji vyloučili, žádný známý krok zde cyklus nenutí mít levnou rotaci. Pro úplný výsledek by bylo nutné takový krok přidat nebo najít jiný obecný zákaz.

## 7. Přímý pokles a hledání protipříkladu

**První cesta k úplnému řešení.** U paritního slova $w$ délky $j$ s $q$ jedničkami je $2^j T^j(x)=3^qx+R_w$ na jeho třídě. Při $2^j>3^q$ je tedy přísný pokles přesně nerovnost $x>R_w/(2^j-3^q)$. Při paradoxickém okně se tento test nesplní. Zbývá pro každý kladný start najít skutečně dosažené slovo s tímto testem. Konečnost při omezeném počtu běhů neposkytuje takový výběr. Další CRT test se stejnou mezí opakuje první nerovnost.

**Druhá cesta.** Přenést konvergenci od menšího člena $P=\{x\text{ liché}:a(x)\in\{2,3\}\}$ přes setkání drah. V [S1](SURVIVAL.md) lze nalézt mnoho startů bez zásahu z libovolné hloubky i při rostoucím počtu chráněných odchodů. Pro pevnou krátkou indukci je to záporná odpověď. Důkaz pozdního setkání pro každý start pořád chybí. C4 obdobně omezuje pokus zaručit rychlý pokles všech asymptoticky logaritmických potenciálů.

**Třetí cesta.** Přímo hledat cyklus. Při opakování slova by jediným kandidátem byl $x=R_w/(2^j-3^q)$. Vyžadujeme nenulový kladný celočíselný podíl, správnou posloupnost kroků a netriviálnost. Pro cyklus je pak přímé přehrání konečným certifikátem. Racionální testovací cykly a záporná kotva $-5$ tento test nesplňují. Rozšíření o libovolně mnoho běhů zůstává otevřené. Zvolený výzkum zpřísnil nutné podmínky, plošný lov jednotlivých slov jsem neopakoval.

**Čtvrtá cesta.** Nekonečný únik by vyžadoval konkrétní kladný start a důkaz, že dráha opustí každou konečnou množinu. Předepsané vnořené parity určují kompatibilní zbytky. Jejich nejmenší nezáporní zástupci musí pro kladný celočíselný start nakonec zůstat rovni témuž kladnému číslu. Je to i postačující pro realizaci slova, protože každá konečná parita pak souhlasí. H2 dává zákon na zbytcích, S1 dává různé svědky a inverzní stromy dávají množiny startů. Žádná z těchto konstrukcí nedává současně stabilizaci a důkaz úniku.

## 8. Samostatná matematická hodnota a originalita

Rozlišuji nový krok vůči M, nový krok vůči A–E a prokázané prvenství vůči celé literatuře. Poslední zde u žádného kandidáta nepotvrzuji. [Prameny](SOURCES.md) popisují přesné překryvy a podmíněné vstupy.

| Kandidát | Co obstálo a co je matematicky zajímavé | Co prověřit před článkem |
|---|---|---|
| E1 se S1 | Dlouhé přežívání i při neomezené příchozí hloubce. E1 kontrolováno včetně první překročené ternární přesnosti. S1 přidává počítání s bariérou a rozestupy cílů. | Vysvětlit, proč speciální indukční množina P stojí za studium. Oddělit D02, E1 a vlastní krok. S2 ponechat podmíněnou. |
| E5 s P1 | Konkrétní vážená věta pro pohyblivý fond a oba různé konce. Kontrola konstanty Yuovy věty je důležitá. | Porovnat relativní účtování s 138 a 182. Rozhodnout, zda přesnější důsledek nepokrývá známá obecnější věta. |
| C1, C2 a R | Zajímavý rozdíl mezi řádem rotace, počtem a velikostí neshod. Nejvyšší prioritu má nezávislé posouzení superlogaritmické ceny R2 a řídkosti R4. | stgoa už má logaritmickou mez a mechanismus velkého písmene. Srovnat přesně 15 v2, 218 a synchronní úseky 276. Izolovat přínos libovolných krátkých posunů. |
| C3 a H | Přesná klasifikace při limitě a nové obálky bez ní. H2 uzavírá lákavý, konkrétně formulovaný neúspěšný postup. | Klasifikace harmonických funkcí navazuje na známou teorii. Samotná úspora $t^{-3/2}$ byla známa z 28. Porovnat aplikaci zdrojového členu, proměnlivý parametr a zbytkový model s teorií obnovy. |
| E3 a E4 | Správná verze při malých výškách pouze v místech změn a ostré varování proti odebrání trojek bez dalšího omezení. | Věta o podprostorech a chráněné prefixy mají předchůdce. Největší šanci na hodnotný text vidím ve spojení s R1–R4. |
| M1–M4 | Sčítatelná váha řídkých změn, přenos společné statistiky a snížení požadavku na hodiny. | Prověřit přenos dlouhých bloků a externí řetězec V. Bez něj označit přesně podmíněnou lokální aplikaci. |

Jednotlivé kandidáty by bylo chybou spojovat do jednoho tvrzení o důkazu domněnky. První rukopis by měl mít jedinou přesně čitelnou hlavní větu, úplný důkaz, srovnání s nejsilnějším známým sousedním výrokem a seznam podstatných omezení. Před zveřejněním doporučuji kontrolu matematikem, který text dosud neviděl, a transparentní popis pomoci AI a skutečného autorství.

## 9. Co bych dělal dál

Začal bych čtyřmi malými a navzájem kontrolovatelnými úkoly z [plánu](ROADMAP.md). Pokud žádný nepřinese novou vynucenou nerovnost, opravenou publikovatelnou větu nebo reprodukovatelný formální krok, rozsáhlý útok na úplné řešení bych přerušil. Jestli obstojí jen samostatný výsledek, má smysl jej dokončit a přitom ponechat univerzální otázku otevřenou.
