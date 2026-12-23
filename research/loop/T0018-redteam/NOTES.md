# T0018 — červený tým: Věta A (T0015), Věta H (T0016) a původnost

## 0. Proč je to kvalitativně důležité
Věty A a H jsou zatím nejcennější výsledky smyčky. Vylučují nekonečné třídy cyklů (a^p b^q, bloková
Christoffelova slova), které nejsou omezené počtem minim. Pokud obstojí a jsou nové, jsou to kandidáti na
rukopis a na formalizaci (T0019). Když neobstojí, je potřeba to vědět dřív, než se na nich začne stavět.

## 1. Nezávislé čtení důkazů (DOKÁZÁNO, zde)

### Věta A (T0015, L1–L7)
Každý krok jsem přepočítal ručně. Chybu nebo chybějící případ jsem nenašel.

- **L1.** Rozklad c_{zz′} = 3^{|z′|}c_z + 2^{S(z)}c_{z′} sedí. Odhad c_z/2^{S(z)} ≤ (3/2)^r − 1 jde člen po členu: 3^{t−1}/2^t, t = r − i.
- **L2.** Všechny tři případy (P ≥ αh + 1, P ≤ αh − 1, |P − αh| < 1) dávají |ρ_v| ≤ 2|d|4,5^h. Třetí případ potřebuje jen D_v ≠ 0, což platí pro h ≥ 1.
- **L3.** Identita 3^{he}(D_v y − dc_v) = 2^{Pe}(D_v F(y) − dc_v) sedí. Případ y = ρ_v vylučuje různost prvků cyklu, protože u ∤ h, když 1 ≤ h < u. Platí he ≤ u, protože bloky pokrývají slovo právě jednou.
- **L4.** Rekurze E_{j+1} = κ_j + M_jE_j sedí i pro e_j = 0 (ρ_j := 0). Rozvinutí přes oběh dává faktor Π M = μ. Odhad |κ_j| ≤ 5|d|(3/2)^q 4,5^h sedí, i když jsou všechna e_j = 0.
- **L5.** Bez přetečení je součin úseku Ψ_i/Ψ_s ≤ 2^{H_i}, s přetečením μΨ_i/Ψ_s. Úsek má délku ≤ k − 1, takže přeteče nejvýš jednou.
- **L6.** Případová analýza P ≥ αh / P < αh dává he < αh + Rest + H. Platí λ_0 > 0: pro μ > 2 je log₂(1/|1−μ|) + log₂μ = log₂(μ/(μ−1)) > 0.
- **L7.** Při průchodu od j* nastane přetečení nejvýš jednou a přírůstek je log₂M_{k−1} − log₂μ. Krok αa − b ≤ (α−1)a platí, protože všechna písmena jsou ≥ 1. Podmínka 1,71 > 1/(α−1) = 1,7095 je splněna.
- **Vstup Rhin.** Znovu jsem přečetl Lagarias, arXiv math/0512006, Lemma 2.2(1): „For all q ≥ 1, and all integer p, |α₀ − p/q| ≥ 1/(1200 q^{c₀+1}), c₀ = 13,3“, α₀ = log₃2. Odtud 1/Λ ≤ (1200/ln 3)n^{13,3} = 1092,27·n^{13,3} pro všechna n ≥ 1.

**Oprava O1 (kosmetická).** V textu T0015 (K1, K2, A1, A2) stojí koeficient 0,82 u ln u. Přesně je to 1,71/(3 ln 2) = 0,8223, resp. (1/(α−1))/(3 ln 2) = 0,8221. Zjednodušené tvary s „0,82 ln u + 13,3“ tedy formálně platí jen pro u ≤ ~10^12. Čísla v table15.py se počítají s přesnými konstantami (log2(4.5), ALPHA−1, drift/(ALPHA−1)), takže žádný číselný závěr se nemění. V textu má stát 0,823.

