# Výzkumná smyčka o Collatzově domněnce, 22.–24. 12. 2026: co víme

**Úloha.** Vezmi kladné celé číslo. Je-li sudé, vyděl ho dvěma. Je-li liché, vynásob ho třemi a přičti jedna. Opakuj. Domněnka tvrdí, že každé číslo nakonec dojde k 1. Kdyby neplatila, existovalo by buď číslo, které roste nade všechny meze, nebo **cyklus**: číslo, které se po několika krocích vrátí samo na sebe a 1 nikdy nepotká.

**Domněnku jsme nevyřešili.** Většina práce se týkala cyklů. Cyklus se dá zapsat jako slovo z nul a jedniček (paritní slovo: 1 = lichý krok, 0 = sudý). Pro mnoho nekonečných rodin takových slov jsme dokázali, že žádný cyklus takové slovo mít nemůže.

## 1. Co ověřil počítač formálně (Lean, jádro)

„Formálně“ znamená, že každý logický krok zkontroloval malý program, jádro Leanu. Nepoužili jsme sorry ani native_decide ani nové axiomy, jen standardní tři: propext, Classical.choice, Quot.sound. „hX“ je předpoklad, že všechna čísla do 2^71 dojdou k 1. To ověřil Bařina počítačem mimo Lean, takže hX vstupuje jako výslovná hypotéza.

| výsledek (žádný netriviální cyklus …) | hypotéza | úloha, CI běh |
|---|---|---|
| … nemá nejvýš 118 lokálních minim (m = `numLocalMin`, minima dráhy T) | hX | T0001, T0007; 51276276504 ✓; čistý rebuild 51751795601 a leanchecker všech 744 modulů (T0053: 51770848421 a 51917516764) |
| … nemá syrakusské exponentové slovo tvaru a^p b^q (dva úseky; exponentové slovo a_k = v₂(3x_k+1), ne paritní slovo) | **žádná** | T0019; 51356883862 ✓ |
| … nemá syrakusské slovo s nejvýš dvěma úseky exponentů, včetně konstantního a^u (doplněk případu a = b) | **žádná** | T0051; 51654561765 ✓ |
| … nemá nejvýš 80 úseků jedniček v exponentovém slově (c = `runsOfOne`, minima liché dráhy; c ≤ m) | hX | T0022; 51370015410 ✓ |
| … není φ(C) s bloky ≤ 10⁴, téměř periodický, součin ≤ 34 mocnin krátkých slov | hX | T0028–T0031; 51564866878 ✓ |
| sjednocená věta (opakování s řízenou výškou) | hX | T0033; 51576135515 ✓ |
| **všechna n ≤ 2^33 dojdou k 1**, ověřeno přímo v jádře Leanu | **žádná** | T0034; 51603846852 ✓ |
| z toho: … nemá nejvýš 29 úseků jedniček; nesplňuje dlouhé opakování ani blízký čtverec; není součinem ≤ 11 mocnin slov délky ≤ 10 | **žádná** | T0034; 51603846852 ✓ |
| … není φ(C) s bloky ≤ 95 000; bloky kratší než ≈ 0,315 délky cyklu bez jakékoli meze; faktor delší než ≈ 0,369 délky se neopakuje | **žádná** | T0036; 51603846852 ✓ (φ(C)); 51608714631 ✓ (opakování faktoru) |
| … nemá slovo nízké složitosti, p(L) ≤ cL + C, např. (2, 78 500), (2,7; 400) | **žádná** | T0039; 51608714631 ✓ |
| … nemá nejvýš 29 lokálních minim; **Steinerova věta** (žádný netriviální kruh, všechna k, l) | **žádná** | T0040; 51608714631 ✓ |
| … není kratší než 301 994 kroků T a nemá méně než 190 537 různých lichých čísel (formalizace známého typu výsledku, číselně slabší než Eliahou 1993) | **žádná** | T0046; 51621092735 ✓ |
| Marshallova otevřená `NoNontrivialCycles` pro cykly kratší než 492 531 kroků C (odd ↦ 3n+1): každý takový cyklus leží v {1, 2, 4} (důsledek T0046, formalizace známého typu výsledku) | **žádná** | T0047; 51621092735 ✓ |
| (mimo cykly) **Terrasova věta**: skoro každé n (přirozená hustota 1) někdy klesne pod sebe | **žádná** | T0042; 51621092735 ✓ |
| (mimo cykly) **Korecova věta**: pro θ > log 3/log 4 má skoro každé n iterát menší než n^θ | **žádná** | T0043; 51621092735 ✓ |
| (mimo cykly) Terrasovo rozdělení: podíl n, která klesnou do k kroků, je přesně F(k) → 1; např. 115/128 do 7 kroků | **žádná** | T0044; 51621092735 ✓ |
| (mimo cykly) pro skoro každé n je stopping time rovný koeficientovému (Terrasova domněnka κ = σ „skoro všude“) | **žádná** | T0045; 51621092735 ✓ |
| (mimo cykly) pro velká x dojde aspoň x^{1/5} čísel n ≤ x k 1 (slabá verze Krasikova–Lagariase x^0,84, typ Crandall 1978) | **žádná** | T0048; 51626380689 ✓ |
| (mimo cykly) Terrasova domněnka κ = σ pro všechna n ≥ 2 s κ(n) ≤ 3646 (známé: Terras 1976 do 2593, Garner 1981 do 105 000) | **žádná** | T0049; 51654561765 ✓ |
| minimum každého netriviálního cyklu má κ > 3646 (prvních 3646 prefixů paritního slova má 3^a ≥ 2^j); Terrasův tvar κ = σ (i pro σ = ∞) by vyloučil všechny cykly, Marshallův tvar `CoefficientStoppingTimeConjecture` o σ = ∞ nic neříká | **žádná** | T0050; 51654561765 ✓ |
| (formulace) Marshallův tvar `CoefficientStoppingTimeConjecture` platí, právě když každá *výjimka* (n ≥ 2 s κ(n) < ∞ a T^κ n ≥ n) má σ = ∞; Terrasův tvar platí, právě když výjimky nejsou. Minimum každého netriviálního cyklu je výjimka, za Marshallova tvaru jediná na cyklu. Žádný cyklus to nevylučuje | **žádná** | T0052; 51669997224 ✓ |

