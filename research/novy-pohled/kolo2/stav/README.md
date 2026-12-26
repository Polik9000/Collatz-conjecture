# Stav rozdělané práce „nový pohled“ (kontrola, kolo 2)

Datum: 26. 12. 2026. Kontroloval jsem složku `research/novy-pohled/` (rešerše `literatura.md`, `geometrie/`, `prepis/`, `starsi/`). Původní soubory jsem neměnil. Všechno nové je v této složce `kolo2/stav/`.

Štítky: **[spočítáno]** přesná aritmetika, skript je tady; **[dokázáno]** s důkazem v textu; **[hypotéza]**; **[literatura, nečteno]** zdroj jsem nečetl, jen přebírám tvrzení; **[kontrola kódu]** zjištěno čtením skriptu.

## 0. Shrnutí

* **Geometrie funguje.** Všechny čtyři skripty jsem spustil dvakrát. Výstupy se shodují s uloženými výsledky do posledního čísla, liší se jen naměřené časy. Čísla v README sedí. Našel jsem jen drobné nepřesnosti ve formulacích.
* **Přepisovací systém funguje, ale v repu chyběly certifikáty.** Skripty měly napevno cestu `/home/claude/prepis`. Matice (certifikáty) se ukládaly tam, takže v repu nejsou. Opravil jsem cesty v kopiích a pro 3n+1 znovu našel všech **10 z 11** důkazů z tabulky 1. Tentokrát jsou certifikáty uložené. Přidal jsem 4 řádky pro 3n−1 a 8 tvrzení o zbytkových třídách. Všech 22 certifikátů prošlo třemi nezávislými kontrolami a jeden jsem ověřil ručně.
* **V `literatura.md` jsou dvě věcné chyby.** (1) Cykly 3n−1 přes 5 a 17 v komplexním rozšíření nepřitahují, ale odpuzují. (2) Krok 3n+1 ve dvojkové soustavě není buněčný automat, protože přenos může doběhnout libovolně daleko. Další tvrzení jsou přehnaná nebo neúplná. Například pro m = t² + t + 1 nad F₂ neexistuje jen „cyklus délky 8“, ale stovky cyklů.
* **Hodnocení se rozcházejí.** `literatura.md` dává přepisování a SAT slibnost 2, protože „filtr 3n−1 projde“. `prepis/README.md` po pokusu dává 1. Kontrola dává za pravdu `prepis/README.md`: znaménko se v metodě projeví jen tak, že u 3n−1 existují skutečné malé cykly. To je případ (c) z filtru.

---

## 1. Co přesně v repu je

| soubor nebo složka | obsah | hlavní tvrzení | stav po kontrole |
|---|---|---|---|
| `literatura.md` (32 kB) | rešerše 10 oblastí, každá s filtrem 3n−1 a slibností 0 až 3 | filtrem „strukturálně“ projde jen přepisování a SAT (slibnost 2), ostatní 0 až 1 | 2 chyby a 5 přehnaných nebo neúplných míst (oddíl 4) |
| `geometrie/README.md` + 6 skriptů, 3 soubory s výsledky, 5 obrázků | 4 pohledy: A komplexní rozšíření, B šestková soustava a LP potenciál, C 2-adika, D mřížka u přímky log₂3 | skóre 1, 0 až 1, 0, 1; rozdíl ±1 je vidět jen jako „přitahuje/odpuzuje“ (A) a „pod/nad přímkou“ (D) | vše se zopakovalo (oddíl 2); 4 drobnosti |
| `prepis/README.md` + 11 skriptů, 11 logů | vlastní prover (z3 + CaDiCaL) pro systém Yolcu-Aaronson-Heule; tabulka 1 (10 z 11 pro 3n+1); zbytkové třídy mod 4 a mod 8; test 3n−1 | metoda „vidí“ znaménko jen přes existenci malých cyklů 3n−1; verdikt 1/3 | jádro se zopakovalo (oddíl 3); certifikáty v repu chyběly; 4 nepřesnosti |
| `starsi/` (4 soubory) | `jednoducha-pravidla.md` (slova u v u v² …), `protipriklad-profil.md` (jak by musel vypadat protipříklad), dva surveye z 13. 12. o m-cyklech | starší přehledy, nepatří přímo k „novému pohledu“ | zkontrolovány jen odkazy na soubory: několik vede mimo repo |
| `audit/run.txt` | jediný řádek `run=2` | nic | patrně stavový soubor jiného běhu, s obsahem složky nesouvisí |
| `kolo2/*` (kromě `stav/`) | složky dalších agentů tohoto kola | — | nekontroloval jsem (mimo úkol) |

