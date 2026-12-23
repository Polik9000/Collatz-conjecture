# T0012: nezávislá kontrola R1–R2 a srovnání s Weaver 15 v2

Zdroj: `research/astra-review/06-synthesis/ROTATIONS.md` (R1–R4), lemma E3(1) v `05-peer-review/SEPARATION.md` a jeho kontrola v `06-synthesis/E-CHECK.md`. Značení: U(x) = (3x+1)/2^{a(x)} na lichých číslech, slovo exponentů a_0 … a_{u−1}; T je zkrácená mapa (T-hodiny); α = log₂3.

## 1. Lemma E3(1), krok po kroku

Mějme pevně mnoho nenulových celých w_0 … w_h velikosti 2^{O(T)}, nenulové všechny počáteční součty (včetně F = Σw_i), d_0 = 0, 2^{d_i} | w_i a 2^{d_i} | Σ_{k<i} w_k. Cena je c_i = log₂(|w_i|/3^{v₃ w_i}) − d_i. Tvrzení: v₂(F) ≤ Σc_i + o(T).

- **c_i ≥ 0.** 2^{d_i} dělí w_i, tedy i jeho část bez trojek.
- **Minimální zápis.** Mezi zápisy F = Σ_{i∈I} λ_i w_i s pevnými nenulovými racionálními λ_i, platnými na nějaké nekonečné podposloupnosti protipříkladu, vybereme zápis s nejmenším |I|. Úplný součet je kandidát, takže zápis existuje. F ≠ 0, takže I ≠ ∅.
- **j = min I, indukce.** Pro j > 0 je původní prefix Σ_{k<j} w_k nenulový a jeho prefixy také, platí pro něj dělitelnosti a má méně členů. Indukce dává v₂(prefix) ≤ Σ_{k<j} c_k + o(T), a protože 2^{d_j} | prefix, také d_j ≤ Σ_{k<j}c_k + o(T). Indexy k < j nejsou v I, takže se nic nezapočítá dvakrát.
- **Formy.** V nekonečnu a u 3 bereme souřadnicové formy. U 2 nahradíme souřadnici j formou Σλ_i x_i, jejíž koeficient λ_j ≠ 0, takže formy jsou nezávislé. Logaritmus součinu je
  −v₂(F) + d_j + c_j + Σ_{i∈I∖j}(d_i + c_i − v₂ w_i) ≤ −v₂(F) + Σ_{všechna i} c_i + o(T).
  Ověřil jsem znaménka i to, že v₂ w_i ≥ d_i.
- **Krácení dělitelem.** Pro x/g se součin dělí (g·|g|₂·|g|₃)^{|I|}, což je {2,3}-volná část g na |I|-tou, tedy ≥ 1. Výška primitivního vektoru je ≤ 2^{CT}, takže z −εT/2 plyne ≤ H^{−ε/(2C)}. Je-li H omezená, je vektorů konečně mnoho a v₂(F) je omezené, spor s v₂(F) ≥ εT.
- **Dimenze 1.** Součin je |λ_j|₂·∏_{v∈S}|w_j|_v ≥ |λ_j|₂ podle součinové formule (w_j je celé), tedy omezený zdola konstantou.
- **Subspace** (Schlickewei p-adicky; Evertse, věta 1.1): řešení leží v konečně mnoha vlastních podprostorech. Na nekonečné podposloupnosti tedy platí pevná lineární relace. Dosazením dostaneme zápis F s méně členy (nulové koeficienty vypustíme, F ≠ 0 zůstává), spor s minimalitou.
- **Nutnost prefixů.** (1, −1, 2^T), d = (0, 0, T), ověřeno.

Závěr: E3(1) obstál, dílčí kroky jsou správně. Lemma je kvalitativní (neefektivní), protože Subspace neříká, kde výjimečné podprostory leží.

## 2. R1

- Reference: pevný bod periody v při vstupu do pravidelného dílu, 0 pro volný díl a 0 na konci.
- Teleskop: y_i = P(x_i − r_i), 2^{l_i}y_{i+1} = 3^{q_i}y_i + P·C_i, C_i = 2^{l_i}(F_i(r_i) − r_{i+1}).
- Členy: w_0 = 3^Q y_0, w_{i+1} = 3^{Q_{>i}} 2^{t_i} P C_i, F = 2^L P x_konec.
- Prefix před členem dílu i je 3^{Q_{≥i}} 2^{t_i} y_i. Je ≠ 0 díky hypotéze (vstup mimo pevný bod) a kladnosti stavů u volných dílů.
- Pravidelný díl: d_i = t_i + l_i. Člen je dělitelný, protože P·C_i = 2^{l_i}·P(r' − r_{i+1}) a P(r' − r_{i+1}) je celé, jen pokud P obsahuje i jmenovatele protočených pevných bodů (to text říká). Prefix je dělitelný, protože prefix + člen = 3^{Q_{>i}} 2^{t_{i+1}} y_{i+1}.
- Ceny: pravidelný díl o(L), volný díl ≤ l_i + αq_i + o(L), první člen ≤ log₂(x+1) + o(L).
- E3 s T = L a v₂(F) ≥ L dává (R1).

