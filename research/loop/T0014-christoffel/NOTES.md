# T0014: Christoffelova slova, Knightova věta a okénkové lemma

Značení:

- paritní slovo w délky k s x jedničkami (1 = lichý krok T(n) = (3n+1)/2), D = 2^k − 3^x > 0;
- g(w) = Σ_i 2^{d_i}·3^{x−1−i} přes pozice jedniček d_0 < … < d_{x−1};
- bod cyklu se slovem w je f(w) = g(w)/D (Böhm–Sontacchi). Pro T_d(n) = (3n+d)/2 resp. n/2 je to d·g(w)/D;
- rotace slova odpovídají prvkům téhož racionálního cyklu.

## 1. Literatura

- **K. Knight, Collatz high cycles do not exist**, preprint HAL hal-04261183 (23. 9. 2023, CC BY 4.0), publikováno v Discrete Mathematics 349(3) (2026), 114812, doi 10.1016/j.disc.2025.114812. Staženo z https://hal.science/hal-04261183/file/main.pdf, 10 stran.
  - Def. 4.1: v_h má jedničky na pozicích ⌊ik/x⌋ (horní Christoffelovo slovo).
  - Věty 4.4 a 4.7 (Halbeisen–Hungerbühler 1997): v_h odpovídá nejmenšímu prvku svého cyklu. Mezi nejmenšími prvky všech (k, x)-cyklů je to největší („high cycle“).
  - Věta 5.1 (Cohn 1972): obrácené slovo v_h^R je rotace v_h.
  - Věta 5.2 (Berstel et al.): pro aperiodické v_h je v_h = 1u0 a v_h^R = 0u1.
  - **Věta 5.4 (hlavní): žádný high cycle se neskládá z celých čísel.**
- **C. Fernández, S. Ibáñez, arXiv 2607.24844v1** (24. 7. 2026): Christoffelova slova jsou až na rotaci jediná maxima C_min na D_{N,r} (věta 7.3) a dávají mez x ≤ 1/(2^{N/r} − 3) (věta 8.2). Na str. 16 sami citují Knighta jako doplňující výsledek. Vylučovací větu nemají.
- **Halbeisen–Hungerbühler 1997** (Acta Arith. 78): extremalita, citováno přes Knighta. Originál jsem nečetl.
- **Oprava vlastního přehledu.** T0009 a T0010 Knighta přehlédly, i když ho F–I citují. Výpočet T0009 (check3: vyvážené cykly celočíselné jen pro (2, 1) do j ≤ 400) je tedy jen speciální případ Knightovy věty.

## 2. Kontrola Knightova důkazu

Pro v = 1u0 (|u| = k−2, u má x−1 jedniček):

- g(1u0) = 3^{x−1} + 2·g(u): úvodní jednička má za sebou x−1 jedniček, jedničky u se posunou o 1;
- g(0u1) = 6·g(u) + 2^{k−1}: jedničky u jsou posunuté o 1 a mají za sebou o jednu jedničku víc, koncová jednička dává 2^{k−1}.

Odtud 3g(1u0) − g(0u1) + D = 3^x − 2^{k−1} + 2^k − 3^x = 2^{k−1}.

Jsou-li f(1u0) a f(0u1) celá (oba jsou prvky téhož cyklu podle vět 5.1 a 5.2), je celé i 2^{k−1}/D. Ale D je liché a D > 1 pro (k, x) ≠ (2, 1), což je spor. Pro (k, x) = (2, 1) je D = 1 a jde o triviální cyklus 1 → 2 → 1, který Knight mlčky vyjímá.

Nesoudělná (k, x) stačí: pro gcd = g > 1 je Christoffelovo slovo g-tou mocninou slova (k/g, x/g) a cyklus je kratší (T0010 T5).

**Výpočet (`check14.py`, check1):** pro všech 69 087 nesoudělných (k, x) s 3^x < 2^k a k ≤ 600 platí:

- v_h začíná 1 a končí 0;
- 0u1 je přesně obrácené v_h a je jeho rotací;
- identita 3g(1u0) − g(0u1) + D = 2^{k−1};
- celé je jen (2, 1).

## 3. Test 3x+d

Pro T_d dává táž identita 3f_d(1u0) − f_d(0u1) + d = d·2^{k−1}/D. Christoffelův cyklus T_d je tedy celočíselný, **právě když D | d**. Obrácený směr: je-li D | d, je f_d(w) = (d/D)·g(w) celé pro každé slovo. Pro d = 2^k − 3^x (Lagarias) cyklus existuje. Argument používá d = 1 přesně v kroku D ∤ 2^{k−1}·d. Test prošel.

## 4. Okénkové lemma (zobecnění, elementární)