---

## 2. Geometrie: znovu spuštěno

Kopie skriptů jsou v `geometrie_rerun/`. Skripty zapisují do aktuální složky, proto jsem je pouštěl odtud. Druhé spuštění 26. 12. proběhlo v pomocné složce a dalo stejné výstupy.

| skript | čas (1 jádro) | porovnání s uloženým výstupem | co z README tím sedí |
|---|---|---|---|
| `a_complex.py` | 6 s | `a_results_rerun.txt` = `a_results.txt` beze změny | multiplikátory 3/4; 3/2, 9/8, 2187/2048; 60 reálných kritických bodů v (0, 60], z nich 56 → {1, 2} a 2 + 2 → necelý 2-cyklus {1,1925…; 2,1387…} |
| `b_base6.py` | 32 s | `b_rerun.txt` = první část `b_lp_results.txt` (až na časy) | půlení je lokální pravidlo (ověřeno pro sudá n < 200 000); okna délky 1 až 3: porušeno 90/2983 až 2237/2997 nerovnic, tedy 3 až 75 % |
| `b_lp4.py` | 9 s | `b_lp4_rerun.txt` = druhá část `b_lp_results.txt` | okna délky 4: na nových číslech selže 9 až 17,6 % |
| `c_2adic.py` | 2 s | vypíše `symmetry checks OK` (původní výsledkový soubor neexistuje) | T₋₁(x) = −T₊₁(−x) pro \|x\| < 5000 a Φ₋₁(x) = Φ₊₁(−x) mod 2¹³ |
| `d_lattice.py` | 1 s | `d_results_rerun.txt` = `d_results.txt` | do k = 20: u 3n+1 jen cyklus {1, 2}; u 3n−1 tři primitivní cykly (1, 1), (3, 2), (11, 7); řetězový zlomek log₂3 |

Navíc jsem nezávisle přepočítal (`kontrola2.py`, oddíly K5 a K6, logaritmy na 60 cifer):

* Horní mez nejmenšího členu cyklu pro k < 200 je 3342,3 u 3n+1 (při k = 149, u = 94) a 12 690,8 u 3n−1 (při k = 168, u = 106). README píše „asi 3 300“ a „12 700“, to sedí. **[spočítáno]**
* log₂3 = [1; 1, 1, 2, 2, 3, 1, 5, 2, 23, 2, 2, 1, 1, 55, 1, …]. Strany sblížených zlomků (porovnání 2^k s 3^u přesně v celých číslech) se střídají přesně tak, jak píše README. 11/7 není sblížený zlomek, ale mezilehlý zlomek (3+8)/(2+5). README ho jen řadí mezi „dobrá přiblížení“, což je v pořádku. **[spočítáno]**

Matematické vzorce v README jsem přepočítal ručně a jsou správně: f′(n) = 1/2 nebo 3/2; 2^k/3^u = ∏(1 + 1/(3n)) přes liché členy; m ≤ u/(3δ) pro 3n+1 a m ≤ u/(2δ) pro 3n−1 (z ln(1+x) ≤ x a −ln(1−x) ≤ x/(1−x)). **[dokázáno]**

---

## 3. Přepisovací systém a SAT

### 3.1 Opravené cesty

Všechny skripty z `prepis/scripts/` jsou zkopírované do `prepis_scripts/`. Jediná změna: místo `sys.path.insert(0, '/home/claude/prepis')` hledají moduly ve vlastní složce. `table1.py` ukládá JSON také do vlastní složky. Přidal jsem `table1_vyber.py` a `modk_vyber.py` (vybrané řádky, **ukládají celé certifikáty**), `overeni_certifikatu.py`, `vlastni_kontrola.py`, `test_overovace.py` a `beh_kolo2.sh`.

### 3.2 Simulace

