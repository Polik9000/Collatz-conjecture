# Jak by musel vypadat protipříklad ke Collatzově domněnce

Revize celého repa (fáze 2 až 5.47, externí kola Astra a round 2, výzkumná smyčka T0001 až T0052), stav k 25. 12. 2026. Nic z toho nikam neodchází.

## 0. Odpověď v jednom odstavci

Protipříklad je buď **cyklus**, který nikdy nepotká 1, nebo **dráha rostoucí nade všechny meze**. V obou případech platí:

- Žádné číslo na dráze není menší než 2^71 ≈ 2,36·10^21.
- Je to obrovský a „neuspořádaný“ objekt.

Pro **cyklus** víme víc:

- má aspoň 119 „údolí“ (kroků z poklesu do vzestupu);
- má řádově aspoň 10^11 lichých členů;
- poměr počtu kroků k počtu lichých kroků se shoduje s log₂3 na desítky desetinných míst;
- jeho paritní slovo nemá žádnou jednoduchou strukturu: žádnou periodicitu, malou složitost, dlouhé opakování ani tvar ze dvou bloků.

**Divergentní dráha** by:

- byla z víc než 63 % tvořená lichými kroky;
- rostla jen pomalu, v průměru zhruba lineárně v logaritmu;
- statisticky by vypadala přesně jako náhodná dráha;
- prvočíselné rozklady jejích čísel by nesměly zůstávat v žádné pevné konečné množině prvočísel.

Nic z toho si ale neodporuje. Naše no-go výsledky navíc ukazují, že všechny dosavadní typy argumentů lze splnit „falešnými“ objekty. Ke sporu by bylo potřeba použít **globální dělitelnost** v celém cyklu nebo celé dráze najednou, a na to nikdo, ani my, nemá metodu.

## 1. Jak číst štítky

| štítek | význam |
|---|---|
| **[Lean]** | ověřilo jádro Leanu, bez hypotéz (jen tři standardní axiomy) |
| **[Lean+hX]** | ověřilo jádro Leanu za předpokladu hX: „každé 1 ≤ n ≤ 2^71 dojde k 1“ (Bařina 2025, výpočet mimo Lean; v Leanu je to výslovný argument věty, ne axiom) |
| **[papír]** | důkaz jen na papíře v repu, četl ho jen AI recenzent, žádný člověk |
| **[výpočet]** | náš výpočet mimo Lean |
| **[lit.]** | převzato z literatury (u některých jen ze souhrnů, viz poznámky) |
| **[podm.]** | podmíněno nedokázanou nebo neověřenou hypotézou (uvedeno jakou) |
| **[heur.]** | jen změřeno nebo heuristika |

## 2. Dvě míry „členitosti“ cyklu (odpověď na otázku z koordinace)

Souhrny míchají dvě různé veličiny. Obě se dají popsat jako „počet lokálních minim“, ale každá pro jinou dráhu.

Zápis: T(n) = n/2 pro sudé n a (3n+1)/2 pro liché n. Syrakusská mapa skáče z lichého čísla na další liché. Exponentové slovo je a_k = v₂(3x_k+1), tedy kolik dělení dvěma následuje po k-tém lichém kroku.

**m = `numLocalMin`** (Marshallova definice, Lean `MCycle29.lean:219`):
- je to počet míst cyklu T, kde je číslo liché a jeho předchůdce sudý;
- totéž je počet maximálních bloků „lichý úsek + sudý úsek“, tedy Simonsových–de Wegerových „circuits“: m-cyklus v literatuře je tohle m;
- totéž je počet písmen ≥ 2 v exponentovém slově;
- intuitivně je to počet údolí dráhy T.

**c = `runsOfOne`** (Lean `RunsOne.lean:32`):
- je to počet maximálních úseků písmene 1 v exponentovém slově;
- totéž je počet lokálních minim liché (syrakusské) dráhy;
- totéž je počet circuits, které mají aspoň dva liché kroky.

**Vztah:** c ≤ m, dokázáno v Leanu (`MCycle29.lean:185`). Rovnost nastává, právě když v exponentovém slově nejsou dvě písmena ≥ 2 vedle sebe.

Vlastní kontrola: na 856 cyklech zobrazení 3x+d (d < 400) platí m = #písmen ≥ 2 a c ≤ m bez jediné výjimky.

**Proto se meze liší:**

| tvrzení | veličina | status | metoda |
|---|---|---|---|
| m ≥ 119 („žádný cyklus s ≤ 118 minimy“) | m | [Lean+hX] | Simons–de Weger/Hercher přes Marshallovu formalizaci, s certifikovanými mezemi vzestupů |
| c ≥ 81 („≥ 81 úseků jedniček“) | c | [Lean+hX] | naše Věta L; ztrácí faktor α^c, α = log₂3, proto roste jen logaritmicky v mezi 2^K |
| m ≥ 30 a c ≥ 30 | obě | [Lean] | ověření do 2^33 přímo v jádře |

