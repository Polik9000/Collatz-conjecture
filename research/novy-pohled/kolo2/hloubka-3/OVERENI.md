# Oponentura zprávy hloubka-3

Datum: 26. 12. 2026. Oponent nic neopravoval v README ani v Lean souborech. Nový je jen tento soubor a skript `nezavisla_kontrola_overeni.py`.

**Verdikt v jedné větě.** Matematika i Lean jsou v pořádku. Všechny věty jsem znovu sestavil a zkontroloval dvěma nezávislými jádry. Výsledek je ale známý, takže skóre zůstává nejvýš 1. Dva „nápady“ jsou jen jiný pohled na první nápad a dostávají 0.

---

## 1. Co jsem zopakoval

| kontrola | výsledek |
|---|---|
| Čistý `lake build` kopie projektu (zdroje beze změny, Mathlib přes `cp -al`) | 7 modulů, 37 s, **žádné varování ani chyba** |
| `lake env lean Check.lean` | výstup **znak po znaku shodný** s `lean/check_output.txt` |
| `lake env leanchecker ChristoffelCycles.<modul>` pro 6 modulů | všech 6 exit 0 (5–6 s na modul) |
| **Nezávislé jádro nanoda** (Rust, je v toolchainu): `leanexport` hlavních vět + závislostí (7016 deklarací), povolené jen `propext`, `Classical.choice`, `Quot.sound`, nepovolený axiom = tvrdá chyba | „Checked 7016 declarations with no errors“ |
| Grep na `sorry`, `native_decide`, `admit`, `axiom`, `implemented_by`, `extern`, `unsafe`, `opaque`, `set_option`, `macro`, `elab` | nic (jen komentář a `#print axioms` v `Check.lean`) |
| `lake-manifest.json` | jen Mathlib a jeho závislosti, balíček `collatz` tam není |
| `overeni_sde.py` znovu | výstup **shodný** s `overeni_sde_vystup.txt` (běh 3 s) |
| Můj skript `nezavisla_kontrola_overeni.py` (jiný kód, jiná definice Christoffelových slov) | vše sedí, viz oddíl 3 |

Exportované věty: `main_plus`, `main_minus`, `classification`, `main_plus_cw`, `main_minus_cw`, `isChristoffel_iff_cw`, `christoffel_D_dvd`, obě `…_realized` a obě `classification_sharp_…`. Nanoda vypsala jejich znění. Souhlasí s `check_output.txt`.

Jak zopakovat nezávislou kontrolu (v kopii projektu po `lake build`):

```
lake env leanexport ChristoffelCycles.Floor -- ChristoffelCycles.main_plus ChristoffelCycles.main_minus \
  ChristoffelCycles.classification ChristoffelCycles.main_plus_cw ChristoffelCycles.main_minus_cw \
  ChristoffelCycles.isChristoffel_iff_cw ChristoffelCycles.christoffel_D_dvd > export.ndjson
# nanoda.json: {"export_file_path": "export.ndjson", "permitted_axioms": ["propext","Classical.choice","Quot.sound"],
#               "unpermitted_axiom_hard_error": true, "nat_extension": true, "string_extension": true}
~/.elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin nanoda.json
```

`lean4lean` z toolchainu použít nešel (jiná verze formátu `.olean`).

## 2. Kontrola důkazů (hledání mezer)

Prošel jsem všech 6 modulů řádek po řádku. Mezeru jsem nenašel. Podrobně:

* **Definice.** S podle rekurze je opravdu Σ_j 3^{u−1−j} 2^{a_j}. Rovnice 2^k T^k(n) = 3^u n + d S(w) je správně (`iterate_formula`). `Td` používá celočíselné dělení. To je tu vždy přesné (sudé n, nebo 3n + d sudé), takže znaménko n nevadí. Pro d = −1 platí v Leanu (−1) % 2 = 1, takže předpoklad „d liché“ je splněn.
* **Hlavní věta není prázdná.** Věty `…_realized` ukazují, že předpoklady opravdu splní cykly {1, 2} (pro +1) a {1}, {5, 7, 10} (pro −1).
* **Předpoklad „rotace“ je v pořádku.** Paritní slova různých bodů téhož cyklu jsou navzájem rotace. Věta připouští libovolnou rotaci, takže nezáleží na tom, kde cyklus začneme. Když k není minimální perioda, je slovo mocnina, a ta Christoffelova není. Věta pak platí prázdně, nic se neztratí.
* **Gersonides** (zbytky mod 8, 16 a 5) je správně. Strana 3^u = 2^k + 1: pro k ≥ 4 je 3^u ≡ 1 (mod 16), tedy 4 | u, tedy 5 | 3^u − 1 = 2^k. Spor.
* **Odchylka od zadání** („D není dělitelné 3“ platí až pro u ≥ 1, protipříklad D(00) = 3) je správná a dobře zachycená.
* **Floor definice.** `Nm` a `cl` jsou znak po znaku stejné jako v `origin/research/loop:lean/Cycles/BlockChristoffelCore.lean`.

## 3. Nezávislý výpočet (`nezavisla_kontrola_overeni.py`, 11 s)

