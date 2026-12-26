# Ověření zprávy „hloubka-1“ (oponentský posudek)

Datum: 26. 12. 2026. Oponent zkontroloval README.md, všech 9 skriptů a uvedenou literaturu. Původní README jsem neměnil.

## Krátce

* **Matematická chyba se nenašla.** Důkazy jsem prošel řádek po řádku (Lemma 0, E, C, Věta F, Lemma R, Věta G, Lemma P, Věta K, Gersonides, LTE pro 5^u, kritérium jedné výměny, Věta U, Věta M). Všechny jsou správné. Jedna malá mezera je v symetrickém případě Věty F (doplnil jsem ji níže).
* **Všechna čísla sedí.** Všech 9 skriptů jsem znovu spustil (přes `nice`). Všechny výstupy jsou **bajt po bajtu stejné** jako uložené soubory `*_vystup.txt`.
* **Nezávislá kontrola** (`nezavisla_kontrola_overeni.py`, nepoužívá `spolecne.py`, výstup v `nezavisla_kontrola_overeni_vystup.txt`, 22 s) potvrdila hlavní tvrzení jinou cestou. Navíc jsem pokryl i d dělitelná třemi a větší rozsahy.
* **Našel jsem nepřesnosti ve formulacích a v hodnocení.** Nejsou to chyby v matematice. Týkají se tvrzení o filtru, jedné věty o růstu a stavu literatury.
* **Opravená skóre:** Věta K zůstává 1. Ostatní nápady se skórem 1 snižuji na 0. Důvod: nic z nich nerozlišuje +1 od −1, nebo jde jen o přepis či okamžitý důsledek něčeho známého.

## 1. Znovu spuštěné skripty

| skript | čas | výsledek |
|---|---|---|
| a_vety.py | 9 s | shodný výstup |
| b_cykly_vycet.py 1000000 | do 3 min (běželo souběžně) | shodný výstup (0 chyb, 64 Christoffelových cyklů v 17 mapách) |
| b_farey_obraz.py | 8 s | shodný |
| c_5x1.py | 7 s | shodný (4 cykly 5x+1) |
| d_unimod.py, d_unimod_trideni.py, d_unimod_bloky.py | do 3 min dohromady | shodné (2090 / 1002 / 434, hustoty) |
| e_jedna_vymena.py | do 3 min | shodný (336 472 výměn, 0 rozporů) |
| f_test_rozdilu.py | 2 s | shodný |

Ve skriptech jsem nenašel chybu. Proto nepřikládám žádný opravený skript. Jen drobnost: docstring `b_cykly_vycet.py` uvádí výchozí N = 10^5, výstup ale vznikl s argumentem 10^6. To je v pořádku a README to tak i píše.

## 2. Nezávislá kontrola (spočítáno, `nezavisla_kontrola_overeni.py`)

1. **Christoffelova slova jinou cestou.** Generoval jsem je Sternovým–Brocotovým stromem jako zřetězení rodičů. Exponent ve Větě F jsem sledoval rekurzivně (levý potomek přidá 2^{k₁}, pravý 3^{u₂}). Výsledek: 5 153 uzlů s k ≤ 130. Slovo c₁c₂ se vždy shoduje se vzorcem ⌊(i+1)u/k⌋ − ⌊iu/k⌋. E(c₁, c₂) = −2^{k₂−1}p^{u₁} platí pro p = 3 i 5. 0 chyb.
2. **NSD(S(c), D(c)) = 1.** Platí pro p = 3 a k ≤ 400 (48 678 dvojic, rotace do k = 80). Dále pro p = 5 (k ≤ 200), p = 7 (k ≤ 150) a složené p = 9 (k ≤ 120). 0 chyb.
3. **Věta K proti výčtu cyklů.** Použil jsem jinou metodu (Brentův algoritmus místo slovníku navštívených hodnot). Christoffelovost jsem testoval **cyklickou vyvážeností** (klasická charakterizace: primitivní a vyvážené slovo = rotace c(k,u), NSD = 1), ne porovnáním s c(k,u). Zahrnul jsem **všechna lichá d** od 1 do 51, tedy i d = 3, 9, 15, … (zpráva je vynechala, Věta K je ale vyslovena pro každé liché d). Starty |n| ≤ 20 000. Výsledek: 98 vyvážených cyklů v 26 mapách. Každý má (2^k − 3^u) | d. Naopak každé (k, u) s |D| | d dá cyklus se správným znaménkem n. 0 chyb.
4. **Konkrétní cykly.** 3n−1: {1} a {5, 7, 10} jsou vyvážené, cyklus přes 17 (k = 11, u = 7, D = −139) vyvážený není. 3x+5: Christoffelovy jsou 1, 5, 23. Cykly 19, 187, 347 a −85 Christoffelovy nejsou. 19 má D = 5 | 5, je tedy vynucený, ale ne Christoffelův. 5x+1: jen {−1, −2} je vyvážený, cykly přes 1, 13, 17 ne. Rovnice |2^k − 3^u| = 1 má pro k < 300 jen (1,1), (2,1), (3,2). Rovnice |2^k − 5^u| = 1 má jen (2,1).
5. **Vzdálenost cyklu 17 od c(11, 7).** BFS po lineárních slovech (ne po kanonických reprezentantech) dává 3.
6. **Poloha x_c a Věta M.** Pro k ≤ 100 je x_c vždy největší prvek racionálního cyklu, když D > 0 (1 921 případů), a nejmenší, když D < 0 (1 122 případů). Monotonie platí pro k ≤ 70 na obou stranách (944 + 551 bodů, 0 porušení).
7. **Růst počtu unimodulárních tříd U(k)** (z uloženého výstupu). Místní exponent log(U(k)/U(k−4))/log(k/(k−4)) vychází mezi 1,75 a 3,2 (kolem 2,5). Viz bod 4.4.

