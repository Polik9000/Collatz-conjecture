# Hloubka 3: algebraické jádro Christoffelových cyklů v Leanu 4

**Výsledek v jedné větě.** V Leanu 4 s Mathlibem je bez `sorry`, bez `native_decide` a bez nových axiomů dokázáno: žádný kladný cyklus 3n+1, jehož paritní slovo je rotací Christoffelova slova, neexistuje kromě {1, 2}. Stejný důkaz pro 3n−1 připustí přesně {1} a {5, 7, 10}, a ty opravdu existují.

Výsledek sám je známý. Christoffelovy cykly vyloučil Knight (Discrete Math. 349 (2026), 114812). Článek jsem nečetl, znám jen bibliografický záznam a jak ho popisují jiní autoři. Nové je to, že důkaz je krátký, čistě algebraický a zkontrolovaný jádrem Leanu. Je vidět, že d = +1 vstupuje až v úplně posledním kroku.

Lean projekt je v `lean/` (6 modulů, asi 1000 řádků). Kontrolní výpis je `lean/check_output.txt`.

---

## 1. Slovník

* **Slovo** je `List Bool`. Písmeno `true` znamená lichý krok T(n) = (3n+d)/2, `false` sudý krok T(n) = n/2.
* k = délka slova, u = počet písmen `true` (v Leanu `ones w`).
* **S(w)** je dané rekurzí S([]) = 0 a S(b::w) = (je-li b, pak 3^{u(w)}, jinak 0) + 2·S(w). Věta `S_eq_sum` ukazuje, že S(w) = Σ 2^i · 3^{(počet true za pozicí i)} přes pozice i s písmenem `true`. To je přesně Σ_j 3^{u−1−j} 2^{a_j}, kde a_j je pozice j-té jedničky. Python to ověřil na všech 32 767 slovech délky nejvýš 14.
* **D(w) = 2^k − 3^u** (celé číslo, může být záporné).
* **E(X, Y) = S(X)·D(Y) − S(Y)·D(X).**
* **Strom SB X₀ Y₀** (Sternův–Brocotův strom dvojic slov): kořen je (X₀, Y₀). Z dvojice (A, B) se jde do (A, AB) a do (AB, B). Tady AB znamená A++B.
* **Christoffelovo slovo** (`IsChristoffel W`): buď jedno písmeno `[false]` nebo `[true]`, nebo W = AB pro dvojici (A, B) ze stromu SB [false] [true]. Příklady: 01, 001, 011, 00101, 01011.
* **T_d na celých číslech**: `Td d n` = n/2 pro sudé n, (3n+d)/2 pro liché n. `pw d n k` je paritní slovo prvních k kroků z n.

Příklady (Lean `#eval` i Python dávají stejná čísla): S(10) = 1, S(01) = 2, S(110) = 5, S(101) = 7, S(011) = 10, D(011) = 8 − 9 = −1, E(0, 1) = −1.

## 2. Co přesně je dokázáno

Číslování odpovídá cílům ze zadání. Jména jsou jména vět v Leanu.

**Cíl 1 (`S_append`).** S(XY) = 3^{u(Y)}·S(X) + 2^{|X|}·S(Y).

**Cíl 2 (`E_left`, `E_right`).** E(X, XY) = 2^{|X|}·E(X, Y) a E(XY, Y) = 3^{u(Y)}·E(X, Y). Důkaz: dosadit S_append, D(XY) = 2^{|X|}2^{|Y|} − 3^{u(X)}3^{u(Y)} a roznásobit (`ring`).

**Cíl 3 (`SB.E_eq`).** Pro libovolné semeno (X₀, Y₀) a každou dvojici (A, B) ze stromu existují a, b ≥ 0, že E(A, B) = 2^a·3^b·E(X₀, Y₀). Na stromu se tedy E mění jen o mocniny 2 a 3.

**Cíl 4 (`dvd_E_of_dvd`, `prime_dvd_E_of_dvd`).** Je-li m nesoudělné s 6, (A, B) ze stromu a m dělí S(AB) i D(AB), pak m dělí E(X₀, Y₀). Speciálně to platí pro každé prvočíslo p ≥ 5. Důkaz: S(A)·D(AB) − S(AB)·D(A) = E(A, AB) = 2^{|A|}E(A, B), takže m dělí 2^{|A|}·2^a·3^b·E(X₀, Y₀).