**Přesná kontrola algebry** (`check_r1.py`, výstup `check_r1.out`) ověřuje:

- identity (1)–(6): celočíselnost, teleskop, vzorec prefixu, dělitelnosti, nezápornost cen a meze cen použité v důkazu;
- 3 000 náhodných instancí, 6 015 instancí ze skutečných drah x ≤ 2000 a několika velkých x (useknuto před cyklem {1, 2}) a okrajové případy (x = 2^k − 1, vstup přesně v pevném bodě, v = (0), jeden krok).

Nulové prefixy (vstup v pevném bodě) se hlásí a nepočítají, nic se tiše nefiltruje: 18 náhodných a 1 okrajový případ.

**Pozorování.** Konečný „schodek“ Σc − v₂(F) dosahuje až −33,7 bitu (L = 120, 17 členů). Roste s počtem členů, zhruba o 2 bity na člen. To je výběrový efekt hladového dělení (díly vybíráme tam, kde náhodou vznikl dlouhý běh), ne protipříklad: E3 tvrdí o(T) jen pro pevný počet členů. U x = 2^k − 1 je schodek přesně −v₂(3^k − 1) = O(log k). Nerovnost R1 sama byla překročena nanejvýš o 7,3 bitu. Konečný výpočet asymptotické tvrzení nedokazuje ani nevyvrací.

## 3. R2

- **Okna.** Okna [j, 2j) začínají od ⌈√(NB)⌉. Platí h ≤ B = o(j) a log₂(X_j + 1) ≤ B + (α−1)j, protože U(x) + 1 ≤ (3/2)(x+1). Dále L ≤ 2j + log₂X_j = O(j), protože 3x + 1 ≤ 4x.
- **Spor.** Při omezeném počtu neshod na nejhorším okně rozdělíme okno na shodné úseky a neshody. Úseky s délkou ≥ ηj jsou pravidelné s binární periodou P ≤ L/⌊ηj/h⌋ = O(h/η) = o(j). Ostatní díly jsou volné s q = o(j). Pak L − D ≥ (počet lichých indexů v pravidelných dílech) = j − o(j), zatímco R1 dává ≤ (α−1)j + o(j). To je spor, protože α − 1 < 1.
- **Pevný bod.** Zásah pevného bodu periody v znamená U^h(X_s) = X_s, protože dráha v následuje celou periodu (úsek je delší než h). To je vyloučeno pro nevracející se dráhu i pro primitivní cyklus s h < u.
- **Důsledek pro cykly.** Platí m ≤ u/(3Λ), kde Λ = n·ln2 − u·ln3 ≥ (ln3)·n^{−13,3}/1200 (C1, rovnice (2), Rhin přes Lagariase). Tedy log₂m = O(log u). Dále u < n ≤ 2u, protože 2^n = ∏(3 + 1/X_i) ≤ 4^u. Symetrie d(h) = d(u−h) plyne z přeindexování.
- **Jiný pohled na d(h).** Cykly permutace i ↦ i+h jsou nekonstantní (jinak má slovo periodu gcd(h, u) < u), a na každém nekonstantním cyklu jsou aspoň 2 neshody. Proto d(h) ≥ 2. Ověřeno i v `brute.py`.

Závěr: cíl T0012 („pro každé C > 0, 0 < ε < 1 jen konečně mnoho primitivních kladných cyklů s 0 < ℓ ≤ u^{1−ε} a d_u(h) ≤ C·log u“) je přímý důsledek R2 a důkaz obstál.

## 4. Test 3x+d: kde přesně se použije d = 1

Pro T_d (d liché, 3 ∤ d) projde důkaz se třemi změnami:

1. pevné body nesou faktor d, tedy mají log₂ d + o(L) bitů;
2. U_d(x) + d ≤ (3/2)(x + d);
3. Σa_i ≤ j·log₂(3+d) + log₂X_j.

Pro **pevné d** je to O(j) a R2 i důsledek pro cykly platí (m ≤ d·u/(3Λ), Λ odhadujeme stejně). To odpovídá tomu, že i pro pevné d se čeká konečně mnoho cyklů.

Pro d = 2^n − 3^u (Lagarias 1990, cyklus s libovolným slovem, T0009 C4) selžou všechny tři vstupy najednou:

- min T_d-cyklu má řádově n bitů, takže B ≍ u a N/B je omezené;
- reference mají řádově n bitů, ne o(L);
- odhad L = O(j) padá.

Důsledek R2 je pak prázdný. Test tedy prošel: d = 1 (nebo omezené d) se použije právě v odhadu výšky minima log₂m = O(log u + log d) a v odhadu L = O(j).

Uniformní verze pro rostoucí d (např. log d = o(u^{1−ε})) z tohoto důkazu přímo neplyne, protože se rozbije odhad L = O(j). Nechávám ji otevřenou.