## 3. Kontrola důkazů

* **Lemma 0, Lemma E, komutátorový tvar.** Správně. Ověřil jsem i grupové identity [x, yx] = [x, y] a [yx, y] = y[x, y]y⁻¹. Ověřil jsem i to, že pořadí skládání (f_{XY} = f_Y∘f_X) dává přesně vzorce E(X, XY) = 2^{|X|}E(X, Y) a E(XY, Y) = 3^{u(Y)}E(X, Y).
* **Lemma C.** Obě odhadové nerovnosti jsem přepočítal. Ve (ii) se navíc obě části shodují v bodě j = k₁. Správně.
* **Věta F.** Případ k₂ > k₁ je úplný. Případ k₁ > k₂ zpráva odbývá slovem „souměrný“. Chybí ověření, že (k₁ − k₂, u₁ − u₂) je zase Fareyova dvojice v [0, 1]. Doplnění: z u₂ ≥ 1 plyne k₂u₁ = k₁u₂ − 1 ≥ k₂u₂ + (k₁ − k₂)u₂ − 1 ≥ k₂u₂, tedy u₁ ≥ u₂. Pro počty nul platí k₂z₁ = 1 + k₁z₂ > k₂z₂, tedy z₁ > z₂. Determinant zůstává 1. **Mezera je jen formální, důkaz platí.**
* **Lemma R, Věta G, Lemma P, Věta K.** Správně. Identitu 3S(1w″) − 2S(w″1) = −D jsem přepočítal ručně. Lemma P správně používá lichost d i D při určení parity x_j.
* **Gersonides a LTE pro 5^u.** Správně. (Modulo 8, rozklad (3^v − 1)(3^v + 1), v₂(5^u − 1) = 2 + v₂(u).)
* **Kritérium jedné výměny.** Dosazení S ≡ 2^{k−1}3^{u₁}D₁⁻¹ (mod D) jsem přepočítal pro posun doleva i doprava. Správně.
* **Věta U, Věta B1, Věta M.** Správně. Jsou to krátké důsledky Věty F a Lemmatu R.

## 4. Co nesedí nebo je přehnané

**4.1 Filtr u Vět F a G („projde“ v souhrnu).** Věty F a G vůbec neobsahují d. Filtrem (a) tedy „projdou“ jen tím, že nic netvrdí. Podle bodu (b) v nich není jediný krok, kde by vstupovalo +1. Samy proto nikdy nemohou odlišit 3n+1 od 3n−1. Tabulka v README to říká správně („rozdíl ±1 nedává“), strukturovaný souhrn („filter: projde“) to přikrášluje.