✓ = zelený CI běh (build z čisté cache, všechny výpisy axiomů standardní, nezávislé přehrání `leanchecker`). Výsledek je v `results/T0034.md`, `T0036.md`, `T0037.md`, `T0039.md`, `T0040.md`, `T0042.md`, `T0043.md`, `T0044.md`, `T0045.md`, `T0046.md`, `T0047.md`, `T0048.md`, `T0049.md`, `T0050.md`, `T0051.md`, `T0052.md`.

Řádky T0042–T0049 jsou **formalizace známých výsledků**, ne nová matematika: Terras 1976, Everett 1977, Korec 1994, Crandall 1978, Garner 1981 a pro délku cyklu Eliahou 1993 (ten má silnější mez z vnějšího výpočtu). Hodnota je ve strojové kontrole bez hypotéz a v napojení na Marshallovy formulace (`TerrasTheorem`, `KorecTheorem`, `NoNontrivialCycles`, `KrasikovLagariasTheorem` s exponentem 1/5). Řádky „mimo cykly“ k domněnce nic nepřidávají, protože platí i pro 3x+d, kde cykly existují.

Pomocné formální výsledky: rychlý checker trojic vzestupů (T0002, T0006), jádro věty M1 o setkání dvou drah (T0005).

### Dvě míry členitosti cyklu (m a c)

- **m = `numLocalMin`** (Marshall): počet míst cyklu T, kde je číslo liché a předchůdce sudý. Totéž je počet bloků „lichý úsek + sudý úsek“ (circuits Simonse–de Wegera), počet písmen ≥ 2 v exponentovém slově a počet lokálních minim dráhy T. „m-cyklus“ v literatuře je toto m.
- **c = `runsOfOne`** (`lean/Cycles/RunsOne.lean:32`): počet maximálních úseků písmene 1 v exponentovém slově a_k = v₂(3x_k+1). Totéž je počet lokálních minim liché (syrakusské) dráhy.
- **c ≤ m** (Lean, `lean/Cycles/MCycle29.lean:185`). Rovnost platí, právě když nejsou dvě písmena ≥ 2 vedle sebe. Meze m ≥ 119 a c ≥ 81 jsou nezávislé: žádná neplyne z druhé.

## 2. Co je dokázané jen na papíře

Vše je v rukopisu `docs/preprint-cycles/main.pdf` (26 stran). **Nikam se neposílá.** Žádný člověk ho zatím nečetl, kontrolovali ho jen AI recenzent a počítačové testy.