Christoffelova slova beru z floor definice, ne ze stromu. S počítám přímo ze vzorce, ne rekurzí.

```
A. gcd(S, D) = 1: OK pro 203086 rotací všech Christoffelových slov s k <= 100
B. d = +1: celé body jen pro (k,u) = [(1, 0), (1, 1), (2, 1), (3, 2)]; všechny body [-10, -7, -5, -1, 0, 1, 2]; kladné [1, 2]
B. d = -1: celé body jen pro (k,u) = [(1, 0), (1, 1), (2, 1), (3, 2)]; všechny body [-2, -1, 0, 1, 5, 7, 10]; kladné [1, 5, 7, 10]
C. liché |d| <= 51, k <= 40: celý bod <=> D | d, chyb 0; 552 celých bodů ověřeno iterací T_d (slovo i návrat sedí)
D. E(A,B) = -2^(|B|-1) 3^(u(A)) na všech 277 uzlech stromu s |AB| <= 30
E. S(0w) = 2S(w0) a 3S(1w) - 2S(w1) = -D(1w): OK na 3000 náhodných slovech
F. T_{-1}(n) = -T_{+1}(-n): OK pro |n| <= 5000
G. 5x+1: gcd(S_5, D_5) = 1 pro 44232 rotací Christoffelových slov k <= 60; kladné cykly:
   1: k=5, u=2, D=7, gcd(S,D)=7, Christoffel=False; 13: k=7, u=3, D=3, gcd=3, False; 17: k=7, u=3, D=3, gcd=3, False
```

* B potvrzuje klasifikaci i hlavní věty pro k ≤ 100 nezávisle na Leanu (Lean je dokazuje pro všechna k).
* C ukazuje víc, než tvrdí README: platí i opačný směr. Christoffelův cyklus 3x+d existuje, **právě když** D | d. To je Věta K z hloubky 1. Hloubka 3 dokázala jen směr „⇒“.
* D dává přesný tvar E na stromu. Souhlasí s Fareyovou identitou z hloubky 1.
* G je test s 5x+1 (viz oddíl 4, bod 6).

## 4. Co nesedí nebo je nepřesné

Nic z toho nemění dokázané věty. Jde o formulace a o hodnocení.

1. **Souhrn bez slova „Christoffelův“.** Ve volném souhrnu agenta stojí: „main_plus: pro 3n+1 je jediný kladný cyklus {1,2}“ a „main_minus: pro 3n−1 vyjdou přesně {1} a {5,7,10}“. Bez dovětku „s Christoffelovým paritním slovem“ to zní jako dokázaná domněnka o cyklech. Pro 3n−1 je to dokonce nepravda (cyklus přes 17 existuje). README samo to píše správně.
2. **Filtr u nápadu 1 je v README rozporný.** Tabulka a souhrn říkají „projde“. Oddíl 4(c) téhož README říká „Částečně ano“ (falešné rozlišení). Přesně: (a) projde, (b) je určeno správně, (c) částečně. Rozdíl mezi ±1 je jen v malých výjimečných řešeních |2^k − 3^u| = 1, tedy ve vynucených cyklech. Není to ověření počítačem, ale je to stejný typ rozdílu „u 3n−1 existuje malý cyklus {5, 7, 10}“.
3. **Původnost „krátké algebraické cesty“.** README píše, že nové je, že „důkaz je krátký, čistě algebraický“. Hloubka 1 (četla Knightův preprint celý) ukazuje, že NSD(S, D) = 1 plyne okamžitě z Knightovy identity 3S(1m0) − S(0m1) + D = 2^{k−1}. Fareyovu identitu (to je náš E-invariant) i NSD = 1 má podle souhrnů i text na rStation (2026). Nové je tedy jen to, že je to **formálně ověřené v Leanu** (a v repu bez předpokladu hX).
4. **Chybí odkaz na existující větu v repu.** `origin/research/loop` už má `no_block_christoffel_cycle` (T0028, s předpokladem hX = ověření do 2^71). Pro bloky délky 1 (lx = ly = 1) pokrývá i obyčejné Christoffelovy cykly. README to neuvádí. Skutečný přínos pro repo: hloubka 3 tuto podtřídu dokazuje **bez hX** a pro libovolnou délku. To je dobrá věc a mělo to v README být.
5. **„Propojuje T0028 s tímto jádrem“ (souhrn, nápad 3) je přehnané.** Zkopírovaná je jen funkce `cl`. V T0028 popisuje `cl` blokové slovo C, ze kterého se paritní slovo dělá jako φ(C) s bloky X, Y. Hloubka 3 bere `cl` přímo jako paritní slovo, tedy jen případ X = 1, Y = 0. Spojení s φ(C) pro obecné bloky formalizované není. (Poznámka: φ převádí strom se semenem (0, 1) na strom se semenem (Y, X), takže obecná věta `gcd_rotate_dvd_E_of_ones` by se dala použít. To ale udělané není.)
6. **„Pro 5n+1 jádro nic neříká“ je nepřesné.** O divergenci opravdu nic. O cyklech ale ano: celé jádro funguje i s 5 místo 3 (5·S(1w) − 2·S(w1) = −D, E(0, 1) = −1). Výpočet G to potvrzuje. Plyne z toho, že 5x+1 nemá kladný Christoffelův cyklus. Všechny tři kladné cykly 5x+1 (1, 13, 17) opravdu Christoffelovy nejsou (gcd = 7, 3, 3). Jádro tedy ani u 5x+1 nic falešně nevylučuje. V Leanu to není.
7. **Seznam Christoffelových cyklů 3n+5 v README (oddíl 4d) je neúplný.** Kromě cyklů přes 1 a 23 jsou Christoffelovy i {5, 10} (D = 1), {−5}, {−25, …} a {0}. Výstup Pythonu to obsahuje, text ne. Tvrzení D | d tím neutrpí.
8. **Vysvětlení paměti u leanchecker.** README píše, že na kořenovém modulu leanchecker vzal přes 13 GB, i když „v něm nic není“. Ze zdrojového kódu (`LeanChecker.lean`) je vidět důvod. Bez `--fresh` bere leanchecker jméno jako **předponu** a přehraje paralelně všech 7 modulů `ChristoffelCycles.*`, každý s vlastní kopií Mathlibu. Kontrola po modulech, kterou agent udělal, je tedy úplná. Jen vysvětlení v README je nepřesné.
9. **Drobnost:** „Gersonides dokazuje obě strany, strana 2^k > 3^u má jedno řešení“ je správně jen s dovětkem „s u ≥ 1“. README ho tam má, souhrn místy ne. Obě strany mají po dvou řešeních: (1, 0), (2, 1) a (1, 1), (3, 2).