Pomocná tvrzení: D(w) je liché, když k ≥ 1 (`D_odd`). D(w) není dělitelné 3, když u ≥ 1 (`D_not_three_dvd`). **Pozor:** bez u ≥ 1 to neplatí, D(00) = 4 − 1 = 3. Zadání to říkalo jen s k ≥ 1. Pro stromy z [false], [true] je u ≥ 1 vždy splněno (`SB.christoffel_pos`).

**Cíl 5 (`rotate_iff`, `gcd_rotate`).** Rotace slova nemění D. Pro m nesoudělné s 6 platí: m dělí S i D slova, právě když dělí S i D jeho libovolné rotace. Jádro jsou dvě rovnosti:
* S(0w) = 2·S(w0) (`S_cons_false`),
* 3·S(1w) − 2·S(w1) = −D(1w) (`S_cons_true`).

Důsledek: když D(W) je nesoudělné s 6, je gcd(S(rotace W), D) = gcd(S(W), D). Pro obecné semeno: když W = AB obsahuje aspoň jedno `true`, pak g = gcd(S, D) libovolné rotace W je nesoudělné s 6 a dělí E(X₀, Y₀) (`gcd_rotate_dvd_E_of_ones`). To je přesně „g dělí E*(X₀, Y₀)“, kde E* je E bez mocnin 2 a 3.

**Cíl 6 (`E_seed`, `christoffel_gcd`).** E([false], [true]) = 0·(−1) − 1·1 = −1. Proto pro každé Christoffelovo slovo W a každou jeho rotaci je gcd(S, D) = 1.

**Cíl 7 (`iterate_formula`, `cycle_eq`).** Pro liché d a každé n ∈ ℤ: 2^k·T_d^k(n) = 3^u·n + d·S(w), kde w = pw d n k. Když T_d^k(n) = n, pak **n·D(w) = d·S(w)** (rovnice cyklu). Pro d = ±1 z toho plyne D(w) | S(w). Když navíc gcd(S, D) = 1, je D(w) = ±1 (`D_eq_pm_one_of_cycle`). Obecně pro liché d a gcd(S, D) = 1 vyjde D(w) | d (`D_dvd_d_of_cycle`, `christoffel_D_dvd`).

**Cíl 8 (`gersonides_plus`, `gersonides_minus`).** Gersonidova věta (1343):
* 2^k = 3^u + 1 jen pro (k, u) = (1, 0), (2, 1);
* 3^u = 2^k + 1 jen pro (k, u) = (1, 1), (3, 2).

V repu (`origin/research/loop:lean`) jsem ji nenašel (grep na Gersonid, Catalan, `2 ^ k = 3 ^ u + 1` a podobné). Důkaz je elementární, ale jinou cestou než navrhovalo zadání (moduly 3, 4 a rozklad na součin). Použil jsem zbytky po dělení 8, 16 a 5:
* 3^u mod 8 je 1 nebo 3. Když k ≥ 3, je 2^k ≡ 0 (mod 8), a 3^u + 1 ≡ 2 nebo 4. Spor, takže k ≤ 2.
* 3^u mod 16 je 1, 3, 9, 11 podle u mod 4. Když k ≥ 4, je 3^u = 2^k + 1 ≡ 1 (mod 16), tedy 4 | u. Pak 3^u = 81^q ≡ 1 (mod 5), takže 5 | 2^k. Spor, takže k ≤ 3.
* Zbytek jsou malé případy (`interval_cases`).

**Cíl 9 (hlavní věta).** Nejdřív symetrická klasifikace, která o znaménku nic nepředpokládá:

> **`classification`.** Nechť d = 1 nebo d = −1, n ∈ ℤ, T_d^k(n) = n a paritní slovo `pw d n k` je rotací Christoffelova slova. Pak d·n ∈ {0, 1, 2, −1, −5, −7, −10}.

Důkaz: gcd(S, D) = 1 (cíl 6), takže D = ±1 (cíl 7). Gersonides dá čtyři možné (k, u). Každé určuje jen pár slov (délky 1, 2, 3). Z rovnice n·D = d·S se dopočítá n.

Klasifikace je ostrá. Všech sedm hodnot nastane pro d = +1 (n = 0, cyklus {1, 2}, záporné cykly {−1} a {−5, −7, −10}) a zrcadlově pro d = −1 (`classification_sharp_plus`, `classification_sharp_minus`).

> **`main_plus` (d = +1).** Je-li n > 0, T_1^k(n) = n a `pw 1 n k` je rotací Christoffelova slova, pak n = 1 nebo n = 2.
>
> **`main_minus` (d = −1, filtrová kontrola).** Je-li n > 0, T_{−1}^k(n) = n a `pw (−1) n k` je rotací Christoffelova slova, pak n ∈ {1, 5, 7, 10}.

