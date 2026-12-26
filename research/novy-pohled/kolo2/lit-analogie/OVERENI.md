# Ověření zprávy „lit-analogie“ (oponentura)

Kolo 2, směr 3. Oponent: kontrola README.md a skriptů v této složce. Datum 26. 12. 2026.

Původní README jsem neměnil. Moje nové soubory mají příponu `_overeni.py` a `_overeni_vystup.txt`.

## 0. Krátce

- **Výpočty sedí.** Všech pět skriptů jsem spustil znovu (přes `nice`, každý pod 2 minuty). Výstupy jsou shodné s uloženými, znak po znaku. Hlavní čísla jsem navíc přepočítal vlastním, nezávislým kódem (oddíl 2).
- **Citace, které jsem mohl ověřit, sedí.** Četl jsem Lagarias 1990, s. 40–45 (sken), heslo AGKL v Lagariasově bibliografii, Zeilberger 2009 (plný text) a Kionke 2015 (plný text, příklad Z[√2]).
- **Matematika je až na detaily správná.** Našel jsem ale jedno nepravdivé tvrzení (Tvrzení A, „neexistuje kladný kužel“) a několik přehnaných závěrů o filtru 3n−1. Hlavně: Lagariasova věta 3.5 „projde filtrem“ jen pro 3x±k s k > 1. Pro náš případ k = 1 neříká nic.
- **Skóre.** Žádný nápad nemá skóre 2 nebo víc. Kontrola původnosti webem proto nebyla povinná. Krátce jsem ji udělal jen u cyklů AGKL délky 70 a 336 (oddíl 3.7). Většinu skóre 1 snižuji na 0, protože v nápadu žádný rozdíl +1 / −1 nevystupuje.

## 1. Opakované spuštění skriptů

| skript | doba | výsledek |
|---|---|---|
| `fq_cykly.py` | pod 1 min | shodné s `fq_cykly_vystup.txt` |
| `lagarias_asymetrie.py` | pod 1 min | shodné s `lagarias_asymetrie_vystup.txt` |
| `hmyz_stin.py` | pod 1 min | shodné s `hmyz_stin_vystup.txt` |
| `agkl_znamenka.py 40` | 0,6 s | shodné s `agkl_znamenka_vystup_N40.txt` |
| `agkl_overeni.py 2000` | 78 s | shodné s `agkl_overeni_vystup.txt` |

Ve skriptech jsem nenašel chybu, která by měnila čísla. Opravený skript proto nepíšu. Jediná chyba je v dokumentaci (oddíl 3.7, bod c).

## 2. Nezávislé přepočty (spočítáno, přesná celá čísla a zlomky)

Soubor `nezavisle_kontroly_overeni.py` → `nezavisle_kontroly_overeni_vystup.txt` (6 s):

- **(a) Cykly nad F₄.** Jiný zápis polynomů a jiné hledání cyklů (funkcionální graf). Výsledek pro stupně 0–7: délka 1: 3, délka 2: 3, délka 4: 18, délka 8: 810. Sedí se zprávou i se vzorcem Behajaina–Paran.
- **(b) Velikostní filtr.** Pro n = 12 … 16 znovu: n = 16 dává 830/3681 kladných a 434/434 záporných náhrdelníků. Sedí. Kontrola počtu: náhrdelníků délky 16 je 4116, bez nulového 4115 = 3681 + 434.
- **(c) Navíc: obdoba „3n−1“ nad F₂[x].** V Z je 3n − 1 = 3n + 1 − 2. Obdoba čísla 2 je x, tedy obdoba 3n−1 je T'(f) = ((x+1)f + 1 + x)/x = (x+1)(f+1)/x pro f(0) = 1. Zpráva tuto variantu odbývá slovy „není nejmenší zástupce“. Prověřil jsem ji: pro všechny starty stupně ≤ 14 jsou jediné cykly 0 a pevný bod x + 1. Dá se to i dokázat stejnou rovnicí cyklu: f·(x^k + (x+1)^u) = (1+x)·S(w). Pro u < k musí být deg f = 0, tedy f = 1, jenže T'(1) = 0. Pro u = k vyjde f = 1 + x. **Ani tato varianta tedy model nedává.** To podporuje závěr zprávy.
- **(d) Průměrná doba zastavení nad F₂[x]** (tvrzení „asi 2n“ podle Inselmanna, ve zprávě jen z abstraktu): poměr průměr/n vyšel 1,75; 1,82; 1,87; 1,88 pro n = 8, 12, 16, 18. Pomalu roste k 2. Je to v souladu s tvrzením (není to důkaz).