* `check_sim.py`: 0 neshod pro 3n+1 i 3n−1. Pro každé n < 10 000 se udělají 3 Collatzovy kroky jednou pevnou strategií. Navíc se na náhodných kontextech kontroluje, že pomocná pravidla nemění hodnotu a dynamická počítají T. **[spočítáno]**
* `check_sim2.py`: 0 neshod pro 3n+1. Pro n < 10 000 náhodné pořadí pravidel vždy skončí v `/.` a počet dynamických kroků je přesně počet kroků T do 1. **[spočítáno]**
* `test_prover.py`: prover dokáže `ab→ba`, `ab→bba`, `abb→bba` a nedokáže `a→aa` (ten neterminuje), přesně jak píše původní README. Systém `aa→bc, bb→ac, cc→ab` nedokáže, README ho nezmiňuje. **[spočítáno]**

### 3.3 Tabulka 1 (systém T bez jednoho pravidla) s uloženými certifikáty

Jedno jádro (`PORTFOLIO=1`), stejné konfigurace jako původní `table1.py`. Pro `t2→2t` arktická konfigurace z `targeted.py`.

| vynechané pravidlo | 3n+1: výsledek, největší matice, čas | 3n−1 |
|---|---|---|
| `f.→.` | dokázáno, 3×3, 17 s | nezkoušeno znovu (původně nedokázáno) |
| `t.→2.` (u 3n−1 `t.→1.`) | dokázáno, 1×1, 0,3 s | dokázáno, 1×1, 0,1 s |
| `f0→0f` | dokázáno, 5×5, 256 s | **neterminuje**: smyčka z 5, 7 kroků |
| `f1→0t` | dokázáno, 2×2, 0,3 s | dokázáno, 1×1, 0,1 s |
| `f2→1f` | dokázáno, 2×2, 1,0 s | **neterminuje**: smyčka z 5 |
| `t0→1t` | dokázáno, 3×3, 39 s | **neterminuje**: smyčka z 5 |
| `t1→2f` | dokázáno, 4×4, 79 s (původně 3×3) | dokázáno, 3×3, 8,6 s |
| `t2→2t` | dokázáno, arktické 2×2 + přirozené 3×3, 2,8 s | **neterminuje**: smyčka z 5 |
| `/0→/t` | dokázáno, 3×3, 11 s | dokázáno, 3×3, 11 s |
| `/1→/ff` | dokázáno, 4×4, 74 s | **neterminuje**: smyčka z 5 |
| `/2→/ft` | nezkoušeno (původně nedokázáno ani za 372 s) | nezkoušeno |

Smyčky pro 3n−1 našel `loops_minus.py`. Smyčka s →⁺ u s v je důkaz, že systém neterminuje. Pro 3n+1 žádná smyčka nalezena nebyla. Všechno souhlasí s původním README. **[spočítáno]**

### 3.4 Zbytkové třídy s uloženými certifikáty

„Zkrácená verze“ (`full`): všechny třídy přes T. „Verze z článku“ (`paper`): sudé třídy dělené mod 2^k a lichá čísla přes 3n±1 bez dělení.

| tvrzení: nekonečná dráha se nevyhne třídě … | 3n+1 | 3n−1 |
|---|---|---|
| zkrácená, 1 mod 4 | dokázáno (9 s) | dokázáno (3 s) |
| zkrácená, 2 mod 4 | dokázáno (47 s) | dokázáno (105 s) |
| zkrácená, 3 mod 4 | dokázáno (3 s) | nezkoušeno |
| zkrácená, 0 mod 4 | nezkoušeno | **nepravda**: smyčka z 5 (5 kroků) |
| zkrácená, 6 mod 8 | nezkoušeno | **nepravda**: smyčka z 17 (31 kroků) |
| článek, 3 mod 4 | dokázáno (3 s) | dokázáno (119 s) |
| článek, 6 mod 8 | dokázáno (25 s) | nezkoušeno (původně 19 min bez výsledku) |

Proč smyčka u třídy 6 mod 8 jen ve zkrácené verzi (`kontrola2.py`, K4): cyklus přes 17 navštíví v T-verzi zbytky {0, 1, 2, 3, 4, 5, 7} mod 8, tedy se šestce vyhne. Ve verzi z článku projde i číslem 110 = 3·37 − 1 ≡ 6 (mod 8). Cyklus přes 5 projde číslem 14 ≡ 6. Původní věta „žádný známý cyklus 3n−1 se třídě 6 v této verzi nevyhýbá“ tedy platí pro verzi z článku. **[spočítáno]**