Žádné z těch dvou tvrzení neplyne z druhého:
- c ≥ 81 vylučuje i cykly s libovolně velkým m, pokud mají málo úseků jedniček.
- m ≥ 119 vylučuje cykly s 81 až 118 izolovanými písmeny ≥ 2.

Pozor na formulace v repu: „aspoň 31 minim“ v SUMMARY stojí na našem C výpočtu do 2^34, v Leanu je to 30. U T0019 jde o exponentové slovo, ne o paritní.

Audit má jednu slabinu. U m ≤ 118 proběhl poslední CI build z cache a čistý rebuild s leanchecker se pro `MCycles118` nikdy neudělal. Formálně je to tedy slabší doklad než výsledky v `Cycles/`.

## 3. Případ A: netriviální cyklus

### 3.1 Velikost a délka

| vlastnost | hodnota | status |
|---|---|---|
| každý člen cyklu | > 2^71 ≈ 2,36·10^21 | [lit.] Bařina 2025 (hX) |
| každý člen cyklu | > 2^33 | [Lean], > 2^34 [výpočet] |
| délka | ≥ 301 994 kroků T a ≥ 190 537 různých lichých členů | [Lean] (T0046) |
| délka | ≥ 17 087 915 kroků | [lit.] Eliahou 1993 z meze 2^40, originál jsme nečetli |
| počet lichých členů | ≥ 1,375·10^11 | [lit.] Hercher 2023 tuto mez odvozuje za předpokladu ověření do 3·2^69, což Bařinovo 2^71 splňuje; řetězec jsme sami nepřepočítali |
| poměr (kroky n)/(liché kroky u) | leží v (log₂3, log₂3 + 1/(3·2^33·ln 2)] | [Lean] |

Poměr je klíčová rovnice cyklu. Platí 0 < n·ln 2 − u·ln 3 < Σ 1/(3x_i), takže 2^n musí jen nepatrně převyšovat 3^u a (n, u) je mimořádně dobrá racionální aproximace log₂3. S mezí 2^71 je ta shoda ještě o mnoho řádů těsnější. Poměr n/u se proto od log₂3 liší nejvýš o 1/(3·2^71·ln 2) ≈ 2·10^−22. Je to klasický argument (Steiner, Eliahou).

### 3.2 Členitost

| vlastnost | hodnota | status |
|---|---|---|
| m (údolí dráhy T, circuits) | ≥ 119 | [Lean+hX] (T0007) |
| m | ≥ 92 | [lit.] Hercher 2023 (JIS, s corrigendem), ≥ 112 Marshall v Leanu |
| m | ≥ 30; žádný 1-cyklus (Steinerova věta pro všechna k, l) | [Lean] (T0040) |
| m ≥ 120, resp. ≥ 123 | chybí 1, resp. 7 certifikovaných řádků vzestupů | [podm.] (Lean, podmíněně) |
| m ≥ 123 | z externího kola E2 | [podm.] přehráno programy, ne jádrem |
| c (minima liché dráhy, úseky jedniček) | ≥ 81 | [Lean+hX] (T0022) |
| c | ≥ 30 | [Lean] (T0034) |
| c | ≳ 2,17·ln u, tedy roste s délkou cyklu | [papír] Věta L + Rhin; např. u = 10^20 vynutí c ≥ 83 |

### 3.3 Tvar paritního slova (co cyklus nemůže být)

Všechny položky v této části jsou bez hypotéz, pokud není řečeno jinak.

- **Není slovo ze dvou bloků exponentů** a^p b^q, ani konstantní a^u, při libovolných a, b, p, q. [Lean] (T0019, T0051). Konečnost těchto cyklů byla známá (Mimuro 2001, Luca 2005). Úplné vyloučení je naše.
- **Není φ(Christoffelova slova):**
  - s bloky ≤ 95 000 [Lean];
  - s bloky ≤ 3·10^9 [Lean+hX];
  - s bloky kratšími než ≈ 0,315 délky cyklu, a to bez jakékoli meze na minimum [Lean].
- **Žádný úsek delší než ≈ 0,369 délky se neopakuje** [Lean]. Kratší posuny mají aspoň ≈ 1,5·ε·log₂u neshod [papír, Věta A].
- **Není součin ≤ 11 mocnin slov délky ≤ 10** [Lean]. Při ≤ 34 mocninách [Lean+hX].
- **Má nadlineární složitost.** Počet různých podslov délky L nesplňuje p(L) ≤ cL + C, např. pro (c, C) = (2; 78 500) nebo (2,7; 400) [Lean]. Metoda končí u c < 2,71.
- **Není téměř periodický**, a to ani po kusech, ani s „řízenou výškou“ (Věta U) [Lean+hX].

