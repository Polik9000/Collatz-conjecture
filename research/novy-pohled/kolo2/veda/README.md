# Kolo 2, směr 2: modely z jiných věd (veda)

Úkol: vymyslet aspoň pět modelů Collatzova problému podle fyziky, chemie, biologie, informatiky, hudby nebo ekonomie. U každého spočítat, co z něj plyne, a poslat ho přes filtr 3n−1. Zvlášť se dívat na modely, kde +1 hraje roli **znaménka** (poplatek proti slevě).

Webové zdroje jsem nepoužil. Všechno je vlastní úvaha a vlastní výpočet. Kde zmiňuji literaturu, je to z paměti a je to tak označeno. Původnost má ověřit někdo jiný.

Vyzkoušel jsem devět modelů (M1 až M9). **Žádný nedostal skóre 2 nebo 3.** Výsledek se dá shrnout takto. Ve všech devíti modelech vstupuje rozdíl mezi +1 a −1 jen jedním ze tří kanálů:

1. **strana přímky**: znaménko 2^k − 3^u (fakt 5 ze zadání),
2. **zrcadlo** n → −n (fakt 1), často převlečené za „zaokrouhli nahoru / dolů“ nebo „částice / díry“,
3. **malá čísla**: 3n−1 má malé cykly, 3n+1 je nemá (známá cesta (c)).

Dva postřehy jsou ale přesné a myslím, že stojí za zapsání:

* **Rohatka (M8).** Znaménko d určuje, kterým směrem platí „zadarmo“ nerovnost mezi skutečným poklesem dráhy a poklesem koeficientu 3^u/2^t. Proto Terrasova domněnka o koeficientovém stopping time vylučuje cykly jen pro d > 0. Pro d = −1 platí její zrcadlová verze (ověřeno) a cykly přesto existují. Navíc každý protipříklad musí splnit stejný odhad n ≤ u/(3δ) jako minimum cyklu. Rohatka tedy vede zpátky na známou cestu přes malá čísla.
* **Statistika ukazuje opačným směrem (M1, M9).** Na straně 3n+1 je asi 1,71krát víc kandidátních slov než na straně 3n−1. V rodině 3x+q mají kladná q v průměru víc primitivních cyklů než záporná. Podle statistiky by tedy měl mít cykly spíš 3n+1. Má je ale 3n−1. Co cykly 3n+1 zakazuje, proto není statistické chování, ale aritmetika konkrétních malých čísel.

## Značení

* T_d(n) = n/2 pro sudé n, T_d(n) = (3n+d)/2 pro liché n. Hlavní případ je d = +1, dvojče je d = −1.
* Cyklus má délku k a u lichých členů. Jeho paritní slovo w má k písmen, u z nich jsou jedničky (1 = lichý krok).
* S(w) = Σᵢ 3^(u−1−i)·2^(aᵢ), kde aᵢ jsou pozice jedniček. D = 2^k − 3^u. Pro cyklus platí n₀·D = d·S(w).
* δ = k·ln 2 − u·ln 3. „Pod přímkou“ znamená δ > 0 (2^k > 3^u). Tam leží kladné cykly 3n+1. „Nad přímkou“ znamená δ < 0. Tam leží kladné cykly 3n−1.
* **Virtuální cyklus.** Pro každé slovo w pod přímkou je x = S(w)/D kladný zlomek s lichým jmenovatelem a jeho dráha je cyklus 3x+1 v racionálních číslech (známé, Lagarias 1990, z paměti). Model, který platí i pro virtuální cykly, nemůže vyloučit žádné slovo. Tento test používá i sousední zpráva `../geo/README.md`.
* Skripty počítají přesně (Python int, Fraction). Každý skript `mX_*.py` zapíše výsledky do `mX_*_results.txt`. Všechny jsem v tomto kole znovu spustil a výsledky sedí. Společné funkce jsou v `common.py`.

---

## M1. Termodynamika: energie, práce, teplo a partiční funkce

**Definice.** Energie stavu n je E = ln n. Krok zapíšu jako E' = E − w + q.

* Práce w nezávisí na d: w = ln 2 pro sudý krok, w = ln 2 − ln 3 pro lichý krok.
* Teplo q je to, co přidá poplatek: q = 0 pro sudý krok, q = ln(1 + d/(3n)) pro lichý krok.

Kontrola: ln((3n+d)/2) = ln n + ln(3/2) + ln(1 + d/(3n)). Teplo má vždy **znaménko d**. Poplatek ohřívá, sleva chladí.

**První zákon (dokázáno).** Na cyklu se energie vrátí, takže celkové teplo Q = celková práce W = k·ln 2 − u·ln 3 = δ. Teplo má znaménko d, proto δ má znaménko d. Cyklus 3n+1 leží pod přímkou, cyklus 3n−1 nad ní. To je fakt 5. Ověřil jsem přesnou rovnost Π(3nᵢ+d)/(3nᵢ) = 2^k/3^u na všech známých cyklech d = +1, −1, +5.

