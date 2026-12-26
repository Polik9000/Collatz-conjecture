# Collatz nad F₂[x]: formální důkaz v Leanu

**Výsledek v jedné větě.** V Leanu 4 s Mathlibem je dokázáno, že polynomiální analog Collatzova zobrazení nad F₂[x] pošle každý nenulový polynom do 1. Navíc je formálně dokázaná klasifikace: analog „3x + d“ má jen triviální cykly právě tehdy, když d je mocnina x + 1. Žádné `sorry`, žádné `native_decide`, žádné nové axiomy.

Matematicky nic z toho není velký objev. Hlavní věta je známá (Hicks, Mullen, Yucas, Zavislak 2008) a klasifikace má krátký důkaz. Cenné je hlavně to, že je to strojově ověřené a že je vidět přesné místo, kde se použije d = 1.

---

## 1. O co jde

Polynomy nad F₂ mají koeficienty 0 a 1 a počítá se v nich modulo 2. Například (x + 1)² = x² + 1, protože 2x = 0. Slovník k celým číslům:

| celá čísla | F₂[x] |
|---|---|
| 2 | x |
| 3 = 2 + 1 | x + 1 |
| n je sudé | x dělí f, tj. f(0) = 0 |
| n je liché | f(0) = 1 |
| velikost n | stupeň f |

Zobrazení (zkrácená verze, jako T(n) = (3n+1)/2):

* T(f) = f/x, když x dělí f,
* T(f) = ((x+1)·f + 1)/x jinak.

Ve druhém případě je f(0) = 1, takže (x+1)f + 1 má absolutní člen 1 + 1 = 0 a dělení vyjde beze zbytku.

Příklad: x² + 1 → x² + x + 1 → x² → x → 1. To jsou 4 kroky.

## 2. Co přesně je dokázáno (znění v Leanu)

Soubory jsou v `lean/`. Výpis níže je přímo výstup `lake env lean Check.lean` (uložený v `check_output.txt`).

Definice:

```lean
abbrev P := Polynomial (ZMod 2)

noncomputable def T (f : P) : P :=
  if X ∣ f then f /ₘ X else ((X + 1) * f + 1) /ₘ X
```

`/ₘ` je dělení monickým polynomem v Mathlibu. Aby bylo jasné, že definice dělá, co má, jsou dokázané dvě rovnosti, které T určují jednoznačně (x není dělitel nuly):

```lean
X_mul_T_of_dvd     : ∀ {f : P}, X ∣ f → X * T f = f
X_mul_T_of_not_dvd : ∀ {f : P}, ¬X ∣ f → X * T f = (X + 1) * f + 1
```

**Hlavní věta** (soubor `F2xCollatz.lean`):

```lean
theorem collatz_F2X (f : Polynomial (ZMod 2)) (hf : f ≠ 0) : ∃ k : ℕ, T^[k] f = 1
```

**Totéž s odhadem počtu kroků**:

```lean
theorem collatz_F2X_bound (f : Polynomial (ZMod 2)) (hf : f ≠ 0) :
    ∃ k : ℕ, 2 * k ≤ f.natDegree * (f.natDegree + 3) ∧ T^[k] f = 1
```

Stačí tedy nejvýš d(d+3)/2 kroků, kde d = deg f. Stejný důkaz dává pro nezkrácené zobrazení (lichý krok f ↦ (x+1)f + 1 bez dělení) odhad d² + 2d. To je přesně odhad, který Alon, Behajaina a Paran připisují Hicksovi a spol.

**Zobecnění na „3x + d“** (soubory `F2xGeneral.lean`, `F2xCycles.lean`). Pro d s d(0) = 1 je

* T_d(f) = f/x, když x dělí f,
* T_d(f) = ((x+1)·f + d)/x jinak.

T = T_1 (věta `Td_one`, platí z definice). Dokázané věty:

