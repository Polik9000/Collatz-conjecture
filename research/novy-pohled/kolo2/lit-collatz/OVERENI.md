# Oponentura zprávy lit-collatz (kolo 2, směr 1)

Datum: 26. 12. 2026. Píšu jen sem a do souboru `nezavisla_kontrola_overeni.py`. Původní README jsem neměnil.

## Stručně

- **Výpočty sedí.** Pustil jsem znovu všech 7 skriptů. Všechny výstupy jsou **shodné** s uloženými `*_results.txt`, do posledního znaku.
- **Hlavní výsledek S₋ = S₊ je správný.** Důkaz jsem porovnal s plným textem Applegate–Lagarias (AL) a nezávisle přepočítal. Mezeru jsem nenašel. Část důkazu (analog Lemmatu 2.1) navíc plyne **přímo z tabulky AL** zrcadlením x ↦ −x. Je to tedy ještě snazší cvičení, než zpráva říká. Slovo „nový“ v Shrnutí (bod 1) je ale v rozporu s pravidlem „nenašel jsem ≠ nové“.
- **Jediné tvrzení „projde filtrem“ (Terras, Rozier–Terracol) je pravdivé, ale triviální.** Netriviální cyklus je sám paradoxní posloupností, jak píší sami autoři. Znaménko +1 tu vstupuje jen přes známý fakt 5 (kladné cykly mají 3^u < 2^k). Projekt to už má (T0050, T0052).
- **Třídění „tři místa, kde vstupuje znaménko“ je přehnané.** Pro cykly jsou body (a) „znaménko zbytku E“ a (b) „strana přímky log₂3“ totéž: z n = E/(1 − C) a n > 0, E > 0 plyne C < 1. Bod (a) přidává něco jen pro divergenci.
- **Opravená skóre:** žádný nápad nemá víc než 1. Dvěma nápadům jsem skóre snížil z 1 na 0.

## Co jsem dělal

1. Zkopíroval jsem skripty do pomocné složky a pustil je přes `nice` (každý pod 2 minuty). Porovnal jsem výstupy příkazem `diff`.
2. Napsal jsem nezávislou kontrolu `nezavisla_kontrola_overeni.py` (výstup `nezavisla_kontrola_overeni_results.txt`). Nepoužívá kód původních skriptů, čte jen jejich textové výstupy.
3. Pro kontrolu citací jsem stáhl a četl tři primární zdroje: AL, *The 3x+1 semigroup*, arXiv math/0411140v2 (**celý text**); Rozier–Terracol, arXiv 2502.00948v5 (**oddíly 1–3, Věty 1.3 a 5.3, Poznámka 5.7**); Lagarias 1990, Acta Arith. 56 (**sken, strany 44–45**). Webové vyhledávání jsem nepoužil. Kontrolu původnosti (vyžadovanou pro skóre ≥ 2) jsem nedělal, protože žádný nápad skóre 2 nemá.

## Přepočet skriptů

| skript | doba | výsledek |
|---|---|---|
| `semigroup_certificates.py` | 44 s | shodný výstup |
| `semigroup_descent.py` | 0,5 s | shodný výstup |
| `semigroup_base.py` | 0,4 s | shodný výstup |
| `mcycles.py` | 64 s | shodný výstup |
| `forced_cycles.py` | 40 s | shodný výstup |
| `paradoxical.py` | 1,5 s | shodný výstup (593 posloupností, 550 startů; pro 3n−1 nula) |
| `convergents.py` | 0,2 s | shodný výstup |

Chybu ve skriptech jsem nenašel, proto žádný opravený skript `*_overeni.py` nepíšu. (Soubor `nezavisla_kontrola_overeni.py` není oprava, je to nezávislá kontrola.)

## Nezávislá kontrola (spočítáno, `nezavisla_kontrola_overeni.py`)