**Druhý zákon (dokázáno).** „Reálný zůstatek“ R_j = 2^j·n_j/3^(u_j) se mění jen při lichém kroku, a to krát (3n+d)/(3n). Pro d = +1 tedy R_j nikdy neklesá, pro d = −1 nikdy neroste. Ověřeno pro všechny starty do 3000 a 300 kroků. Je to jen jiný zápis prvního zákona.

**Jarzynského rovnost (spočítáno, důvod známý).** Průměr e^(−W) přes všechny zbytky mod 2^K je přesně 1. Ekvivalentně Σ_r 3^(u(r)) = 4^K. Ověřeno pro K = 4, 8, 12, 16 a obě znaménka. Důvod: zbytky mod 2^K odpovídají vzájemně jednoznačně paritním slovům délky K (Terras, z paměti), takže součet je (1+3)^K. Z Jensenovy nerovnosti plyne střední „disipace“ ⟨W⟩ ≥ 0. Přesně je ⟨W⟩ = K·(ln 2 − ½ ln 3) ≈ 0,144·K, protože lichých kroků je v průměru K/2. To je známý průměrný pokles. Pro obě znaménka je stejný.

**Partiční funkce (spočítáno, heuristika).** Pravděpodobnost, že |D| dělí S(w), je zhruba 1/|D|. Očekávaný počet „nevynucených“ cyklů na jedné straně přímky je tedy E = Σ L(k,u)/|D|. Zde L(k,u) je počet Lyndonových slov (primitivních náhrdelníků) a vynechávám |D| = 1. Bral jsem okno ½ < 3^u/2^k < 2 a k ≤ 4000.

| | pod přímkou (3n+1) | nad přímkou (3n−1) |
|---|---|---|
| E do k = 4000 | 1,731 | 1,123 |
| E do k = 20 s podmínkou S ≥ \|D\| (přesně přes slova) | 2,519 | 1,024 |
| skutečnost (nevynucené cykly) | 0 | 1 (k = 11, \|D\| = 139) |

Součet konverguje. Důvod je „volná energie“: entropie slov je asi H(log₃ 2) ≈ 0,950 bitu na krok, „energie“ log₂|D| je asi 1 bit na krok. Rozdíl 0,05 bitu na krok je kladný. Heuristika tedy čeká na každé straně jen konečně mnoho cyklů, a to řádově jeden.

**Co je zajímavé:** heuristika čeká víc cyklů na straně 3n+1, ne naopak. Důvod je čistě kombinatorický (dokázáno): pro u = ⌊k·log₃ 2⌋ je binom(k,u)/binom(k,u+1) = (u+1)/(k−u) → log₃ 2/(1 − log₃ 2) ≈ 1,709. Těsně pod přímkou je prostě víc slov. Pozorování 0 proti 1 je s Poissonovým modelem v souladu (P(0 | 1,73) ≈ 0,18). Statistika tedy 3n+1 a 3n−1 nerozliší, a pokud něco, ukazuje špatným směrem.

**Bonus 3n+5** (podmínka D | 5S, váha gcd(5,D)/|D|, k ≤ 40): E pod = 1,975, E nad = 1,067. Skutečnost: pod přímkou dva nevynucené cykly (187 a 347, k = 27, u = 17), nad přímkou žádný. Cykly 1, 5, 19, 23 jsou vynucené (|D| dělí 5).

**Filtr.** (a) Pro 3n−1 model nic falešného „nedokáže“. První zákon dá jen stranu přímky. (b) +1 vstupuje jen znaménkem tepla q, tedy stranou přímky. Dělitelnost |D| | S model vůbec nevidí. (d) Cykly 3n+5 a virtuální cykly splňují oba zákony stejně jako hypotetický cyklus 3n+1. **Stav:** dokázáno (zákony), spočítáno (Jarzynski, partiční funkce). Zákony jsou přeformulování faktu 5. Partiční funkce je heuristika známého typu (Lagarias a další, z paměti). **Skóre 1** (skutečná asymetrie v entropii, ale heuristická a ukazuje opačně).

Soubory: `m1_termo.py`, `m1_termo_results.txt`.

---

## M2. Ekonomie: +1 jako poplatek, −1 jako sleva

**Definice.** n je zůstatek na účtu. Sudý krok: polovinu vybereme. Lichý krok: zůstatek se ztrojnásobí (úrok), přičte se poplatek d a pak se vydělí dvěma.

**A. Zaokrouhlení (ověřeno, triviální).** Pro liché n je (3n+1)/2 = ⌈3n/2⌉ a (3n−1)/2 = ⌊3n/2⌋. Banka s poplatkem zaokrouhluje ve svůj prospěch, banka se slevou v prospěch klienta. Je to přeformulování.

**B. Rozvaha cyklu (dokázáno).** Na cyklu je součet T(n) roven součtu n. Odtud Σ_sudé − Σ_liché = d·u. Z druhých mocnin podobně 3·Σ_sudé n² = 5·Σ_liché n² + 6d·Σ_liché n + d²·u. Ověřeno na 33 cyklech pro d ∈ {±1, ±5, ±7, 11, 13}. U 3n+1 převažují sudé členy přesně o u, u 3n−1 liché. Identity ale platí pro každý konečný cyklus zobrazení T, i racionální (virtuální). Žádné slovo nevyloučí. (Stejnou identitu má i `../geo/README.md`, G5.)