```lean
-- d je vždy pevný bod (analog: -d je pevný bod 3x+d; nad F₂ je -d = d)
Td_self : ∀ {d : P}, ¬X ∣ d → Td d d = d

-- každá dráha od jistého okamžiku leží v konečné množině {deg ≤ deg d}
Td_eventually_trapped : ∀ {d : P}, ¬X ∣ d → ∀ (f : P),
  ∃ N, ∀ (k : ℕ), N ≤ k → natDegree ((Td d)^[k] f) ≤ natDegree d

-- násobky d se chovají jako původní problém a dojdou do d
Td_mul_reaches : ∀ {d : P}, ¬X ∣ d → ∀ {h : P}, h ≠ 0 → ∃ k, (Td d)^[k] (d * h) = d

-- KLASIFIKACE: jen cykly {0} a {d}  ⟺  d je mocnina x+1
classification : ∀ {d : P}, ¬X ∣ d →
  ((∀ (f : P), (∃ k, 0 < k ∧ (Td d)^[k] f = f) → f = 0 ∨ f = d) ↔ ∃ e, d = (X + 1) ^ e)

-- analog Lagariasovy domněnky o primitivních cyklech (tady věta)
primitive_cycle_exists : ∀ {d : P}, ¬X ∣ d → IsCoprime (X + 1) d →
  ∃ f, f ≠ 0 ∧ IsCoprime f d ∧ ∃ k, 0 < k ∧ (Td d)^[k] f = f

-- druhý důkaz hlavní věty: z pasti pro d = 1
collatz_F2X' : ∀ (f : (ZMod 2)[X]), f ≠ 0 → ∃ k, T^[k] f = 1
```

**Axiomy.** Pro všechny hlavní věty vypíše `#print axioms` jen `[propext, Classical.choice, Quot.sound]`. To jsou standardní axiomy Leanu a Mathlibu. Klasická logika je potřeba už v definici T (podmínka „x dělí f“).

**Další kontrola.** Nezávislý kontrolor jádra `leanchecker` znovu prověřil všechny tři moduly (každý zvlášť): návratový kód 0. Grep na `sorry`, `native_decide`, `axiom`, `admit`, `implemented_by`, `extern` nic nenajde.

## 3. Myšlenka důkazu hlavní věty

Indukce podle stupně. Vezmeme nenulové f stupně n.

1. **x dělí f.** Pak f = x·g a T(f) = g. Stupeň klesl o 1.
2. **f = 1.** Hotovo.
3. **f(0) = 1, f ≠ 1.** Pak f + 1 má nulový absolutní člen, takže f + 1 = x^a · m, kde a ≥ 1 a x nedělí m.
   * Klíčová rovnost: T(1 + x·h) = 1 + (x+1)·h. Ověření: (x+1)(1 + xh) + 1 = x + x(x+1)h, protože 1 + 1 = 0.
   * Po a lichých krocích tedy T^a(f) = 1 + (x+1)^a · m.
   * Stupeň se nezměnil: deg((x+1)^a m) = a + deg m = deg(x^a m). **Tady je celé tajemství:** x + 1 má stejný stupeň jako x. Násobení „trojkou“ polynom nezvětší.
   * Absolutní člen je 1 + 1·m(0) = 1 + 1 = 0. Další krok je tedy sudý a stupeň klesne o 1.

Takže nejvýš za a + 1 ≤ n + 1 kroků klesne stupeň o 1. Sečtením (2 + 3 + … + (n+1)) vyjde odhad n(n+3)/2.

V celých číslech je stejný krok dobře známý: n = 2^a m − 1 (m liché) jde po a lichých krocích na 3^a m − 1. Jenže 3^a m je (3/2)^a-krát větší než 2^a m. V F₂[x] je „poměr velikostí“ 1, v ℤ je 3/2. To je přesně to, co v ℤ chybí.

## 4. Klasifikace a primitivní cykly (důkaz na papíře, v Leanu ověřený)

**Past.** Když deg f > deg d, funguje stejný argument jako výše (s posunem f + d místo f + 1). Stupeň tedy klesá, dokud není deg f ≤ deg d. Množina {deg ≤ deg d} je navíc invariantní: lichý krok dá stupeň nejvýš max(deg f + 1, deg d) − 1. Proto jsou všechny dráhy nakonec periodické a všechny cykly leží v této konečné množině.

**Pro d = 1** je past {deg ≤ 0} = {0, 1}. Nula se z nenulového f nedá dostat (věta `T_ne_zero`). Zbývá jen 1. To je druhý důkaz hlavní věty (`collatz_F2X'`). **Tady přesně vstupuje d = 1: deg d = 0, takže past je triviální.**

