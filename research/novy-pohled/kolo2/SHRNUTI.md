# Kolo 2 „nový pohled“: závěrečné shrnutí

Datum: 26. 12. 2026. Shrnutí vychází ze zpráv `README.md` a oponentských posudků `OVERENI.md` ve všech podsložkách této složky. Kde se zpráva a posudek liší, platí posudek. Všechna skóre v tabulkách jsou skóre **po ověření**.

Štítky: **dokázáno** (důkaz je ve zprávě a oponent ho prošel), **spočítáno** (přesná aritmetika, skript ve složce), **Lean** (ověřeno jádrem Leanu), **známé** (literatura), **hypotéza**, **přeformulování**.

## Značení (stačí pro celý text)

* T_d(n) = n/2 pro sudé n a T_d(n) = (3n+d)/2 pro liché n. Collatz je d = +1. „Dvojče“ je d = −1 (3n−1).
* Platí T₋₁(n) = −T₊₁(−n). Takže 3n−1 na kladných číslech je totéž co 3n+1 na záporných.
* Paritní slovo w cyklu má délku k a u jedniček (jednička = lichý krok; v hloubce 2 se píše K a U). S(w) = Σ_i 3^(u−1−i)·2^(a_i), kde a_i jsou pozice jedniček. D = 2^k − 3^u.
* Rovnice cyklu: n·D = d·S(w). Podmínka „|D| dělí S(w)“ je pro d = +1 a d = −1 stejná. Liší se jen znaménko D, tedy strana přímky u = k·log₃2.
* Filtr: každý argument se zkusí i pro 3n−1. Zobrazení 3n−1 má na kladných číslech cykly {1}, {5, 7, 10} a cyklus délky 11 přes 17. Argument, který by je „vyloučil“, je chybný.
* Skóre 0 až 3: 0 = nic nového nebo přeformulování, 1 = skutečný, ale známý a vytěžený rozdíl, 2 = stojí za další práci, 3 = nová cesta k důkazu.

**Slovníček pojmů, které se v textu opakují:**

* **Fakt 1, 2, 5** jsou známé fakty ze zadání kola. Fakt 1: zrcadlo T₋₁(n) = −T₊₁(−n). Fakt 2: rovnice cyklu n·D = d·S(w). Fakt 5: kladný cyklus 3n+1 musí mít 3^u < 2^k (D > 0), kladný cyklus 3n−1 naopak 3^u > 2^k. Číslo 3^u/2^k je reálný multiplikátor cyklu: kladné cykly 3n+1 by reálně přitahovaly, cykly 3n−1 odpuzují. Tomu všemu říkáme **strana přímky**.
* **Typ (c)**: 3n+1 a 3n−1 se liší jen tím, co víme o malých číslech (u 3n+1 jsme je ověřili počítačem, u 3n−1 malé cykly existují). Je to známá cesta (m-cykly, Eliahou, Simons–de Weger), ne nový pohled.
* **Vynucený cyklus**: |D| dělí d. Pak je podmínka dělitelnosti splněná „zadarmo“ (pro d = ±1 to znamená |D| = 1). **Náhodný cyklus**: |D| nedělí d, dělitelnost musí „vyjít náhodou“. Příklad: cyklus 3n−1 přes 17 (k = 11, u = 7, D = −139).
* **Christoffelovo slovo** typu (k, u): slovo délky k s u jedničkami, ve kterém jsou jedničky rozložené co nejrovnoměrněji (i-té písmeno je ⌊(i+1)u/k⌋ − ⌊iu/k⌋).
* **Lean** je program, který kontroluje matematické důkazy. **leanchecker** a **nanoda** jsou na sobě nezávislé kontroly jádra Leanu. **CI** je automatický běh kontroly na GitHubu.
* **hX** je předpoklad, že všechna čísla do 2^71 dojdou do 1 (Barinovo počítačové ověření). Značky **T0022, T0028, T0036, T0046** a podobné jsou očíslované úlohy a věty projektu na větvi `origin/research/loop` (například T0046: netriviální cyklus 3n+1 má aspoň 301 994 kroků T, dokázáno v Leanu bez hypotéz).

---

## 1. Jedna věta

**Collatzova domněnka vyřešená není. Nejdůležitější zjištění kola: ve všech 100 ohodnocených nápadech a metodách vstupuje +1 buď vůbec, nebo jen známými cestami. Proto žádný nápad nemá po ověření skóre vyšší než 1.**

Známé cesty jsou hlavně čtyři: strana přímky (2^k > 3^u), velikost prvků (u ≥ k/2), počet řešení rovnice |2^k − 3^u| = 1 (Gersonides) a ověření malých čísel. Jinde se rozdíl mezi +1 a −1 objevil jen jako artefakt zápisu (přepisování a SAT, useknutý přenos). Nebo se objevil u divergence jako znaménko „zbytku“ E. To ale vede jen na silnější otevřenou domněnku.

Čísla: oponenti ohodnotili 100 položek (80 v kole 1, 20 ve druhém kole „hloubka“). Skóre 1 má 31 položek, skóre 0 má 69 položek. Skóre 2 ani 3 nemá nic. Jediný nápad, kterému autor v tomto kole bez podmínky dal skóre 2 (Důsledek B v `hloubka-2`), oponent snížil na 1.

Nejkonkrétnější výsledek kola je linie „Christoffelova slova“ (oddíl 7). Dala přesné věty a jednu formalizaci v Leanu bez předpokladů. Všechny ale buď nerozlišují +1 od −1, nebo je rozlišují jen přes Gersonida (9 − 8 = 1). Jsou známé nebo skoro známé.

---

## 2. Stav rozdělané práce (podle `stav/README.md` a `stav/OVERENI.md`)