**C. Průměrný výnos bloku (spočítáno a dokázáno).** Pro blok [2^K q, 2^K(q+1)) je Δ_K(d) = průměr T^K(n) − průměr n. Nezávisí na q. Přesné hodnoty: Δ₁ = 1/2 a 0, Δ₂ = 5/4 a −1/2, …, Δ₁₂ = 592689/4096 a −294297/2048. Platí přesně Δ_K(+1) + Δ_K(−1) = 1 − 2^(−K) (ověřeno pro K ≤ 12). Důkaz: zrcadlo T₋₁(n) = −T₊₁(−n) a posun bloku. Průměr ln(T^14(n)/n) přes 2^14 čísel od 2^40 vyšel pro obě znaménka stejně: −2,01377 = 7·ln(3/4). Na velkých číslech je poplatek neviditelný.

**D. Šipka času (spočítáno, důvod známý).** Prvek cyklu jde zapsat dvěma řadami:

* jako součet **minulých poplatků**: n₀ = Σ (d/2)·Π μ_s přes liché kroky v minulosti (μ = 3/2 pro lichý krok, 1/2 pro sudý);
* jako součet **budoucích slev**: n₀ = −d·Σ 2^t/3^(u_t+1) přes liché kroky t v budoucnosti.

První řada konverguje v ℝ právě pod přímkou (3n+1), druhá právě nad přímkou (3n−1). Ve 3-adických, resp. 2-adických číslech konvergují vždy. Ověřeno na všech cyklech d = ±1, 5. Například pro cyklus 5 u 3n−1 dává budoucí řada po 120 krocích 4,955 a 2-adicky souhlasí s 5 na 120 míst, minulá řada tam reálně diverguje. Pro cyklus 1 u 3n+1 je to naopak (minulá řada má po 80 krocích chybu 10^(−5)). Cyklus 3n+1 je tedy „určený minulostí“ (přitahuje), cyklus 3n−1 „budoucností“ (odpuzuje). To je fakt 5 jinými slovy.

**E. Reálný zůstatek a divergence (spočítáno).** Start 27: pro 3n+1 roste R_j do nekonečna (dráha skončí v cyklu 1–2 a R se každou periodu násobí 4/3), pro 3n−1 klesá k nule. Pro 5n+1 ze startu 7 (dráha zřejmě diverguje) se R_j = 2^j·n_j/5^(u_j) ustálí na R_∞ = 7,515850448114880…, rozdíl R₃₀₀₀ − R₂₀₀₀ je 10^(−86). Tatáž řada Σ 2^t/5^(u_t+1) má ve 2-adických číslech hodnotu −n₀, v ℝ hodnotu R_∞ − n₀. To je přesně situace z PR 65 (dvě hodnoty jedné řady). Nic nového tu nepřibylo.

**Filtr.** Všechno je buď strana přímky (D, E), nebo zrcadlo (A, C), nebo identita platná i pro virtuální cykly (B). +1 vstupuje jen jako směr zaokrouhlení a znaménko poplatku. **Stav:** dokázáno a spočítáno, vše přeformulování. **Skóre 0.**

Soubory: `m2_ekonomie.py`, `m2_ekonomie_results.txt`. (Oddíl F ve skriptu je předchůdce M9.)

---

## M3. Fyzika: Liouvilleova věta (zachování objemu) pro rodinu znaménkových pravidel

**Definice.** Znaménkové pravidlo e přiřadí každému lichému zbytku r mod 2^j znaménko e(r) ∈ {+1, −1}. Pak T_e(n) = n/2 pro sudé n a T_e(n) = (3n + e(n mod 2^j))/2 pro liché n. Konstantní e = +1 je 3n+1, konstantní e = −1 je 3n−1. Otázka z fyziky: která pravidla zachovávají „objem“, tedy Haarovu míru na 2-adických celých číslech ℤ₂?

**Lemma (dokázáno).** T_e zachovává Haarovu míru na ℤ₂ právě tehdy, když je e konstantní.

Důkaz. Sudá větev zobrazí 2ℤ₂ na ℤ₂ a míru zdvojnásobí. Lichá třída r + 2^j ℤ₂ se zobrazí afinně na třídu c_r + 2^(j−1) ℤ₂, kde c_r = (3r + e(r))/2, také se zdvojnásobením míry. Míra se zachová právě tehdy, když třídy c_r mod 2^(j−1) pokryjí každou třídu právě jednou, tj. r ↦ c_r je prosté. Označme s = 3r mod 2^j (to je permutace lichých zbytků) a ε(s) = e(r). Hodnoty 3r + e(r) ≡ s + ε(s) jsou sudé. Kolize nastane jen tak, že s + 1 ≡ s' − 1, tedy s' = s + 2, ε(s) = +1 a ε(s+2) = −1. Liché zbytky s, s+2, s+4, … tvoří kruh. Když ε není konstantní, někde na kruhu následuje − po +. Proto je r ↦ c_r prosté právě pro konstantní e. ∎