### 3.5 Jsou certifikáty správné?

Certifikát je seznam „kol“. V každém kole dostane každé písmeno matici. Slovo dostane součin matic písmen. Žádné zbývající pravidlo nesmí míru zvětšit. Pravidla označená jako odstraněná ji musí ostře zmenšit. Na konci nesmí zbýt žádné pravidlo.

Tři kontroly:

1. `matrix_prover.verify_nat_log` a `verify_arc_log` (původní kód): všech 22 OK.
2. `overeni_certifikatu.py` (předchozí pokus o tento úkol): skládá afinní zobrazení přímo a navíc testuje míru na 300 náhodných kontextech. Všech 22 platných.
3. `vlastni_kontrola.py` (napsaný teď, jiný kód): rozšířené matice (D+1)×(D+1), jiný parser, arktická −∞ jako `float('-inf')`. Všech 22 platných.

Test, že kontrola umí certifikát i odmítnout: 1320 náhodně pokažených certifikátů (změna jednoho čísla, vynechané kolo, otočené pravidlo). Kontroly 2 a 3 odmítly stejných 1134 a ve **všech 1320 případech** se shodly. Přijaté zbytky jsou změny čísla, po kterých nerovnosti stále platí. `test_overovace.py` (kontrola 2 včetně empirického testu, jiný generátor poruch) odmítl 799 z 880 pokažených certifikátů. Cílené pokažení (`[0] = M [[1]] v [0]`) se odhalí. `kontrola2.py` (K8) navíc ověřuje, že systém v každém certifikátu je přesně ten, který udává jeho název. **[spočítáno]**

Proč je kritérium správné **[dokázáno, standardní]**. U přirozených matic má každé písmeno zobrazení x ↦ M x + v s nezápornými prvky a M[0][0] ≥ 1. Pak x > y (první složka ostře větší, ostatní ≥) implikuje [a]x > [a]y. Stačí, aby to platilo v první složce: (M(x − y))₀ ≥ M₀₀(x₀ − y₀) > 0. Pravidlo l → r s M_l ≥ M_r, v_l ≥ v_r a v_l[0] > v_r[0] tedy zmenší první složku míry v libovolném kontextu. První složka je přirozené číslo, takže nemůže klesat donekonečna. U arktických matic (max, +) s konečným prvkem [a]₁₁ ≥ 0 se vztahy ≥ a ≫ zachovávají při násobení zleva i zprava a [w]₁₁ je přirozené číslo.

### 3.6 Ruční kontrola jednoho certifikátu (3n+1, systém T bez `t.→2.`)

Všechny matice jsou 1×1, takže každé písmeno je funkce x ↦ a·x + b. Slovo a₁a₂ znamená [a₁]([a₂](x)).

* **Kolo 1:** `.`, `0`, `1`, `2` mají x ↦ x + 1, ostatní písmena x ↦ x. Míra je počet trojkových číslic plus počet teček. Pravidla `/0→/t`, `/1→/ff`, `/2→/ft` ji zmenší z 1 na 0. Ostatní pravidla ji zachovají: každé má vlevo i vpravo stejně „trojkových“ písmen (u `f.→.` tečku). Odstraněno: tři pravidla s `/`.
* **Kolo 2:** všechna písmena x ↦ x + 1, míra je délka slova. `f.→.` ji zmenší ze 2 na 1, ostatní pravidla délku zachovají. Odstraněno: `f.→.`.
* **Kolo 3:** [0] = x+1, [1] = x+2, [2] = x+1, [f] = 2x, [t] = 2x+1. Spočteno:
  [f0] = 2x+2 > [0f] = 2x+1; [f1] = 2x+4 > [0t] = 2x+2; [t1] = 2x+5 > [2f] = 2x+1; [t2] = 2x+3 > [2t] = 2x+2;
  [f2] = 2x+2 = [1f] = 2x+2; [t0] = 2x+3 = [1t] = 2x+3.
  Odstraněna jsou čtyři pravidla s ostrou nerovností.
