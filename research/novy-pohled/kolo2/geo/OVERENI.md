# Ověření zprávy „geo“ (oponentský posudek)

Kontroloval jsem `README.md` a skripty `g1`–`g7` v této složce. Původní README jsem neměnil. Nové soubory mají v názvu `_overeni`.

## Shrnutí v pěti větách

1. Všech sedm skriptů jsem pustil znovu (v kopii ve scratchpadu, přes `nice`). Výstupy se **přesně shodují** s `g?_results.txt` a každý skript doběhl do 11 s.
2. Všechny důkazy (věty 1.1, 1.2, 2.1, 2.3, 7.1, 7.2, identity G5, e_w ∈ Λ_w) jsem prošel ručně. **Chybu v důkazu jsem nenašel.**
3. Našel jsem jednu věcnou chybu (špatně opsaná kongruence v G4), dvě přehnané formulace (G5 „přesně tam“, G2 (ii) bez předpokladu) a dvě místa, kde README tvrdí víc, než skripty počítají (G2 na virtuálních cyklech, G1 „0,197 proti 0,203“). Mezery v pokrytí jsem dopočítal: tvrzení platí.
4. Žádný model netvrdí, že projde filtrem 3n−1. U všech jsem ověřil, že je to pravda: rozdíl mezi d = +1 a d = −1 je vždy jen znaménko D = 2^k − 3^u (fakt 5), nebo není žádný.
5. Skóre: G2 a G6 snižuji z 1 na 0. Ostatní nechávám. Žádný nápad nemá skóre ≥ 2, takže kontrola původnosti nebyla povinná. Krátce jsem hledal jen kvůli G2 (viz níže).

## Důležité společné pozorování (zpráva ho říká jen napůl)

Pro každý cyklus 3x+d se slovem w platí n_j = d·S(w otočené o j)/D. Proto:

* poměry n_j/n₀ (a tedy obrázek G1 i polohy θ_j z G2 až na posun o log₂|d|) **závisí jen na slově w**;
* váhy ε_j = ln(1 + d/(3n_j)) = ln(1 + D/(3·S_j)) taky závisí jen na w.

Celočíselný cyklus 3x+d a virtuální cyklus téhož slova jsou tedy **tentýž objekt, jen jinak natažený**. Testy na „640 celočíselných cyklech“ a na „2537 virtuálních cyklech“ proto nejsou dva nezávislé důkazy. Testují stejnou funkci slova, jen na jiných slovech. Že se cykly 3n+5 „chovají jako hypotetický cyklus 3n+1“, je u G1, G2, G5 a G7 jisté předem, nemusí se to počítat. (Zpráva to u G1 naznačuje větou „na velikosti |d| model nezávisí“.)

## Kontrola po modelech

### G1 (prostorová lomená čára, výška H, plocha průmětu)

* **Věta 1.1:** správně (jednořádkový výpočet).
* **Věta 1.2:** důkaz je správný. Posunutí (x, y) ↦ (x, y − x) nemění plochu, takže plocha (X, Y) je rovna ploše (X, G). Shoelace vzorec pak dá Σ X̄_j·(G_{j+1} − G_j). Původní skript ale obě strany vzorce **nikdy neporovná**. Porovnal jsem je já (`g1_plocha_overeni.py`): u všech 640 cyklů se liší nejvýš o 2,1·10⁻¹⁴. Sedí.
* **Hypotéza ⟨X̄⟩_ε ≤ ⟨X̄⟩:** zpráva ji správně značí jako hypotézu. Původní test (float, k ≤ 14) dal maximum +3·10⁻¹⁶. To je jen zaokrouhlení u degenerovaných slov s u = 1, kde je plocha přesně 0 (body (X_j, G_j) pro j ≥ 1 leží na jedné přímce procházející počátkem). Rozšířil jsem test (`g1_hypoteza_overeni.py`, `g1_hypoteza_overeni.txt`):
  - všech 31 023 primitivních slov do délky 18 s u ≥ 2: největší hodnota je −2,3·10⁻³, žádná není blízko nuly;
  - u slov blízko přímky je rezerva aspoň 0,031;
  - 966 Christoffelových slov s gcd(k,u) = 1 pro k ≤ 400 (počítáno v mpmath): žádný protipříklad;
  - 6 000 náhodných slov u přímky pro k = 20 až 200: žádný protipříklad.
  
  Hypotéza tedy **drží s rezervou** („spočítáno“), dokázaná není.