**Spočítáno** (`m3_liouville.py`). Lemma ověřeno vyčerpávajícím výčtem pro j ≤ 5 (65 536 pravidel pro j = 5) a náhodně pro j = 6, 7, 8. Pro j = 2, 3, 4 je v tabulce u každého pravidla: stacionární frekvence lichých kroků p (přesný zlomek), drift p·ln 3 − ln 2, 2-adický certifikát poklesu, cykly do 20 000 a počet drah nad 10^40. Smíšená pravidla se chovají všelijak. Některá mají certifikát (třeba „+ pro 1 mod 4, − pro 3 mod 4“: po každém lichém kroku následuje sudý, liché n se za dva kroky zmenší zhruba na 3n/4, p = 1/3). Některá divergují (drift > 0). Pravidlo ++−++++− (j = 4) má p = 53/84 a drift −0,0001. Zajímavé je, že 53/84 je zase aproximace log₃ 2 z hudby (53-tónové ladění, viz M4).

**Co z toho plyne.** 3n+1 a 3n−1 jsou jediní dva „hamiltonovští“ členové rodiny. Jsou to zrcadlové obrazy (e'(r) = −e(−r)). Zachování míry je přesně ta vlastnost, na které stojí ergodická teorie T na ℤ₂ (Lagarias, z paměti). Ta tedy obě znaménka vidí stejně.

**Filtr.** Neprojde: lemma je pro ±1 symetrické. **Kde vstupuje +1:** nikde, jen konstantnost znaménka. **Stav:** dokázáno, spočítáno. Podobná kritéria pro zobecněná Collatzova zobrazení pravděpodobně v literatuře jsou (Matthews a Watts, z paměti, neověřeno). **Skóre 0.**

---

## M4. Hudba: cyklus jako uzavřený kruh temperovaných kvint

**Definice.** Lichý krok n → (3n+d)/2 = n·(3/2)·(1 + d/(3n)) je čistá kvinta 3/2, temperovaná o faktor 1 + d/(3n). Pro d > 0 je kvinta zvýšená, pro d < 0 snížená. Sudý krok je oktáva dolů. Cyklus je u kvint a k − u oktáv, které se přesně uzavřou: Π(1 + d/(3nᵢ)) = 2^k/3^u. Rozdíl k·1200 − u·1901,955 centů je „koma“. Kruh u kvint odpovídá rovnoměrnému ladění u-EDO s kvintou (k−u)·1200/u centů.

**Co z toho plyne (spočítáno).**

* Strana 3n+1 = ladění se **zvýšenými** kvintami: 5-EDO (720 c), 17-EDO (705,9 c), 29, 41, 94-EDO … Strana 3n−1 = ladění se **sníženými** kvintami: 7-EDO (685,7 c), 12-EDO (700 c, pythagorejské koma), 53-EDO (701,89 c, Mercatorovo koma).
* Běžné dvanáctitónové ladění tedy patří do „světa 3n−1“. Cyklus 3n−1 přes 17 (k = 11, u = 7) je sedmitónové rovnoměrné ladění. Jeho kvinty mají 667,7 až 695,6 centu.
* Cykly 3n+5 přes 187 a 347 (k = 27, u = 17) jsou 17-EDO se zvýšenými kvintami 702,8 až 717,3 centu.
* **Odhad.** V cyklu 3n+1 je každá kvinta zvýšená nejvýš o ln(1 + 1/(3n_min)) ≤ 1/(3n_min). Proto δ ≤ u/(3n_min), tj. **n_min ≤ u/(3δ)**. Pro 3n−1 vyjde n_min ≤ (u/|δ| + 1)/3. Skript projde jednostranné nejlepší aproximace log₂ 3 a najde první, kde mez přesáhne ověřenou hranici 2^71 (hranici beru z literatury z paměti, na přesné hodnotě tu nezáleží). Strana +: k = 114 208 327 604, u = 72 057 431 991. Strana −: k = 103 768 467 013, u = 65 470 613 321. Pro úplný důkaz by bylo nutné projít i nerekordní dvojice (k, u). Je to standardní krok a nedělal jsem ho.

**Filtr.** +1 vstupuje jen jako „zvýšená / snížená kvinta“, tj. strana přímky. Odlišení 3n+1 od 3n−1 tu přichází jen z ověření malých čísel (3n−1 má cyklus s n_min = 17 ≤ 35,9). Je to bod (c): známá cesta Eliahou 1993, Simons–de Weger 2005 a novější zpřesnění (z paměti, konkrétní čísla z literatury jsem neověřoval), jen v hudebním jazyce. **Stav:** dokázáno (odhad), spočítáno. **Skóre 1.** Hudební obraz se ale hodí v M8: nejtěsnější případy tam padají přesně na tato ladění.

Soubory: `m4_hudba.py`, `m4_hudba_results.txt`.

---

## M5. Informatika a teorie informace: remíza, částice a díry, bity

**a) Remíza při zaokrouhlení (ověřeno, dokázáno).** V proměnné y = n + d je
G_d(y) = 3y/2 pro sudé y a G_d(y) = (y + d)/2 pro liché y. Platí G_d(n + d) = T_d(n) + d (ověřeno pro n < 10^6, důkaz dosazením). Takže 3n+1 je „vynásob 3/2, a když to nejde, vyděl dvěma a zaokrouhli **nahoru**“. 3n−1 je totéž se zaokrouhlením **dolů**. Celý rozdíl je pravidlo pro remízu. Totéž jako M2-A.

