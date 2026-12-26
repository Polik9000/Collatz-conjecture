# Ověření zprávy „veda“ (oponentský posudek)

Úkol: najít chyby ve zprávě `README.md` v této složce (devět modelů M1 až M9 z jiných věd). Původní README jsem neměnil. Moje skripty a výstupy jsou `m_overeni.py` a `m_overeni_results.txt`. Web jsem nepoužil, protože žádný nápad nemá po ověření skóre 2 nebo víc. Poznámky o literatuře jsou z paměti a jsou tak označené.

## Stručně

* **Výpočty sedí.** Všech devět skriptů jsem spustil znovu (kopie ve scratchpadu, přes `nice`). Výstupy všech devíti skriptů jsou bajt po bajtu stejné jako uložené `*_results.txt` (M3 běžel 9 minut, ostatní do 2,5 minuty).
* **Důkazy sedí.** Věty 8.1 a 8.2, lemma M3, identity M2, odhady M4 a konjugace M5 jsem přepočítal ručně. Mezeru jsem nenašel.
* **Našel jsem dvě věcné chyby a jedno nesprávně provedené ověření:**
  1. Hypotéza v závěru (bod 4) a v „next_step“ M8 **neplatí**: poměr ρ(n) v CST není vždy nejvýš 1/2. Protipříklad: n = 47.
  2. M3: drift pravidla ++−++++− je **kladný** (+2,5·10⁻⁵), ne −0,0001.
  3. M1: řádek „přesně do k = 20 s podmínkou S ≥ |D|“ testuje jen jeden prvek cyklu, ne všechny. Správně vyjde E₊ = 1,445, ne 2,519.
* **Hlavní postřeh „statistika ukazuje opačně“ je slabší, než zpráva tvrdí.** V M1 ho dělají jen dva malé případy, k = 5 a k = 8. Bez nich je to naopak. V M9 ho z velké části vysvětluje aritmetika malých dvojic (k, u). Je to zase kanál (c), ne statistika.
* **M8 nevyužívá vlastní větu 8.2.** S ní a s přímou kontrolou malých n plyne CST pro všechna n s κ(n) < 12 079, ne jen do 32.
* **Skóre:** M1 snižuji z 1 na 0. Ostatní skóre nechávám. Žádný nápad nemá 2 ani 3.

---

## M8. Rohatka (σ proti κ, CST)

**Co sedí.**

* Věta 8.1 (dokázáno, ověřil jsem). T^t(n) − n = ((3^u − 2^t)·n + d·S_t)/2^t a S_t ≥ 0. Pro d > 0 z T^t(n) < n plyne 3^u < 2^t, tedy κ ≤ σ. Pro d < 0 z 3^u < 2^t plyne T^t(n) < n, tedy σ ≤ κ. Potřebuje se jen n > 0.
* Důsledek „CST ⇒ žádný netriviální cyklus pro d > 0“ je správně. Je to známé (Lagarias 1985, z paměti).
* Věta 8.2 (dokázáno, ověřil jsem). V čase κ je u = u_κ největší u s 3^u < 2^κ, protože poslední krok před κ musí být sudý. Každý lichý krok i je v čase aᵢ < κ, tam je 3^i ≥ 2^(aᵢ), takže S_κ ≤ u·3^(u−1). Odtud n ≤ d·u/(3δ_κ), protože e^x − 1 ≥ x. Pro d < 0 platí 1 − e^(−x) ≥ x/(1 + x), dál stejně.
* Kontrola věty 8.2 na všech selháních CST pro d = +5, +7, +11 a n < 2^17: mez platí ve všech 43 případech (`m_overeni_results.txt`, oddíl C).
* Třídový test: počet tříd s κ ≤ 32 (9 003 202) a počet otevřených tříd v hloubce 32 (41 347 483) jsem spočítal nezávisle dynamickým programováním přes (t, u). Oba počty sedí. Logiku stromu jsem prošel: S' = 3S + 2^t, T^t(n + 2^t) = T^t(n) + 3^u, podmínka je monotónní v n, takže stačí nejmenší n ve třídě. Je to správně.

**Chyba 1: hypotéza ρ ≤ 1/2 neplatí (spočítáno).** README (Co z toho plyne, bod 4) se ptá, jestli je poměr ρ(n) = d·S/(n·(2^κ − 3^u)) vždy nejvýš 1/2, „ne jen pro κ ≤ 32“. Není. Prošel jsem všechna 2 ≤ n < 2^22 s libovolným κ:

| n | κ | u | T^κ(n) | ρ(n) |
|---|---|---|---|---|
| 47 | 54 | 34 | 46 | 0,7134 |
| 63 | 54 | 34 | 61 | 0,5723 |
| 39 | 8 | 5 | 38 | 0,4951 |

Ověřil jsem to dvakrát nezávisle (oddíl B skriptu a samostatný přímý výpočet). Věta README „rezerva v CST je nejmenší u n = 39“ platí jen pro κ ≤ 32. Kvalitativní závěr „rezerva je nejmenší u malých čísel“ ale platí dál (47 je malé číslo).

**Chyba 2 (drobná).** U n = 432 923 je 3^94/2^149 = 0,990669 a poplatek přidá jen 3,7·10⁻⁶, ne 0,0001 (oddíl D).

**Nevyužitá věta 8.2 (dokázáno).** Protipříklad CST musí splnit n ≤ u/(3δ_κ). Zároveň víme přímo, že CST platí pro všechna malá n. Obojí dohromady vylučuje celá pásma κ:

* s kontrolou n < 2^17 (vlastní oddíl 1 skriptu `m8_rohatka.py`): CST platí pro všechna n s κ(n) < 1539,
* s mou kontrolou n < 2^22 (ρ < 1 pro všechna tato n): CST platí pro všechna n s κ(n) < 12 079,
* pro 3n−1 s kontrolou σ = κ pro n < 2^21 (`m6_renorm.py`): zrcadlová CST platí pro všechna t < 1054.

Třídový test do hloubky 32 je tedy proti tomu slabý. Tento typ argumentu (mez + přímá kontrola) je podle mé paměti už v článku Garner 1981 o koeficientovém stopping time. Neověřoval jsem to, takže to ber jako tip, kam se podívat, ne jako fakt.

**Filtr.** README v tabulce píše „projde“, souhrn JSON píše „částečně“. Správně je „částečně“. Implikace „CST ⇒ žádné cykly“ je opravdu citlivá na znaménko. Je to ale převod na silnější otevřenou domněnku, ne důkazový krok. Znaménko vstupuje jen přes S_t > 0, což je fakt 2 ze zadání. Bod (c) zpráva přiznává správně: protipříklad musí být malé číslo s velmi dobrou aproximací 2^κ ≈ 3^u.

**Verdikt: oslabeno. Skóre 1 (beze změny).**

---

## M1. Termodynamika a partiční funkce

**Co sedí.** První a druhý zákon jsou správně a jsou přeformulováním faktu 5. Jarzynského rovnost je Σ_r 3^(u(r)) = (1 + 3)^K. Čísla E₊ = 1,731 a E₋ = 1,123 (okno, k ≤ 4000) jsem reprodukoval přesně.

**Chyba 3: špatně provedená podmínka velikosti (spočítáno).** Řádek „E do k = 20 s podmínkou S ≥ |D|“ má podle README znamenat „cyklus musí mít prvky ≥ 1“. Skript ale testuje jen S jednoho slova (Lyndonova). To je jen jeden prvek cyklu, a to spíš velký. Správně je potřeba min přes všechny rotace ≥ |D|:

| podmínka | slov pod přímkou | E₊ | slov nad přímkou | E₋ |
|---|---|---|---|---|
| jen Lyndonovo slovo (README) | 89 807 | 2,519 | 16 098 | 1,024 |
| všechny prvky ≥ 1 (správně) | 15 009 | **1,445** | 16 098 | 1,024 |
| všechny prvky ≥ 1 a okno | 9 085 | 1,343 | 7 684 | 0,953 |

Nad přímkou je podmínka automatická (dokázáno). Minimum m kladného racionálního cyklu 3x−1 je „liché“ a musí platit (3m − 1)/2 ≥ m, tedy m ≥ 1. Pod přímkou nic takového neplatí, proto se tam čísla liší.

**Asymetrie E₊ > E₋ není robustní (spočítáno, oddíl I).** Součet s oknem, ale jen přes k ≥ K₀:

| K₀ | 1 | 6 | 9 | 12 | 20 | 30 | 50 |
|---|---|---|---|---|---|---|---|
| E₊ | 1,731 | 1,188 | 0,544 | 0,476 | 0,258 | 0,116 | 0,041 |
| E₋ | 1,123 | 1,033 | 0,889 | 0,632 | 0,178 | 0,128 | 0,048 |