* **Nepodložené číslo:** věta „hrubý odhad dává 0,197 proti potřebným 0,203“ nemá žádný skript ani výpočet. Neověřitelné.
* **Bonus divergence (5n+1 ze 7: H = 0,071104):** sedí. Interpretace je správná a opatrná: z omezeného H plyne divergence, z divergence plyne omezené H jen při exponenciálním růstu.
* **Filtr:** „částečně“ sedí. Jediný rozdíl ±1 je znaménko δ_s, tedy fakt 5. To je přesně pohled A z minulého kola (multiplikátor 3^u/2^k, přitahuje/odpuzuje). Model je tedy jiný, ale jeho jediný rozdíl mezi ±1 je ten, který už známe.
* **Skóre 1 nechávám.** Podle stupnice je to „skutečný rozdíl, ale známý a vytěžený“. V souhrnu je ale stav „dokazano“ příliš silný: dokázané jsou identity, znaménko plochy je jen spočítané.

### G2 (liché členy na kružnici log₂ n mod 1)

* **Věta 2.1:** důkaz je správný. Dá se i zesílit: rozdíl E_a − E_b je rozdíl dvou čísel z intervalu [0, Ση], proto |E_a − E_b| ≤ δ₂. Pro rotační pořadí tedy stačí δ₂ < 1/u, není potřeba 1/(2u). Ověřeno na 40 slovech s δ₂ < 1/u (žádné porušení).
* **Důsledek (ii)** („u/g shluků po g bodech“) je napsaný bez předpokladu. Shluky jsou vidět jen při malém δ₂ (zhruba δ₂ < g/(2u)). Pro cykly s δ₂ > 1 (v datech je jich mnoho, třeba d = 95 s δ₂ = 14,9) neříká věta nic.
* **Důsledek (iii)** (δ₂ < u/(3·ln 2·m_min), tedy stačí u ≤ √m_min): správně. Jen upozorňuji, že pro hypotetický cyklus 3n+1 to není automaticky splněné. Známé dolní meze délky cyklu jsou řádově 10¹¹ kroků (uvádím z paměti, zdroj jsem teď nečetl), takže u může být kolem 7·10¹⁰. Z ověření do 2⁶⁸ plyne jen √m_min > 2³⁴ ≈ 1,7·10¹⁰. Podmínka u ≤ √m_min tedy splněná být nemusí.
* **Věta 2.3:** důkaz je správný. README a souhrn ale tvrdí, že meze G2 platí pro všech 2537 virtuálních cyklů. Skript `g5_teziste.py` (funkce `g2_checks`) testuje **jen větu 2.1**, větu 2.3 ne. Doplnil jsem to (`g2_virtualni_overeni.py`): na 8 783 virtuálních cyklech (všechna primitivní slova do délky 16) neplatí věta 2.3 ani jednou. Mez se nabývá s rovností u 582 slov, takže je ostrá.
* **Christoffelovy cykly:** seznam 10 cyklů sedí. Jde o cykly nalezené z počátků ≤ 3000, ne o úplný výčet. Slovo „primitivní“ tu znamená gcd(min, d) = 1, ne primitivní slovo.
* **Knightův výsledek:** zpráva ho nečetla. `SUMMARY.md` ho jen zmiňuje. Krátké webové hledání (bez jmen) přesné znění nepotvrdilo. Našel jsem jen preprint z roku 2026 „Christoffel words as extremal structures in Collatz dynamics“ (arXiv 2607.24844). Ten ukazuje Christoffelova slova jako slova s největším minimálním prvkem a odkazuje na práci o „vysokých“ racionálních cyklech. Celý jsem ho nečetl. Důsledek „max lichý ≳ 2× min lichý“ tedy stojí na nepřečteném zdroji. Zpráva sama píše, že je slabší než známé meze.
* **Filtr:** „neprojde“ sedí. Model je pro ±1 symetrický.
* **Skóre: snižuji z 1 na 0.** Stupnice dává 1 jen za „skutečný rozdíl mezi ±1“. Tady žádný rozdíl není. Věta 2.3 je hezké a správné lemma, ale je symetrická v d a jediné použití vede přes nepřečtený zdroj k výsledku slabšímu než známé meze. Původnost věty 2.3 jsem neověřil. Myšlenka „blízké velikosti → vyvážené slovo“ je ale v teorii m-cyklů a Christoffelových slov běžná, takže bych ji za novou nepovažoval.