* **Kolo 4:** [0] = x+1, [1] = x, [2] = x+1, [f] = [t] = x. [f2] = x+1 > [1f] = x; [t0] = x+1 > [1t] = x. Odstraněno vše zbylé.

Ve všech kolech je koeficient u x aspoň 1, takže funkce jsou monotónní. Certifikát je správný. Je to ale lehký případ: bez dynamického pravidla `t.→2.` systém jen půlí a přesouvá číslice. **[dokázáno]**

---

## 4. Nalezené chyby, nesrovnalosti a chybějící soubory

### Věcně chybná tvrzení

1. **`literatura.md`, oddíl 1:** „Stejná konstrukce s −1 … dá celou funkci, ve které cykly přes 5 a 17 mají vlastní přitahující pánve.“ To je **chyba**. Multiplikátor cyklu rozšíření je 3^u/2^k. Pro cyklus přes 5 je to 9/8 > 1 a pro cyklus přes 17 je to 2187/2048 > 1. Oba cykly **odpuzují**, leží v Juliově množině a žádnou pánev nemají. Totéž správně píše `geometrie/README.md` (pohled A). Obecně z 2^k/3^u = ∏(1 − 1/(3n)) < 1 plyne, že každý kladný cyklus 3n−1 odpuzuje. **[spočítáno + dokázáno]** (`kontrola2.py`, K3; `geometrie/a_complex.py` numericky).
2. **`literatura.md`, oddíl 2:** „nová číslice závisí jen na pár sousedech, protože 3n+1 = n + 2n + 1 a přenos je nejvýš 1 nebo 2“ (ve dvojkové soustavě). Přenos je sice nejvýš 1, ale **může doběhnout libovolně daleko**. Příklad: n = (4^L − 1)/3 = 0101…01₂ a n − 1 se liší jen v nejnižším bitu. Přitom 3n+1 = 4^L a 3(n−1)+1 = 4^L − 2 se liší ve 2L bitech (spočítáno pro L = 5, 10, 20). Ve dvojkové soustavě to tedy buněčný automat není, proto se tomu říká „kvazi-buněčný automat“. Lokální je zápis v šestkové soustavě (ověřeno: změna číslice o 3 řády dál nezmění danou číslici T(n)). **[spočítáno]** (K2).

### Přehnaná nebo neúplná tvrzení

3. **`literatura.md`, oddíl 3 a tabulka 10:** přepisování a SAT „projde filtrem … jako jediný přístup přirozeně“, slibnost 2. Tvrzení je pravdivé, ale **triviálně**: projde jím každý správný důkaz čehokoli. Pokus v `prepis/` ukázal, že se znaménko projeví jen u podsystémů, kde má 3n−1 skutečný malý cyklus (5 → 7 → 10, případně přes 17). To je případ (c) z filtru. Je to tedy rozpor s `prepis/README.md` (slibnost 1). Za správné považuji hodnocení 1.
4. **`literatura.md`, oddíl 9:** „Pro m = t² + t + 1 existuje cyklus délky 8.“ To je pravda (ověřeno i přes sympy), ale **hodně neúplné**. Je tu i cyklus délky 4 přes 1 (1 → t+1 → t² → t → 1). Z polynomů stupně ≤ 12 vychází **354 různých cyklů** s délkami 4, 8, 16, 32 (189×), 64 (98×), 96, 128, … až 4096. Pět drah se do 2·10⁴ kroků neuzavřelo. **[spočítáno]** (`kontrola_literatury.py`, K7b).
5. **`literatura.md`, oddíl 9:** „Pro deg m > 3 existují trajektorie s nekonečnou dobou zastavení.“ Náhodný stupeň má drift (deg m − 2)/2, ten je kladný už pro deg m = 3. Z 200 náhodných f stupně 20 má po 2000 krocích stupeň > 200 celkem 196 (m = t³+t+1) a 199 (m = t³+t²+1). Hranice by tedy spíš měla být deg m ≥ 3. Možná jde o překlep. **[hypotéza na základě výpočtu; zdroj nečten]**
6. **`literatura.md`, oddíl 6:** „Tao … platí i pro 3n−1 (tam orbity skončí v jednom ze tří cyklů).“ To, že všechny dráhy 3n−1 skončí v jednom ze tří cyklů, je **hypotéza**, ne věta. Spočítáno jen pro n ≤ 10⁶: každá dráha klesne pod svůj start nebo se do něj vrátí, takže skončí v cyklu s minimem 1, 5 nebo 17.
7. **`literatura.md`, oddíl 1:** „celá čísla leží ve Fatouově množině“. Pro záporná celá čísla to platit nemůže: cykly −1, −5, −17 u 3n+1 mají multiplikátory 3/2, 9/8, 2187/2048 > 1, takže leží v Juliově množině. Zdroj nejspíš mluví o kladných celých číslech. **[spočítáno; zdroj nečten]**
8. **`prepis/README.md`:** „Každý nalezený důkaz je ověřitelný certifikát“. V repu ale **žádné certifikáty nejsou**. `table1.py` je ukládal do `/home/claude/prepis/table1_nat.json` a logy obsahují jen počty kol. Opraveno: certifikáty jsou teď v `prepis_scripts/certifikaty_*.json` (22 kusů).
9. **`prepis/README.md`:** „Nalezeno 0 neshod. Totéž platí pro 3n-1.“ Náhodnou strategii a doběh do `/.` testuje `check_sim2.py` jen pro 3n+1. U 3n−1 se ověřuje jen správnost jednotlivých kroků (`check_sim.py`). Doběh do `/.` tam ani platit nemůže, protože 3n−1 má cykly. **[kontrola kódu]**
10. **`prepis/logs/`:** dva běhy končí pádem kontroly a README to nezmiňuje. `mod4.log` končí `AssertionError ('/0','/t')` u třídy 3 mod 4. `mod8_plus.log` končí `KeyError '/'` u třídy 6 mod 8. Oba případy byly znovu spuštěny (`mod4b.log`, `mod8b.log`) a já je zopakoval s uloženým certifikátem. Pravděpodobná příčina: starší `verify_nat_log` nevyřazoval pravidla odstraněná v arktických kolech. Dnešní kód to dělá. **[hypotéza]** Na závěry to vliv nemá.

