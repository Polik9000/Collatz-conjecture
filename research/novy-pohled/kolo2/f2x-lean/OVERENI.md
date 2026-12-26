# Ověření zprávy f2x-lean (oponent)

**Krátce.** Lean důkazy jsou v pořádku. Postavil jsem je znovu načisto a prošly. Výpis vět a axiomů je stejný jako ve zprávě. Python skript dává stejná čísla a nezávislá druhá implementace to potvrzuje. Našel jsem dvě slabiny ve výkladu, chyby v důkazech ne:

1. U klasifikace je filtr 3n−1 označený jako „částečně“. Správně je **neprojde** (důvody v oddílu 3).
2. Věta „maximum doby zastavení roste zhruba jako 3,3·d“ je zavádějící. Podíl max/d pořád roste (2,6 při d = 8, 3,7 při d = 28). Data odpovídají spíš růstu jako d^1,3 nebo d·ln d (oddíl 4).

Žádný nápad nemá skóre ≥ 2. Proto jsem podle zadání nedělal webovou kontrolu původnosti. Citace literatury tedy zůstávají neověřené (oddíl 5).

---

## 1. Co jsem zopakoval

**Lean (spočítáno).** Zkopíroval jsem `lakefile.toml`, `lake-manifest.json`, `lean-toolchain` a čtyři soubory `.lean` do prázdné složky ve scratchpadu. Mathlib byl napojený odkazem na už stažené balíčky. Pak:

* `lake build`: všechny tři moduly se přeložily znovu (F2xCollatz 9,4 s, F2xGeneral 8,2 s, F2xCycles 8,4 s). Bez chyb.
* `lake env lean Check.lean`: výstup je **bajt po bajtu stejný** jako `check_output.txt`. U všech 9 vypsaných vět jsou axiomy jen `propext`, `Classical.choice`, `Quot.sound`.
* `lake env leanchecker M` pro všechny tři moduly: návratový kód 0. Kontrola, že nástroj opravdu něco dělá: u neexistujícího modulu vrátí kód 1.
* Úplnou kontrolu `leanchecker --fresh` (ta znovu prověří i celý Mathlib) jsem po 22 minutách zastavil. Brala 7 GB paměti a neskončila. Tuhle silnější kontrolu tedy nemám.
* Grep na `sorry`, `native_decide`, `admit`, `axiom`, `implemented_by`, `extern`, `unsafe`, `opaque`, `set_option` v souborech `.lean`: nic.
* Manifest je stejný jako v `/lean` repa (Mathlib c55e6e78…), chybí jen balíček `collatz`. Toolchain `v4.35.0-rc3` sedí.
* Počty řádků 235 + 260 + 302 sedí.

**Vlastní kontrola, že věty nejsou prázdné** (soubor `oponent_kontrola_overeni.lean`, prošel, jen standardní axiomy):

* T(0) = 0. Proto je předpoklad f ≠ 0 v hlavní větě nutný.
* Pro d = x² + x + 1 platí T_d(1) = x a T_d(x) = 1. To je netriviální 2-cyklus.
* Z věty `classification` pak plyne, že x² + x + 1 není mocnina x + 1. Směr ⟹ se tedy dá opravdu použít.
* Směr ⟸ pro d = (x+1)³ dá „jen cykly {0} a {d}“.
* V ℤ (zkrácené 3x+1, `decide`): −5 → −7 → −10 → −5, 1 → 2 → 1, −1 → −1. K tomu viz oddíl 3.

**Python (spočítáno).** `nice python3 f2x_check.py 18` doběhl za 57 s. Výstup se od `f2x_check_output.txt` liší jen v řádcích s časem.

**Nezávislá druhá implementace** (`nezavisla_kontrola_overeni.py`, výstup `nezavisla_kontrola_overeni_output.txt`):

* A. Maximum doby zastavení jsem spočítal vektorově v numpy, jiným kódem. Pro d ≤ 18 sedí přesně (max k, max k+u i počet f s maximem). Pokračoval jsem až do d = 28 (oddíl 4).
* B. Klasifikace: periodické body T_d jsem hledal jinak (opakovaně jsem bral obraz celé množiny {deg ≤ deg d}, dokud se nepřestal měnit). Rozklad d jsem počítal v sympy nad GF(2). U všech 1024 hodnot d (d(0) = 1, deg d ≤ 10) platí: jen triviální cykly ⟺ d = (x+1)^e. Žádný nesouhlas.
* C. Primitivní cykly (gcd v sympy): všech 512 hodnot d nesoudělných s x(x+1) a deg d ≤ 10 má primitivní cyklus. Sedí.
* D. Bonus s větším násobitelem p: výsledky jsou stabilní. Při 20 000 krocích a hranici stupně 1000 (místo 5000 a 300) vyjde stejný počet cyklů. Počet „utekla“ je stejný (517, 1652, 1838) nebo skoro stejný (97 místo 98 a 1 dráha bez výsledku).

