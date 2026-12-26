# Ověření zprávy hloubka-2 (oponentský posudek)

Posuzuji `README.md` a skripty v této složce. Původní README jsem neměnil.

Štítky: **ověřeno výpočtem** (spustil jsem sám), **ověřeno čtením** (prošel jsem důkaz krok po kroku), **neověřeno**.

## Stručný verdikt

* Matematika je správná. Nenašel jsem chybu v žádném důkazu ani ve výpočtu.
* Všechny skripty t1 až t6 jsem spustil znovu. Výstupy jsou **bajtově shodné** s uloženými (`diff` beze změn). Každý běžel pod 30 s.
* Nezávislý skript `nezavisla_kontrola_overeni.py` (vlastní S, D, Christoffelova slova, reprezentace hrubou silou, bez `semena_lib.py`) dal **0 chyb**. Výstup je v `nezavisla_kontrola_overeni_vystup.txt`.
* Skóre je ale místy nadsazené. Hlavní výsledek (Důsledek B) snižuji z 2 na 1. Větu G snižuji z 1 na 0, protože ani její „h-váha“ není nová.
* Argument vidí jen velikost |d|. Pro d = +1 i d = −1 vyloučí tutéž (prázdnou) třídu. +1 od −1 neodliší. Je to další vyloučený vzor cyklů, tedy přesně to, co toto kolo hledat nechtělo.

## 1. Co jsem zkontroloval a sedí

**Část A (ověřeno čtením).**
* Lemma 1 (posun), Lemma 2 (velikost), Lemma 3 (prostota): správně.
* Identita E(X,Y) = S(YX) − S(XY): správně (dosazením do S(AB) = 3^{u(B)}S(A) + 2^{|A|}S(B)).
* Identita 2^{|A|}·S(BA) = 3^{u(A)}·S(AB) + S(A)·D(AB), a tedy invariance g = gcd(S, D) vůči rotacím: správně.
* Fakt (ii) o Christoffelových slovech (C2C1 se od C1C2 liší jen prohozením 01 → 10): indukční důkaz je správný. **Ověřeno výpočtem jinou metodou**: místo stromu jsem pro každé C s a + b ≤ 40 hledal všechny rozklady na dvě Christoffelova slova. Všech 489 rozkladů má tu vlastnost.
* Věta S (1)–(3): správně. D je nesoudělné s 6, takže z D | d·2^α3^β·E plyne D | d·E*.
* Případ E = 0 a odhad |E| < 2^{h(X)+h(Y)}: správně.

**Důsledek B (ověřeno čtením i výpočtem).**
* Krok h(W) = a·h(X) + b·h(Y) ≥ 2(h(X) + h(Y)) pro a, b ≥ 2: správně.
* Krok s t = 3^U/2^K: (1 − t)²/t = (2 sinh(Λ/2))², a tedy |Λ| < |d|·2^{−U/2}: správně.
* Přípustná (K, U): **nezávisle přepočítáno** pro |d| = 1, 5, 13 a U ≤ 3000. Pro |d| = 1 vyšlo stejných 8 dvojic (1,1) (2,1) (3,2) (5,3) (6,4) (8,5) (11,7) (19,12). Max K = 19, pro D > 0 max K = 8. Pro |d| = 5 a 13 vyšlo max K = 19, pro D > 0 max K = 16. Souhlasí s tabulkou.
* Řetězový zlomek log₂3: **nezávisle přepočítán** při 3000 a 4000 bitech, 87 členů, shoda. Největší člen a_{n+1} pro q_n < 10^36 je 55. Mez |Λ| > ln 2/(57U) je tedy správná.
* d = ±1: **nezávisle** jsem prošel všech 50 805 slov. Celé n mají jen slova 1, 01, 011, 011011, 00011110111. Žádné z nich nemá reprezentaci s min(a,b) ≥ 2 a E ≠ 0 (hledáno hrubou silou přes všechna a, b, |X|, |Y| a rotace).

**Filtr (ověřeno výpočtem).**
* Cyklus 17 čísla 3n−1: φ(001) se semenem X = 1110, Y = 001 je rotace slova 00011110111, E = 139, D = −139. Souhlasí.
* Cykly 1, 5, 17 čísla 3n−1 do třídy min(a,b) ≥ 2 nepatří. Souhlasí.
* 3x+5: cyklus 23 (slovo 11010, U = 3) ve třídě je, cykly 187 a 347 (K = 27, U = 17) ve třídě nejsou. 3x+13: cyklus 319 (U = 5) ve třídě je. Souhlasí.
* Vlastní red team: 874 cyklů 3x+d pro d ≤ 301 (kladné i záporné n, K ≤ 34), 20 064 reprezentací s E ≠ 0, z toho 140 ve třídě min(a,b) ≥ 2. Porušení Věty S: 0. Porušení Důsledku B: 0. Ve třídě je pro d ≤ 13 jen cyklus 23 (d = 5) a 319 (d = 13).
* Funkce `representations()` agenta dala na 220 náhodných slovech přesně stejné reprezentace jako moje hledání hrubou silou. Red team agenta (2,13 mil. reprezentací) tedy stojí na funkci, která je v pořádku.