### 3.4 Minimum cyklu (Terras)

- Nejmenší člen cyklu x_min má κ > 3646. To znamená, že pro každé j ≤ 3646 je mezi prvními j kroky aspoň tolik lichých q, že 3^q > 2^j [Lean] (T0050).
- Vlastní výpočet k tomu: takových zbytkových tříd mod 2^3646 je jen podíl **2^−196,8** ze všech. Mod 32 zbývají jen třídy 7, 15, 27, 31 a mod 2^1000 podíl 2^−61,6.
- x_min je tedy „výjimka“ Terrasovy domněnky κ = σ [Lean] (T0052). Terrasův tvar domněnky by vyloučil všechny cykly, Marshallův tvar ne.

## 4. Případ B: divergentní dráha (roste do nekonečna)

Tady víme výrazně méně. Žádný výsledek nedává konkrétní číselnou mez typu „m ≥ 119“. Jsou to asymptotická omezení.

| vlastnost | status |
|---|---|
| Všechna čísla na dráze jsou různá a > 2^71 (kdyby dráha prošla číslem ≤ 2^71, dojde k 1) | [lit.] Bařina |
| Podíl lichých kroků: liminf ≥ log₃2 ≈ 0,631. V každém výškovém pásmu je podíl lichých přesně log₃2 (Fáze 5.24, Věta 3) | [papír], první část klasická |
| Výška = „paritní hodiny“ + omezená chyba: log x_t − (log n + q_t log 3 − t log 2) ∈ [0, U] s U ≈ 98 a nejvýš 3(2X)^0,971 stavů je ≤ X (5.15) | [papír] |
| Počet údolí do času k roste aspoň jako log_α k − O(log log k) (T0024, D2) | [papír] |
| Pro každou pevnou konečnou množinu prvočísel S zabírají vlny začínající u téměř S-hladkých čísel časový podíl → 0, s efektivními rychlostmi O(N/log²N) startů a O(N/log N) váhy. „Vnější kofaktor“ musí v průměru růst ≫ √(log N), na obou koncích přechodu mezi vlnami (5.4, 5.12–5.14) | [papír], 5.12 nezávisle auditováno; mechanismus má prior art (Yang 2026) |
| Jediná vlna nese nejvýš 0,369 „dobrých“ počátků a součet čtverců podílů ≤ 0,226 (5.21) | [papír] |
| Dlouhé liché běhy v nízké výšce: jen O(N^0,999) (5.24) | [papír] |
| Opakovaný vzor (1^k 0)^m vyžaduje start ≥ 2^{(k+1)m}/(2·3^k) (5.10) | [papír], audit „PROVED“ |
| Pokud existuje, pak podle Taa (2019) mají protipříklady logaritmickou hustotu 0 v tom smyslu, že skoro každá dráha klesne pod libovolně pomalu rostoucí f(n). To nevadí: starty vedoucí do divergentní dráhy mají minimum omezené | [lit.] |
| Množina všech startů, které nedojdou k 1, by měla kladnou dolní hustotu (T0008 V4) | [podm.] neověřený ProofAtlas/rStation |

Fáze 5.27 až 5.36 (atomové profily, stromy předchůdců) stojí na téže neověřené vstupní hypotéze F, tedy na kladné hustotě předchůdců. V recenzované literatuře je nejlepší Krasikov–Lagarias x^0,84. Tyto fáze proto berte jen jako podmíněné.

Výsledky „skoro všechna čísla klesnou“ (Terras, Everett, Korec, Tao; u nás formalizace T0042 až T0045 a T0048) **protipříklad nijak neomezují**. Platí doslova i pro 3x+d, kde cykly existují, a množina hustoty nula je splňuje.

## 5. Platí v obou případech: paradoxní prefixy

Rozier–Terracol (recenzováno 2026, [lit.]): když domněnka neplatí, existuje **nekonečně mnoho** paradoxních prefixů. To jsou úseky, kde 3^q < 2^j (koeficient predikuje pokles), a přesto T^j(n) ≥ n. Pro každý takový prefix platí:

- n < 2^j, tedy každé slovo má nejvýš jeden start [papír, z R–T]. Za Rhinovy meze j ≳ 2,71·log₂n.
- Okno projde lichým číslem menším než j^14,3/3 a pak vystoupá zpět aspoň na n [papír + Rhin].
- Má víc než log_θ j − log_θ log₂ j − 9,45 úseků jedniček [papír + Rhin]. Každý nový (mimo známých 593) má aspoň 8 úseků [výpočet].
- Žádný nový neexistuje pro 4 615 ≤ n ≤ 2,8·10^19 [lit., výpočet R–T, neověřovali jsme ho].