**b) Částice a díry (ověřeno).** Kladné číslo má konečně mnoho jedniček (částic), záporné konečně mnoho nul (děr). Pro x = −1 − h platí T₊₁(x) = −1 − G₋₁(h). Dynamika děr u 3n+1 je tedy dynamika 3n−1. Je to fakt 1 s posunem.

**c) Informační bilance (spočítáno).** Na ℤ₂ je T přesně 2:1, každý krok zapomene 1 bit. Na ℕ má vrchol 1 nebo 2 předchůdce, průměr 4/3 pro obě znaménka (ověřeno do 3·10^5). Poplatek přidá log₂(1 + d/(3n)) bitu, na celém cyklu k − u·log₂ 3 bitu se znaménkem d. Paritní slovo cyklu je extrémně stlačitelné: prvních L písmen určí start mod 2^L (Terrasova bijekce). Když začneme v minimu a 2^L > n_min, prvních L písmen určí celé slovo. Kolmogorovova složitost slova cyklu je tedy nejvýš log₂ n_min + O(log k). To platí stejně pro 3n−1.

**d) „Vysvětlené bity“ (spočítáno).** b(w) = log₂ gcd(S, |D|)/log₂ |D| říká, jak velká část |D| dělí S. Cyklus ⇔ b = 1. Pro Lyndonova slova do délky 20 s |D| < 2^(k−1): strana + má maximum 0,568, strana − má jedno b = 1 (k = 11) a další do 0,726. Histogramy jsou jinak podobné.

**Filtr.** Neprojde. Všechno je buď symetrické, nebo přeformulované zrcadlo. **Skóre 0.**

Soubory: `m5_informace.py`, `m5_informace_results.txt`.

---

## M6. Renormalizace: blokové spiny bitů

**Definice.** Hrubnutí: n = 2^K q + r. Přesně platí T^K(2^K q + r) = 3^(u(r))·q + T^K(r) (Terras, z paměti). Zbytek r je „blokový spin“, q je „pomalá proměnná“.

**Spočítáno.** Na úrovni zbytků je 3n−1 zrcadlo 3n+1: paritní vektor zbytku r pro +1 je paritní vektor zbytku 2^K − r pro −1 (ověřeno pro K = 4, 8, 12, 16, důkaz z faktu 1). Renormalizační tok na zbytcích je tedy pro obě znaménka stejný až na přeznačení r → −r. Znaménko je „irelevantní vazba“: v průměrech se neprojeví (M2-C) a v geometrickém průměru vůbec. Přežije jen v tom, jak leží kladná čísla vůči nule, tedy v malých číslech.

Druhá část skriptu porovnává stopping time σ a koeficientový stopping time κ. Pro všechna n < 2^21 a obě znaménka vyšlo σ = κ. Podrobně to rozebírám v M8.

**Filtr.** Neprojde (zrcadlo). **Skóre 0.**

Soubory: `m6_renorm.py`, `m6_renorm_results.txt`.

---

## M7. Biologie: strom předchůdců jako populace, cykly jako druhy

**Definice.** Předchůdci m jsou 2m a navíc (2m − d)/3, když je to celé číslo (pak je automaticky liché). Typy podle zbytku mod 3: typ 0 je „neplodný“ (nemá lichého předchůdce a jeho potomci také ne), typy 1 a 2 se při zdvojení střídají. Když bereme typ lichého předchůdce jako rovnoměrně náhodný, má Leslieho matice vlastní čísla 4/3, −1 a 1, a to pro obě znaménka. Každý cyklus je „druh“, jeho povodí je populace.

**Spočítáno.**

* Velikost generací G(t) stromu každého cyklu roste jako c·(4/3)^t. Poměr G(42)/G(41) je 1,333 ± 0,001 pro všechny cykly d = +1, −1, +5.
* Podíly povodí v oknech [2^s, 2^(s+1)) se ustálí. Pro 3n−1 a s = 22: cyklus 1 má 0,3275, cyklus 5 má 0,3243, cyklus 17 má 0,3481. Pro 3n+5: 0,1404 / 0,2000 / 0,4977 / 0,0925 / 0,0325 / 0,0369 (cykly 1, 5, 19, 23, 187, 347). Podíl 0,2 je přesně 1/5: násobky 5 zůstávají násobky 5 a jdou do 5·{1, 2}.
* Hypotéza „podíl povodí je úměrný konstantě c“ neplatí (pro 3n−1 předpovídá 0,07 / 0,20 / 0,73).

**Filtr.** Neprojde. Leslieho matice je pro obě znaménka stejná (typy 1 a 2 se jen prohodí). **Skóre 0.**

Soubory: `m7_populace.py`, `m7_populace_results.txt`.

---