### Drobnosti

11. `prepis/README.md`, oddíl 3: „cyklus délky 17 začínající 17“. Správně je délka **11** (zkrácené T), v nezkrácené verzi 3n−1, n/2 délka 18. **[spočítáno]**
12. `geometrie/README.md`, B: „nová číslice = (3·soused vpravo mod 6) + ⌊3·číslice/6⌋“. V kódu je nová_i = (3·d_{i+1} mod 6) + ⌊3·d_i/6⌋ a d_{i+1} je vyšší řád, tedy soused **vlevo** v obvyklém zápisu. **[kontrola kódu]**
13. `geometrie/README.md`, B: „Pro okna délky 4 se úloha … vyřešit dá … u obou verzí stejně.“ Pro k = 3 má 3n+1 ještě 6 porušených nerovnic, 3n−1 (bez bodů cyklů) 0. Pro k = 10 obě 0. Na verdikt to vliv nemá.
14. `geometrie/README.md`, A: „v okolí každého přitahujícího cyklu musí ležet kritický bod“. Přesně: bezprostřední pánev přitahujícího cyklu obsahuje **singulární hodnotu** (kritickou nebo asymptotickou hodnotu). **[literatura, nečteno; standardní věta]**
15. `geometrie/README.md` (D, obrázek) uvádí ověření 3n+1 do 2^68, `starsi/protipriklad-profil.md` do 2^71 (Bařina 2025). Obě čísla jsou z literatury. Doporučuji sjednotit na novější.
16. `starsi/jednoducha-pravidla.md` odkazuje na `LITERATURE.md`, `PADE-PROOF.md`, `code/check_reduction.py`, `code/indep_pade_linalg.py` a `reports/protipriklad-profil.md`. Nic z toho ve složce není. První čtyři soubory jsou ve složce PR 65 (`research/divergence-simple-rules/`), poslední je `starsi/protipriklad-profil.md`. Surveye ze 13. 12. odkazují na skripty ze scratchpadu, což samy přiznávají.
17. Ve všech skriptech `prepis/scripts/` je napevno cesta `/home/claude/prepis`. README to říká, v kopiích je to opravené.
18. Vlastní chyba předchozího pokusu: `kontrola_literatury.py` počítal cykly pro t² + t + 1 do stupně 16 s limitem 10⁵ kroků. Běželo to přes 15 minut a vypisovalo stovky dlouhých cyklů. Zmenšil jsem to na stupeň ≤ 12.