Soubor `agkl_nezavisle_overeni.py` → `agkl_nezavisle_overeni_vystup.txt` (82 s): nový kód bez importu ze skriptů agenta, rekurence přímo podle Lagariasova značení. Pro N = 2000 vychází 7 cyklů, délky 3, 3, 10, 70, 70, 336, 336, žádné úniky. Každý cyklus jsem ověřil dosazením. Oba cykly délky 70 jsou symetrické vůči negaci (max |x| = 1251 a 1491). Dva cykly délky 336 jsou navzájem opačné (max |x| = 5331). Nejmenší start max(|a|, |b|), ze kterého se do cyklu dojde: **122** (cykly 336), **200** a **392** (cykly 70). Tvrzení „až pro starty nad 100“ tedy sedí.

## 3. Nápad po nápadu

### 3.1 F₂[x] a důkaz přes rovnici cyklu

Důkaz jsem prošel krok po kroku. Je správný: a_i ≤ k − u + i, tedy deg S(w) ≤ k − 1. Pro u < k má levá strana stupeň aspoň k. Pro u = k je S = (x+1)^k − x^k a f = 1. Spolu s tím, že stupeň neroste, to dává celou větu HMYZ.

Znaménko tu nevystupuje vůbec (−1 = +1). Nic nového pro 3n+1. **Skóre 1 → 0.**

### 3.2 F_q[x], q ≥ 3, a F₄

Čísla sedí (oddíl 2a). Vzorec Behajaina–Paran dává pro q = 2 nulu, protože q − 1 = 1.

Nepřesnost: „důkaz nestojí na −1 = +1, ale na F₂* = {1}“. Z F₂* = {1} plyne −1 = +1, protože −1 je nenulová konstanta. F₄ ukazuje jen, že −1 = +1 **nestačí**. Nutné to dál je: jediné těleso s F_q* = {1} je F₂. Navíc důkaz stojí i na nerovnosti stupňů (ta funguje pro každé q). F₂* = {1} se uplatní až ve zbylém případě u = k.

Znaménko nevystupuje. **Skóre 1 → 0.**

### 3.3 Tvrzení A (slepota ke znaménku)

Dokázaná část je správná, ale triviální: T(uf) = u·T(f) pro jednotku u, a konstanta c stupně < 1 je jednoznačná.

**Chyba.** Důsledek říká: „Neexistuje kladný kužel, který by negace nezachovávala.“ To pro liché q neplatí. Monické polynomy (vedoucí koeficient 1) tvoří invariantní množinu. Sama zpráva o dvě věty dřív píše, že množiny se stejným vedoucím koeficientem jsou invariantní. Negace pošle monické polynomy na polynomy s vedoucím koeficientem −1 ≠ 1. V teorii funkčních těles jsou monické polynomy obvyklá obdoba kladných čísel. Takový „kladný kužel“ tedy existuje. Skutečný důvod slepoty je jen jednoznačnost konstanty c (jediné přirozené zobrazení), ne chybějící kužel.

Podmínky (i)–(iii) („rozdíl vzniká, jen když platí současně…“) nejsou dokázané. Třída zobrazení není přesně vymezená. Je to heuristika, ne věta.

**Skóre 1 → 0.** Verdikt: oslabeno (jedno dílčí tvrzení je nepravdivé).

### 3.4 Lemma B a C (stín F₂[x], cyklus {1, 2})

Výpočty sedí. n XOR 2n = 3n − 2(n AND 2n), tedy H(n) = T_{−1}(n) − (n AND 2n). Počet lichých fibbinárních čísel pod 2^22 je F₂₂ = 17 711. Lemma C je správné: S(1^k) = 3^k − 2^k, tedy n = −d.

Přehnané závěry:

- **Filtr „částečně“ je přehnaný.** Krácení |2^k − 3^u| potřebuje každý netriviální kladný cyklus obou znamének. Například cyklus {5, 7, 10} čísla 3n−1 má slovo 110 a 2³ − 3² = −1. Rozdíl mezi +1 a −1 je jen u triviálních cyklů: pevný bod 1 čísla 3n−1 krácení nepotřebuje, cyklus {1, 2} čísla 3n+1 ano. Pro otázku netriviálních cyklů je to symetrické. Filtr tedy spíš „neprojde“.
- **„Stín je 3n−1“ je výklad, ne věta.** Ztotožnění f ↦ f(2) není konjugace dynamiky. V charakteristice 2 je T stejně dobře obdobou obou znamének. Tvrzení jen popisuje, že sčítání bez přenosu u lichého čísla odpovídá odečtení 1.

Rozdíl u triviálních cyklů je skutečný a známý (Monks 2025 si ho všiml). **Skóre 1 ponechávám.** Verdikt: oslabeno.

### 3.5 Lagarias 1990, věta 3.5, a velikostní filtr

Větu i důkaz jsem ověřil ve skenu (s. 44–45). Zpráva je cituje správně. Také Lagariasova poznámka o „výjimečnosti“ cyklů přes −1, −5, −17 je na s. 45. Čísla velikostního filtru jsem přepočítal (oddíl 2b).

**Hlavní výhrada: „projde filtrem“ neplatí pro náš případ.** Věta říká: prvky kladného cyklu 3x−k jsou ≥ k. Pro k = 1 je to „kladná celá čísla jsou ≥ 1“, tedy prázdné tvrzení. Pro 3n+1 proti 3n−1 věta nic nerozliší a nic nevylučuje. Velikostní filtr pro k = 1 je skutečná asymetrie mezi slovy. Plyne ale z celočíselnosti a je slabší než podmínka dělitelnosti. Sama zpráva píše, že je to jen heuristika a že mluví pro stranu −1. To je poctivé. Štítek „projde“ v souhrnu je ale zavádějící.

Další přehánění: „jediná dokázaná znaménková asymetrie“. Dokázané jsou i jiné. Steiner (1977): 3n+1 nemá netriviální 1-cyklus, 3n−1 ho má ({5, 7, 10}). Steinerův důkaz používá Bakerovu teorii a konečný výpočet, je to tedy typ (c). Nebo reálný multiplikátor (známý fakt 5). Zpráva by měla psát „jediná, kterou jsem našel mimo typ (c)“.

**Skóre 1 ponechávám** (skutečný, ale známý a pro k = 1 bezzubý rozdíl). Verdikt: oslabeno.

### 3.6 Racionální cykly 3x+k

Ověřeno ve skenu (s. 40–45): věta 3.1 (žádný primitivní cyklus délky ≤ (5/4)k^{1/3} pro nekonečně mnoho k), věta 3.3 (C_prim(k, (1+ε)log k) > k^{1 − c/log log k}), věta 3.4, obě domněnky (existence a konečnost primitivních cyklů). Vše sedí.

Neověřeno (zpráva je označuje jako sekundární): Belaga–Mignotte (d ≤ 19 999), Kaneda 2015, Brent 2002.

Znaménko vstupuje jen přes symetrii T_k(n) = −T_{−k}(−n). Žádný rozdíl +1 / −1. **Skóre 1 → 0.**

### 3.7 AGKL: cykly délky 70 a 336