## M8. Fyzika: rohatka a západka (znaménko jako směr jednocestného ventilu)

Toto je model, kde +1 hraje roli znaménka nejčistěji.

**Definice.** Po t krocích je T^t(n) = (3^(u_t)·n + d·S_t)/2^t. Zde S_t ≥ 0 závisí jen na paritách (S_t = 0, dokud nebyl lichý krok).

* σ(n) = první t ≥ 1 s T^t(n) < n (skutečný pokles, stopping time),
* κ(n) = první t ≥ 1 s 3^(u_t) < 2^t (pokles „koeficientu“, závisí jen na paritách).

**Věta 8.1 (dokázáno).** Pro d > 0 je σ(n) ≥ κ(n). Pro d < 0 je σ(n) ≤ κ(n).

Důkaz: T^t(n) − n = ((3^u − 2^t)·n + d·S_t)/2^t a d·S_t má znaménko d. Pro d > 0: když T^t(n) < n, musí být 3^u < 2^t. Pro d < 0: když 3^u < 2^t, je T^t(n) < n. ∎

Poplatek je západka, která nepustí dráhu dolů dřív, než to dovolí koeficient. Sleva je pružina, která ji stáhne dolů nejpozději v tu chvíli.

**Důsledek (dokázáno, známé).** Terrasova domněnka o koeficientovém stopping time (CST) říká: σ(n) = κ(n) pro všechna n ≥ 2 (Terras 1976, Lagarias 1985, z paměti, nečetl jsem). Pro d > 0 z ní plyne, že jediný cyklus je ten přes 1. U minima cyklu je totiž σ = ∞, ale κ ≤ k, protože na cyklu je 3^u < 2^k. Pro d < 0 je „zrcadlová CST“ (σ = κ) s cykly slučitelná: u minima cyklu 3n−1 je σ = κ = ∞.

**Věta 8.2 (dokázáno).** Když CST pro d > 0 selže v n, je n ≤ d·u/(3δ_κ), kde u = u_κ a δ_κ = κ·ln 2 − u·ln 3 > 0. Pro d < 0 a selhání v čase t < κ je n < |d|·(u/|δ_t| + u)/3, kde u = u_t a δ_t = t·ln 2 − u·ln 3 < 0.

Důkaz: i-tý lichý krok je v čase aᵢ < κ a tam je 3^i ≥ 2^(aᵢ). Každý člen S_κ je tedy nejvýš 3^(u−1), takže S_κ ≤ u·3^(u−1). Selhání znamená n·(2^κ − 3^u) ≤ d·S_κ, tedy n ≤ (d·u/3)/(2^κ/3^u − 1) ≤ d·u/(3δ_κ), protože e^x − 1 ≥ x. Pro d < 0 stejně s 1 − 2^t/3^u ≥ |δ_t|/(1 + |δ_t|). ∎

To je **přesně stejný odhad** jako n_min ≤ u/(3δ) pro minimum cyklu v M4. Rohatka tedy nepřináší nic silnějšího. Protipříklad CST může být jen malé číslo s velmi dobrou aproximací 2^κ ≈ 3^u.

**Spočítáno** (`m8_rohatka.py`, `m8_rohatka_results.txt`, běh asi 2 minuty).

1. Věta 8.1 platí bez výjimky pro 2 ≤ n < 2^17 a d ∈ {±1, ±5, ±7, ±11}. Výjimky z rovnosti σ = κ:
   * d = +1: **žádná**. d = −1: **žádná**.
   * d = +5: 14 výjimek: 3, 5, 7, 11, 19, 23, 71, 99, 103, 123, 171, 187, …, 347. Jedenáct z nich má σ = ∞ (minimum cyklu nebo číslo, jehož dráha spadne do cyklu s větším minimem, např. 7 → … → 19). Ale 71 (σ = 10, κ = 8), 99 a 103 jsou skutečná selhání bez vztahu k cyklům.
   * d = −5, ±7, ±11: 6 až 23 výjimek, všechny jsou malá čísla (největší: 381 pro d = −5, 113 pro +7, 263 pro −7, 453 pro +11, 1235 pro −11). Výjimky se σ = ∞ mají jen kladná d (11 pro +5, 2 pro +7, 5 pro +11). Pro d < 0 to věta 8.1 zakazuje: σ = ∞ by vynutilo κ = ∞.