---

## 5. Kontrola tvrzení z `literatura.md` výpočtem

Skripty `kontrola_literatury.py` a `kontrola2.py`, výstupy `*_out.txt`.

| tvrzení | výsledek |
|---|---|
| 3n−1: cykly {1}, {5, 7, 10} a přes 17 (17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34) | **sedí.** Pro minimum ≤ 10⁶ jsou to přesně tyto 3 cykly, (k, u) = (1, 1), (3, 2), (11, 7). |
| 3n+1: jen {1, 2} | sedí pro minimum ≤ 10⁶ (kontrola správnosti programu) |
| 3n+5: cykly přes 1, 5, 19, 23, 187, 347 | **sedí.** Pro minimum ≤ 10⁶ přesně těchto 6 cyklů, (k, u) = (3, 1), (2, 1), (5, 3), (5, 3), (27, 17), (27, 17). Všech 6 má multiplikátor < 1. Starty 3, 7, 11, 123, 171, 259 skončí v cyklu, jehož členy jsou všechny větší než start. |
| f(z) = z + 1/4 − (2z+1)/4·cos(πz) dává z/2 a (3z+1)/2 | sedí (algebra; je to tatáž funkce jako v `geometrie/`, A) |
| cykly 3n−1 přes 5 a 17 mají přitahující pánve | **chyba**, odpuzují (oddíl 4, bod 1) |
| ve dvojkové soustavě lokální pravidlo | **chyba**, přenos nelokální (oddíl 4, bod 2) |
| F₂[t], m = t + 1: každý polynom dojde do 1 | sedí pro všechny f stupně ≤ 18 (jediný cyklus {1}); deg T(f) = deg f − [f sudé] pro stupeň < 14 |
| deg T^N(f) = deg f − N + deg(m)·u | sedí (náhodné testy pro deg m = 1, 2, 3, 4) |
| první n parit je bijekce | sedí pro m = t+1, t²+t+1, t³+t+1, n = 12 (4096 z 4096) |
| m = t² + t + 1 má cyklus délky 8 | sedí (t²+1 → t³+t²+1 → t⁴+1 → …, ověřeno i v sympy), ale **neúplné**: 354 cyklů |
| deg m > 3: nekonečná doba zastavení | už deg m = 3 roste (oddíl 4, bod 5) |
| 5n+1 má dráhy, které asi utíkají | podporuje to: dráha 7 má po 50 000 krocích 7538 bitů (drift (log₂5 − 2)/2 ≈ 0,161 bitu na krok). Jen heuristika. |

---

## 6. Co opravit (doporučení pro hlavního agenta)

1. `literatura.md`, oddíl 1: „přitahující pánve“ změnit na „odpuzující cykly (multiplikátor 9/8, 2187/2048)“. U Fatouovy množiny doplnit „kladná celá čísla“ (ověřit ve zdroji).
2. `literatura.md`, oddíl 2: opravit lokalitu ve dvojkové soustavě (přenos ≤ 1, ale nelokální; lokální je až šestková soustava).
3. `literatura.md`, oddíly 3 a 10: u přepisování napsat „filtr projde jen triviálně, rozdíl dávají malé cykly 3n−1 (typ c)“ a slibnost sjednotit s `prepis/` na 1.
4. `literatura.md`, oddíl 9: doplnit cyklus délky 4 přes 1 a „mnoho dalších cyklů“. Hranici deg m > 3 ověřit ve zdroji.
5. `literatura.md`, oddíl 6: „skončí v jednom ze tří cyklů“ označit jako hypotézu.
6. `prepis/README.md`: opravit „délky 17“ na 11, zpřesnit „Totéž platí pro 3n-1“, zmínit pády v `mod4.log` a `mod8_plus.log` a odkázat na certifikáty v `kolo2/stav/prepis_scripts/`. Skripty s opravenou cestou případně převzít odsud.
7. `geometrie/README.md`: „soused vpravo“ změnit na „soused vlevo (vyšší řád)“, zpřesnit větu o oknech délky 4 a větu o kritickém bodu. Mez 2^68 sjednotit s 2^71.
8. `starsi/jednoducha-pravidla.md`: opravit odkazy na soubory PR 65.
9. Nedokončené: `/2→/ft` (3n+1) a `f.→.`, `/2→/ft` (3n−1) jsem znovu nezkoušel. Článek uvádí pro `/2→/ft` matice 4×4 za 7,5 s **[literatura, nečteno]**, náš prover to za 372 s nenašel.