### G3 (hyperbolická rovina)

* Vzorce sedí: z_w = dS/2^k + i·3^u/2^k, translační délka |δ_s|, x* = dS/D a podmínka x* ∈ ℤ ⇔ Re z ∈ (1 − λ)ℤ. Parita x_j odpovídá w_j automaticky, protože D je liché. „Cyklus ⇔ x* kladné celé“ je tedy správně.
* KS čísla (0,0036 / 0,0037, p = 0,91, p ≈ 10⁻⁶⁵) jsem reprodukoval.
* „Skoro-cykly v očekávaném počtu“ platí jen zhruba. U slov blízko přímky je na straně 3n−1 pozorováno 30 proti očekávaným 20, u k = 13 a 14 je přebytek asi trojnásobný. Pozorování nejsou nezávislá (otočení téhož slova). Na závěru to nic nemění.
* Model je jen přepis pohledu C z minulého kola (x_w = N_w/D, otázka je jen znaménko) do jazyka grupy ax+b.
* **Skóre 0, potvrzeno.**

### G4 (geometrie čísel: Λ_w a L_D)

* Index |D|, rovnost Σ p_j c_j = S(w) i e_w ∈ Λ_w (teleskopický součet) jsou správně. Platí i ekvivalence p_w ∈ Λ_w ⇔ 1 ∈ Λ_w, protože D je liché.
* Vrcholy krychle ↔ periodické dráhy smíšeného systému: správně. Mezičleny jsou automaticky celé, protože leží v (1/2)ℤ ∩ (1/D)ℤ = ℤ.
* **Chyba:** README píše „3^10·2^(−4) ≡ 1 (mod 139)“. To neplatí: 3^10·2^(−4) ≡ 120 (mod 139). Skript našel vektor (−4, 10), tedy 2^(−4) ≡ 3^10, neboli **3^10·2^4 ≡ 1 (mod 139)**. Spočítáno: 3^10 ≡ 113 a 113·16 = 1808 = 13·139 + 1. Jde o překlep bez vlivu na závěr.
* Že je (k, u) jediný krátký vektor L_D, se dá čekat předem: determinant L_D je velikost podgrupy ⟨2, 3⟩ v (ℤ/|D|)^*, tedy obvykle obrovský. Je to „spočítáno“, nic překvapivého.
* **Skóre 0, potvrzeno** (s opravou kongruence).

### G5 (invariantní míra, těžiště, slepota, triangulace)

* Všechny čtyři identity jsem odvodil znovu, sedí. Duální identita je ve skutečnosti fakt 5 pro konjugované zobrazení m = n + d (sudé m ↦ 3m/2, liché m ↦ (m + d)/2): součin multiplikátorů po cyklu je 1. Zpráva ji v souhrnu řadí mezi „nové přesné výroky“. Je to ale jen fakt 5 v posunutých souřadnicích, nic nového.
* Tvrzení 5.1 (slepota) je správné, ale je to tautologie: co plyne jen z reálných vztahů a kladnosti, platí pro každou kladnou posloupnost s těmito vztahy.
* **Přehnaná formulace:** „Cykly 3n+5 tedy vznikají přesně tam, kde 5 dělí D.“ Platí jen jeden směr. Pro cyklus s gcd(n, 5) = 1 je 5 | D **nutné**, ale ne postačující. Spočítal jsem, že pro k ≤ 24 je 28 dvojic (k, u) s 5 | D a bez cyklu 3n+5, například (11, 5) s D = 1805 = 5·19² (žádné ze 462 slov). Správně má být „jen tam“.
* Seznamy dvojic (k, u) jsou kvůli mezi |D|/gcd ≤ 3·10⁶ neúplné. Pro d = −1 chybí třeba (14, 14) a (24, 16). Zpráva mez uvádí, takže to je v pořádku.
* **Skóre 0, potvrzeno** (s výhradami výše).

### G6 (S-adický prostor)