- **A. Certifikáty.** Všech 81 součinů (d = +1, −1, +5) jsem přepočítal zlomky. Kontroloval jsem i to, že jmenovatel každého generátoru je opravdu T_d(n). Chyb: 0. Korekce je vždy kladná mocnina 2, takže stačí generátor 2.
- **B. Analog Lemmatu 2.1 pro d = −1, symbolicky.** Skript autora jen vzorkuje 200 čísel z každé třídy. Já jsem pro každou z 28 tříd spočítal afinní zobrazení y = (A·x + B)/2^t. Ověřil jsem, že parita v každém kroku závisí jen na třídě, že B ≤ 0 a že A/2^t ≤ 127/129. Třídy tvoří prefixový kód, který pokryje vše kromě 1 (mod 4096). Nejhorší koeficient je 243/256 ≈ 0,949. To je důkaz, ne jen test.
- **C. Zrcadlení.** Vzal jsem tabulku pro d = +1 (multiplikátory AL: 5, 7, 11, 13, 23, 29, 43) a třídy s převedl na −s (mod 2^k). Stejné cesty fungují pro d = −1. Důvod: T₋₁(x) = −T₊₁(−x) a násobení se znaménkem komutuje, takže pro x ≡ −s je y = c(s)·x − d(s) ≤ c(s)·x, kde d(s) ≥ 0 je zbytek z AL. **Analog Lemmatu 2.1 tedy plyne z tabulky AL bez nového hledání,** s poměrem rovným největšímu asymptotickému koeficientu (243/256).
- **D. Analog Lemmatu 2.2.** Identitu T₋^j(m·x) = x + (x−1)/2^j pro m = (2^j+1)/3, j ≡ 1 (mod 6), j ≤ k a x ≡ 1 (mod 2^k) jsem ověřil na 2000 náhodných případech. Na papíře ji také ověřuji: (3mx − 1)/2 = (2^j·x + x − 1)/2 a 2^j dělí x − 1.
- **E. Báze Lemmatu 3.2 pro d = −1.** Všech 73 prvočísel 13 ≤ q < 400 znovu, nezávisle. Chyby: žádné. Největší potřebné n je 277.
- **F. Polovina bez cyklů.** Zpráva píše, že 1/2 ∈ S₋ „dodá až cyklus 5“ a že netriviální cyklus pologrupě „pomáhá“. To je jen jedna z možností. Našel jsem rozklad bez jediného generátoru z cyklů 5 a 17: (13/19)(19/28)(23/34)(77/115)(145/217)(455/682)(16337/24505) = 1/16. Krát 2³ dává 1/2.
- **G. Cykly a koeficient C.** Cykly 3x+5 (19, 23, 187, 347) mají C = 3^q/2^j < 1, cykly 3n−1 (5, 17) mají C > 1. To je fakt 5.

## Verdikty po nápadech

### 1. Farkasova pologrupa pro 3n−1: S₋ = S₊ — **potvrzeno**, skóre 0

Co sedí:
- Struktura důkazu přesně odpovídá oddílu 4 v AL: tři indukční hypotézy (1)–(3), báze k = 12 a k = 16, Lemma 3.2 pro j ≥ 16. Všechny kroky jsem prošel s d = −1.
- Lemma 3.2: místo nq ≡ −1 (mod 9) se vezme nq ≡ 1 (mod 9). Pak 2l + 1 = (2nq + 1)/3 není dělitelné 3. Zbytek r = (2aq+1)/3 ≡ 1 (mod 6) je invertibilní mod 6q. Argument AL („Σ_q a r·Σ_q⁻¹ se musí protnout“) na hodnotě r nezávisí. Odhad n < 54q je stejný.
- Multiplikátor m = (2^j+1)/3 s j ≡ 1 (mod 6) splňuje m ≡ 1 (mod 3), takže ho kryje hypotéza (3).
- Báze: každé n ≤ 10⁵ dojde do cyklu 1, 5 nebo 17. Čísla 5 a 17 mají certifikát, takže celé cykly leží v S₋.