| co v repu je | co funguje | co nesedí nebo chybí |
|---|---|---|
| `../literatura.md` (rešerše 10 oblastí) | cykly 3n−1 a 3n+5, vzorce pro F₂[t] přepočítány a sedí | několik chyb a přehnaných míst, viz níže; opravy zatím nikdo neprovedl |
| `../geometrie/` (4 pohledy A až D) | všech 5 skriptů dává při opakování stejné výstupy do posledního čísla; meze 3342,3 a 12 690,8 přepočítány jiným kódem | jen drobnosti ve formulacích („soused vpravo“ má být „vlevo“, mez 2^68 sjednotit s 2^71) |
| `../prepis/` (přepisovací systém Yolcu–Aaronson–Heule a SAT) | prover funguje; simulace bez neshody; pro 3n+1 znovu 10 z 11 řádků tabulky 1 | v repu chyběly certifikáty (skripty měly napevno cestu `/home/claude/prepis`); dva pády v logu (`mod4.log`, `mod8_plus.log`) nejsou v README vysvětlené |
| `stav/prepis_scripts/` (nové, opravené kopie) | 22 certifikátů (`certifikaty_plus.json` 10, `certifikaty_minus.json` 4, `certifikaty_modk.json` 8) prošlo čtyřmi nezávislými kontrolami (tři ze zprávy, čtvrtá od oponenta), jeden navíc ručně; oponent přidal 23. certifikát (`stav/certifikat_modk_overeni.json`: 3n−1, třída 3 mod 4), ten prošel dvěma kontrolami | do `../prepis/` zatím nepřeneseno |
| `../starsi/` | starší přehledy | odkazy vedou na soubory mimo složku (PR 65, scratchpad) |
| `../audit/` | čistá kontrola důkazu „aspoň 119 lokálních minim“, viz oddíl 3 | — |
| `f2x-lean/lean/` (3 moduly, 797 řádků) | Lean důkaz nad F₂[x]; CI workflow `../../../.github/workflows/f2x-lean.yml` proběhl zeleně (běhy 51951184918 a 51963197933) | — |
| `hloubka-3/lean/` (6 modulů, asi 1000 řádků) | čistý build 31 až 44 s; `leanchecker` exit 0 na všech 6 modulech; nezávislé jádro nanoda: 7016 deklarací bez chyby; CI workflow `../../../.github/workflows/christoffel-lean.yml` zelený (běh 51963197984: build, 24 výpisů axiomů jen se standardními axiomy, `leanchecker` na 6 modulech) | — |

**Opravy v `../literatura.md` (stav podle posudku):**

* Oddíl 1 (komplexní rozšíření). Zpráva `stav` napsala, že cykly 3n−1 přes 5 a 17 „odpuzují, nepřitahují“. Oponent ukázal, že to závisí na zvoleném vzorci. Pro uvedený vzorec f(z) odpuzují (multiplikátory 9/8 a 2187/2048). Funkce g(z) = f(z) + (1/2 − cos πz)·sin(πz)/π ale také rozšiřuje Collatze a má g′(n) = 0 ve všech celých číslech. Pro ni všechny celočíselné cykly přitahují. Invariantem je jen číslo 3^u/2^k, tedy strana přímky. [dokázáno + spočítáno] Věta v `literatura.md` je tedy chybná jen vůči vzorci, který tam stojí. Který vzorec používají Letherman, Schleicher a Wood, nikdo neověřil.
* Oddíl 2 (buněčný automat). Ve dvojkové soustavě není krok lokální, přenos doběhne libovolně daleko. Správný příklad: n = (4^L − 1)/3 a n − 4 jsou obě lichá a liší se v jednom bitu, ale T(n) a T(n − 4) se pro L = 20 liší v 38 bitech. Ani šestková soustava není pro T lokální. Číslice T(n) závisí na paritě n, tedy na poslední číslici (příklad n = 15553). [spočítáno]
* Oddíly 3 a 10. Přepisování a SAT mají slibnost 1, ne 2. Rozdíl ±1, který metoda dokáže nebo vyvrátí, jde jen přes skutečné malé cykly 3n−1 (typ c). Navíc posudek našel rozdíl „bez cyklu“: systém T bez pravidla `f.→.` terminuje pro obě znaménka ze stejného důvodu (ruční důkaz v `stav/OVERENI.md`, oddíl 3.1). Pro 3n+1 má certifikát 3×3 za 17 s. Pro 3n−1 jsou malé třídy matic UNSAT (odpověď SAT řešiče bez nezávislého certifikátu). Je to artefakt kódování, ne matematický rozdíl.
* Oddíl 6. „Dráhy 3n−1 skončí v jednom ze tří cyklů“ je hypotéza (spočítáno do 10⁶), ne věta.
* Oddíl 9. Pro m = t² + t + 1 nad F₂ není jen „cyklus délky 8“, ale aspoň 354 cyklů (z polynomů stupně ≤ 12) a cyklus délky 4 přes 1. Tyto cykly vznikají úplně bez přenosu, takže věta „cykly se schovávají v přenosech“ je špatně položená. Nad F₂[t] platí deg T^N(f) = deg f − N + u·deg m přesně. Cyklus tedy potřebuje N = u·deg m. To je obdoba rovnice 2^k ≈ 3^u, ne přenos. [dokázáno pro vzorec stupně, počty spočítány]

Seznam doporučených oprav je v `stav/README.md`, oddíl 6. Body o komplexním rozšíření a o šestkové soustavě je potřeba opravit podle `stav/OVERENI.md`.

| nápad (`stav`) | kde vstupuje +1 | filtr 3n−1 | stav | skóre |
|---|---|---|---|---|
| A. komplexní rozšíření | znaménko 2^k − 3^u; „přitahuje / odpuzuje“ závisí na vzorci | částečně, nic navíc proti D | dokázáno + spočítáno | 1 |
| D. mřížka (k, u) u přímky log₂3 | znaménko 2^k − 3^u | částečně, typ (c) | meze přepočteny jiným kódem | 1 |
| přepisování a SAT | pravidlo `t.→2.` místo `t.→1.` | dokázaný rozdíl jen přes skutečné cykly (typ c); rozdíl v obtížnosti bez cyklu je artefakt kódování | 23 certifikátů ověřeno | 1 |
| B. šestková soustava a LP, C. 2-adická konjugace, F₂[t] s m = t² + t + 1, kontrola `literatura.md`, kontrola stavu repa | nikde | neprojde | spočítáno, potvrzeno | 0 |

---

## 3. Čistá kontrola důkazu „cyklus má aspoň 119 lokálních minim“

**HOTOVO. Celá kontrola prošla.** Podrobnosti jsou v `../audit/README.md`.

Co věta říká: netriviální cyklus Collatzova zobrazení má aspoň 119 lokálních minim (přechodů z klesání do růstu). Předpoklad je Barinovo počítačové ověření, že všechna čísla do 2^71 dojdou do 1 (hypotéza `hX`). Lean věta se jmenuje `Collatz.no_118_cycle_barina_only`.

| běh | větev | co dělal | výsledek |
|---|---|---|---|
| 1 (51751795601) | `claude/project-thread-9jkp73` | čistý build `MCycles118Base` (9 325 modulů, 8 009 s), certifikáty PESF znovu vygenerované | zelený; axiomy jen `propext`, `Classical.choice`, `Quot.sound`; `leanchecker` tu ale zkontroloval jen fasádu (10 s) |
| 2 (51770848421, 25. 12. 2026) | `claude/project-thread-9jkp73` | `leanchecker` po modulech | 743 ze 744 modulů prošlo; `Collatz.MCycleTwoRise103` z Marshallova balíčku nestihl limit 120 minut (vypršení času, ne zamítnutí jádrem) |
| T0054, pokus 1 (51840710996) | `claude/wonderful-edison-ub1bi3` | jen modul `Collatz.MCycleTwoRise103` | spadl na chybě v našem filtru zakázaných příkazů: slovo `native_decide` stálo v komentáři, ne v kódu |
| T0054, pokus 2 (51917516764, 26. 12. 2026) | `claude/wonderful-edison-ub1bi3` | build modulu a `leanchecker` | zelený: build 8 780 s, `leanchecker` exit kód 0 za 6 737 s |