* Vzorec součinu a jakobiány sedí. Nadpis ale říká ℝ × ℤ₂ × ℚ₃ a text ℝ × ℚ₂ × ℚ₃, což je nekonzistentní.
* „Obě větve zachovávají objem“ platí jen po větvích. Celé zobrazení T je 2 : 1 (každá větev zobrazí polovinu prostoru na celý prostor), takže míru jako celek **nezachovává**. Žádný invariant z toho neplyne.
* „Signatura bez výjimky u 631 a 364 cyklů“ je tautologie. Pro kladný cyklus má D vždy znaménko d, takže to není výpočet, ale definice.
* Místní podmínky v_p(S) ≥ v_p(D) jsou jen jinak napsané D | S. Odhad „četnosti zhruba p^(−e)“ stojí na malých číslech (např. p = 59: 0,048 proti 0,017).
* **Skóre: snižuji z 1 na 0.** Jediný rozdíl ±1 je reálný směr, tedy totéž co G1 a pohled A z minulého kola. Zpráva sama píše „preformulovani“ a podle stupnice to je 0.

### G7 (Youngův diagram, S jako vážená plocha)

* Věta 7.1, věta 7.2 (Z = S/3^(u−1)), rovnoběžnost vah s kritickou přímkou i S_max jsou správně. Výpočet jsem reprodukoval.
* **Skóre 0, potvrzeno.**

## Přesah s minulým kolem

Zadání chtělo modely **jiné** než čtyři pohledy z `../../geometrie/README.md`. Formálně jiné jsou, ale obsahově se překrývají:

* G1 a G6 používají jako rozdíl ±1 jen multiplikátor 3^u/2^k, tedy pohled A, bod 3.
* G3 je pohled C (x_w = N_w/D) v hyperbolickém jazyce.
* G4(b) a triangulace v G5 navazují na pohled D (mřížka u přímky, slova do délky 20).

## Tabulka

| nápad | kde vstupuje +1 (ověřeno) | filtr 3n−1 (ověřeno) | co nesedí | původní skóre | opravené skóre | verdikt |
|---|---|---|---|---|---|---|
| G1 lomená čára, H, plocha | jen znaménko δ_s (fakt 5) | částečně = fakt 5, pohled A | stav „dokázáno“ jen pro identity; „0,197/0,203“ bez výpočtu; věta 1.2 nebyla numericky porovnaná (doplněno, sedí) | 1 | 1 | potvrzeno |
| G2 kružnice, rotace, vyváženost | nikde | neprojde (symetrické) | věta 2.3 netestovaná na virtuálních cyklech (doplněno, sedí); (ii) bez předpokladu; Knight nečten; žádný rozdíl ±1 → podle stupnice 0 | 1 | 0 | oslabeno |
| G3 hyperbolická rovina | jen strana přímky | neprojde (zrcadlo) | skoro-cykly jen „zhruba“; obsahově pohled C | 0 | 0 | potvrzeno |
| G4 mřížky Λ_w, L_D | nikde | neprojde | chybná kongruence: má být 3^10·2^4 ≡ 1 (mod 139) | 0 | 0 | potvrzeno |
| G5 těžiště, duální identita, triangulace | znaménko Σ_E − Σ_O = ud (fakt 5) | částečně = fakt 5 | „přesně tam, kde 5 \| D“ je jen nutná podmínka (28 protipříkladů pro k ≤ 24); duální identita = fakt 5 po konjugaci, nic nového | 0 | 0 | potvrzeno |
| G6 S-adický prostor | jen reálná složka (fakt 5) | částečně = fakt 5 | ℤ₂ vs ℚ₂; T jako celek míru nezachovává; signatura je tautologie; duplikát G1 a pohledu A | 1 | 0 | oslabeno |
| G7 Youngův diagram | jen znaménko e^(δ_s) − 1 | neprojde | nic | 0 | 0 | potvrzeno |

## Soubory tohoto ověření

* `g1_plocha_overeni.py` → `g1_plocha_overeni.txt`: porovnání obou stran věty 1.2 (640 cyklů, rozdíl ≤ 2,1·10⁻¹⁴).
* `g1_hypoteza_overeni.py` → `g1_hypoteza_overeni.txt`: hypotéza ⟨X̄⟩_ε ≤ ⟨X̄⟩ pro slova do délky 18, Christoffelova slova do k = 400 a náhodná slova do k = 200. Spuštění: `python3 g1_hypoteza_overeni.py 18` (asi 40 s).
* `g2_virtualni_overeni.py` → `g2_virtualni_overeni.txt`: věty 2.1 a 2.3 a zesílená podmínka δ₂ < 1/u na virtuálních cyklech do délky 16 (asi 1 s).

V původních skriptech jsem chybu nenašel. Nové skripty jen doplňují, co původní nepočítaly.

Webové zdroje (jen kvůli G2, celé nečtené): arXiv 2607.24844 (abstrakt); hledání „high cycles“ nic nenašlo.