## 6. Proč z toho nevzniká spor (no-go)

Všechna omezení výše jsou **lokální** nebo **statistická** a pro každý typ máme konstrukci, která je splní, aniž by to byl protipříklad:

- **3x+d test** (T0009): pro d = 2^n − 3^u je každé slovo cyklem 3x+d (Böhm–Sontacchi). Samotný tvar slova tedy cyklus nikdy nevyloučí. Vždy je nutné použít d = 1, u nás přes ověření malých čísel.
- **Virtuální cykly** (Věta N, Tvrzení 9.3): racionální „cykly“ splňují všechny nerovnosti Věty L i všechny párové 2-adické a 3-adické podmínky. Chybí **globální** dělitelnost D | S pro prvočísla p ≥ 5, ekvivalentně x_max ≤ x_min^{poly(c)}.
- **Lokálnost** (T0011, T0024, T0025): každý konečný úsek modelového slova je začátkem skutečné dráhy. Metoda s omezeným oknem tedy divergenci nepozná. Kvazidráhy s O(log N) zlomy splňují všechny naše věty o divergenci včetně ostrých konstant 0,369 a 0,226.
- **2-adické body** (5.23): ne-celočíselné 2-adické starty splňují invarianci i drift.
- **Indukce v omezené hloubce** (5.37 až 5.39): je jen přeformulovaná domněnka.

Shrnuto: protipříklad musí „vypadat náhodně“ ve všech lokálních statistikách, a to dokážeme napodobit falešnými objekty. Pozitivní výsledek by vyžadoval informaci o **jednom pevném celém čísle po nekonečný čas**, respektive o celém cyklu najednou.

## 7. Portrét

**Cyklus:**
- nejmenší člen > 2,36·10^21;
- leží v řídké množině zbytků mod 2^3646 (podíl 2^−197);
- aspoň 119 údolí a aspoň 81 úseků jedniček v exponentovém slově, a to číslo roste s délkou;
- desítky až stovky miliard lichých členů;
- 2^n těsně nad 3^u;
- paritní slovo je nepravidelné, bez dlouhých opakování a se složitostí rostoucí víc než 2,7·L.

**Divergentní dráha:**
- všechna čísla > 2,36·10^21 a různá;
- liché kroky tvoří aspoň 63 %;
- logaritmus roste nejvýš lineárně a drží se „paritních hodin“ s chybou do ~98;
- prvočíselné rozklady čísel na začátcích vln opouštějí každou konečnou množinu prvočísel;
- údolí přibývá aspoň logaritmicky;
- statisticky je k nerozeznání od typické dráhy.

## 8. Nesrovnalosti v repu k opravě

1. **Rekord m.**
   - lean/README a preprint (5.44) uvádějí m ≤ 114.
   - external-review-readiness tvrdí „m ≥ 117 mimo dosah“; to je překonané.
   - round2 uvádí 117, smyčka 118, Astra E2 122 (podmíněně).
   - Bez dalších podmínek (jen hX) je dokázané m ≤ 118, tedy m ≥ 119.
2. **Simons–de Weger** se cituje jednou jako m ≤ 68 a jinde jako ≥ 76. Platí obojí, každé pro jinou verzi článku; v textu by mělo být řečeno, která verze je míněna.
3. **Pojem „minima“** pro m a c, viz oddíl 2. Jsou to minima různých drah.
4. **SUMMARY, řádek T0019**: má být „exponentové slovo“, ne „paritní slovo“.
5. **NoRhin118 importuje generované PESF moduly**, které v repu nejsou uložené. Reprodukce potřebuje `T0006-pes-formal/pesf.py` a workflow t0007.
6. **Fáze 5.6 až 5.9** nejsou na této větvi, existují jen na nemergnutém PR #8. Fáze 5.10, 5.13 a 5.14 se na ně odvolávají.
7. **Konstanta v 5.39**: report má 3,77, souhrn PR 3,778.
8. **Phase 4 „podmíněné Matveevem“**: Matveevova věta je dokázaná, takže štítek je zavádějící. Mez je dokázaná, jen číselně prázdná pro j ≤ 4·10^11.

## Zdroje

- [Bařina 2025, Improved verification limit…, J. Supercomputing](https://link.springer.com/article/10.1007/s11227-025-07337-0)
- [Hercher, There are no Collatz m-cycles with m ≤ 91 (arXiv 2201.00406)](https://arxiv.org/abs/2201.00406v3), [JIS verze](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.pdf), [corrigendum](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/corrigendum.pdf)
- Repo Polik9000/Collatz-conjecture: větev research/loop (`research/loop/SUMMARY.md`, `lean/Cycles`, `lean/MCycles`, `docs/phase*.md`, `docs/preprint-cycles`); master-coordinator `projects/collatz-conjecture/loop/` (STATE, reviews)