- **Věta A (bloky)** a **Věta H (opakované faktory)**: efektivní meze pro slova složená z mocnin a pro slova s opakujícím se úsekem. Platí pro všechna 3x+d (T0015, T0016, T0018).
- **Věta L (úseky jedniček)** pro obecné d. Spolu s naším vlastním ověřením do 2^34 (C program minbound.c, mimo Lean) dává c ≥ 31 úseků jedniček, tedy i m ≥ 31 (T0020). V Leanu bez hypotéz je to c ≥ 30 (T0034).
- **M1** (první setkání dvou drah) jako samostatný rukopis (T0005). Pro domněnku má malou hodnotu, protože platí pro všechna 3x+d.
- Explicitní dolní mez hustoty pro všechna a (T0013, K1). Polynomiální verze platí jen za hypotézy.
- Neefektivní konečnost téměř periodických cyklů (T0012). Původnost vůči stgoa jsme neověřili.

## 3. Proč metody nestačí (no-go)

Tyto výsledky jsou přesné. Neříkají, že domněnka neplatí. Říkají, že určitý typ argumentu nikdy nemůže stačit.

- **Test 3x+d** (T0009). Pro d = 2^n − 3^u je *každé* slovo cyklem 3x+d (Böhm–Sontacchi). Žádnou třídu cyklů tedy nelze vyloučit jen podle tvaru slova, je nutné někde použít d = 1. U nás je to vždy Lemma M a ověření malých čísel.
- **Lokální argumenty** (T0011, T0024). Každý konečný úsek „modelového“ slova je začátkem skutečné dráhy. Metoda, která vidí jen omezené okno, proto neodliší divergenci od nedivergence a nezvládne ani značené časy.
- **Metoda zbytků je holubník** (T0016, N2).
- **Exponenciální ztráta α^c je nevyhnutelná** (T0023, T0025, Věta N). Z nerovností Věty L samých ji nelze zlepšit, protože existují racionální „virtuální cykly“, které je všechny splňují.
- **Párová celočíselnost nestačí** (T0027, Tvrzení 9.3). Virtuální cykly splňují i všechny podmínky mezi dvojicemi bodů. Chybějící vstup je *globální*: dělitelnost D | S přes prvočísla p ≥ 5, ekvivalentně x_max ≤ x_min^{poly(c)}.
- **Indukce „dojdi k menšímu v omezené hloubce“** je jen přeformulovaná domněnka (5.37–5.39). Hustota předchůdců (T0017) nedala polynomiální mez.

## 4. Co je známé z literatury

Následující výsledky nejsou naše. „Nenašli jsme v literatuře“ neznamená „nové“.

- Ověření do 2^71 (Bařina).
- m-cykly: Simons–de Weger m ≤ 68 (Acta Arith. 2005), m ≤ 75 (verze 1.44, 2010; tento krok jsme nereprodukovali), Hercher m ≤ 91, Marshall v Leanu m ≤ 111.
- Délka cyklu: Eliahou 1993 má ≥ 17 087 915 kroků T z výpočtu x_min > 2^40. Naše T0046 (≥ 301 994) je slabší, ale formální a bez vnějšího výpočtu. Číslo 301 994 (čitatel sblíženého zlomku log₂ 3) se objevuje i v Eliahouově vzorci pro možné délky. Znám ho jen ze souhrnů, originál jsem nečetl.
- Christoffelova slova vyloučil Knight (2026, preprint 2023).
- Konečnost cyklů a^p b^q (Mimuro 2001, Luca 2005). Naše je jen úplné explicitní a formální vyloučení.
- „Skoro všechna“ čísla se zmenší (Tao 2019; v přirozené hustotě ProofAtlas/Mazur 2026, námi neověřeno).
- Terrasova a Everettova kongruence (základ T0034 a T0036). Věty o hustotě: Terras 1976, Everett 1977, Korec 1994. T0042–T0045 je pouze formalizují.

Formální třídy z tabulky 1 a φ(C) s mnoha úseky jsme v literatuře nenašli.

## 5. Tři nejrozumnější další kroky

1. **Lidské čtení rukopisu.** Ať aspoň jeden matematik přečte Větu L, Větu H a oddíl 7 (formální třídy). Je to nejlevnější způsob, jak zjistit, zda je něco publikovatelné. Odeslání je rozhodnutí Tobiase.
2. **Globální celočíselnost.** Jediný směr, který by obešel no-go z bodu 3: využít D | S pro p ≥ 5 v celém cyklu najednou. Potřebuje to nový nápad. Pro tři a více členů známe jen neefektivní p-adickou větu o podprostoru.
3. **Napojit formální třídy na syrakusské slovo a na řízenou výšku (T0033).** Formální verzi důsledku o lineární složitosti jsem mezitím udělal (T0039). Dalším krokem je měřit složitost jen na úsecích s řízenou výškou, kde už existuje formální věta U.