### Věta H (T0016)
- **Lemma T, V, M i body 1–3** sedí. V lemmatu V obě pořadí (s ≤ t i t < s) dávají log₂(X_max/X_min) ≤ H* + ε. V lemmatu M je minimum kladného cyklu liché, jinak by T(X_min) < X_min.
- **(W)/(Wt)/(U).** Extrémy g na slovech s z jedničkami jsou správně, protože každý člen 3^{z−j}2^{p_j} roste s pozicí. Platí l − z = (k − x) − p₀.
- **Lemma O.** Vyváženost cyklických faktorů dává |θ| ≤ 1. Platí Aσ_a + Bσ_b = −ε. Rotaci je třeba volat od hranice bloku, což lemma V dovoluje (platí pro každý start).
- **Lemma K a důsledek B** sedí. Hrubý odhad R⁺ + R⁻ + |σ_a − σ_b| ≤ (α−1)λ + λ + αλ = 2αλ platí.
- **Mez 268 je konzervativní.** table16.py dvakrát použije ⌈z⌉ ≤ z + 1, aby měl hladký důkaz „pro všechna k ≥ k_min“. Při k = k_min by přesný výpočet dovolil i λ = 269 (269·1122 = 301 818 < 301 994). Mez 268 tedy není chyba, jen rezerva.

**Oprava O2 (citace).** Mez X_min ≤ d/(2^{k/x} − 3) má Belaga, Acta Arith. 106 (2003) 197–206, podle souhrnu v Lagarias, bibliografie II, č. 11. To je dřív než Fernández–Ibáñez (2026), které cituje T0016. Je třeba citovat Belagu.

**Oprava O3 (zdroj lemmatu K).** Odhad p_C(n) ≤ n + 1 pro vyvážená slova je standardní: vyvážené nekonečné slovo má složitost ≤ n + 1 (Lothaire, *Algebraic Combinatorics on Words*, kap. 2; citováno zpaměti, neověřeno). Je to lepší zdroj než souhrn Borela–Reutenauera, jehož článek jsme nečetli. phi16.py tento vstup ověřuje pro použitá C.

## 2. Adversariální numerika (VÝPOČET; kód napsaný jen ze znění vět, bez check15/check16)

- **cycles18.c** (vlastní výčet cyklů U_d, Brentova detekce, strop 2^61 hlídaný):
  - |d| ≤ 101, starty |y| ≤ 20 000: 636 cyklů (0,6 s), přesně tolik jako T0015/T0016;
  - |d| ≤ 1001: 8 386 cyklů (12 s), u ≤ 215, písmena ≤ 14. Skutečné cykly s malým d tedy obří písmena nemají; ta se objeví jen u Böhmových–Sontacchiho cyklů s obrovským d.
- **redA18.py, Věta A** s přesnými konstantami, tedy o něco ostřejší než zaokrouhlené znění. Testované rozklady: posunové rozklady A1 pro každé h, hladové rozklady (běh periody h + okno ≤ q, různé rotace), náhodné rozklady.
  - |d| ≤ 1001: **1 715 144 rozkladů, žádné porušení.** Nejmenší rezerva log₂(pravá strana/u):
    - triviální rozklad „jedno okno“: 0,76 bitu;
    - k = 1 s periodickou částí: 0,83;
    - **k ≥ 2 s periodickou částí: 1,72 bitu** (d = −311, u = 24, bloky (h, e, q) = (2, 5, 4), (2, 3, 4)).
  - bs18.py: 1 500 Böhmových–Sontacchiho cyklů s 1–2 písmeny z [u, 10u], 254 808 rozkladů, žádné porušení, rezerva ≥ 2,34 bitu (člen log₂|d| je zde velký, jak má být).
- **Oprava O4 (formulace T0015 K6).** „Nejtěsnější případ 0,87 bitu (U_61, u = 41)“ nastává u rozkladu s k = 1 a oknem délky 38 ze 41. Ten zesílení α^k vůbec netestuje. Pro k ≥ 2 je nejtěsnější rezerva 1,72 bitu (zde, |d| ≤ 1001); pro |d| ≤ 101 je to 1,89 bitu.
- **redA18.py, Věta H:** 2 689 kladných cyklů T_d (d ≤ 1001) a 1 500 Böhmových–Sontacchiho, žádné porušení. Nejmenší Q − (nejdelší opakovaný faktor) je 1,63 u triviálního cyklu, resp. 7,08.
- **tworuns18.py (K5 nezávisle):** c_w Hornerem, kandidát ověřen iterací U_1, do u = 400.
  - rozsah n ≤ 2u: 427 918 slov, stejný počet jako T0015;
  - nutný rozsah n ≤ αu + (1 + ln u)/(3 ln 2): 13 396 slov;
  - žádný celočíselný cyklus.
- **thr18.py:** práh z Věty A pro dva běhy s přesnými konstantami a n ≤ αu + drift dává u ≤ 376 (T0015: 389 s hrubším n ≤ 2u). Oba jsou pod 400.