**Lemma W.** Nechť w je slovo celočíselného cyklu T_d, kde d je liché a 3 ∤ d, a nechť P Z₁ a P Z₂ jsou dvě různé rotace w se společným prefixem P délky k − ℓ (|Z₁| = |Z₂| = ℓ, obě mají z jedniček). Pak

  D | d·δ, kde δ = g(Z₁) − g(Z₂) ≠ 0,

a pro d = 1 tedy D ≤ |δ| ≤ (2^{ℓ−z} − 1)(3^z − 2^z).

**Důkaz.**

1. **Identita.** g(P Z) = 3^z·g_P + 2^{k−ℓ}·g(Z), kde g_P počítá jedničky P s exponenty trojky „jedničky za nimi uvnitř P“. Tedy g(P Z₁) − g(P Z₂) = 2^{k−ℓ}·δ a f_d(P Z₁) − f_d(P Z₂) = d·2^{k−ℓ}·δ/D.
2. **Dělitelnost.** Oba body jsou celé prvky cyklu a D je liché, takže D | d·δ.
3. **δ ≠ 0.** Rotace jsou různé, takže Z₁ ≠ Z₂. Při pevné délce a počtu jedniček je g prosté: g určuje 2-adický bod f a ten určuje paritní slovo.
4. **Odhad.** Pro z ≥ 1 leží g(Z) v intervalu [3^z − 2^z, 2^{ℓ−z}(3^z − 2^z)] (jedničky na začátku, resp. na konci). Pro z = 0 je Z = 0^ℓ jediné, takže Z₁ = Z₂, spor. ∎

**Speciální případ.** Knight je ℓ = 2, z = 1, Z₁ = 01, Z₂ = 10: mez (2^1 − 1)(3 − 2) = 1, tedy D ≤ 1. Bez Bakerovy teorie.

**Důsledek W1 (podmíněně na Rhinově mezi přes Lagarias, Lemma 2.2, viz C1 (2) v astra-review).**

- Z Λ = k·ln2 − x·ln3 ≥ (ln3)·k^{−13,3}/1200 plyne D ≥ 3^x·Λ.
- Spolu s lemmatem W: (x − z)·log₂3 < (ℓ − z) + 13,3·log₂k + 10,1.
- Tedy v netriviálním kladném celočíselném cyklu má **každý cyklický faktor, který se ve slově vyskytuje na dvou různých místech, méně než ((k − x) + 13,3·log₂k + 10,1)/log₂3 jedniček**.
- S Bařinovým x_min > 2⁷¹ je k/x = log₂3 + O(10^{−21}) (T0010 T4), takže mez je ≈ 0,369x + 8,4·log₂k + 7.
- Původnost: základ (stejné paritní slovo délky t ⇔ shoda mod 2^t) je standardní. Tvar s „jedničkami ve společném faktoru“ jsem v literatuře nenašel. Pravděpodobně folklór.

**Důsledek W2 (třída blokových Christoffelových slov).**

- Konstrukce: C = a u b je dolní Christoffelovo slovo nad {a, b}, φ(a) = X, φ(b) = Y, XY ≠ YX, w = φ(C) primitivní.
- Podle Pirillova kritéria (a u b a b u a jsou konjugované, Pirillo 1999, Berstel et al. 2009) a protože morfismus zachovává konjugaci, jsou P X Y a P Y X (P = φ(u)) rotace w.
- Je-li D ∤ δ(X, Y) = g(XY) − g(YX), není w slovem celočíselného cyklu 3x+1. To platí zejména pro (2^{ℓ−z} − 1)(3^z − 2^z) < D, kde ℓ = |XY|, z = |XY|₁.
- Pro 3x+d je nutná podmínka D | d·δ.
- Jde o nekonečnou třídu s neomezeným m. Pro X = 0, Y = 1 dává zpět Christoffelova slova (Knight). Pro každou délku k obsahuje exponenciálně mnoho slov, i když jen exponenciálně malý podíl všech.

**Výpočet (`check14.py`):**

- check2: identita lemmatu W na 20 000 náhodných (P, Z₁, Z₂);
- check3: 389 skutečných cyklů T_d pro |d| ≤ 101 (liché, 3 ∤ d, starty ≤ 20 000, včetně záporných d, tedy 3x−1). Pro **všech** 61 046 párů různých rotací s jejich nejdelším společným prefixem platí D | d·δ. Netriviální je to u 180 cyklů s |D| > |d|, mimo jiné u cyklu 17 pro 3x−1 (k = 11, x = 7, D = −139): 139 | δ u všech 55 párů;
- check4: 3 000 náhodných primitivních blokových Christoffelových slov (|C| ≤ 40, |X|, |Y| ≤ 60, k ≤ 4000). Pirillův pár je vždy dvojice rotací, D ∤ δ a g(w) ≢ 0 mod D.