Věty `main_plus_realized` a `main_minus_realized` ukazují, že {1, 2}, {1} a {5, 7, 10} opravdu jsou takové cykly. Věta tedy pro 3n−1 nic špatně nevylučuje. Cyklus 3n−1 přes 17 (délka 11) do třídy nepatří: jeho slovo 11110111000 má S = 2363, D = −139 a gcd(S, D) = 139.

Věty nemají žádné další předpoklady. Nepoužívá se ověření malých čísel, `hX` ani numerické meze. Nepředpokládá se ani k ≥ 1, ani minimální perioda.

**Cíl 10, volitelný (`Floor.lean`), hotový důkazem.** Repo definuje písmena otočeného mechanického slova přes floor: `cl A m r j = ⌊(j+r+1)A/m⌋ − ⌊(j+r)A/m⌋` (`lean/Cycles/BlockChristoffelCore.lean`). Definici jsem zkopíroval (ne importoval) a `cw a m r` je slovo, které má na pozici j písmeno `true`, právě když `cl a m r j = 1`.
* `cw_append`: když a₂m₁ = a₁m₂ + 1 (Fareyovi sousedé), je cw(a₁+a₂, m₁+m₂) = cw(a₁, m₁)·cw(a₂, m₂). Jádro jsou čtyři celočíselné nerovnosti (`floor_left`, `floor_right`).
* `cw_rotate`: rotace o r je posun r v `cl`.
* **`isChristoffel_iff_cw`**: W je Christoffelovo, právě když W = cw(a, m, 0) pro nějaká 1 ≤ m, a ≤ m s gcd(a, m) = 1. Směr „⇐“ jde přes Bézoutovu rovnost a indukci podle m₁ + m₂.
* `main_plus_cw`, `main_minus_cw`: hlavní věta ve znění s `cl` z repa. Když paritní slovo je j ↦ (cl a m r j = 1) s gcd(a, m) = 1, pak pro d = +1 je n ∈ {1, 2} a pro d = −1 je n ∈ {1, 5, 7, 10}.

Python to nezávisle potvrdil: strom do délky 24 dá přesně 179 slov, a to jsou všechna slova cw(a, m) s gcd(a, m) = 1, 0 < a < m ≤ 24.

**Cíl 11, volitelný: neudělán.** Délková mez z hloubky 2 (oba bloky aspoň dvakrát) v době mé práce ještě neměla sepsaný důkaz (složka `hloubka-2` měla jen skripty, nerovnost (*) D² < d²·2^{K−U}·3^U v hlavičce `t2_mez.py`). Meze T0022 a T0046 z repa stojí na balíčku `collatz` (Marshall). Ten zadání do tohoto projektu zakázalo přidávat. Formalizace by tedy potřebovala jiný projekt.

## 3. Kde vstupuje d = +1

* **Cíle 1–6:** vůbec ne. Jde jen o slova a čísla S, D, E.
* **Cíl 7:** rovnice n·D = d·S platí pro každé liché d. Pro d = ±1 se použije jen to, že d je jednotka (D | d·S ⇒ D | S). Pro +1 i −1 je to totéž.
* **Cíl 8:** Gersonides je tvrzení o číslech 2^k a 3^u, bez d. Dokazuje obě strany. Strana 2^k > 3^u má jedno řešení s u ≥ 1, strana 3^u > 2^k má dvě.
* **Cíl 9:** až tady. Klasifikace je symetrická: množina hodnot d·n je pro d = +1 i d = −1 stejná (to odpovídá T_{−1}(n) = −T_{+1}(−n)). Kladnost n vybere znaménko D. Pro d = +1 musí být D = +1, tedy strana 2^k > 3^u, a tam je jen (k, u) = (2, 1), tedy cyklus {1, 2}. Pro d = −1 musí být D = −1, strana 3^u > 2^k, a tam jsou dvě řešení: (1, 1) dá {1}, (3, 2) dá {5, 7, 10}.

Celý rozdíl mezi 3n+1 a 3n−1 je tedy v tom, kolik řešení má |2^k − 3^u| = 1 na každé straně přímky u = k·log₃2.

## 4. Filtr