Celý náskok strany 3n+1 dělají dva členy: k = 5 (|D| = 5, příspěvek 0,40) a k = 8 (|D| = 13, příspěvek 0,54). Bez nich je víc na straně 3n−1. A právě k = 5 a k = 8 nerozhoduje pravděpodobnost, ale přímý výpočet S mod 5 a S mod 13. Věta „statistika ukazuje opačně“ je tedy zase kanál (c): aritmetika malých případů.

**Další výhrady.**

* „Součet konverguje díky volné energii 0,05 bitu na krok“ není důkaz. |D| může být mnohem menší než 2^k. Je potřeba dolní odhad pro |k·ln 2 − u·ln 3| typu Baker nebo Rhin (z paměti). Numericky se součet ustálí do k = 200, takže závěr sedí.
* Poměr 1,731/1,123 = 1,54 není 1,709. Vysvětlení „čistě kombinatorické“ je jen část pravdy. Roli hrají i váha 1/|D| a volba okna.

**Verdikt: oslabeno. Skóre 1 → 0** (zákony jsou přeformulování, heuristika je známého typu a její asymetrie závisí na dvou malých případech).

---

## M9. Rodina 3x ± q

**Co sedí.** Tabulku jsem reprodukoval přesně. Počty sedí: 13 hodnot q s jedním primitivním cyklem na straně +q, 21 hodnot q bez cyklu na straně −q, q = 23 s osmi cykly.

**Nevysvětlený poměr 4,1 se z velké části vysvětlí (spočítáno, oddíl G).**

* **Vynucené cykly.** Když |D| = q, je x = S a dělitelnost je zadarmo. Takových primitivních cyklů je na straně +q 31 z 96, na straně −q 6 z 26. Bez nich jsou průměry 1,91 a 0,59.
* **Malých hodnot |2^k − 3^u| je pod přímkou víc.** Dvojic (k, u) s 1 ≤ u ≤ k a 1 < |D| ≤ X je pod přímkou víc: 12 proti 6 (X = 10²), 52/25 (10⁴), 209/89 (10⁸), 876/345 (10¹⁶). Heuristická limita je log₂ 3/(log₂ 3 − 1) ≈ 2,71. Důvod: pod přímkou může k pro dané u běžet od u·log₂ 3 až do log₂ X. Nad přímkou jen od u do u·log₂ 3, protože u ≤ k. To je aritmetika malých dvojic (k, u), ne entropie slov.

**Zpřesnění.** Místo „zakázaná malá čísla x < q/3“ stačí jednodušší fakt (dokázáno). Minimum m kladného cyklu 3x−q je liché a (3m − q)/2 ≥ m, tedy m ≥ q. Rovnost m = q je pevný bod, který není primitivní. Proto jsou všechna primitivní minima na straně −q větší než q, jak tabulka ukazuje.

**Výhrada.** Statistika pro jiná q nic neříká o q = 1. Hledalo se jen do minima 3000·q.

**Verdikt: oslabeno. Skóre 1 (beze změny):** skutečná asymetrie v datech, ale jen statistika a vysvětlení vede na malá čísla.

---

## M4. Hudba

Odhady n_min ≤ u/(3δ) pro 3n+1 a n_min ≤ (u/|δ| + 1)/3 pro 3n−1 jsem přepočítal. Jsou správně. Číslo k = 114 208 327 604, u = 72 057 431 991 (k + u = 186 265 759 595) souhlasí s hodnotou, kterou si pamatuji jako známou dolní mez délky netriviálního cyklu 3n+1 (z paměti, webem neověřeno). Je to tedy reprodukce známé cesty (c), jak zpráva sama říká. Nerekordní dvojice (k, u) neprošla, ale to přiznává.

**Verdikt: potvrzeno. Skóre 1.**

## M2. Ekonomie

Identity B jsem odvodil znovu: Σ T(n) = Σ n dává Σ_sudé − Σ_liché = d·u, Σ T(n)² = Σ n² dává druhou identitu. Vztah Δ_K(+1) + Δ_K(−1) = 1 − 2^(−K) plyne ze zrcadla, z posunu bloku o 2^K a z průměru 3^u přes zbytky (= 2^K). Řady v oddílu D a limita R_∞ pro 5n+1 sedí. Vše je přeformulování.

**Verdikt: potvrzeno. Skóre 0.**

## M3. Liouville

Lemma jsem prošel krok po kroku. Kritérium (lichá větev je bijekce mod 2^(j−1)) i kolize s + 1 ≡ s' − 1 jsou správně.