**Ostatní.**
* Mez (B1) a konstanta 7,36 = 1 + log₂(57/ln 2): správně. Analytická mez U ≤ 23 pro |d| = 1: souhlasí (t6).
* „T0036 ⊂ (B1)“: odvození v oddílu 4 je správné (h(X) + h(Y) ≤ 2·log₂3·λ a K > U·log₂3).
* „Oprava (a) sama dá K ≲ 1400“: přepočítal jsem to (Terras + Lemma M + T0022, okno ≤ K/2). Nevyloučeno zůstane x ≤ 826 lichých kroků, tedy K ≤ 1310. Souhlasí s řádem.
* Znaménková verze: správně a opravdu nic nedává.

## 2. Mezery, nepřesnosti a nadsazení

1. **h-váha ve Větě G není nová.** README píše: „Ve Větě G je nová jen h-váha a oboustranný zápis.“ To neplatí. Okenní lemma v preprintu (`docs/preprint-cycles/main.tex`, odstavec „Window lemma“, třetí odrážka) říká: αy + p₀ < (n − u) + log₂(3^u|d|/|D|) − log₂(r − 1). Přitom αy + p₀ = h(P) a (n − u) + log₂(3^u) = h(W). Pro r = 2 je to **přesně** h(F) < h(W) − log₂|D/d|. Věta G je tedy čisté přeformulování. Skóre 0.

2. **Pro d = +1 byl hlavní důsledek v repu na jeden krok.** V Leanu už je bez hypotéz `unique_long_parity_factor` (T0036): faktor délky L se neopakuje, když K + ⌊log₂U⌋ + ⌊U/2^79⌋ + 200 ≤ L + U. U φ(C) s a, b ≥ 2 se faktor délky K − |X| − |Y| ≥ K/2 opakuje. Stačí tedy U ≳ 1020, a T0046 dává U ≥ 190 537. Chybí jen jedno pozorování: zbytek po opakovaném faktoru je jeden blok X a jeden blok Y. Agent to v oddílu 4 poctivě píše („oprava (a) sama stačí“). V souhrnu a ve skóre se to ale ztrácí. Nové vůči repu je: ostrá mez K0 = 19 místo „≲ 1300 + T0046“, obecné d, obě znaménka, bez T0046. Je to zpřesnění, ne nový jev.

3. **Filtr „projde“ jen v úzkém smyslu.** Argument nic chybně nevyloučí. Ale vidí jen |d|. Pro d = −1 je třída prázdná stejně jako pro d = +1. Znaménko vstupuje jen tak, že kladné cykly 3x+1 mají D > 0 (K ≤ 8 místo K ≤ 19). Na otázku, čím se liší 3n+1 od 3n−1, to neříká nic. Navíc je to typ „vyloučit další vzor cyklů“.

4. **„Velká třída slov“ je nadsázka.** Slov délky K, která jsou rotací φ(C) s a, b ≥ 2, je nejvýš zhruba K⁴·2^{K/2} (volba a, b, |X|, rotace a |X| + |Y| ≤ K/2). Mezi všemi slovy je to exponenciálně malý podíl. Třída je nekonečná a obsahuje slova s mnoha úseky, ale velká není. Agent to sám přiznává v oddílu 8 („zbývající třída je podstatná část všech slov“).

5. **Shrnutí, bod 4, chybí předpoklad.** Věta „Žádný cyklus 3x+1 na celých číslech nemá slovo, které je rotací φ(C) s a, b ≥ 2“ doslova neplatí. Triviální cyklus čtený pětkrát, (01)^5, je φ(00101) se semenem X = Y = 01. Tam je ale E = 0. Přesné znění v oddílu 3 („primitivní paritní slovo“) je správné.

6. **Strukturovaný souhrn přisuzuje Důsledku B obsah T0036.** Píše „Obsahuje celou T0036“. T0036 ale pokrývá i min(a,b) = 1 (krátké bloky). T0036 obsahuje až obecná mez (B1), a to jen asymptoticky. Část „bloky ≤ 95 000“ potřebuje i u (B1) mez T0046.

7. **Citace EffMeasure je nepřesná.** `Gelfond100.lean` dokazuje mez jen pro U ≥ 10^100. Rozsah 10^36 ≤ U < 10^100 dodává `effMeasure_of_100` přes Marshallův `MidRange`. Tak je to použito v `TwoRunsLam.lean` (`lam_tail`). Výsledek to nemění. Stačila by i libovolná efektivní míra iracionality log₂3 (například Rhinova), protože 2^{−U/2} klesá exponenciálně.