## 5. Weaver 15 v2 (rStation, 27. 10. 2026): co dává a co ne

Čteno z https://rstation.ai/problems/collatz/papers/15/v2 (stáhnuto 2026-12-22). Důkaz jsem nekontroloval, je to tvrzení třetí strany.

- **Věta 9.** Prefix délky t s cenou k (počet dílů ze slovníku W, jedničky zdarma, díly v libovolné fázi) z redukovaného a/b > 0, zastavený před cyklem reprezentovaným W a před 1, splňuje t+1 ≤ exp(K(k+1)/log(k+2))·(log H(a/b) + B + 1), kde B je součet všech exponentů slov z W a K je absolutní efektivní konstanta.
- **Důsledek 4.** Pro pevný slovník má cyklus mimo C_W cyklickou cenu ≥ c_W·log n·log log n.

**Překlad na naši třídu.** Primitivní kladný celočíselný cyklus, posun h, d = d_u(h) neshod, a_max = max a_i. Jeden oběh od minima rozložím takto:

- každý maximální úsek bez neshod je prefix v^∞, kde v je prvních h písmen úseku;
- každé písmeno neshody ≥ 2 je samostatný díl;
- jedničky jsou zdarma.

Pak k ≤ 2d+1 (+1 za řez oběhu v minimu), B ≤ d(h+1)·a_max a log H = log m = O(log u). Bod cyklu nemůže ležet na cyklu slova délky ≤ h < u, protože dráha racionálního bodu je jednoznačná. Věta 9 tedy dává

  u + 1 ≤ exp(K(2d+2)/log(2d+3))·(O(log u) + d(h+1)·a_max + 1).

- **Efektivní verze (PODMÍNĚNĚ na větě 9).** Je-li h·a_max ≤ u^{1−ε}, pak d_u(h) ≥ c(ε)·log u·log log u od efektivního u_0(ε), s c(ε) ≍ ε/K. To je silnější než ω(log u) a efektivní, ale jen při malých exponentech.
- **Co Weaver nepokrývá.** Je to přesně případ, kdy nějaké písmeno (nebo součet h písmen) je ≥ u^{1−ε}. Rozpočet B pak spolkne velké písmeno. R3 ukazuje, že při omezeném d velké písmeno (Ω_d(u)) skutečně existuje. Tento režim pokrývá jen R2, protože v R1 mají volné díly v D koeficient 1 a délka dělení se nepočítá.
- **Rozdíl v jedné větě.** Weaver účtuje velikost písmen ve slovníku a je efektivní. R2 neúčtuje písmena mimo dlouhé periodické úseky, zato je neefektivní.

## 6. Ostatní literatura

- **Brox 2000** (Acta Arith. 92, 181–188, podle Weavera): efektivní konečnost cyklů s méně než 2·log(perioda) sestupy (písmena ≥ 2). Pro h = 1 je naše třída „málo běhů stejných exponentů“ obecnější: cyklus s δ sestupy má ≤ 2δ+1 běhů. Obráceně to neplatí (dlouhé běhy dvojek). Brox Remark 4.1 rozšiřuje tvrzení na pevné 3x+d. Článek jsem v originále nečetl.
- **stgoa `short-rotation-mismatch-growth`**: podle citace v ROTATIONS.md jde o explicitní logaritmickou mez s koeficientem závislým na ε. Repozitář jsem **nečetl**: připojení repozitáře stgoa/collatz do sezení bylo zamítnuto a obcházet to nebudu. Rozdíl „pro každé C“ proti „c(ε)·log u“ je tedy převzatý z ROTATIONS.md, neověřený.

## 7. Hrubá síla (`brute.py`, `brute.out`)

Všechna primitivní slova (po jednom za náhrdelník) s u ≤ 14 a 3^u < 2^n ≤ 4^u: 2 842 409 slov pro u = 14, celkem 7 min CPU. Ověřeno přesně:

- každá rotace dává bod téhož jmenovatele;
- 2^{a_s}·p_{s+1} = 3p_s + q, tedy cyklus 3x+q s tímto slovem (test 3x+d);
- mez minima (3m+q)^u ≥ 2^n·m^u;
- d(h) ≥ 2, d(h) = d(u−h) a trojúhelníková nerovnost;
- q = 1 jen pro slovo (2), tedy triviální cyklus.

Tabulka nejmenší výšky log₂q + log₂(m+1) podle μ = min_h d(h) ukazuje kvalitativně očekávaný trend. Pro u = 9…14 je nejmenší výška při μ = 2 rovna 22,4 / 19,9 / 30,3 / 22,6 / 38,4 / 27,5 bitu, zatímco nejmenší výška přes všechna μ je 8,4 / 12,1 / 26,9 / 8,8 / 10,8 / 12,4 bitu (nabývá se při středním μ). Malé μ tedy jde ruku v ruce s velkým jmenovatelem. Na tak malém rozsahu to nic asymptotického nedokazuje.