Nepřesnosti (nemění výsledek):
- Shrnutí bod 1 říká „To je nový přesný výsledek“. Oddíl 1 přitom správně říká „verzi pro 3n−1 jsem nenašel, to neznamená, že je nová“. Podle pravidel má být „nenalezeno v literatuře“, ne „nové“. AL sami v závěru píší, že metoda se má přenést na podobné pologrupy. Po bodu C je navíc část důkazu doslova zrcadlem tabulky AL.
- „Zreprodukoval jsem tabulku AL“: skript zreprodukoval **závěr** (zbude jen 4095 mod 4096), ne tabulku. Má jiný prefixový kód (33 tříd, AL má 28).
- Analog Lemmatu 2.3 v bodě 4 neuvádí rozsah j. Potřeba je k − 10 ≤ j ≤ k − 5 (volba AL), aby m ≤ (2^{k+1} − 1)/189 a hypotéza (3) pro k + 1 multiplikátor pokryla. Volba AL funguje beze změny. Je to mezera ve výkladu, ne v matematice.
- Věta „netriviální cyklus 3n−1 pologrupě pomáhá“ je přehnaná, viz bod F.
- Formulace „vždy pevný bod zrcadlového zobrazení“ (souhrn JSON) je nepřesná. U 3n−1 je neodstranitelná třída +1 okolím **vlastního** odpuzujícího pevného bodu 1 zobrazení 3n−1. V 2-adických číslech je to u obou map tentýž bod (−1 v souřadnicích 3n+1), jednou se k němu blížíme z kladných, podruhé ze záporných čísel. To dobře vysvětluje, proč vyšlo S₋ = S₊.

Filtr: neprojde (pologrupa znaménko nevidí). Skóre 0 souhlasí. Důkaz je počítačově asistovaný. Já jsem ho zkontroloval proti textu AL a nezávisle přepočítal tabulky. Formálně (Lean) ověřený není.

### 2. Překážka AL = 2-adické okolí odpuzujícího pevného bodu — **oslabeno**, skóre 1 → **0**

- Citace sedí: AL s. 4–5 opravdu ukazují, že třídu −1 (mod 2^j) nelze odstranit, protože iterace −1 s multiplikátory zůstávají ≤ −1. Vzorce Andrei–Kudlek–Niculescu (2^m k − 1 ↦ 3^m k − 1, 2^{3m} k − 5 ↦ 3^{2m} k − 5, 2^{11m} k − 17 ↦ 3^{7m} k − 17) jsem přepočítal na papíře, platí.
- **Ale filtr „částečně“ je špatně.** Překážka je pro 3n+1 a 3n−1 zrcadlově **stejná**: je to tentýž 2-adický bod. Proto obě pologrupy vyšly stejné. Rozdíl mezi znaménky tu není. Zrcadlové vzorce platí i pro kladné cykly 3n−1 (2^m k + 1 ↦ 3^m k + 1 atd.).
- Jediná asymetrie je, které cykly leží na kladné straně. To je fakt 5. Filtr: neprojde. Skóre 0 (jen přeformulování faktu 5 a poznámky AL).

### 3. Terrasova CST a paradoxní posloupnosti Rozier–Terracol — **oslabeno**, skóre 1 (beze změny)

Co sedí (ověřeno v textu arXiv 2502.00948v5):
- Definice 1.1 odpovídá skriptu. Věta 1.3: přesně 593 paradoxních posloupností se startem ≤ 4614, jinak start > 2,8·10¹⁹. 550 startovních čísel. Důsledek 3.3: konečně mnoho paradoxů ⇒ Collatz. Verze 5 je z 17. 5. 2026, sekce math.GM.
- Ve Větě 3.2 se opravdu používá E_j(n) ≥ (3^a − 2^a)/2^j (jejich Věta 2.4). To platí jen pro d > 0.
- Přepočet: 593 a 550 pro d = +1, 0 pro d = −1. Pro d = −1 je nula dokázaná (E ≤ 0 a C < 1 dává T^j(n) < n), výpočet je jen ilustrace.
- Bonus 5x+1: zpráva píše „podle mého čtení (neověřeno)“. Rozier–Terracol to v Poznámce 5.7 podporují: u 5x+1 našli 48 438 startů acyklických paradoxů pod 10⁷ a cykly dávají nekonečně mnoho dalších.

Co je potřeba oslabit:
- **„Filtr: projde“ je pravda, ale triviálně.** Každý netriviální cyklus 3n+1 s minimem n₀ je paradoxní posloupnost, a to při každém opakování, protože kladný cyklus má C = 3^u/2^k < 1. Autoři sami píší, že cyklus je „obviously“ paradoxní (s. 2 a 8). Znaménko tu tedy vstupuje jen přes fakt 5. Projekt to už má (SUMMARY: T0050, T0052, „minimum každého netriviálního cyklu je výjimka“). Pro cykly to není nové místo, kde vstupuje +1.
- Netriviální použití znaménka je jen v divergenční části (dolní mez E_j). Ta ale jen převádí Collatze na silnější domněnku (konečnost paradoxů), která je otevřená.
- Drobnost: Věta 3.2 nepředpokládá „divergentní orbitu“, ale nekonečný stopping time. To zahrnuje i minimum cyklu.