8. **Formalizace jde levněji, než agent navrhuje.** V repu už je `lam_big` (`TwoRunsLam.lean`): Λ²·2^U ≥ 32 pro každé U ≥ 12 a Λ > 0. Důsledek B pro d = 1 dává Λ²·2^U < 1. Konečná kontrola je tedy jen U ≤ 11, ne U ≤ 325 přes T0022.

9. **Neověřeno.** (a) Že speciální případ X = 0, Y = 1 je „obsah“ Knightovy věty. Agent Knightův článek nečetl, já také ne. Popis v arXiv 2607.24844 (Knight: horní Christoffelova slova parametrizují „vysoké“ cykly, žádný není celočíselný) je s tím v souladu. (b) Tvrzení o vztahu k T0033 (`no_repeat_syr_cycle`) jsem podrobně neprocházel. (c) Klasifikaci rodin (t4) jsem jen znovu spustil a přečetl logiku. Nezávisle jsem ji nepřepočítal (nezávisle jen část d = ±1).

## 3. Kontrola původnosti (web, 3 hledání + 1 stažený článek)

Hledal jsem bez jmen osob a bez názvu repa:
* „Collatz cycle parity vector Christoffel word substitution image nonexistence“,
* „3x+1 cycles parity sequence Sturmian morphic image blocks excluded …“,
* „Collatz cycle parity vector repeated factor two positions difference … window lemma“,
* jedno hledání ke Knightovu článku a jeho zobecnění.

Co jsem našel:
* arXiv 2607.24844 (Christoffelova slova jako extremální konfigurace). Stáhl jsem text a prohledal ho. Jde o maximalizaci C_min a o transpozice 10 → 01 mezi rotacemi. Substituce φ(C) s obecnými bloky tam nejsou.
* Knight, Discrete Math. 349 (2026): jen samotná Christoffelova slova (podle popisu, článek jsem nečetl).
* López–Stoll (Integers 2009) a navazující práce: Sturmianova slova a konjugační zobrazení 3x+1. Jiné téma (2-adická dynamika, ne cykly).
* Nic o „okenním lemmatu“ ani o semenech (X, Y).

Závěr: obecný Důsledek B jsem v literatuře nenašel. **To neznamená, že je nový.** Je to snadná kombinace okenního lemmatu z preprintu repa, faktu z T0036 (faktor délky m − 2 se opakuje) a učebnicové vlastnosti Christoffelových slov. Mohl to udělat kdokoli, kdo má tyto tři věci po ruce.

## 4. Opravené skóre

| nápad | kde vstupuje +1 | filtr | stav po ověření | skóre agenta | opravené skóre | verdikt |
|---|---|---|---|---|---|---|
| Důsledek B: min(a,b) ≥ 2 ⇒ \|Λ\| < \|d\|2^{−U/2}, K ≤ 19 pro \|d\| ≤ 13, pro d = ±1 třída prázdná | nikde, jen \|d\| = 1 a D > 0 pro kladné cykly | projde jen formálně, ±1 nerozlišuje | dokázáno, nezávisle přepočítáno; pro d = +1 kvalitativně plyne z Lean vět repa + jednoho pozorování | 2 | **1** | oslabeno |
| Věta S: gcd(S(W),D(W)) \| E*(X,Y) | nikde | nerozlišuje | dokázáno, ověřeno | 1 | 1 | potvrzeno |
| Věta G (dvě čtení, h-váha) | nikde | nerozlišuje | přeformulování okenního lemmatu, i s h-vahou | 1 | **0** | oslabeno |
| Explicitní mez (B1) | nikde | nerozlišuje | dokázáno, konstanty ověřeny | 1 | 1 | potvrzeno |
| Klasifikace rodin \|X\|+\|Y\| ≤ 12 | rozdíl jen v malých známých cyklech (typ c) | nelze určit | spočítáno, reprodukováno | 1 | 1 | potvrzeno |
| Kombinace s T0036 | — | — | správně, nic nového | 0 | 0 | potvrzeno |
| Znaménková verze | sign(n), stejné pro ±1 | neprojde | správně | 0 | 0 | potvrzeno |

Proč 1 a ne 2 u Důsledku B: výsledek je správný a vůči repu přesnější. Ale (a) pro d = +1 ho repo mělo na jeden krok, (b) je to snadná kombinace známých lemmat, (c) +1 od −1 neodlišuje, (d) vylučuje exponenciálně řídkou třídu slov. „Stojí za další práci“ platí jen jako levná formalizace, ne jako nový pohled.

## Soubory

* `nezavisla_kontrola_overeni.py` → `nezavisla_kontrola_overeni_vystup.txt`: nezávislá kontrola (8 bodů, 0 chyb), běh trval jen pár minut přes `nice`.
* Ve skriptech agenta jsem chybu nenašel, proto žádný opravený `*_overeni.py` skript agenta není.