2. Nejtěsnější případy v oknech [2^s, 2^(s+1)). Pro d = +1 je r(n) = T^κ(n)/n nejblíž 1 pro n = 79 (κ = 8), 495 (κ = 27), 4591 (κ = 65), 432 923 (κ = 149; r = 0,9907). Pro d = −1 je min T^t(n)/n (t < κ) mimo cykly nejblíž 1 pro t = 19 a t = 84 (např. 1,0021 pro n = 30 393). To jsou přesně jednostranné nejlepší aproximace z M4: κ = 8, 27, 65, 149 odpovídají 5-, 17-, 41- a 94-EDO (zvýšené kvinty, strana 3n+1). t = 19 a 84 odpovídají 12- a 53-EDO (snížené kvinty, strana 3n−1). Blízkost r(n) k 1 ale ještě není nebezpečná: u n = 432 923 je 3^94/2^149 ≈ 0,9906 a poplatek přidá jen 0,0001. Rozhoduje poměr z bodu 3.
3. Třídový test: projde všechny třídy n mod 2^t (tedy všechna n naráz, nejen n < N).
   * d = +1, všechny třídy s κ ≤ 32 (9 003 202 tříd): **CST platí** pro každé n ≥ 2 s κ(n) ≤ 32. Nejhorší poměr d·S/(n_min·(2^κ − 3^u)) je 0,495 (n = 39, κ = 8). Rezerva je tedy aspoň dvojnásobná.
   * d = −1, hloubka 32: **zrcadlová CST platí** pro každé n ≥ 2 a každé t ≤ 32, t < κ(n). Rovnost T^t(n) = n nastává jen při návratu cyklů 5 a 17. Mimo cykly je nejhorší poměr 0,554 (n = 33, t = 11).
   * d = +5, hloubka 27: 10 protipříkladů (5, 7, 11, 19, 23, 71, 99, 103, 187, 347), každý jsem ověřil i přímo.

**Co z toho plyne.** Znaménko je tu vidět velmi čistě: určuje směr „volné“ nerovnosti. Pro d = +1 je CST silné tvrzení (vylučuje cykly), pro d = −1 je zrcadlová CST slabé tvrzení a numericky platí stejně dobře. Rezerva v CST pro 3n+1 je ale nejmenší u malých čísel (n = 39). Podle věty 8.2 může CST selhat jen u n ≤ u/(3δ_κ). S Bakerovou větou (|δ| ≥ c·κ^(−C), z paměti) to znamená: protipříklad n musí mít κ(n) aspoň konstanta krát n^(1/(C+1)). Důkaz CST by tedy potřeboval vědět, že malá čísla nedělají extrémně dlouhé výlety nad start. To je otevřená otázka o drahách, ne nový nástroj. Je to stejný typ odhadu jako známá cesta přes malá čísla.

**Filtr.** (a) Projde v tom smyslu, že argument „CST ⇒ žádné cykly“ se na 3n−1 nepřenese. Zrcadlová CST cykly nevylučuje. (b) +1 vstupuje přesně v kroku „d·S_t ≥ 0“ ve větě 8.1. (c) Ano, rozdíl se nakonec redukuje na malá čísla (věta 8.2). (d) 3n+5: CST selže i mimo cykly (71, 99, 103), protože poplatek 5·S je pětkrát větší. **Stav:** dokázáno (8.1, 8.2), spočítáno (body 1 až 3). CST samo je známé z literatury. **Skóre 1.**

---

## M9. Ekologie rodiny 3x ± q: kolik „vlastních druhů“ má každé prostředí

**Definice.** Pro q nesoudělné s 6 se dívám na kladné cykly T_q (x → x/2, (3x+q)/2). Cyklus je **primitivní**, když gcd(x, q) = 1 pro jeho prvky. (Když g = gcd(x, q) > 1, dělí g všechny prvky cyklu a cyklus je g-násobkem cyklu pro q/g.) Například 3x−q má vždy cykly q·{1}, q·{5, 7, 10} a q·{17, …}, ty ale nejsou primitivní pro q > 1. Hledám cykly s minimem do 3000·q.

**Entropie (dokázáno).** Viz M1: těsně pod přímkou je (u+1)/(k−u) → 1,709krát víc slov než těsně nad ní.

**Spočítáno** (`m9_rodina.py`, `m9_rodina_results.txt`).

* Poměr počtu slov těsně pod a nad přímkou: 1,750 (k = 10), 1,730 (k = 100), 1,705 (k = 1000), 1,7095 (k = 10^6). Limita 1,7095.
* Pro 34 hodnot q ≤ 101 (gcd(q, 6) = 1):

| | strana +q (pod přímkou) | strana −q (nad přímkou) |
|---|---|---|
| průměrný počet primitivních kladných cyklů | 2,82 | 0,77 |
| totéž bez q = 1 | 2,88 | 0,70 |
| počet q bez primitivního cyklu | 0 | 21 |
| počet q s nejvýš jedním primitivním cyklem | 13 | 29 |
| q = 1 | 1 cyklus (nejmenší možný počet, sdílí ho 13 hodnot q) | 3 cykly (víc má jen q = 23 s osmi) |

* Každé q ≤ 101 má aspoň jeden primitivní kladný cyklus na straně +q. Na straně −q je nula primitivních cyklů typická. Pozor: hledám jen cykly s minimem do 3000·q, větší jsem nezkoumal.
* Strana −q má navíc „zakázaná malá čísla“: pro liché x < q/3 je (3x − q)/2 záporné. Primitivní minima −q proto vycházejí větší než q (19 pro q = 11, 65 a 73 pro q = 17, 115 pro q = 19). Na straně +q jsou časté cykly přes 1, 5, 7.
* Poměr průměrů 2,88/0,70 ≈ 4,1 je víc než entropický poměr 1,71. Zbytek rozdílu jsem nevysvětlil (hypotéza: velikostní podmínka a zakázaná malá čísla).