**Klasifikace: jen cykly {0} a {d} ⟺ d = (x+1)^e.**

* ⟸: Indukce podle e. Pro e = 0 je to hlavní věta. Pro e ≥ 1: po každém lichém kroku je výsledek dělitelný x + 1 (protože (x+1) dělí d) a dělitelnost x + 1 se zachovává. Cyklus, který má lichý krok, proto celý leží v (x+1)·F₂[x]. Vydělený x + 1 je to cyklus pro d/(x+1) (věta `Td_mul'`: T_{cq}(c·h) = c·T_q(h)). Cyklus bez lichého kroku splňuje x^k f = f, takže f = 0.
* ⟹: Má-li d prvočinitel q, který nedělí x + 1, pak násobky q jsou uzavřené na vzory: když q dělí T_q(g), dělí q i g. Dráha bodu 1 pod T_q se tedy nikdy nedotkne násobku q. Je nakonec periodická (past), takže vede do cyklu bez násobků q. Ten vynásobený d/q je netriviální cyklus T_d. Kdo nemá takový prvočinitel, je mocnina x + 1 (F₂[x] je obor s jednoznačným rozkladem a jediná jednotka je 1).

**Primitivní cykly.** Lagarias (1990) vyslovil domněnku: pro každé k > 0 nesoudělné s 6 má 3x + k aspoň jeden *primitivní* cyklus, tj. cyklus z čísel nesoudělných s k. (Znám ji jen ze sekundárních zdrojů, viz literaturu.) Analog nad F₂[x], kde „nesoudělné s 6“ znamená „nesoudělné s x(x+1)“, je snadná věta `primitive_cycle_exists`: dráha bodu 1 zůstává nesoudělná s d a je nakonec periodická. V ℤ platí první část stejně (pro prvočíslo p ≠ 3, p | k: když p dělí T(n), dělí i n). Chybí ale druhá část: nevíme, že dráha bodu 1 je omezená. To je opět problém „3/2 > 1“.

## 5. Filtr 3n+1 proti 3n−1

**(a) Stejný výpočet pro d = −1.** V F₂ je −1 = +1. Analog 3n−1 je tedy *totéž zobrazení* jako analog 3n+1. Všechno, co je tu dokázané, „platí i pro 3n−1“. Není to spor, protože v F₂[x] žádné odlišné 3n−1 neexistuje. Ale znamená to, že tento svět znaménko vůbec nevidí. Filtrem tedy jako cesta k 3n+1 **neprojde**.

**(b) Kde se použije d = +1.** Na dvou místech:

1. deg d = 0, takže past {deg ≤ deg d} ∖ {0} je jen {1};
2. v klasifikaci je d = 1 = (x+1)⁰, tedy mocnina „trojky“.

Obojí stojí na tom, že lichý krok nezvětšuje stupeň (deg(x+1) = deg x). To je vlastnost „velikosti“ v F₂[x]: stupeň je nearchimedovská velikost a |x + 1| = |x|. V ℤ je |3| > |2|. Žádná vlastnost specifická pro +1 v ℤ se tu nepoužije.

**(c) Falešné rozlišení.** Nehrozí: důkaz nepoužívá počítačové ověření malých čísel. Je to ale známá cesta. Analog je vyřešený od roku 2008 a překážka při přenosu do ℤ (růst (3/2)^a) je známá.

**(d) Bonus 3n+5 a 5n+1.** Slovník 2 ↦ x, 3 ↦ x+1 není homomorfismus okruhů. Číslo 5 = 4 + 1 by podle dvojkových číslic šlo na x² + 1 = (x+1)². Podle 5 = 2 + 3 by šlo na x + (x+1) = 1. „Analog 3x+5“ tedy není dobře definovaný. V první volbě je to mocnina x + 1, takže má podle klasifikace jen triviální cykly. Přitom 3x+5 v ℤ má cykly přes 1, 5, 19, 23, 187, 347. Pro divergenci (analog 5n+1) viz výpočet 4 níže: násobitel stupně 2 je „kritický“ (lichý krok +1, sudý −1) a stupeň 3 dráhy většinou pošle do nekonečna.

## 6. Výpočty (Python, přesná aritmetika)