- **(a) Cykly existují.** Potvrzeno nezávislým kódem (oddíl 2).
- **(b) Proti domněnce?** Lagariasova bibliografie uvádí jen domněnku „všechny dráhy jsou nakonec periodické“. Ta novými cykly porušena není. Silnější domněnku „jediné cykly jsou (0, 1, 1), (0, −1, −1) a 10-cyklus“ uvádí Zeilberger 2009 (s. 3). Je to tedy domněnka AGKL podle Zeilbergera, ne přímo z článku AGKL (ten nikdo z nás nečetl). Nové cykly ji vyvracejí, pokud ji Zeilberger cituje přesně.
- **(c) Značení.** Kód i README používají Lagariasovo značení (α násobí x_n). V tom jsou otevřené případy (1, −1, 1, 1) a (1, −1, −1, −1), jak píše README. Docstring `agkl_znamenka.py` ale přebírá seznam případů „podle Zeilbergera“: divergentní (1,1,1,1) a (1,−1,1,−1), otevřené 4. To je v Zeilbergerově značení, a to se od kódu liší. V kódu je (1, −1, 1, −1) periodický (6-cyklus), divergentní je duální (−1, 1, −1, 1). Zeilbergerův text je navíc sám nekonzistentní: s jeho vytištěným vzorcem (βx(n−1) + αx(n))/2 a n-ticí (−1, 1, 1, 1) jím uvedený 10-cyklus cyklem není. Výpočty to neovlivňuje, jen dokumentaci.
- **(d) „Což vysvětluje, proč hledání do 100 nenašlo.“** Nevíme, jak daleko AGKL hledali. Zeilberger zmiňuje rozsah −100 … 100 jen u Clarka–Lewise, a to se slovem „pravděpodobně“. Je to domněnka.
- **(e) Původnost.** Dvě webová hledání (bez jmen osob) nic o cyklech délky 70 nebo 336 v této rekurenci nenašla. Lagarias (bibliografie I) ani Zeilberger je neuvádějí. Kniha Grove–Ladas (2005) a novější literatura o diferenčních rovnicích zůstávají neprověřené. Původnost tedy nelze určit, jak poctivě píše i zpráva.

Pro Collatze to nic nedává (žádná aditivní konstanta d). **Skóre 1 ponechávám** jako vedlejší přesný výsledek v sousední úloze. Verdikt: potvrzeno.

### 3.8 Homogenní vs afinní (determinant)

Správně: součin afinních matic má tvar [[3^u/2^k, s], [0, 1]], tedy det(M_w − I) = 0 vždy. Podmínka vlastního vektoru (n, 1) je přesně rovnice cyklu. Přeformulování. **Skóre 0 potvrzeno.**

### 3.9 Z[√2], Z[i] (Kionke)

Ověřeno v plném textu: C(z) = z/√2 nebo (3z+1)/√2. Krotký kužel = otevřený 2. a 4. kvadrant. Příklad 4 dává dolní hustotu divergentních bodů aspoň 1/2. Sedí.

Drobná chyba: kvadranty jsou v souřadnicích (x, y) pro z = x + y√2 (báze 1, √2), ne „vzhledem k oběma vnořením“.

**Navržený další krok je slabý.** Mapa C je v průměru expanzivní. Lichý krok násobí obě vnoření zhruba 3/√2 ≈ 2,12, sudý 1/√2 ≈ 0,71. Dvojice kroků tedy dává faktor 3/2 > 1. U 3n+1 je to 3/4 < 1. Malý experiment (`z_sqrt2_kvadranty_overeni.py`, starty 1 ≤ |x|, |y| ≤ 150): v otevřeném 1. kvadrantu uteče nad 10^40 celkem 22 439 z 22 500 startů (99,7 %), ve 3. kvadrantu 22 407 z 22 500 (99,6 %). Najde se jen pár cyklů (jeden délky 16 v 1. kvadrantu, délky 6 a 3 ve 3. kvadrantu). Srovnávat „strukturu cyklů ve dvou divokých kuželech“ je tedy srovnávání vzácných výjimek v rozbíhavém systému. Pro Collatze to nevypadá jako dobrý model. **Skóre 0 potvrzeno.**

Z[i] (Joseph, Kucinski): neověřeno, zpráva to přiznává.

### 3.10 q-analogie (Monks 2025)

Ověřil jsem jen abstrakt: definice T_{A,B}(x) = (Ax + B)/q, konjugace s T, u T_{1,1+q²} skončí každá polynomiální dráha v 2-cyklu nebo v jednom ze dvou pevných bodů. Ručně: T(1) = q, T(q) = 1, T(1+q) = 1+q, T(0) = 0. Sedí. Přeformulování. **Skóre 0 potvrzeno.**

### 3.11 Mahler 3/2 ve funkčních tělesech

Poznámka o degeneraci je správná: deg(x+1) = deg x, takže pro |α| < 1/2 leží α(P/Q)^n celé ve zlomkové části a má velikost |α|. Krok Mahlerovy posloupnosti g ↦ ⌈3g/2⌉ je známý. **Skóre 0 potvrzeno.**