**Závěr:** všech 744 modulů důkazu `Collatz.no_118_cycle_barina_only` prošlo nezávislou kontrolou jádra.

**Výhrady:**

* Kontrola je rozdělená do dvou běhů na dvou větvích. Oba používají stejné připnuté revize: stejný `lake-manifest`, balíček `collatz` 4c5dfafd, Mathlib c55e6e78.
* `leanchecker` ověřuje, že jádro přijme deklarace. Neověřuje, že znění věty říká to, co chceme. To je věc čtení zdrojového kódu.
* Věta stojí na hypotéze `hX` (ověření do 2^71). Lean ji neověřuje.
* Pro rozlišení 3n+1 a 3n−1 je to známá cesta typu (c): metody m-cyklů, kde rozdíl dává ověření malých čísel.

---

## 4. Směr 1: literatura o Collatzovi a metody z jiných oborů

Složky `lit-collatz` (literatura o Collatzovi) a `lit-obory` (12 jiných oborů).

**Hlavní závěr.** V přečtené literatuře se znaménko +1 používá jen dvěma skutečně různými cestami: strana přímky (fakt 5) a malá čísla (Gersonides, počítačové ověření). Je to hypotéza o literatuře, ne věta. Oponent `lit-obory` připomněl třetí kanál, velikost prvků (u ≥ k/2, oddíl 5). „Znaménko zbytku E“ (Terras, Rozier–Terracol) je pro cykly totéž co strana přímky, protože n = E/(1 − C). Rozdíl přidává jen u divergence, a tam vede na silnější otevřenou domněnku. Většina nástrojů z jiných oborů (Furstenberg, S-jednotky, abc, Catalan, mřížky, tropická geometrie, aditivní kombinatorika) vidí jen |D|. Jsou tedy pro +1 a −1 stejné.

**Nejzajímavější přesné výsledky:**

* **Farkasova pologrupa nevidí znaménko** (`lit-collatz`). Applegate a Lagarias (2006) dokázali, že pologrupa S₊ = ⟨2, (2k+1)/(3k+2)⟩ je množina všech kladných zlomků a/b s 3 ∤ b. Přenos důkazu na 3n−1 dává S₋ = ⟨2, (2k+1)/(3k+1)⟩ = S₊. [dokázáno počítačově asistovaně; oponent přepočítal všech 81 certifikátů] Oponent ukázal, že velká část plyne přímo z tabulky AL zrcadlením x ↦ −x. Je to tedy cvičení, ne nový výsledek.
* **Paradoxní posloupnosti** (Rozier–Terracol, arXiv 2502.00948): se startem n ≤ 4614 jich je přesně 593 a mají 550 různých startů [spočítáno]. Pro 3n−1 není žádná [dokázáno: E ≤ 0 a C < 1 dává T^j(n) < n]. Netriviální cyklus je ale sám paradoxní posloupností. Pro cykly tedy +1 vstupuje jen přes fakt 5.
* **Lagarias 1990, Věta 3.5** (čteno ve skenu): záporný bod leží v primitivním cyklu T_k jen pro k ≤ |n₀|. Pro k = 1 (náš případ) neříká nic.
* **Náhodný model počtu cyklů** (`lit-obory`, opraveno oponentem; shoduje se s `aritm`): pro cykly délky k ≤ 40 čeká model asi 1,69 „náhodného“ cyklu u 3n+1 a asi 1,15 u 3n−1. S odhadem pro delší cykly (do k = 150) je to celkem asi 1,80 (skutečnost 0) a 1,21 (skutečnost 1). Pravděpodobnost „žádný cyklus“ při 1,80 je e^(−1,8) ≈ 0,17. Rozdíl je tedy slučitelný s náhodou. [heuristika]

| nápad / metoda | kde vstupuje +1 | filtr 3n−1 | stav | skóre |
|---|---|---|---|---|
| Farkasova pologrupa: S₋ = S₊ | nikde | neprojde | dokázáno (počítačově asistovaně), z velké části zrcadlení AL | 0 |
| Překážka AL = 2-adické okolí bodu −1 | nikde (tentýž 2-adický bod pro ±1) | neprojde | známé, přeformulování | 0 |
| Terras, paradoxy Rozier–Terracol | pro cykly fakt 5; pro divergenci mez E_j | projde jen triviálně | známé; 593 přepočteno | 1 |
| Lagarias 1990, Věty 3.4 a 3.5 | N(v) ≥ \|D\| jen pro D < 0 | pro k = 1 prázdné | známé, text ověřen | 1 |
| Vynucené a náhodné cykly, Gersonides | jen \|D\| = 1 | neprojde pro otevřenou část | známé | 0 |
| m-cykly (Steiner, Simons–de Weger, Hercher, Eliahou) | strana sblíženého zlomku, malá čísla | neprojde (typ c) | známé; pro 3n−1 výčet jen v omezeném rozsahu | 1 |
| Belaga–Mignotte, Halbeisen–Hungerbühler, Monks, stochastické modely, nerecenzované „důkazy“ 2025–26 | nikde nebo symetricky | neprojde | známé (většinou jen ze souhrnů); „důkazy“ nečteny | 0 |
| Kde je znaménko, kalibrační bod (11, 7) | strana přímky | jen bod (c) zadání | přeformulování; body (8, 5) a (27, 17) nejsou body množiny cyklů | 1 |
| Gersonides, Pillai (vynucené cykly) | 2^k − 3^u = 1: s u ≥ 1 jedno řešení, 3^u − 2^k = 1: dvě (s u = 0 je to 2 : 2, rozdíl dělá jen cyklus {0}) | projde jen prázdně | dokázáno (klasické); „slovník“ Pillai ↔ vynucené cykly doslova neplatí | 1 |
| Kalibrace náhodného modelu (46 map) | „štěstí“ u (11, 7), velikost u ≥ k/2 | heuristika | spočítáno; E ≈ 1,80 / 1,21 | 1 |
| Hudební slovník, Mahler, základ 3/2, Furstenberg, S-jednotky, abc, Catalan, Sturm, kvazikrystaly, důkazy ukončení, mřížky, tropická geometrie, BGK, Cobham | nikde nebo jen \|D\| | neprojde (u Mahlera jde o divergenci, tam se filtr (a) nehodí; test s 5n+1 chybí) | známé nebo přeformulování; abc je tu dokonce slabší než bezpodmínečné Bakerovy meze | 0 |

---

## 5. Směr 2: vlastní nápady (geometrie, jiné vědy, aritmetika)