Skóre 1 nechávám (skutečný rozdíl, známý). Jako cesta k důkazu to nic nového nepřináší.

### 4. Lagarias 1990, Věty 3.4 a 3.5 — **potvrzeno**, skóre 1

- Sken s. 44–45 souhlasí: Věta 3.4 (kladné n₀ v cyklech nekonečně mnoha T_k), Věta 3.5 (záporné n₀ jen pro k ≤ |n₀|), a věta o „exceptional“ cyklech −1, −5, −17 je tam doslova.
- Důkaz Věty 3.5 ve zprávě je správný (N(v) ≥ 3^u − 2^u ≥ |D|).
- Nepřesnost: náčrt důkazu Věty 3.4 („čitatel se nezmění, jmenovatel roste“) nestačí. Lagarias potřebuje, aby gcd(N(v), 2^{n+m} − 3^u) bylo stejné jako pro m = 0. To nastane pro m ≡ 0 (mod ord_{N(v)}(2)), tedy pro nekonečně mnoho m.
- Filtr „částečně“ (pro k = 1 je podmínka prázdná) je férový popis. Mechanismus je strana přímky (fakt 2, 5).

### 5. Vynucené a náhodné cykly, Gersonides — **oslabeno**, skóre 1 → **0**

- Tabulka sedí (přepočteno): +1 má 1 vynucený cyklus; −1 má 2 vynucené a 1 náhodný (17, D = −139); +5 má 4 a 2; +13 má 9 a 1. Hodnoty D = 2^27 − 3^17 = 5 077 565 a 2^24 − 3^15 = 2 428 309 jsem ověřil. Gersonidovo tvrzení (|2^n − 3^u| = 1 jen pro (1,0), (2,1), (1,1), (3,2)) je klasické.
- **Filtr „částečně“ je moc velkorysý.** Gersonides se týká jen |D| = 1, tedy jen cyklů 1 a 5. Otevřená část („3n+1 nemá náhodný cyklus“) má podmínku |D| dělí N(v), která je pro d = ±1 stejná (fakt 2). Zpráva sama píše, že jde o ekvivalentní formulaci. Pro otevřenou část: neprojde.
- Skóre 0: přeformulování a malá čísla.

### 6. Metody na m-cykly pro 3n−1 — **oslabeno**, skóre 1 (beze změny)

- Výčet sedí (přepočteno). Steinerova rovnice se znaménkem minus, (3^k − 2^{k+l})·h = 2^l − 1, má řešení (2, 1, 1), cyklus 5. Odvodil jsem ji znovu. Cyklus 187 u 3x+5 má m = 6, cyklus 347 má m = 7 (spočítáno), takže „m ≥ 4“ platí. Strany sblížených zlomků log₂3 sedí. 11/7 je opravdu mezilehlý zlomek mezi 3/2 a 19/12.
- **Přeháněná úplnost.** Shrnutí (bod 4) a souhrn říkají „můj úplný výpočet pro m ≤ 3“. Ve skutečnosti je to m = 1 jen pro u ≤ 2000, m = 2 jen do délky 90 a m = 3 jen do délky 36. Úplný výsledek pro 3n−1 a m = 2 je jen v literatuře (Simons 2007, čteno jen ze souhrnu). Pro m = 3 a 3n−1 úplný výsledek doložen není. Správně: „v prohledaném rozsahu najde metoda jen známé cykly“.
- Údaj „Simons–de Weger m ≤ 68 (později 74)“ jsem neověřil.
- Filtr: neprojde (typ c). Skóre 1 souhlasí.

### 7. Belaga–Mignotte, Belaga 2003, Halbeisen–Hungerbühler — **potvrzeno**, skóre 0

- Meze minima cyklu jsou elementární. Z ∏(3 + d/x_i) = 2^l plyne x_min ≤ d/(2^{l/k} − 3) a l/k ≤ log₂(d+3). Pro d = −1 vyjde zrcadlově x_min ≤ 1/(3 − 2^{l/k}) a 1 ≤ l/k < log₂3. Symetrii jsem ověřil na papíře.
- Mez „nejvýš d·k^c cyklů“ a výsledky Halbeisen–Hungerbühler jsem neověřil (zpráva je má jen ze souhrnu, správně to přiznává).