**Filtr.** Nejde o důkazový argument, jen o statistiku. Ukazuje ale jasně, že 3x+1 je na své straně na **chudém konci** (jeden primitivní cyklus, méně nemá žádné q) a 3x−1 je na své straně **netypicky bohaté** (tři cykly, typické je nula). Statistický ani entropický model tedy rozdíl mezi 3x+1 a 3x−1 nevysvětlí, předpovídá spíš opak. Rozdíl musí přijít z aritmetiky malých čísel, tj. z cesty (c). Podobné tabulky cyklů 3x+q zná literatura (Lagarias 1990, z paměti, nečetl jsem). **Stav:** spočítáno, heuristika. **Skóre 1.**

---

## Co z toho plyne

1. **Tři kanály.** V žádném z devíti modelů nevstupuje rozdíl +1 / −1 jinak než přes stranu přímky, zrcadlo n → −n nebo malá čísla. Modely se znaménkem (teplo, poplatek, rohatka, kvinta nahoru / dolů) jen velmi názorně ukazují kanál 1.
2. **No-go pro monotónní veličiny.** Každá veličina, která se při lichém kroku mění o ln(1 + d/(3n)) se znaménkem d (teplo v M1, zůstatek R_j v M2, výška nad rovinou v `../geo` G1, temperování kvinty v M4, západka v M8), dá nejvýš odhad n_min ≤ u/(3δ). Rezerva takové veličiny je totiž jen δ. Lepší výsledek musí použít dělitelnost |D| | S, a ne jen znaménko.
3. **Statistika ukazuje opačně.** Strana 3n+1 má víc kandidátních slov a v rodině 3x+q víc cyklů. To, že 3n+1 cykly nemá, je statisticky „nepravděpodobné“ (ne extrémně). Kdo hledá důkaz, nemůže spoléhat na pravděpodobnostní argument, který by rozlišil znaménko.
4. **Co by stálo za další práci.** Jediné místo, kde se znaménko projeví jako směr nerovnosti a ne jako hodnota, je M8. Otevřená otázka (hypotéza): je v CST pro 3n+1 poměr d·S/(n·(2^κ − 3^u)) vždy nejvýš 1/2, ne jen pro κ ≤ 32? Podle věty 8.2 jde o to, jak dlouho může malé číslo zůstat nad startem. To je ale známá a těžká otázka.

## Tabulka nápadů

| model | kde vstupuje +1 | filtr 3n−1 | stav | skóre |
|---|---|---|---|---|
| M1 termodynamika: teplo, 1. a 2. zákon, Jarzynski, partiční funkce | znaménko tepla ln(1+d/3n) = strana přímky | neprojde jako důkaz (jen fakt 5); entropie ukazuje opačně | dokázáno, spočítáno; heuristika | 1 |
| M2 ekonomie: poplatek a sleva, rozvaha, výnos bloku, šipka času | směr zaokrouhlení, znaménko poplatku | neprojde (zrcadlo, fakt 5, identity platí i pro virtuální cykly) | dokázáno, spočítáno; přeformulování | 0 |
| M3 Liouville: zachování Haarovy míry v rodině znaménkových pravidel | nikde (jen konstantnost znaménka) | neprojde (symetrické) | dokázáno (lemma), spočítáno | 0 |
| M4 hudba: kruh temperovaných kvint, koma, EDO | kvinta zvýšená / snížená = strana přímky | částečně (fakt 5); rozdíl jen přes malá čísla (c) | dokázáno (odhad), spočítáno; známá cesta | 1 |
| M5 informatika: remíza, částice a díry, informační bilance, vysvětlené bity | zaokrouhlení nahoru / dolů | neprojde (zrcadlo) | ověřeno, spočítáno; přeformulování | 0 |
| M6 renormalizace: blokové spiny, zrcadlo na zbytcích | jen přeznačení r → −r | neprojde | spočítáno, dokázáno (z faktu 1) | 0 |
| M7 biologie: strom předchůdců, Leslieho matice, povodí | nikde (typy 1 a 2 se prohodí) | neprojde | spočítáno | 0 |
| M8 rohatka: směr volné nerovnosti σ ≥ κ / σ ≤ κ, CST | krok d·S_t ≥ 0 (směr nerovnosti) | projde (CST ⇒ žádné cykly jen pro d > 0), ale redukuje se na malá čísla (c) | dokázáno (8.1, 8.2), spočítáno (κ ≤ 32); CST známé | 1 |
| M9 rodina 3x ± q: primitivní cykly, entropie | strana přímky (počet slov, zakázaná malá čísla) | statistika, ne důkaz; 3x+1 na chudém konci, 3x−1 netypicky bohaté | spočítáno, dokázáno (poměr 1,709); heuristika | 1 |

## Soubory

* `common.py`: společné funkce (T, hledání cyklů, S(w), valuace).
* `m1_termo.py` až `m9_rodina.py`: skripty modelů. Spuštění `nice python3 mX_*.py`, každý běží od sekund do asi 8 minut (nejdéle M3).
* `m1_termo_results.txt` až `m9_rodina_results.txt`: jejich výstupy.