Složky `geo` (7 geometrických modelů G1 až G7), `veda` (9 modelů z fyziky, ekonomie, hudby, biologie a informatiky M1 až M9) a `aritm` (znaménko D a dělitelnost).

**Co z toho vidí znaménko.** Ve všech 23 nápadech těchto tří složek vstupuje rozdíl +1 / −1 jen jedním z těchto kanálů:

1. **Strana přímky** (fakt 5). Sem patří „teplo“ ln(1 + d/(3n)) v M1, poplatek a sleva v M2, výška nad rovinou v G1, temperovaná kvinta v M4, rohatka v M8, reálná složka v G6. Zpráva `veda` z toho vyvodila pravidlo: **každá veličina, která se při lichém kroku mění o ln(1 + d/(3n)), dá nejvýš známý odhad n_min ≤ u/(3δ)**, kde δ = k·ln 2 − u·ln 3. Rezerva takové veličiny je totiž jen δ. Samotný odhad n_min ≤ u/(3δ) je dokázaný a oponenti ho přepočítali. Obecné pravidlo „víc taková veličina nedá“ ale dokázané není. Oponent `veda` ho označil za heuristiku. [hypotéza]
2. **Zrcadlo n ↦ −n** (fakt 1), často převlečené za „zaokrouhli nahoru / dolů“ nebo „částice / díry“ (M5, M6, G3).
3. **Malá čísla** (typ c): M9, Gersonides v `aritm`.
4. **Velikost prvků.** Kladný racionální cyklus 3n+1 se všemi prvky ≥ 1 potřebuje u ≥ k/2 (Věta A v `aritm`, dokázáno; podle oponenta, z paměti, je to klasická mez typu Crandall 1978, Eliahou 1993). Působí jen daleko od přímky, kde cykly stejně nehrozí.

**Dělitelnost sama znaménko nevidí.** Na souboru map 3x+d (`aritm`) se podmínka |D| | S(w) chová na obou stranách přímky stejně. Oponent ale upozornil, že u přímky test stojí jen na 6 bodech (k, u) s malými moduly. Je to tedy slabý doklad.

**Statistika ukazuje opačně, ale slabě.** Zprávy `veda` a `aritm` tvrdily, že strana 3n+1 má víc kandidátních slov a v rodině 3x+q víc cyklů. Oponent ukázal, že v M1 to dělají jen dva malé případy (k = 5 a k = 8) a v M9 aritmetika malých dvojic (k, u). Je to zase kanál (c).

**Metodické pravidlo (z `geo`, „triangulace“).** 3n−1 má stejnou dělitelnost jako 3n+1, ale opačnou stranu přímky. 3n+5 má stejnou stranu, ale slabší dělitelnost (stačí D | 5·S). Proto důkaz pro 3n+1 musí použít **najednou** stranu přímky i přesnou podmínku D | S(w). Žádný z modelů kola to nedělá. [hypotéza, metodické pravidlo]

Oponent `geo` k tomu přidal důležitou poznámku: poměry n_j/n₀ v každém cyklu závisí jen na slově w. Celočíselný cyklus a „virtuální“ racionální cyklus téhož slova jsou tentýž objekt. Model, který používá jen reálné polohy bodů, proto nemůže vyloučit žádné slovo.

| nápad | kde vstupuje +1 | filtr 3n−1 | stav | skóre |
|---|---|---|---|---|
| G1 prostorová lomená čára, výška H, plocha průmětu | znaménko δ (fakt 5) | částečně = fakt 5 | identity dokázány, znaménko plochy jen spočítáno | 1 |
| G2 kružnice log₂ n mod 1, vyváženost | nikde | neprojde | dokázáno (Věty 2.1, 2.3), symetrické | 0 |
| G3 až G7 (hyperbolická rovina, mřížky, těžiště, S-adický prostor, Youngův diagram) | strana přímky nebo nikde | neprojde | dokázáno, spočítáno; přeformulování (G4 má překlep v kongruenci: správně 3^10·2^4 ≡ 1 mod 139; v G5 je „cykly 3n+5 vznikají přesně tam, kde 5 \| D“ jen nutná podmínka, pro k ≤ 24 je 28 protipříkladů) | 0 |
| M8 rohatka (σ = první čas, kdy dráha klesne pod start; κ = první čas t s 3^u < 2^t; Terrasova domněnka CST: σ = κ) | S_t ≥ 0, směr nerovnosti | převod na silnější domněnku + malá čísla (c) | Věty 8.1, 8.2 dokázány; hypotéza ρ ≤ 1/2 vyvrácena (n = 47 má ρ = 0,7134) | 1 |
| M9 rodina 3x ± q | strana přímky, malá (k, u) | statistika, ne důkaz | spočítáno; poměr z velké části vysvětlen vynucenými cykly | 1 |
| M4 hudba (kruh kvint, koma) | strana přímky | typ (c) | odhad n ≤ u/(3δ) přepočítán; známá cesta | 1 |
| M1 termodynamika | fakt 5 | neprojde | jeden řádek tabulky chybný (E₊ = 1,445, ne 2,519) | 0 |
| M2, M3, M5, M6, M7 | zrcadlo nebo nikde | neprojde | přeformulování nebo bez vztahu ke znaménku; v M3 drift jednoho pravidla kladný (+2,5·10⁻⁵), ne záporný | 0 |
| Přesné počty \|D\| \| S(w), Věta A (u ≥ k/2) | velikost prvků | projde jen triviálně | dokázáno; Věta A známá | 1 |
| Gersonides a náhodný cyklus (11, 7) | \|D\| = 1 | neprojde | dokázáno; „dva vynucené na každé straně“ platí, jen když se počítá i bod (1, 0) s u = 0, tedy cyklus {0}; kladných vynucených cyklů je 1 (3n+1) proti 2 (3n−1); „(11, 7) je náhoda“ je heuristika | 1 |
| Kalibrace na mapách 3x+d, S mod \|D\|, číselné těleso, řady F a B | nikde nebo strana přímky | neprojde | spočítáno nebo přeformulování | 0 |
| Součinová relaxace Π f(m) = Π m | zabudované (2^E > 3^u) | no-go | spočítáno: řešení i pro 3n+1, např. {19, 25, 29, 55, 83} | 0 |

---

## 6. Směr 3: F₂[x] a jiné vyřešené obdoby

Složky `f2x-dukaz` (důkaz na papíře a experimenty), `f2x-lean` (formální důkaz) a `lit-analogie` (literatura o vyřešených obdobách).

### 6.1 Důkaz nad F₂[x] a který krok u Z selže

Nad F₂ je „dvojka“ x a „trojka“ x + 1. Zobrazení je T(f) = f/x, když x dělí f, jinak T(f) = ((x+1)f + 1)/x. Každý nenulový polynom stupně d dojde do 1 nejvýš za d(d+3)/2 kroků. [dokázáno; spočítáno pro všech 2 097 151 polynomů stupně ≤ 20; Lean] Věta je známá (Hicks–Mullen–Yucas–Zavislak 2008; článek nikdo z nás nečetl).