Skript `f2x_check.py` nemá chybu. Je jen zbytečně pomalý: `clmul(p, f)` prochází bity f místo bitů p. Opravenou verzi proto nepřikládám.

## 2. Důkazy: hledání mezer

* **Hlavní věta `collatz_F2X`.** Znění odpovídá zadání. T je určené dvěma definičními rovnostmi `X_mul_T_of_dvd` a `X_mul_T_of_not_dvd`. Příklad T⁴(x²+1) = 1 je dokázaný. Mezeru jsem nenašel. Indukce podle stupně a klíčový krok T(1 + xh) = 1 + (x+1)h jsou v Leanu úplné.
* **Odhad `collatz_F2X_bound`** (2k ≤ d(d+3)): dokázaný v Leanu. Odhad d² + 2d pro nezkrácené zobrazení je jen na papíře, v Leanu není. Úvaha je ale správná: každý pokles stupně z n stojí nejvýš 2n + 1 nezkrácených kroků a součet přes n = 1, …, d je d² + 2d. Data to splňují (max 180 při d = 28, odhad 840). Že jde „přesně o odhad HMYZ“, jsem bez webu neověřil.
* **Past, klasifikace, primitivní cykly.** Lean důkazy prošly a náčrt v README (oddíl 4) jim odpovídá. Tvrzení o ℤ v oddílu 4 a v souhrnu jsem ověřil ručně a platí: pro prvočíslo p ≠ 3, p | k plyne z p | T(n) i p | n. U lichého n je totiž p | 3n + k, tedy p | 3n, tedy p | n. U sudého n je T(n) = n/2.
* **„Proč to v ℤ nejde“.** Výpočet 2^a·m − 1 → 3^a·m − 1 po a lichých krocích je správný a známý.

## 3. Filtr 3n−1: kde je chyba

**Hlavní věta, primitivní cykly, (3/2)^a:** označení „neprojde“ je správné. Nad F₂ je −1 = +1, takže analog 3n−1 je totéž zobrazení.

**Klasifikace: „částečně“ je špatně, správně je neprojde.** Tři důvody:

1. **Analog výroku v ℤ znaménko vůbec nevidí.** Poctivý analog v ℤ zní: „3x + k má jen cykly k · (cykly 3x+1), právě když k = 3^e.“ Zobrazení n ↦ −n převádí 3x + k na 3x − k a cykly na cykly. Výrok je tedy pro k a −k stejný už z definice. Rozlišit 3n+1 od 3n−1 nemůže.
2. **Doslovný analog pro d = 1 v ℤ neplatí.** Nad F₂[x] se splývají cykly, které jsou v ℤ různé. Pevný bod −d a cyklus {d, 2d} se v F₂[x] slijí do jednoho pevného bodu d. V ℤ platí T(d) = (3d + d)/2 = 2d, ale nad F₂ je (x+1)d + d = x·d, tedy T_d(d) = d. Výrok „jen cykly {0} a {d}“ tedy v ℤ neplatí pro žádné liché d, protože {d, 2d} je cyklus vždy. Pro d = 1 navíc existují záporné cykly {−5, −7, −10} a cyklus přes −17 (tj. cykly 3n−1 na kladných číslech). Kdyby se důkaz přenesl doslova, „dokázal“ by, že 3n−1 nemá netriviální cykly. To je přesně případ, který má filtr (a) zachytit.
3. **Slovník ℤ → F₂[x] není homomorfismus.** Agent to sám ukazuje (5 ↦ (x+1)², takže 3x+5 má jen triviální cykly, kdežto v ℤ má cykly přes 1, 5, 19, 23, 187, 347). Další příklad: 4 = 3 + 1 jde na x, ale 4 = 2·2 by mělo jít na x².

Věta sama je správná. Ukazuje ale jen to, co hlavní věta: rozhoduje konečná past (lichý krok nezvětší stupeň). Rozdíl +1/−1 v ní není.

**Část (c) filtru (falešné rozlišení).** Souhlasím, že důkaz nepoužívá počítačové ověření malých čísel.