Skript `f2x_check.py`, výstup `f2x_check_output.txt`. Polynom je celé číslo, bit i = koeficient u x^i. Násobení je XOR bez přenosu. Doba běhu je asi 1 minuta.

**1. Nejdelší doba zastavení podle stupně** (všech 2^d polynomů stupně d, d ≤ 18). Spočítáno:

| d | max kroků T | d(d+3)/2 (Lean) | max kroků nezkrác. | d²+2d (HMYZ) | (2d)^1.5 + d (ABP) |
|---|---|---|---|---|---|
| 4 | 9 | 14 | 14 | 24 | 26.6 |
| 8 | 21 | 44 | 34 | 80 | 72.0 |
| 12 | 35 | 90 | 58 | 168 | 129.6 |
| 16 | 51 | 152 | 86 | 288 | 197.0 |
| 18 | 59 | 189 | 100 | 360 | 234.0 |

Lean odhad platí (skript ho kontroluje pro každé f). Skutečné maximum roste do d = 18 zhruba jako 3,3·d, tedy daleko pod kvadratickým odhadem. Jestli je maximum opravdu lineární, nevím. Alon, Behajaina a Paran dokazují horní odhad O(d^1.5); dolní odhady jsem nečetl.

**2. Klíčový krok** f + 1 = x^a m ⇒ T^a(f) = 1 + (x+1)^a m se stejným stupněm a sudým výsledkem: ověřeno pro všech 65 535 lichých f ≠ 1 stupně ≤ 16. (Je to i dokázané v Leanu; tady jen kontrola, že Python a Lean počítají totéž zobrazení.)

**3. Cykly T_d** pro všechna d s d(0) = 1 a deg d ≤ 10:

* d = 1: cykly {0}, {1}. d = x+1: {0}, {x+1}. d = x²+x+1: {0}, {1, x}, {d}. d = x³+x+1: {0}, {1, x², x}, {d}.
* Pro každý stupeň e ≤ 10 je **jediné** d bez dalších cyklů, a to d = (x+1)^e. Souhlasí s formální klasifikací.
* Počet netriviálních cyklů roste. Pro deg d = 10 je jich až 26.
* Každé d nesoudělné s x(x+1) (deg ≤ 10, celkem 512 hodnot) má primitivní cyklus. Souhlasí s formální větou.

**4. Bonus: větší násobitel p** (lichý krok f ↦ (p·f + 1)/x). Start: všechna nenulová f stupně ≤ 10, nejvýš 5000 kroků, „utekla“ = stupeň > 300:

| p | stupeň p | různých cyklů | uteklo (z 2047) |
|---|---|---|---|
| x²+x+1 | 2 | 87 | 98 |
| x²+1 | 2 | 96 | 517 |
| x³+x+1 | 3 | 51 | 1652 |
| x³+x²+1 | 3 | 11 | 1838 |

Stupeň 2 je kritický případ: mnoho cyklů a část drah se toulá daleko. Stupeň 3 se chová jako 5n+1: většina drah roste. Kvalitativně je to známé (Nichols 2016 zkoumá obecné mx+1; podle úryvku z vyhledávání má m = t²+t+1 cyklus délky 8). Plný text jsem nečetl.

## 7. Jak to zopakovat

```bash
cd research/novy-pohled/kolo2/f2x-lean/lean
export PATH=$HOME/.elan/bin:$PATH
lake exe cache get          # stáhne toolchain v4.35.0-rc3 a Mathlib cache (~2 min)
lake build                  # F2xCollatz, F2xGeneral, F2xCycles (~25–40 s)
lake env lean Check.lean    # znění vět, malé příklady, #print axioms
for m in F2xCollatz F2xGeneral F2xCycles; do lake env leanchecker $m; done
cd .. && nice python3 f2x_check.py 18    # výpočty (~1 min)
```

Toolchain `leanprover/lean4:v4.35.0-rc3` a Mathlib `v4.35.0-rc3` (commit c55e6e78…) jsou stejné jako v `/lean` repa. `lake-manifest.json` je převzatý odtamtud bez balíčku `collatz`. Složka `.lake/` je v `.gitignore`.