Důkaz se rozloží na kroky K0 až K8 (`f2x-dukaz/README.md`, oddíl 2):

* **Kroky, které platí v Z přesně a pro +1 i −1 stejně:** K0 (dělení dvěma), K2 (sudý krok sníží velikost o 1 bit), K4 (vzorec pro běh lichých kroků T^m(n) + d = 3^m(n + d)/2^m), K5 (běh je krátký), K8a (čistě lichá dráha je jen bod −d). Jsou to 2-adické kroky.
* **Jediný krok, který selže: K3, „lichý krok nezvětší velikost“.** Nad F₂[x] platí deg(x+1) = deg x. Velikost polynomu je nearchimédovská, lichý krok je izometrie. V Z je |3| > |2|. Lichý krok zvětší číslo zhruba 3/2krát, tedy o log₂(3/2) ≈ 0,585 bitu. Z toho selžou i K6, K7, K8b.
* **Kde se objeví rozdíl ±1:** zpráva píše „až v K3“, v členu log₂(1 + d/(3n)). Oponent to upřesnil dvakrát. (1) Pro malá n tento člen malý není. Pro n = 1 je to log₂(1 + 1/3) ≈ +0,415 u 3n+1 a log₂(1 − 1/3) ≈ −0,585 u 3n−1. Právě u malých čísel leží cykly 3n−1. (2) Znaménko je vidět už ve 2-adických krocích K5 a K8a: čistě lichý bod −d leží u 3n−1 mezi kladnými čísly (n = 1), u 3n+1 mezi zápornými. Týká se to ale jen triviálního cyklu. Věty zprávy, že K3 „nelze opravit“ tak, aby viděl znaménko, jsou heuristika.
* Tvrzení „F₂[x] je 3n−1 bez přenosů“ podle oponenta **není kanonické**. Rozklad 3n+1 = n + (2n+1) dává bez přenosů také zobrazení z F₂[x]. Záleží jen na zápisu.

### 6.2 Experimenty

* **F_p[x], rodina A_d** (p liché, přičtená konstanta ±1): rozdíl ± jde rozlišit jen algebraicky, přes třídy l/d modulo mocniny (Věty 3 a 4). [dokázáno, spočítáno; původnost neověřena] Pro Z z toho nic neplyne. Skóre 1.
* **F_q[x] včetně F₄:** pro q ≥ 3 cykly existují. Vzorec Behajaina–Paran pro jejich počet je potvrzen pro q = 2, 3, 4, 5 (pro q = 2 dává nulu). U F₄ je −1 = +1, a cykly přesto jsou. Samotné −1 = +1 tedy nestačí. Důkaz nad F₂ stojí i na tom, že jediný nenulový skalár je 1 (a na tom, že stupeň neroste).
* **Useknutý přenos po c pozicích:** pro c ≤ 1 jdou všechny dráhy do 0 nebo 1 [dokázáno, Věta 5]. Od c = 2 se objeví falešné cykly a dráha čísla 65, která podle výpočtu roste [hypotéza]. Oponent ukázal, že rozdíl mezi +1 a −1 v tomto modelu závisí na volbě rozkladu. S rozkladem 3n−1 = n + (2n−1) zmizí všech 5 608 „úniků“ a číslo 65 leží na cyklu délky 42. Je to artefakt zápisu. I Věta 5 platí jen pro zvolený rozklad: s rozkladem 3n+1 = (n+1) + 2n vznikne falešný cyklus už při c = 1.
* **Vyřešené obdoby z literatury** (`lit-analogie`): nikdo nenašel vyřešenou obdobu, kde −1 ≠ +1 a kde jedna verze je dokázaná a druhá má cykly. V nearchimédovských okruzích je přirozené zobrazení jediné (jediná konstanta c), proto tam znaménko nevzniká. Silnější tvrzení zprávy o „kladném kuželu“ oponent vyvrátil (pro lichá q jsou monické polynomy kladným kuželem). Podmínky zprávy (i) až (iii), kdy „rozdíl vzniká“, jsou jen heuristika. Důkaz nad F₂[x] zapsaný jako rovnice cyklu „zabije“ i triviální cyklus {1, 2}, protože ve F₂[x] chybí krácení 4 − 3 = 1.

### 6.3 Lean

V `f2x-lean/lean/` je v Leanu 4 s Mathlibem dokázáno [Lean, bez `sorry` a `native_decide`, axiomy jen `propext`, `Classical.choice`, `Quot.sound`; oponent znovu postavil a pustil `leanchecker` na všech třech modulech; CI zelené; úplnou kontrolu `leanchecker --fresh` včetně Mathlibu oponent po 22 minutách zastavil, tu nemáme]:

* `collatz_F2X`: každý nenulový f ∈ F₂[x] dojde do 1. S odhadem 2k ≤ d(d+3).
* Klasifikace: analog 3x+d nad F₂[x] (d s absolutním členem 1, tedy „liché“) má jen cykly {0} a {d}, právě když d = (x+1)^e.
* Analog Lagariasovy domněnky o primitivních cyklech (nad F₂[x] je to věta).

Kde vstupuje d = 1: deg d = 0, takže konečná „past“ {deg ≤ deg d} je jen {1}. Filtrem 3n−1 to neprojde: nad F₂ je −1 = +1 a rozhodující krok deg(x+1) = deg x v Z chybí. Podle oponenta doslovný analog klasifikace v Z neplatí pro žádné liché d, protože {d, 2d} je vždy cyklus 3x+d.

| nápad | kde vstupuje +1 | filtr 3n−1 | stav | skóre |
|---|---|---|---|---|
| Úplný důkaz nad F₂[x], rozklad K0 až K8 | v Z jen v členu log₂(1 + d/(3n)) a v poloze bodu −d | neprojde | dokázáno, spočítáno; věty o „neopravitelnosti“ jsou heuristika | 1 |
| F_p[x], rodina A_d, Věty 3 a 4 | třída l/d | jen algebraicky | dokázáno, spočítáno | 1 |
| Formální důkaz HMYZ (Lean) | deg d = 0; −1 = +1 | neprojde | Lean; věta známá | 1 |
| Klasifikace d = (x+1)^e (Lean) | konečná past | neprojde | Lean | 1 |
| Analog Lagariasovy domněnky (Lean) | konečná past | neprojde | Lean | 1 |
| Lemma B, C (stín F₂[x], krácení 4 − 3 = 1) | jen u triviálních cyklů | neprojde | dokázáno; „stín je 3n−1“ je výklad | 1 |
| Lagarias 1990, Věta 3.5 | S(w) > 0; pro k = 1 prázdné | neprojde | známé | 1 |
| Cykly AGKL délky 70 a 336 | znaménka koeficientů, ne d | s Collatzem nesouvisí | spočítáno, nezávisle potvrzeno | 1 |
| Zaokrouhlení, useknutý přenos, rodina B, jiné trojky, F₂[x] přes rovnici cyklu, F_q, slepota ke znaménku, racionální cykly 3x+k, homogenní proti afinnímu, (3/2)^a proti stupni, Z[√2], q-analogie, Mahler ve funkčních tělesech, Conway, Clark, katalog obdob („kontrakce nebo nearchimédovský stupeň“), odhad doby zastavení, větší násobitel | nikde nebo jen v zápisu | neprojde | dokázáno nebo spočítáno, přeformulování nebo artefakt | 0 |