---

## 7. Tabulka „nápadů“ (co bylo zkontrolováno)

| název | kde vstupuje +1 | filtr 3n−1 | stav | skóre |
|---|---|---|---|---|
| A. Komplexní rozšíření f(z) | znaménko 2^k − 3^u určí multiplikátor 3^u/2^k < 1 (přitahuje) nebo > 1 (odpuzuje) | částečně: rozdíl je, ale nic nevylučuje | spočítáno (2× zopakováno); známé (Chamberland 1996) | 1 |
| B. Šestková soustava a lokální LP potenciál | nikde, okna vidí jen pár číslic | neprojde (stejné pro obě znaménka) | spočítáno (zopakováno) | 0 |
| C. 2-adická konjugace | nikde, x ↦ −x převádí jedno na druhé | neprojde | dokázáno (symetrie) + spočítáno | 0 |
| D. Mřížka (k, u) u přímky log₂3 | strana přímky = znaménko 2^k − 3^u | částečně, typ (c): dává jen meze délky cyklu | spočítáno (meze 3342 / 12 691 přepočteny); známé (Eliahou, Simons-de Weger) | 1 |
| Přepisování a SAT (Yolcu-Aaronson-Heule) | dynamické pravidlo `t.→2.` místo `t.→1.` | projde jen triviálně; rozdíl je vidět jen přes malé cykly 3n−1 (typ c) | spočítáno: 22 certifikátů, 3 nezávislé kontroly, 1 ručně | 1 |
| F₂[t], m = t² + t + 1 jako laboratoř | v charakteristice 2 je −1 = +1 | neprojde | spočítáno: kritický případ (drift 0) má stovky cyklů | 1 |
| Kontrola stavu celkově | — | — | kontrola stavu: 2 věcné chyby, 8 přehnaných nebo neúplných tvrzení, 8 drobností; chybějící certifikáty doplněny | 0 |

---

## 8. Soubory v této složce a jak je spustit

* `README.md`: tato zpráva.
* `kontrola_literatury.py` → `kontrola_literatury_out.txt` (asi 2,5 min): cykly 3n±1 a 3n+5, multiplikátory, F₂[t].
* `kontrola2.py` → `kontrola2_out.txt` (asi 40 s): K1 starty u 3n+5, K2 dvojková nelokalita, K3 multiplikátory a Fatou/Julia, K4 zbytkové třídy cyklů 3n−1, K5 meze z pohledu D, K6 řetězový zlomek, K7 a K7b F₂[t] (sympy), K8 shoda systémů v certifikátech, K9 bonus 5n+1.
* `geometrie_rerun/`: kopie skriptů z `geometrie/` a výstupy `*_rerun.txt`, `b_time.txt`. Pouštět z této složky, obrázky se zapisují do aktuální složky. `b_plot.py` čte `b_lp_results.txt`, který tu je pod jménem `b_rerun.txt` (a `b_lp4_rerun.txt`). Obrázky tu nejsou uložené znovu, byly by to jen duplikáty originálů.
* `prepis_scripts/`: skripty s opravenou cestou (`systems.py`, `matrix_prover.py`, `dp_prover.py`, `loopfinder.py`, `check_sim.py`, `check_sim2.py`, `loops_minus.py`, `table1.py`, `targeted.py`, `modk.py`, `test_prover.py`). Nové: `table1_vyber.py` (proměnná `CFG=arc` pro arktickou konfiguraci), `modk_vyber.py`, `beh_kolo2.sh`, `overeni_certifikatu.py`, `vlastni_kontrola.py`, `test_overovace.py`. Certifikáty: `certifikaty_plus.json` (10), `certifikaty_minus.json` (4), `certifikaty_modk.json` (8). Výstupy: `*_out.txt`.
* Příklad: `cd prepis_scripts && PORTFOLIO=1 nice python3 table1_vyber.py +1 "t.->2."`, potom `python3 vlastni_kontrola.py`.