## 5. Filtr 3n−1: kde přesně vstupuje +1

Ověřil jsem to přímo v Leanu i výpočtem B:

* `classification` je symetrická. Množina hodnot d·n je pro d = +1 i d = −1 stejná: {0, 1, 2, −1, −5, −7, −10}. To je jen symetrie T_{−1}(n) = −T_{+1}(−n) (výpočet F).
* +1 vstupuje jen v posledním řádku (`omega` v `main_plus`): n > 0 a d = +1 vybere d·n ∈ {1, 2}. Ekvivalentně n·D = S ≥ 0 vybere D = +1, a na této straně má Gersonides s u ≥ 1 jen (2, 1).
* Pro d = −1 vybere n > 0 stranu D = −1 se dvěma řešeními (1, 1) a (3, 2). Proto 3n−1 má navíc {5, 7, 10}.
* Argument tedy pro 3n−1 nic falešně nevylučuje. Cyklus přes 17 do třídy nepatří (gcd(S, D) = 139).
* Rozdíl ±1 je ale jen v malých číslech (bod c). Mimo Christoffelovu třídu jádro nic neříká.

## 6. Kontrola původnosti na webu

Neprováděl jsem ji. Žádný nápad nemá po kontrole skóre ≥ 2, a jen pro takové to zadání povoluje. Možné zvýšení nápadu 1 na 2 bylo v README podmíněné tím, že hloubka 1 jádro v literatuře nenajde. Hloubka 1 ho našla (Knight 2023/2026 pro NSD = 1, čteno celé; rStation 2026 pro Fareyovu identitu, jen souhrny). Podmínka tedy není splněna.

## 7. Opravené skóre

| nápad | matematika | filtr (oprava) | skóre agenta | skóre po kontrole |
|---|---|---|---|---|
| 1. Lean: E-invariant, gcd(S, D) = 1, rovnice cyklu, Gersonides, hlavní věta | potvrzeno (2 jádra, Python do k = 100) | (a) projde, (b) správně, (c) částečně | 1 | **1** (známý výsledek; nové jen formální ověření a odstranění hX pro tuto třídu v repu) |
| 2. Symetrická klasifikace d·n ∈ {0, 1, 2, −1, −5, −7, −10} | potvrzeno | neutrální: symetrické, ±1 nerozlišuje | 1 | **0** (mezikrok nápadu 1 plus symetrie T_{−1}(n) = −T_{+1}(−n), ne samostatný nápad) |
| 3. Strom = floor definice (`isChristoffel_iff_cw`) | potvrzeno | nelze určit | 1 | **1** (známá věta, formálně nová; „propojení s T0028“ jen přes definici `cl`) |
| 4. Obecné liché d: D \| d | potvrzeno (jen směr ⇒; výpočet C ukazuje i ⇐) | neutrální | 1 | **1** (okamžitý důsledek; silnější verze „⇔“ je v hloubce 1) |
| 5. Poznatek: rozdíl ±1 = počet řešení \|2^k − 3^u\| = 1 | správně jako popis důkazu | (c): známý mechanismus vynucených cyklů | 1 | **0** (komentář k nápadu 1; mechanismus už kolo 1 hodnotilo jako známý) |

## 8. Soubory oponenta

* `OVERENI.md`: tato zpráva.
* `nezavisla_kontrola_overeni.py`: nezávislý výpočet (oddíl 3). Spuštění: `nice python3 nezavisla_kontrola_overeni.py` (asi 11 s).
* Ve skriptu agenta (`overeni_sde.py`) jsem chybu nenašel, opravený skript proto není potřeba.