---

## 7. Druhé kolo (`hloubka-1`, `hloubka-2`, `hloubka-3`)

### Proč tato linie

Vedoucí vybral nejkonkrétnější vlákno kola 1. Christoffelova slova jsou „co nejrovnoměrnější“ slova (jedničky rozložené jako u přímky). Netriviální kladné Christoffelovy cykly existují například pro d = −1, 5, 13, 23. Jejich vyloučení pro 3n+1 (Knight) tedy musí +1 někde použít. Vedoucí našel identitu pro E(X, Y) = S(X)·D(Y) − S(Y)·D(X):

E(X, XY) = 2^|X|·E(X, Y),  E(XY, Y) = 3^u(Y)·E(X, Y),  E(0, 1) = −1.

Identita slibovala využít dělitelnost D | S pro všechna prvočísla p ≥ 5 v celém cyklu najednou. Přesně tento vstup podle `research/loop/SUMMARY.md` (větev `origin/research/loop`, bod 2 seznamu směrů) chybí. Vedoucí čekal skóre 2.

### hloubka-1: Fareyova identita a Christoffelovy cykly

* **Věta F** [dokázáno, spočítáno]: pro Fareyovy sousedy u₁/k₁ < u₂/k₂ (to znamená k₁u₂ − k₂u₁ = 1) a Christoffelova slova c₁ = c(k₁, u₁), c₂ = c(k₂, u₂) platí E(c₁, c₂) = −2^(k₂−1)·3^(u₁).
* **Věta G** [dokázáno]: NSD(S(w), D(w)) = 1 pro každé Christoffelovo slovo a každou jeho rotaci.
* **Věta K** [dokázáno; nezávisle ověřeno pro všechna lichá d ≤ 51]: rotace Christoffelova slova typu (k, u), NSD(k, u) = 1, je paritním slovem cyklu 3x+d, **právě když (2^k − 3^u) dělí d**. Platí i s lichým p místo 3.
* **Pro d = ±1** to s Gersonidem dává: 3n+1 má z Christoffelových cyklů jen {1, 2}, {−1}, {−5, −7, −10} a triviální {0}; 3n−1 má na kladných číslech {1} a {5, 7, 10}. Cyklus přes 17 Christoffelův není.
* **Literatura:** NSD = 1 plyne okamžitě z identity v Knightově článku (preprint HAL 2023, Discrete Math. 349 (2026) 114812; hloubka-1 četla preprint celý, verzi v časopise ne). Fareyovu identitu má podle souhrnů text na serveru rStation (2026). Oponent ho dvěma hledáními nenašel, takže je to neověřené. Kritérium pro jednu výměnu je na Zenodu (záznam existuje). Oponent dodal: Věta F je v jádru klasická (Christoffelova dvojice vzniká z (0, 1) Nielsenovými tahy), takže hluboká novinka to není, ani kdyby doslova v literatuře nebyla. Zpráva nezmínila arXiv 2101.04067 (racionální cykly 3n+c), který se může překrývat s Větou M; četl se jen abstrakt.
* **Filtr:** znaménko vstupuje jen ve znaménku n = d·S/D a v Gersonidově rovnici. Pro všechna (k, u) s |D| ≥ 2 zachází věta s +1 a −1 stejně. Rozdíl je jen v k ≤ 3 (cyklus {5, 7, 10}, protože 9 − 8 = 1). Je to tedy „rozdíl jen v malých případech“, dokázaný místo spočítaného.
* **Opravy oponenta k vedlejším výsledkům:** Věta M je dokázaná pro bod x_c = S(c)/D(c). To, že x_c je největší prvek racionálního cyklu (pro D > 0; pro D < 0 nejmenší), je jen spočítané (k ≤ 100). Počet unimodulárních tříd neroste lineárně, ale zhruba jako k^2,5.
* **Skóre:** Věta K 1, ostatní (Věty F, G, komutátorový tvar E(X, Y) = S(YX) − S(XY), monotonie (Věta M), unimodulární slova, kritérium jedné výměny, 5x+1) 0.

### hloubka-2: semenný invariant a délková mez

Slovo φ(C) vznikne z Christoffelova slova C (a nul, b jedniček, NSD(a, b) = 1) dosazením 0 → X, 1 → Y.

* **Věta S** [dokázáno; 0 chyb na 2,13 mil. reprezentacích 27 794 cyklů 3x+d s |d| ≤ 5001 a K ≤ 100]: pro každou rotaci W slova φ(C) (s E(X, Y) ≠ 0) dělí NSD(S(W), D(W)) číslo E*(X, Y), tedy E(X, Y) bez faktorů 2 a 3. Je-li W slovem cyklu 3x+d, pak D(W) dělí d·E*(X, Y).
* **Důsledek B** [dokázáno + spočítáno; oponent nezávisle přepočítal]: má-li C aspoň dvě nuly a dvě jedničky a je-li W primitivní (není mocninou kratšího slova), platí |Λ| < |d|·2^(−U/2), kde Λ = K·ln 2 − U·ln 3. Odtud U ≤ 12 a K ≤ 19 pro všechna |d| ≤ 13, pro kladné cykly 3x+1 dokonce K ≤ 8. Průchod všech 50 805 přípustných slov ukázal: **pro d = ±1 je celá třída prázdná**, bez T0046, bez `hX`, pro libovolné délky bloků X, Y. Bez slova „primitivní“ to neplatí: triviální cyklus čtený pětkrát, (01)^5, je φ(00101) s X = Y = 01 (tam je ale E = 0). Pro velká U (U ≥ 10^36) důkaz potřebuje efektivní dolní mez pro |Λ|. Ta je v Leanu repa bez dalších hypotéz (`MCycles.Gelfond100` pro U ≥ 10^100 a Marshallův balíček `collatz`, `effMeasure_of_100`, pro 10^36 ≤ U < 10^100). Zpráva to citovala nepřesně jen jako `Gelfond100.lean`.
* **Odhad vedoucího se nepotvrdil.** Vedoucí čekal K0 ≈ 800 a potřebu T0046. Přesně vyšlo K0 = 19.
* **Proč oponent snížil skóre z 2 na 1:** (a) pro d = +1 to repo mělo na jeden krok (věta `unique_long_parity_factor` z T0036 v Leanu a T0046 vyloučí třídu, jakmile si člověk všimne, že opakovaný faktor má délku aspoň K/2); (b) je to snadná kombinace okenního lemmatu z preprintu repa a učebnicové vlastnosti Christoffelových slov (obecnější Věta G z hloubky 2, „dvě čtení“, je i s h-váhou jen přeformulováním tohoto lemmatu); (c) argument vidí jen |d|, takže +1 od −1 neodliší; (d) třída je exponenciálně řídká (nejvýš asi K⁴·2^(K/2) slov délky K).
* **Co zůstává otevřené:** slova tvaru X^a·Y (C má jen jednu jedničku nebo jen jednu nulu). To jsou v podstatě obecná slova, takže cestou k domněnce to není. Sem patří i cykly 187 a 347 čísla 3x+5.
* **Skóre po ověření:** Důsledek B 1, Věta S 1, explicitní mez (B1) 1, klasifikace rodin s |X| + |Y| ≤ 12 1; Věta G („dvě čtení“, přeformulování okenního lemmatu), kombinace s T0036 a znaménková verze 0.