**Chyba (drobná, spočítáno, oddíl F).** README píše, že pravidlo ++−++++− má p = 53/84 a drift −0,0001. Přesně je 53/84 = 0,6309524 > log₃ 2 = 0,6309298, takže drift je **+2,49·10⁻⁵**. Totéž platí pro zrcadlové pravidlo +−−−−+−−. Příčina: skript tiskne drift z numerického p (Cesàrův průměr přes 4000 kroků, chyba asi 10⁻⁴), ne z přesného p. Kladný drift sedí s 294 drahami nad 10^40 v tomtéž řádku. Na skóre to nemá vliv.

Opakovaný běh `m3_liouville.py` dal stejný výstup. Náhodný test pro j = 6, 7, 8 (20 000 pravidel) je slabý: konstantní pravidla v něm skoro jistě nepadnou, takže ukazuje jen, že žádné nalezené nekonstantní pravidlo není bijekce. Důkaz lemmatu ale test nepotřebuje.

**Verdikt: potvrzeno (s drobnou chybou). Skóre 0.**

## M5, M6, M7

* M5: konjugace G_d(n + d) = T_d(n) + d a T₊₁(−1 − h) = −1 − G₋₁(h) jsem ověřil dosazením pro sudé i liché případy. Vstupní stupeň 4/3 sedí. Přeformulování faktu 1.
* M6: zrcadlo paritních vektorů r ↔ 2^K − r plyne z faktu 1. σ = κ pro n < 2^21 jsem reprodukoval.
* M7: Leslieho matice na typech 1, 2 je [[0, 1], [4/3, 1/3]], vlastní čísla 4/3 a −1, typ 0 dává 1. Sedí. Podíl 1/5 u 3n+5 je správně vysvětlen (násobky 5 jdou do 5·{1, 2}).

**Verdikty: potvrzeno. Skóre 0, 0, 0.**

---

## Obecné výhrady

1. **„No-go pro monotónní veličiny“ (závěr, bod 2)** je napsané jako fakt, ale důkaz chybí. Je to heuristika. Mělo by být označeno jako hypotéza.
2. **„Statistika ukazuje opačně“** (druhý hlavní postřeh) je oslaben. V M1 ho dělají k = 5 a k = 8, v M9 ho z velké části vysvětlují vynucené cykly a počet malých |2^k − 3^u|. Obojí je aritmetika malých případů (kanál (c)).
3. **Nekonzistence:** filtr M8 je v README tabulce „projde“, v souhrnu „částečně“.
4. **Literatura** je všude z paměti a poctivě tak označená. Kontrolu původnosti webem jsem nedělal, protože žádný nápad nemá skóre ≥ 2.
5. **Časy běhu** v README jsou nadsazené (M2 trvá asi 8 s, ne 2 až 3 minuty). Nevadí to.

## Tabulka

| model | kde vstupuje +1 | filtr 3n−1 | verdikt | skóre README | opravené skóre |
|---|---|---|---|---|---|
| M8 rohatka, CST | S_t ≥ 0 (směr nerovnosti) | částečně; převod na silnější domněnku, protipříklad = malé číslo (c) | oslabeno (hypotéza ρ ≤ 1/2 vyvrácena, n = 47) | 1 | 1 |
| M1 termodynamika | znaménko tepla = strana přímky | neprojde; asymetrie E₊ > E₋ jen díky k = 5, 8 | oslabeno (chybná podmínka velikosti, 2,519 → 1,445) | 1 | 0 |
| M9 rodina 3x ± q | strana přímky, malé \|D\| | statistika, ne důkaz; vysvětlení vede na (c) | oslabeno | 1 | 1 |
| M4 hudba | strana přímky | známá cesta (c) | potvrzeno | 1 | 1 |
| M2 ekonomie | zaokrouhlení, zrcadlo | neprojde | potvrzeno | 0 | 0 |
| M3 Liouville | nikde | neprojde | potvrzeno (drift +2,5·10⁻⁵, ne −10⁻⁴) | 0 | 0 |
| M5 informatika | zrcadlo | neprojde | potvrzeno | 0 | 0 |
| M6 renormalizace | zrcadlo | neprojde | potvrzeno | 0 | 0 |
| M7 biologie | nikde | neprojde | potvrzeno | 0 | 0 |

## Soubory

* `m_overeni.py`: moje kontroly A až I (spuštění `nice python3 m_overeni.py 22`, asi 40 s).
* `m_overeni_results.txt`: jeho výstup.