### 8. Monks 2002, 2006, Monks–Yazinski 2004 — **potvrzeno**, skóre 0

- Pro T = (n/2, (3n+1)/2) dává součet T(x) − x přes cyklus přesně Σ sudých = Σ lichých + počet lichých. Ověřeno.
- Ω(−5) = 4/5: slovo cyklu −5 je 110, doplněk 001, x = 4/(8 − 3) = 4/5. Krát 5 dává cyklus 4 → 2 → 1 → 4 zobrazení 3x+5. Ověřeno.

### 9. Stochastické modely a heuristiky — **potvrzeno**, skóre 0

Model s driftem log 3 − 2 log 2 znaménko d nevidí. Pro 3n−1 předpovídá konečně mnoho cyklů, ne nulu. Souhlasím.

### 10. Kontrola stavu 2023–2026 — **neověřeno**, skóre 0

Nerecenzované „důkazy“ jsem nečetl (ani autor, jen abstrakty). Tvrzení „by stejně dokázaly i 3n−1“ je odhad. Skóre 0 je jisté v každém případě.

## Obecné poznámky

1. **Velká část literatury je čtena jen ze souhrnů** (Belaga–Mignotte, Simons, Steiner, Eliahou, Monks, Sinai). Zpráva to poctivě uvádí v tabulce 0. Tvrzení o těchto pracích jsou tedy „známé z literatury (nečteno celé)“, ne ověřená.
2. **Třídění znaménka (Shrnutí bod 3, oddíl 8).** Pro cykly jsou (a) „znaménko zbytku E“ a (b) „strana přímky“ jedno a totéž. Zbývají tedy dva mechanismy: strana přímky (fakt 2 a 5) a malá čísla (typ c). Oba jsou v zadání už jako známé fakty. Negativní závěr rešerše („jiné použití +1 jsem nenašel“) to ještě posiluje.
3. Hlavní přínos zprávy je **správný negativní výsledek S₋ = S₊**. Ten uzavírá pologrupovou cestu. Jako cesta k důkazu má skóre 0.

## Opravená tabulka

| nápad | kde vstupuje +1 | filtr 3n−1 | stav | verdikt | skóre (původní → opravené) |
|---|---|---|---|---|---|
| Farkasova pologrupa: S₋ = S₊ | nikde | neprojde | dokázáno (počítačově asistovaně), nezávisle přepočteno; část plyne zrcadlením z AL | potvrzeno | 0 → 0 |
| Překážka AL = 2-adické okolí bodu −1 | nikde: překážka je pro ±1 tentýž 2-adický bod | neprojde (ne „částečně“) | známé (AL 2006, AKN 2000) | oslabeno | 1 → 0 |
| Terras CST, paradoxy Rozier–Terracol | pro cykly jen fakt 5 (C < 1); pro divergenci mez E_j | projde, ale triviálně (cyklus = paradox) | známé; 593/550 přepočteno | oslabeno | 1 → 1 |
| Lagarias 1990, Věty 3.4 a 3.5 | N(v) ≥ \|D\| jen pro D < 0 | částečně (pro k = 1 prázdné) | známé; text ověřen | potvrzeno | 1 → 1 |
| Vynucené a náhodné cykly, Gersonides | jen \|D\| = 1 | neprojde pro otevřenou část | známé; tabulka přepočtena | oslabeno | 1 → 0 |
| m-cykly pro 3n−1 | strana sblíženého zlomku, malá čísla | neprojde (typ c) | známé; výčet jen v omezeném rozsahu, ne „úplný“ | oslabeno | 1 → 1 |
| Belaga–Mignotte, Halbeisen–Hungerbühler | zrcadlově symetrické meze | neprojde | známé (jen souhrny) | potvrzeno | 0 → 0 |
| Monks, Monks–Yazinski | triviálně nebo vůbec | neprojde | známé | potvrzeno | 0 → 0 |
| stochastické modely | nikde | neprojde | známé | potvrzeno | 0 → 0 |
| nerecenzované důkazy 2025–26 | nezjištěno | neprojde | nečteno | neověřeno | 0 → 0 |

## Soubory

- `nezavisla_kontrola_overeni.py`, `nezavisla_kontrola_overeni_results.txt`: nezávislá kontrola (body A–G výše). Běží asi 2 sekundy.