### hloubka-3: algebraické jádro v Leanu

V `hloubka-3/lean/` je bez `sorry`, bez `native_decide` a bez nových axiomů dokázáno [Lean; oponent ověřil dvěma jádry, `leanchecker` a nanoda]:

* `main_plus`: kladný cyklus 3n+1, jehož paritní slovo je rotací Christoffelova slova, je jen {1, 2}.
* `main_minus`: tentýž důkaz pro 3n−1 připustí přesně {1} a {5, 7, 10}. Věty `main_plus_realized` a `main_minus_realized` ukazují, že tyto cykly opravdu existují. **Filtr 3n−1 je tedy přímo ve znění věty.**
* Dále: E-invariant na Sternově–Brocotově stromu z libovolného semene, gcd(S, D) = 1 pro Christoffelova slova a rotace, rovnice cyklu, Gersonidova věta (zbytky mod 8, 16 a 5), ekvivalence se „floor“ definicí Christoffelových slov z repa (`isChristoffel_iff_cw`) a D | d pro obecné liché d (jen směr „Christoffelův cyklus ⇒ D | d“; opačný směr je Věta K z hloubky 1, v Leanu není).
* **Test s 5x+1 (bonus, oponent):** celé jádro funguje i s 5 místo 3. Plyne z toho, že 5x+1 nemá kladný Christoffelův cyklus. Všechny tři známé kladné cykly 5x+1 (přes 1, 13, 17) opravdu Christoffelovy nejsou (gcd(S, D) = 7, 3, 3). Jádro tedy ani tady nic falešně nevylučuje. [spočítáno; v Leanu to není] O divergenci 5x+1 neříká nic.
* **Kde vstupuje +1:** až v posledním kroku. Kladnost n vybere D = +1 a Gersonides má na straně 2^k > 3^u s u ≥ 1 jen (2, 1).
* **Pozor na formulaci:** věty platí jen pro cykly **s Christoffelovým paritním slovem**. Bez tohoto dovětku by tvrzení pro 3n−1 bylo nepravdivé (cyklus přes 17 existuje).
* **Přínos pro repo:** `no_block_christoffel_cycle` (T0028) potřebuje `hX`. Hloubka-3 dokazuje Christoffelovu podtřídu bez `hX` a pro libovolnou délku. Výsledek sám je známý (Knight). Cíl 11 (délková mez z hloubky 2) hotový není.
* **Skóre:** jádro 1, ekvivalence s floor definicí 1, D | d 1, ostatní 0.

### Co z druhého kola plyne

Fareyova identita opravdu používá dělitelnost pro všechna p ≥ 5 najednou. Funguje ale jen na třídách slov, kde se dva body racionálního cyklu liší o jednotku (nebo o omezené číslo) dělenou D. U Christoffelových slov pak zbudou jen vynucené cykly (|D| dělí d). U slov φ(C) zbudou jen cykly s |D| ≤ |d|·E*(X, Y). Pro pevné bloky X, Y je takových délek K jen konečně mnoho. Pro d = ±1 se rozdíl mezi 3n+1 a 3n−1 zúží na Gersonidovu rovnici. Na otevřenou část úlohy, „náhodné“ cykly s gcd(S, D) > 1 (jako cyklus přes 17 u 3n−1, kde gcd = 139), nástroj nedosáhne.

---

## 8. Co je nové, co je známé, co nefunguje

### Prošlo ověřením a v přečtené literatuře to nebylo (původnost není jistá)

„Nenašel jsem“ neznamená „nové“. Všechny položky mají skóre nejvýš 1.

1. **Důsledek B** (`hloubka-2`): třída φ(C) s a, b ≥ 2 je pro d = ±1 prázdná pro všechny délky bloků, s ostrou mezí K ≤ 19 pro |d| ≤ 13. Tři webová hledání nic nenašla. Je to ale snadná kombinace okenního lemmatu z preprintu repa, faktu z T0036 a učebnicové vlastnosti Christoffelových slov.
2. **Formální ověření v Leanu** (`hloubka-3`): vyloučení Christoffelových cyklů 3n+1 bez `hX`, s filtrem 3n−1 ve znění věty. Výsledek je známý, nové je jen formální ověření v repu.
3. **Formální důkaz nad F₂[x]** (`f2x-lean`) s klasifikací d = (x+1)^e. Hlavní věta je známá. Klasifikaci autor v literatuře nenašel, četl ale jen abstrakty.
4. **Věty 3 a 4 nad F_p[x]** (`f2x-dukaz`). Původnost neověřena.
5. **Cykly délky 70 a 336** v otevřeném případě (1, −1, 1, 1) rodiny AGKL (`lit-analogie`). Nezávisle potvrzeno. S Collatzem nesouvisí.
6. Drobnosti: Věta K pro obecné d a p, komutátorový tvar E(X, Y) = S(YX) − S(XY) (triviální identita), monotonie bodu x_c (Věta M; možný překryv s arXiv 2101.04067, nečteno), plocha průmětu v G1, mez vyváženosti v G2, Věta 8.2 v M8 (podle oponenta s přímou kontrolou malých n dává CST pro všechna n s κ(n) < 12 079; odvozeno v posudku, samostatně nekontrolováno; tento typ argumentu je podle oponenta, z paměti, už u Garnera 1981), vyvrácení hypotézy ρ ≤ 1/2 (n = 47), asymetrie maticových interpretací u systému T bez `f.→.` (artefakt kódování).

### Známé (potvrzeno nebo reprodukováno)