## 4. Čísla o době zastavení

Spočítáno (`nezavisla_kontrola_overeni_output.txt`, část A). M(d) je maximum počtu kroků zkráceného T přes všechna f stupně d.

| d | M(d) | M(d)/d | M(d)/(d·ln d) | M(d)/d^1,3 | M(d)/d^1,5 |
|---|---|---|---|---|---|
| 8 | 21 | 2,63 | 1,26 | 1,41 | 0,93 |
| 12 | 35 | 2,92 | 1,17 | 1,38 | 0,84 |
| 16 | 51 | 3,19 | 1,15 | 1,39 | 0,80 |
| 18 | 59 | 3,28 | 1,13 | 1,38 | 0,77 |
| 20 | 71 | 3,55 | 1,19 | 1,45 | 0,79 |
| 24 | 88 | 3,67 | 1,15 | 1,41 | 0,75 |
| 28 | 104 | 3,71 | 1,12 | 1,37 | 0,70 |

* Podíl M(d)/d stále roste, takže „roste zhruba jako 3,3·d“ není růstový zákon. Je to jen hodnota podílu při d = 18.
* Sklon v logaritmických souřadnicích mezi d = 8 a d = 28 vychází 1,28. Data sedí stejně dobře na asi 1,4·d^1,3 i na asi 1,15·d·ln d. Lineární růst ani růst d^1,5 nesedí. Rozhodnout to z d ≤ 28 nejde (hypotéza).
* Agent sám píše „jestli je maximum lineární, nevím“. Chyba je tedy jen ve formulaci, ne v datech. Lean odhad d(d+3)/2 platí (skript ho kontroluje u každého f) a je daleko nad daty.

## 5. Literatura

Žádný nápad nemá skóre ≥ 2, takže webová kontrola původnosti podle zadání nebyla potřeba a nedělal jsem ji. Tyto údaje proto zůstávají **neověřené**:

* že HMYZ (2008) mají odhad d² + 2d a definují zobrazení stejně,
* tvar odhadu (2d)^1,5 + d u Alona, Behajainy a Parana,
* údaj o cyklu délky 8 u Nicholse,
* že klasifikace (d = (x+1)^e) není v práci Behajaina–Paran (arXiv:2312.00390) nebo jinde.

Agent u všech poctivě napsal, že četl jen abstrakty nebo citace. Klasifikaci a primitivní cykly za nové nevydává. To je v pořádku.

## 6. Opravená tabulka

| nápad | kde vstupuje +1 | filtr (opraveno) | stav | skóre agenta → opravené |
|---|---|---|---|---|
| Formální důkaz věty HMYZ (Lean) | deg d = 0, deg(x+1) = deg x; −1 = +1 | neprojde | dokázáno, znovu ověřeno (build, Check, leanchecker) | 1 → 1 |
| Klasifikace d = (x+1)^e | d = 1 = (x+1)⁰, konečná past | **neprojde** (ne „částečně“): analog v ℤ je symetrický vůči d ↦ −d a doslova v ℤ neplatí ani pro d = 1 | dokázáno, znovu ověřeno; Python nezávisle potvrzen (1024 d) | 1 → 1 (oslabeno: špatně označený filtr) |
| Analog Lagariasovy domněnky o primitivních cyklech | jen konečná past | neprojde | dokázáno; tvrzení o ℤ ověřeno ručně; Python potvrzen (512 d) | 1 → 1 |
| (3/2)^a proti stupni | nikde (archimedovská velikost) | neprojde | přeformulování, známé | 0 → 0 |
| Odhad d(d+3)/2 a data o maximu | — | nelze určit | Lean odhad ověřen; „≈ 3,3·d“ je zavádějící, do d = 28 roste M(d)/d z 2,6 na 3,7 | 0 → 0 (oslabeno) |
| Větší násobitel p | — | nelze určit | spočítáno, stabilní vůči změně hranice i počtu kroků | 0 → 0 |

## Soubory oponenta

* `OVERENI.md` (tato zpráva)
* `oponent_kontrola_overeni.lean`: kontrola, že věty nejsou prázdné. Spuštění: zkopírovat do `lean/`, pak `lake build` a `lake env lean oponent_kontrola_overeni.lean`.
* `nezavisla_kontrola_overeni.py` a výstup `nezavisla_kontrola_overeni_output.txt`: běh `nice python3 nezavisla_kontrola_overeni.py 28` trval asi 10 minut (většinu času zabrala část D).