### 3.12 Conwayovy permutace

Ověřil jsem lichost obou permutací: μ(−n) = −μ(n). Amuzikální permutace: 1 ↦ 1, {2, 3}, {4, 6, 9, 7, 5}, dráha 8 je otevřená (známé). **Skóre 0 potvrzeno.**

### 3.13 Diskretizované rotace, Clark 2006

Abstrakt Clarka skutečně tvrdí periodicitu všech řešení pro |a| < 2, a ≠ 0, ±1. Novější práce považují obecnou domněnku za otevřenou. Označení „sporný stav“ je tedy na místě. Argument „omezená bijekce je periodická“ a konjugace ⌈·⌉ a ⌊·⌋ negací jsou správné. **Skóre 0 potvrzeno.**

### 3.14 Meta: kontrakce nebo nearchimédovský stupeň

Jako shrnutí katalogu sedí. Je to ale hypotéza o literatuře, ne výsledek. Katalog není úplný (třeba Steinerův typ výsledků, Kohlova zobrazení po zbytkových třídách). Nedává žádný rozdíl +1 / −1. **Skóre 1 → 0.**

## 4. Souhrnná tabulka

| Nápad | Kde vstupuje +1 (po kontrole) | Filtr (po kontrole) | Verdikt | Skóre zprávy → opravené |
|---|---|---|---|---|
| F₂[x] a rovnice cyklu | nikde | neprojde | oslabeno (matematika sedí) | 1 → 0 |
| F_q[x], F₄ | nikde; −1 = +1 nutné, ale nestačí | neprojde | oslabeno | 1 → 0 |
| Tvrzení A | jen jednoznačnost konstanty c | neprojde | oslabeno (tvrzení o kuželu nepravdivé) | 1 → 0 |
| Lemma B, C | jen u triviálních cyklů | neprojde (ne „částečně“) | oslabeno | 1 → 1 |
| Lagarias 3.5, velikostní filtr | S(w) > 0; pro k = 1 prázdné | pro 3n±1 neprojde | oslabeno | 1 → 1 |
| Racionální cykly 3x+k | jen symetrie | neprojde | oslabeno (citace sedí) | 1 → 0 |
| AGKL cykly 70 a 336 | znaménka koeficientů, ne d | neprojde | potvrzeno | 1 → 1 |
| Homogenní vs afinní | nikde | neprojde | potvrzeno | 0 → 0 |
| Z[√2], Z[i] | volba kvadrantu | nelze použít (expanzivní) | potvrzeno | 0 → 0 |
| q-analogie | jen v konjugaci | neprojde | potvrzeno (jen abstrakt) | 0 → 0 |
| Mahler 3/2 | nikde | nelze použít | potvrzeno | 0 → 0 |
| Conwayovy permutace | liché zobrazení | nelze použít | potvrzeno | 0 → 0 |
| Clark 2006 | ⌈·⌉ a ⌊·⌋ konjugované | neprojde | potvrzeno | 0 → 0 |
| Meta | – | – | oslabeno | 1 → 0 |

## 5. Soubory oponenta

- `nezavisle_kontroly_overeni.py` → `nezavisle_kontroly_overeni_vystup.txt`: F₄, velikostní filtr, varianta 1 + x nad F₂[x], průměrná doba zastavení.
- `agkl_nezavisle_overeni.py` → `agkl_nezavisle_overeni_vystup.txt`: nezávislé hledání cyklů AGKL (1, −1, 1, 1), N = 2000.
- `z_sqrt2_kvadranty_overeni.py` → `z_sqrt2_kvadranty_overeni_vystup.txt`: Kionkeho mapa na Z[√2], 1. a 3. kvadrant.

Spuštění: `nice python3 <skript>.py` (u AGKL volitelně N, u Z[√2] volitelně B).

Zdroje, které jsem četl: Lagarias, Acta Arith. 56 (1990), s. 40–45 (sken z archivu časopisu); Lagarias, anotovaná bibliografie I, heslo AGKL (arXiv math/0309224); Zeilberger, arXiv 0903.4050 (plný text); Kionke, arXiv 1511.05893 (plný text); abstrakty Monks arXiv 2508.10153 a Clark, Adv. Difference Equ. 2006.