* Vyloučení Christoffelových cyklů 3n+1 (Knight 2026) a NSD(S, D) = 1 (z Knightovy identity).
* Gersonides (1343): s u ≥ 1 má 2^k − 3^u = 1 jediné řešení (2, 1) a 3^u − 2^k = 1 dvě řešení (1, 1), (3, 2). Proto má 3n−1 cyklus {5, 7, 10}. Bez podmínky u ≥ 1 mají obě rovnice po dvou řešeních. Asymetrie „1 proti 2“ u kladných cyklů tedy vzniká jen tím, že řešení (1, 0) dává cyklus {0}.
* Mez u ≥ k/2 pro kladné cykly 3n+1 (podle oponenta z paměti Crandall, Eliahou), Lagarias 1990, Věty 3.4 a 3.5.
* Věta Hicks–Mullen–Yucas–Zavislak nad F₂[x], vzorec Behajaina–Paran nad F_q[x].
* Pologrupa Applegate–Lagarias, paradoxní posloupnosti Rozier–Terracol, okenní lemma z preprintu repa.

### Nefunguje (přesné negativní výsledky)

* **Pologrupa** nerozliší znaménko: S₋ = S₊.
* **Monotónní veličiny** (teplo, výška nad rovinou, rohatka, temperování kvinty) daly ve všech zkoušených modelech nejvýš n_min ≤ u/(3δ). Že víc dát nemohou, je heuristika, ne věta.
* **Náhodný model** předpovídá pro 3n+1 spíš víc cyklů než pro 3n−1 (asi 1,80 proti 1,21). Skutečnost (0 proti 1) je s ním slučitelná. V modelu M1 navíc celou asymetrii dělají jen dva malé případy (k = 5 a k = 8), tedy kanál (c).
* **Nearchimédovské obdoby** (F₂[x], F_q[x]) jsou ke znaménku slepé. Jediný krok, který v Z selže (K3), je pro +1 i −1 stejný až na člen log₂(1 + d/(3n)).
* **Komplexní rozšíření:** „přitahuje / odpuzuje“ závisí na zvoleném vzorci.
* **Mřížky, p-adika, S-jednotky, abc:** vidí jen |D|.
* **Součinová relaxace** má řešení i pro 3n+1 ({19, 25, 29, 55, 83}).
* **Přepisování a SAT, useknutý přenos:** rozdíl ±1 mimo skutečné cykly je artefakt kódování nebo zápisu.
* **Christoffelova a φ(C) třída:** vylučuje jen vzory, kde je gcd(S, D) předem omezené. Zbudou tam jen vynucené cykly nebo cykly s malým |D|. Náhodné cykly nevidí.

---

## 9. Tři doporučené další kroky

1. **Formalizovat Důsledek B v Leanu.** (CI pro `hloubka-3/lean` už je: `christoffel-lean.yml`, běh 51963197984 zelený.) Jádro z hloubky 3 už má `gcd_rotate_dvd_E_of_ones` (gcd dělí E* pro libovolné semeno). Chybí převod slov φ(C) na strom z obecného semene (hloubka 3 bere floor definici `cl` z T0028 přímo jako paritní slovo, tedy jen případ, kdy oba bloky jsou jednotlivá písmena), standardní rozklad Christoffelova slova (C₂C₁ se od C₁C₂ liší jen prohozením 01 → 10) a mez pro Λ. Pro kladné cykly 3n+1 (Λ > 0) podle oponenta stačí lemma `lam_big` (Λ²·2^U ≥ 32 pro U ≥ 12) ze souboru `lean/Cycles/TwoRunsLam.lean` na větvi `origin/research/loop`, takže konečná kontrola je jen U ≤ 11. Pozor: `lam_big` importuje Marshallův balíček `collatz` (`Collatz.EffMeasure`, `Collatz.MidRange`) a `MCycles.Gelfond100`. Projekt `hloubka-3/lean` ten balíček záměrně nemá. Formalizace s `lam_big` tedy patří do projektu `lean/` repa, ne do samostatného projektu hloubky 3. Symetrická verze pro obě znaménka by potřebovala mez i pro Λ < 0. Výsledek by nahradil části T0028, T0033 a T0036 o φ(C) s a, b ≥ 2 jednou větou bez hypotéz. Poctivě: je to úklid a zpevnění repa, ne nový pohled. Znaménko nerozliší.
2. **Opravit dřívější zprávy a přenést certifikáty.** Provést opravy ze `stav/README.md` (oddíl 6) ve znění podle `stav/OVERENI.md` (hlavně komplexní rozšíření, šestková soustava, „znaménko jen přes cykly“ u přepisování). Přenést certifikáty a skripty s opravenou cestou ze `stav/prepis_scripts/` do `../prepis/`. V souhrnech kola opravit přehnané formulace (například „pro 3n+1 je jediný kladný cyklus {1, 2}“ bez dovětku „s Christoffelovým paritním slovem“). Ověřit zdroje, které jsou zatím jen „z paměti“ nebo ze souhrnů: verzi Knightova článku v časopise (preprint četla celý jen hloubka-1), vzorec u Lethermana–Schleichera–Wooda, text na rStation, arXiv 2101.04067 (překryv s Větou M), Garner 1981 (Věta 8.2 v M8), Matthews–Leigh 1987 a Nichols (cykly nad F₂[t] pro m = t² + t + 1), Crandall 1978 a Eliahou 1993 (Věta A, u ≥ k/2).
3. **Pro další hledání nového pohledu zavést povinnou trojitou kalibraci a mířit na náhodné cykly.** Každý nový nápad nejdřív otestovat: (a) na bodu (11, 7), kde má 3n−1 cyklus přes 17 a kde metoda musí selhat; (b) na cyklech 3x+5 pod přímkou (23, 187, 347); (c) na virtuálních racionálních cyklech. Kolo 2 ukázalo, že metoda, která vidí jen |D|, jen stranu přímky, nebo jen reálné polohy bodů, nemůže stačit. Hledat tedy jen argumenty, které používají najednou stranu přímky a přesnou dělitelnost D | S(w), a to i v případě gcd(S, D) > 1. Konkrétně je otevřená třída slov X^a·Y z hloubky 2. Očekávání je ale střízlivé: je to v podstatě obecný případ.

---

## Soubory

* Kolo 1: `lit-collatz/`, `lit-obory/`, `lit-analogie/`, `geo/`, `veda/`, `aritm/`, `f2x-dukaz/`, `f2x-lean/`, `stav/`. V každé složce je `README.md` (zpráva) a `OVERENI.md` (posudek).
* Druhé kolo: `hloubka-1/`, `hloubka-2/`, `hloubka-3/` (stejná struktura; Lean projekt v `hloubka-3/lean/`).
* Čistá kontrola důkazu m ≥ 119: `../audit/README.md`, workflow `../../../.github/workflows/t0054-tworise103-leanchecker.yml`.