* **(a) 3n−1.** Projde. Stejný důkaz pro 3n−1 dá přesně {1} a {5, 7, 10}. Je to dokázáno v Leanu (`main_minus` a `main_minus_realized`).
* **(b) Kde se použije +1.** Jen v posledním kroku: znaménko n·D = S s n > 0 a S ≥ 0 vybere D = +1, a Gersonides na této straně dá jediný cyklus.
* **(c) Falešné rozlišení?** Částečně ano. Rozdíl ±1 je tu přesně známý mechanismus „vynucených cyklů“ |D| = 1 (Gersonides; viz `kolo2/lit-collatz` a `kolo2/aritm`, oddíl 4.1). Nové je jen to, že pro Christoffelova slova je gcd(S, D) = 1 dokázáno strukturálně (E = −1), takže jiný než vynucený cyklus v této třídě nemůže být. Pro obecná slova to neplatí: cyklus 3n−1 přes 17 má gcd 139. Kdo chce jít za Christoffelova slova, musí řešit případ gcd(S, D) > 1. Tam toto jádro samo nepomůže. Hloubka 2 to dělá přes gcd | E* a meze pro |E|.
* **(d) 3n+5.** Pro libovolné liché d dá jádro D | d (`christoffel_D_dvd`). Pro 3n+5 tedy |D| ∈ {1, 5}. To sedí s existujícími Christoffelovými cykly 3n+5: cyklus přes 1 (slovo 100, D = 8 − 3 = 5) a cyklus {23, 37, 58, 29, 46} (rotace 01011, D = 32 − 27 = 5). Kernel to ověřil pro 23 v `Check.lean` (`pw 5 23 5 = (cw 3 5 0).rotate 3` a D = 5). Python prošel všechny cykly s |n| ≤ 20 000 pro d = 1, −1, 5, 7, 13 (`overeni_sde_vystup.txt`, bod 7). U každého Christoffelova cyklu platí D | d a pro d = ±1 sedí klasifikace. Pro 5n+1 jádro nic neříká (je o rovnici cyklu pro 3).

## 5. Kontroly

* `lake build`: 6 modulů, čistý build bez Mathlibu 44 s. Žádná varování.
* `lean/Check.lean` vypíše definice, znění všech vět, malé příklady (`#eval` a `decide`) a axiomy. Výstup je v `lean/check_output.txt`. `#print axioms` ukazuje jen `propext`, `Classical.choice`, `Quot.sound`. Některé věty (S_append, E_left, …) potřebují ještě méně a příklady realizace cyklů žádné.
* `lake env leanchecker` na každém ze šesti modulů s obsahem: návratový kód 0 (`lean/leanchecker_output.txt`). Pro neexistující modul vrátí kód 1, nástroj tedy opravdu něco dělá. Kořenový modul `ChristoffelCycles` jen importuje ostatní. Na něm leanchecker vzal přes 13 GB RAM a jádro OS ho dvakrát ukončilo. Plnou kontrolu `--fresh` jsem podle zadání nespouštěl.
* Grep na `sorry`, `native_decide`, `axiom`, `admit`, `implemented_by`, `extern` v projektu nic nenajde.
* Kernel při psaní chytil jednu moji chybu v příkladu: slovo cyklu 23 pro 3n+5 je rotace 01011 o 3, ne o 1.
* `overeni_sde.py` (výstup `overeni_sde_vystup.txt`) nezávisle a přesnou aritmetikou ověřuje: tvar S, S_append, E_left, E_right (16 129 dvojic), strom do délky 24 (E = −2^a 3^b, gcd(S, D) = 1 i pro rotace, shoda s floor definicí, úplnost), Gersonida pro k ≤ 400, rovnici cyklu na 16 známých cyklech a sčítání cyklů pro pět hodnot d.

## 6. Jak build zopakovat

```
cd research/novy-pohled/kolo2/hloubka-3/lean
export PATH=$HOME/.elan/bin:$PATH
lake exe cache get          # stáhne Mathlib v4.35.0-rc3 (jednou)
lake build                  # asi 45 s po stažení cache
lake env lean Check.lean    # výpis vět a axiomů (porovnej s check_output.txt)
for m in Basic Gcd Cycle Gersonides Main Floor; do lake env leanchecker ChristoffelCycles.$m; done
cd .. && python3 overeni_sde.py
```

Projekt je samostatný: `lakefile.toml`, `lean-toolchain` a `lake-manifest.json` jsou podle `kolo2/f2x-lean/lean`, jen s Mathlibem (bez balíčku `collatz`). Já jsem místo `lake exe cache get` použil pevné odkazy (`cp -al`) na už stažené balíčky z `f2x-lean/lean/.lake/packages`. Složka `.lake/` je v `.gitignore`.