## 3. Původnost — tabulka

Zdroje: Lagarias, *The 3x+1 problem: an annotated bibliography* I (1963–1999, arXiv math/0309224) a II (2000–2009, arXiv math/0608208), čteno celé hledáním. Původní články Brox, Mimuro, Luca, Rozier a Belaga jsem nečetl: CORE vrátil 403, SUT J. Math. a Acta Arith. nejsou volně přístupné. **Jejich znění je tedy převzaté ze souhrnů.**

| Tvrzení | Nejbližší známý výsledek | Co je navíc |
|---|---|---|
| Věta A pro v = „1“, okna délky 1 (m-cykly) | Steiner 1978 (m = 1), Rozier 1991 (≤ k bloků ⇒ konečně), Brox 2000 (méně než 2 log\|C\| sestupů ⇒ konečně, „in principle effective“), Simons–de Weger 2005 (m ≤ 68), Hercher 2023 (m ≤ 91) | Věta A dává m ≥ log_α(1 + (α−1)u/(λ+1)) ≈ 2,17·ln(u/λ) explicitně. Proti Broxovi je to srovnatelné; báze jeho log ze souhrnu nepoznám. **Nic podstatně nového.** |
| K5: žádný cyklus a^p b^q | **Mimuro 2001** (SUT J. Math. 37): slova 1^i(10^j)^k v T-paritě = 1^i(j+1)^k v U-slově, „finitely many … with an effective bound on their size“. **Luca 2005** (SUT J. Math. 41): v každém netriviálním kladném cyklu je ≥ C₁ log n „ascents“ (běhů písmene 1 v U-slově), tedy konečně mnoho cyklů s ≤ c ascents; a^p b^q má ≤ 1 ascent. | **Konečnost je známá.** Nové je (nenalezeno): úplné vyloučení s explicitním prahem u ≤ 389 (376) a hrubou silou. |
| Věta A pro periodu h ≥ 2 a libovolná okna; A1 (efektivní K1 z T0012 pro C < ε/log₂α bez meze na písmena) | Luca a Brox počítají jen běhy jednoho písmene (h = 1); Weaver (T0012) potřebuje h·a_max ≤ u^{1−ε} | Nenalezeno. |
| Lemma M | Belaga 2003: X_min ≤ d/(2^{k/x} − 3) (ostřejší) | Nic, je třeba citovat Belagu (O2). |
| Věta H (jedinečnost faktorů délky ≥ H* + ε + log₂(dx/(3Λ))) | Terras 1976 / Everett 1977 (lemma T), Belaga 2003 (minimum) | Spojení s rozkmitem procházky a složitostí slova nenalezeno. |
| Důsledek A (p_w(n) ≤ cn + C, c < 2,7095) | — | Nenalezeno. |
| Důsledek B (φ(C), \|X\|, \|Y\| ≤ 268) | Knight 2026 (C samo, Discrete Math.); **Luca 2005 pokrývá kvalitativně (konečnost) ta φ(C), jejichž U-slovo má málo běhů písmene 1**, např. když se v T-paritě nikde neobjeví „11“ | Úplné vyloučení pro všechna k; pro φ(C) s mnoha běhy jedniček nenalezeno. |

Nenalezeno ≠ nové. Projekt stgoa nadále číst nesmím (zákaz z dřívějška trvá).

## 4. Test 3x+d (zopakováno)
Věta A platila na všech 8 386 skutečných cyklech U_d obou znamének d (|d| ≤ 1001) i na Böhmových–Sontacchiho
cyklech. d vstupuje jen přes log₂|d| a Λ-odhad. Věta H platila pro všechny kladné cykly s d > 0.
d = 1 se používá jen jako „|d| malé“.

## 5. Reprodukce
```
gcc -O2 -o cycles18 cycles18.c
./cycles18 101 20000 > cyc101.txt; ./cycles18 1001 20000 > cyc1001.txt     # 0,6 s; 12 s
python3 redA18.py cyc101.txt 100 > redA_101.out                            # 1 s
python3 redA18.py cyc1001.txt 50 > redA_1001.out                           # 22 s
python3 bs18.py 1500 18 > bs1500.txt && python3 redA18.py bs1500.txt 30 > redA_bs.out
python3 tworuns18.py 400 wide > tworuns_wide.out; python3 tworuns18.py 400 narrow > tworuns_narrow.out   # 15 s; 1 s
python3 thr18.py                                                            # < 1 s
```