**Kolik to trvalo.** Stažení toolchainu a Mathlib cache 1 min 41 s. Hlavní věta prošla po dvou kolech drobných oprav (argumenty lemmat, typ výrazu 1^a). Zobecnění a klasifikace prošly na první nebo druhý pokus. Čistý build všech tří souborů nad Mathlib cache trvá 25–40 s. Celá práce (včetně rešerše, výpočtů a zprávy) trvala asi 45 minut. Rozsah: 235 + 260 + 302 řádků Leanu (hlavní věta, zobecnění, klasifikace).

## 8. Co chybí, poctivě

* Neformalizoval jsem lepší odhad O(d^1.5) (Alon–Behajaina–Paran). Je dokázaný jen slabší kvadratický odhad.
* T je `noncomputable` (polynomy v Mathlibu nejsou spustitelné), takže nejde `#eval`. Shoda s Python verzí je ověřena jen tím, že obě splňují tytéž definiční rovnosti, a příkladem T⁴(x²+1) = 1, který je v `Check.lean` dokázaný.
* Klasifikace i primitivní cykly mají krátké důkazy. Že by byly nové, netvrdím. V literatuře jsem je nenašel, ale četl jsem jen abstrakty (viz níže). Behajaina a Paran dokazují eventuální periodicitu pro obecnější zobrazení nad R[x] v kladné charakteristice. Past v `Td_eventually_trapped` je nejspíš speciální případ podobného argumentu.

## 9. Literatura (co jsem četl)

* Hicks, Mullen, Yucas, Zavislak: *A polynomial analogue of the 3N+1 problem?*, Amer. Math. Monthly 115 (2008). **Nečetl jsem.** Výsledek a odhad d² + 2d znám z citace v práci Alon–Behajaina–Paran.
* G. Alon, A. Behajaina, E. Paran: *On the stopping time of the Collatz map in F₂[x]*, arXiv:2401.03210. Četl jsem abstrakt a souhrn úvodu a hlavní věty (definice, odhad (2d)^1.5 + d, myšlenka přes obrácení koeficientů), ne celé důkazy.
* A. Behajaina, E. Paran: *The Collatz map analogue in polynomial rings and in completions*, arXiv:2312.00390. Jen abstrakt.
* M. Inselmann: *On the average stopping time of the Collatz map in F₂[x]*, arXiv:2401.12781. Jen údaje z vyhledávání.
* D. Nichols: *Analogues of the 3x+1 problem in polynomial rings of characteristic 2*, arXiv:1610.02545. Jen abstrakt.
* L. H. Gallardo, O. Rahavandrainy: arXiv:2510.07530 a arXiv:2308.01181 (varianta s x(x+1) místo 2). Jen abstrakt a souhrn.
* J. C. Lagarias: *The set of rational cycles for the 3x+1 problem*, Acta Arith. 56 (1990). **Nečetl jsem.** Domněnku o primitivních cyklech znám ze sekundárních zdrojů (výsledky vyhledávání, OEIS A226607, Holden).

## 10. Tabulka nápadů

| nápad | kde vstupuje +1 | filtr | stav | skóre |
|---|---|---|---|---|
| Formální důkaz věty HMYZ (Lean) | deg d = 0 a deg(x+1) = deg x; nad F₂ je −1 = +1 | neprojde (3n−1 je tam totéž zobrazení) | dokázáno (Lean), věta známá | 1 |
| Klasifikace: jen triviální cykly ⟺ d = (x+1)^e | d = 1 = (x+1)⁰; past {deg ≤ deg d} | částečně (rozliší d v F₂[x], ale slovník ℤ → F₂[x] neladí: 5 ↦ (x+1)², −1 ↦ 1) | dokázáno (Lean) | 1 |
| Analog Lagariasovy domněnky o primitivních cyklech | jen omezenost dráhy (konečná past) | neprojde jako cesta v ℤ (chybí omezenost) | dokázáno (Lean) | 1 |
| „Proč to v ℤ nejde“: (3/2)^a proti stupni | stupeň je nearchimedovský, deg(x+1) = deg x | neprojde | přeformulování | 0 |
| Odhad d(d+3)/2 a data o maximu (≈ 3,3·d do d = 18) | — | nelze určit | dokázáno (Lean) + spočítáno | 0 |
| Větší násobitel (stupeň 2 kritický, 3 roste) | — | nelze určit | spočítáno | 0 |