Moduly:
* `Basic.lean`: ones, S, D, E, S_eq_sum, S_append, E_left, E_right, SB, SB.E_eq (cíle 1–3);
* `Gcd.lean`: dělitelnost, lichost D, rotace, gcd, E_seed, christoffel_gcd (cíle 4–6);
* `Cycle.lean`: Td, pw, rovnice cyklu, D = ±1, D | d (cíl 7);
* `Gersonides.lean`: cíl 8;
* `Main.lean`: IsChristoffel, klasifikace, hlavní věty, realizace (cíl 9);
* `Floor.lean`: floor definice z repa, Fareyův rozklad, úplná charakterizace (cíl 10).

## 7. Literatura a původnost

* K. Knight, *Collatz high cycles do not exist*, Discrete Mathematics 349(3) (2026), 114812. Podle popisu jiných autorů ukazuje, že horní Christoffelova slova popisují „vysoké“ racionální cykly dané délky a hustoty a že žádný z nich není celočíselný. **Nečetl jsem**, takže nevím, zda používá E-invariant nebo gcd(S, D) = 1.
* C. Fernández, S. Ibáñez, *Christoffel words as extremal structures in Collatz dynamics*, arXiv:2607.24844 (2026). Četl jsem jen abstrakt: Christoffelova slova jsou až na rotaci jediná maxima funkcionálu C_min na slovech dané délky a hustoty.
* Gersonides (Levi ben Gerson, 1343): klasika, viz `kolo2/lit-obory`, oddíl 2.3.
* To, že Sternův–Brocotův (Christoffelův) strom dá přesně dolní Christoffelova slova, je známá věta kombinatoriky slov (Berstel, Lauve, Reutenauer, Saliola, *Combinatorics on Words: Christoffel Words and Repetitions in Words*, 2008; z paměti, nečetl jsem znovu). Tady je dokázaná formálně.

Samotné jádro (E(X, XY) = 2^{|X|}E, E(XY, Y) = 3^{u(Y)}E, E(0, 1) = −1 ⇒ gcd(S, D) = 1) jsem v literatuře nehledal do hloubky. To má na starosti hloubka 1. „Nenašel jsem“ zde neznamená „nové“.

## 8. Tabulka nápadů

| nápad | kde vstupuje +1 | filtr | stav | skóre |
|---|---|---|---|---|
| Lean: E-invariant na stromu, gcd(S, D) = 1 pro Christoffelova slova a rotace, rovnice cyklu, Gersonides, hlavní věta (žádný kladný Christoffelův cyklus 3n+1 kromě {1, 2}) | až v posledním kroku: n > 0 vybere D = +1, Gersonides na straně 2^k > 3^u dá jen (2, 1) | projde: pro 3n−1 věta dá přesně {1} a {5, 7, 10} (dokázáno) | dokázáno (Lean, leanchecker) | 1 (známý výsledek, Knight 2026; 2 jen pokud hloubka 1 jádro v literatuře nenajde) |
| Symetrická klasifikace d·n ∈ {0, 1, 2, −1, −5, −7, −10} pro d = ±1, ostrá | nikde; symetrie (d, n) ↦ (−d, −n) | projde (symetrická z konstrukce) | dokázáno | 1 |
| Strom = floor definice z repa (`isChristoffel_iff_cw`), hlavní věta ve znění s `cl A m r j` | nikde (kombinatorika slov) | nelze určit (o ±1 neříká nic) | dokázáno | 1 (známá věta, formálně nová v repu) |
| Obecné d: pro Christoffelův cyklus D | d (3n+5: \|D\| ∈ {1, 5}) | nikde; d je jen číslo v rovnici cyklu | projde (existující Christoffelovy cykly 3n+5, 3n+7, 3n+13 to splňují) | dokázáno + spočítáno | 1 |
| Poznatek: celý rozdíl ±1 je v tomto jádru jen počet řešení \|2^k − 3^u\| = 1 (vynucené cykly) | Gersonides | částečně: jde o známou cestu přes malá čísla (bod c) | dokázáno (jako struktura důkazu) | 1 |

## 9. Soubory

* `README.md`: tato zpráva.
* `overeni_sde.py`, `overeni_sde_vystup.txt`: nezávislá kontrola v Pythonu.
* `lean/`: Lean projekt (`lakefile.toml`, `lean-toolchain`, `lake-manifest.json`, `ChristoffelCycles.lean`, `ChristoffelCycles/*.lean`, `Check.lean`, `check_output.txt`, `leanchecker_output.txt`).