**4.2 Věta K: „nejde o typ (c)“.** Formálně ano: rozdíl je dokázaný Gersonidovou větou, ne ověřený počítačem. Věcně je to ale stejný jev jako u typu (c). Pro všechna (k, u) s |D| ≥ 2 zachází Věta K s d = +1 a d = −1 úplně stejně. Rozdíl je jen v konečně mnoha malých případech k ≤ 3. Tam má 3n−1 malý cyklus {5, 7, 10} (protože 9 − 8 = 1) a 3n+1 nemá. Je to tedy „rozdíl jen v malých případech“, dokázaný místo spočítaného. Zpráva to sama nazývá „vynucenými cykly“ a dává skóre 1. S tím souhlasím.

**4.3 Věta M a „největší prvek“.** Věta M je dokázaná pro x_c = S(c)/D(c). Tvrzení „x_c je největší prvek racionálního cyklu“ ale stojí na faktu „dolní Christoffelovo slovo má mezi rotacemi největší S“. Ten je ve zprávě jen **spočítaný** (k ≤ 60, já jsem ho rozšířil na k ≤ 100), ne dokázaný. Věta na řádku 182 („největší prvek racionálního Christoffelova cyklu roste se směrnicí“) navíc platí jen na straně D > 0. Na straně D < 0 je x_c nejmenší prvek. Strukturovaný souhrn tento závěr uvádí pod štítkem „dokázáno“. Správný štítek je „dokázáno pro x_c; výklad jako největší prvek je jen spočítaný“.

**4.4 Unimodulární slova: „roste zhruba lineárně“.** To není pravda. Počty jsou 17, 29, 46, 69, 92, 118, 157, 224 pro k = 8, 10, …, 22. Místní exponent kolísá mezi 1,75 a 3,2, v průměru asi 2,5. Růst je tedy spíš jako k^2,5 než jako k. Odhad „podíl ~ k²/2^k“ by měl být spíš ~ k^3,5/2^k. Závěr „podíl jde k nule“ to nemění. Je ale stále jen hypotézou.

**4.5 5x+1: „malá |D| jsou častá, protože 5 je blízko 4“.** To je nepřesné vysvětlení. D = 3 v bodě (7, 3) vychází proto, že 7/3 je sblížený zlomek řetězového zlomku log₂5 = [2; 3, 9, 2, …]. Blízkost čísel 5 a 4 to není. Malá drobnost, nemá vliv na výsledky.

**4.6 Literatura (webová kontrola, dotazy bez jmen osob).**
* *Collatz high cycles do not exist* (Discrete Math. 349(3) (2026) 114812): **existuje**, bibliografický záznam jsem našel. Text na HAL mi blokovala ochrana proti robotům, takže obsah jsem sám nečetl. Identitu 3S(1m0) − S(0m1) + D = 2^{k−1} ale ověřuje `a_vety.py` (6 857 případů). Článek 2607.24844 popisuje Knightův výsledek stejně (horní Christoffelova slova, neceločíselnost).
* arXiv 2607.24844 (*Christoffel words as extremal structures in Collatz dynamics*, 24. 7. 2026): **existuje**. Abstrakt odpovídá popisu ve zprávě (Christoffelova slova jsou až na rotaci jediná maxima C_min).
* Zenodo 10.5281/zenodo.22220729 (*Polynomial Boundary Coordinates for Collatz Cycles*, 28. 8. 2026, nerecenzováno): **existuje**. Podle stránky tvrdí vyloučení každé jedné vnitřní výměny 01 → 10 od horního Christoffelova slova a cituje Knighta. Souhlasí se zprávou.
* „rStation“ (*Closed-Form Rearrangement Brackets … Stern–Brocot Parent Determinants …*): **nenašel jsem** ho ani dvěma cílenými hledáními. Tvrzení, že Věta F s exponenty „je v rStation“, proto považuji za **neověřené**. Zpráva sama píše, že četla jen souhrny. Na skóre to nemá vliv: Věta K pro d = 1 i NSD = 1 jsou u Knighta, a pravidlo „skóre 2 jen když K a F nejsou v literatuře“ je tedy splněno ve prospěch skóre 1.
* Zpráva **nezmínila** arXiv 2101.04067 (*Collatz Cycles and 3n+c Cycles*). Podle abstraktu rozšiřuje metody Halbeisena a Hungerbühlera (optimální meze pro racionální cykly) na 3n+c. To se týká části B (extremalita, poloha a velikost x_c pro obecné d). Nečetl jsem ho celý, četl jsem jen abstrakt.
* Poznámka: Věta F je v jádru klasická. Pár Christoffelových slov (c₁, c₂) vzniká z (0, 1) kladnými Nielsenovými tahy. Komutátor afinních zobrazení f_{c₁}, f_{c₂} je proto konjugovaný s komutátorem f_0, f_1. Odtud plyne, že E(c₁, c₂) je jednotka v Z[1/6] (přesný exponent dodá Lemma E). Zpráva to sama uvádí jako výklad. Věta F tedy není hluboká novinka, ani kdyby v literatuře doslova nebyla.

## 5. Filtr 3n−1: kde přesně vstupuje +1

Ověřil jsem tvrzení zprávy. Znaménko d vstupuje jen ve dvou místech:
1. ve znaménku n = dS/D (kladné cykly 3n+1 potřebují D > 0, kladné cykly 3n−1 potřebují D < 0);
2. v rovnici |2^k − 3^u| = 1 (D = +1 má jedno řešení s u ≥ 1, D = −1 dvě).

Všechno ostatní (Lemma E, Věta F, Lemma R, Věta G, Lemma P, ekvivalence ve Větě K) je v d symetrické. Rozdíl ±1 se tedy týká jen k ≤ 3. Pro d = −1 Věta K nic falešně nevylučuje: dává přesně {1} a {5, 7, 10}. Netriviální cyklus 17 pro 3n−1 Christoffelův není a věta o něm nic neříká. Stejně tak nic neříká o případných nechristoffelovských cyklech 3n+1. To je celá otevřená část problému.

## 6. Tabulka verdiktů

| nápad | kde vstupuje +1 | filtr | stav po ověření | skóre (zpráva → oponent) |
|---|---|---|---|---|
| Věta F + Věta G (Fareyova identita, NSD = 1) | nikde | projde jen formálně (nezávisí na d) | dokázáno, spočítáno, potvrzeno nezávisle; G známé (Knight), F v rStation neověřitelné, ale elementární (Nielsen) | 1 → **0** |
| Věta K (Christoffelův cyklus ⇔ (2^k − 3^u) \| d) | znaménko n, Gersonides | (a) projde; rozdíl jen v k ≤ 3 (vynucené cykly, typ (c) v širším smyslu) | dokázáno, spočítáno, potvrzeno i pro d dělitelná 3; pro d = 1 známé (Knight) | 1 → **1** |
| Věta K_p a 5x+1 | rovnice \|2^k − 5^u\| = 1 | nelze určit | dokázáno, potvrzeno; triviální záměna 3 → p, o skutečných cyklech a divergenci 5x+1 nic neříká | 1 → **0** |
| Komutátorový tvar E = S(YX) − S(XY) | nikde | neprojde | dokázáno, přeformulování | 0 → **0** |
| Věta B1 + Věta M | jen strana přímky | neprojde | dokázáno pro x_c; „největší prvek“ jen spočítán (k ≤ 100); možný překryv s 2101.04067 / HH 1997 nečten | 1 → **0** |
| Unimodulární slova | Gersonides | projde jen přes \|D\| = 1 | Věta U triviálně dokázaná; „lineární růst“ nepravdivý (asi k^2,5) | 1 → **0** |
| Kritérium jedné výměny | velikost D | nelze určit | dokázáno, spočítáno do k = 150; je to jen přepis D \| S′ přes Větu F bez velikostní meze; vyloučení samo je známé (Zenodo, potvrzeno) | 1 → **0** |
| Test malého rozdílu μ(W) < \|D\| | nikde | neprojde | přeformulování | 0 → **0** |

**Celkový verdikt oponenta.** Zpráva je matematicky správná, poctivá a dobře reprodukovatelná. Hlavní nápad (Věta K) je skutečný, ale známý rozdíl a jen v malých případech. Skóre 1 platí. Vedlejší výsledky jsou přesné, ale pro rozlišení 3n+1 a 3n−1 nepřinášejí nic, proto 0. Žádný nápad nemá skóre 2 ani víc. Kontrola původnosti pro skóre ≥ 2 proto nebyla nutná. Literaturu jsem přesto ověřil (oddíl 4.6).

## Soubory oponenta

* `OVERENI.md` (tento posudek)
* `nezavisla_kontrola_overeni.py`, `nezavisla_kontrola_overeni_vystup.txt` (nezávislá kontrola, 22 s, `nice python3 nezavisla_kontrola_overeni.py`)
