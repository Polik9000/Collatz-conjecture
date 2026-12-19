# Lean · Jaké výroky byly ověřeny

[Inputs.lean](Inputs.lean) používá definice ze [zmrazeného zdroje](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/tree/a7275d5a73814d3d9a400c6fe6577de9542b03a3), [Window.lean](Window.lean) pouze mathlib. Přesné typy, výstup kontrol axiomů a výsledky opětovné kontroly jádrem jsou v [lean-evidence.txt](lean-evidence.txt). Kód pro opakování je v [check_lean.py](check_lean.py).

**Rozhraní důkazu.** Věta `Round2Inputs.fixed_target` pro každé liché $z$ bez kladného návratu uzavírá oba požadavky zadání s limitou nula. Používá původní analytické důkazy. Jeden z nich sám používá zákon hodin podle zdroje. Proto ani úspěšný překlad celé této věty neosvědčuje, že se lze bez uvedeného zákona obejít. Pro tuto nezávislost je rozhodující samostatný důkaz v [přenosu](PRENOS.md) a [hladinách](HLADINY.md). Jeho analytický vstup (3) i vybrané kroky důkazu jsou formálně zkontrolovány. Důkaz jako celek, zejména (6), (9), (14), (18), odhad v (19), M2, M3 a průchod z (J0) do JF, zůstává k matematické oponentuře v textu.

## 1. Vazba na skutečné definice

Základní adresáře v tomto oddílu jsou [zdroje obálky](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/tree/a7275d5a73814d3d9a400c6fe6577de9542b03a3/formal-stationary-envelope/source) a [zdroje energie](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/tree/a7275d5a73814d3d9a400c6fe6577de9542b03a3/formal-cylinder-energy/source). U přejatých výsledků rozlišuji kontrolu typu příkazem `#check` od vlastní odvozené věty. Výpis `#print axioms` se týká přímých i nepřímých závislostí daného výsledku.

| Pojem | Zdroj a přesný přepočet |
|---|---|
| $T$, $U$ | `OptimalCylinderPacking.lean` má `step`, `iterate` a `oddCount`. Počítají se odchody v časech $0,\ldots,A-1$. V `Erdos1135/Tao/Syracuse/Defs.lean` je `syracuse` zkratkou `Terras.oddOnly`. V `exact_step` se z dělitelnosti dvěma sousedními mocninami odvodí skutečný exponent ve `Nat.factorization`. Pro lichý cíl a lichý zdroj kontrolujeme také `shortcut_firstHit_odd_depth_iff_syrFirstHit` a `syrFirstHit_coefficient` v `SyracuseFirstHitGeometry.lean`. |
| $W$ a první návštěva | `FirstHitWordWeights.lean` užívá převrácený součin korekcí, při zásahu čas `Nat.find`, při neúspěchu nulu. Jeden lichý člen je $1/(1+1/(3x))$, sudý člen je 1. V `ActualFirstHitReconstruction.lean` má `firstHitPartialTerm_eq_weight` koeficient $z\,w_z(q)/q$ při lichém zdroji a nejvýše $K$ lichých odchodech. `first_cut` po dělení $z>0$ rozvine celý $H^*(K)$ včetně času nula. |
| $B$, $D_z$, $\delta$ | `LogarithmicCumulative.lean` sčítá $q=i+1$ pro $0\le i<\lfloor\exp(t)\rfloor$. `ActualClockAdapter.lean` nuluje sudé členy. `GreenKernelScalars.delta` je $\ln(4/3)/2$. `height_cut` dosazuje $t=2K\delta$ a dokazuje horní mez $\lfloor(4/3)^K\rfloor$ včetně. `ActualUnconditionalGreen.lean` volí `actualFirstHitDensity` jako dvojnásobek lichého logaritmického průměru. `height_slope` proto má limitu $\delta D_z$. |
| Plná ternární hustota | `CanonicalCylinderAbel.lean` definuje `canonicalRho` násobkem $3^k$ míry válce. V `CanonicalSyracLawBridge.lean` je `canonical_cylinder_real_eq_syracPMF`. `Section7SourceLaw.lean` identifikuje zákon přes seznamy kladných exponentů. Rovnost (1) s váhami skutečných drah dokládá [normalizace](NORMALIZACE.md) prohozením směru čtení slova. |
| Hloubky a cyklus | `h` je `canonicalRho` dělená $z$, `H` sčítá `Finset.range (K+1)`. `finite_cut` dává $H=H^*$ už při zákazu návratu do $K$ včetně. `ActualGreenSeries.lean` definuje `greenCycleFactor` z nejmenší periody v čase $T$. `ActualGreenDensityLimit.lean` má hodnotu $\delta G_z zD_z$. `return_one` ověřuje periodu 2 v $T$, jeden lichý odchod a faktor 4. `five_no_return` a `parents_no_return` dokazují beznávratovost 5, 13 a 53 v $U$. |
| Globální maska | `energy_mask` je definiční rovnost s `maskedCylinderHeadEnergy` v `MaskedCylinderNoSmallAncestorEnergy.lean`. Má ostrý řez $z<3^K$ a časový zákaz $1\le j\le K$. Pomocné věty pro konečné množiny dovolují i $z=3^K$. `NoSmallAncestorAtom.lean` vylučuje **každý** kladný start do $M$ včetně sudých a času nula. Pro lichý cíl stačí vyloučit liché části všech takových startů. |

## 2. Analytické věty a použití hypotéz

* **Marginální míchání.** `full_mean_mixing` specializuje `Erdos1135.Tao.taoProp114FineScaleMixing` z `Erdos1135/Tao/Fourier/Prop114CanonicalAssembly.lean` na $A=3$. Přesnou projekci součtu ve vlákně dává `Section6/UniformLift.lean`. Výsledek je průměr $3^{-n}\sum_y|\rho_n(y)-\rho_m(y)|$ pro všechna $1\le m\le n$, s jedinou konstantou před $m^{-3}$. Není zde výběr jednotek ani předpoklad o prvním zásahu.
* **Pevný součet.** `joint_fine` bere $Q=2$ v `Erdos1135/ND/Fourier/FixedTotalRawPolynomial.lean`. `FixedSplitTailDFT.lean` dovoluje při prázdné hlavě přejít na `taoGatedSubmass`. `geom2PNatListPMF` dává slovům délky $n$ váhy $2^{-S_n}$, `taoTupleWeight` sčítá všechna písmena. `taoSection7OffsetZMod` v `Section7Character.lean` bere součty prefixů délky $i+1$ u členů s koeficientem $3^i$. `joint_mean_mixing` dává [vstup (J0)](JF.md) se společnými $C,N$ pro všechna $n\ge N$, $L\ge0$, $m\le n$, $9n\le10m$. Ve druhém členu je $3^m$ krát součet **stejného** vektoru `jointMass n L` ve vlákně modulo $3^m$. To zachovává $S_n=L$ a nikde nedělí jeho pravděpodobností.
* **Dvě směrnice původní cestou.** `ActualUnconditionalCanonicalTrace.lean` v důkazu `actual_unconditional_canonical_identification` přímo předává `actual_firstHitOddDepth_exception_mean_zero`. První člen konjunkce má limitu $\delta z D_z$. V `first_slope` dělíme $z$, v `depth_slope` použijeme `finite_cut` a v `gap` odečteme od `height_slope`. Zde se nepotřebuje zákon na jednotlivé hloubce. Kontrola typu zahrnuje i původní výsledky pro přirozené hustoty ze souboru `NaturalScalarPrefix.lean`.
* **Dolní a horní mez.** `actual_basin_polynomial_lower_density` v `ActualBasinPolynomialFloor.lean` má dolní mez $3/(128K_{\rm seed}z)$ pro $z>0$, $3\nmid z$. `CanonicalTracePolynomialFloor.lean` odvozuje $b/z$ pro váženou hustotu s jedním $b>0$. V `GammaFreeFirstHitCoefficient.lean` má samotná `exactFirstHitCoefficient_le_density` tuto hypotézu výslovně. `exists_uniform_odd_masked_cylinder_bound` ji již dokazuje a užívá zákaz návratu. `masked_bound` dělí $z$ a dává $h_k(z)\le C D_z$ pro $k>0$. `fixed_target` přidává člen nula a `target_five` je úplná specializace na 5.
* **Odříznutí malých předků.** `exists_uniform_basin_boundary_function` spolu s rozpočtem `finite_odd_cylinderHead_mass_bound` a horní mezí pro masku vstupuje do `exists_uniform_noSmallAncestor_masked_energy_bound` a `exists_uniform_maskedEnergy_decomposition`. Zůstává člen na drahách malých startů. Původní rozklad sám nelokalizuje bod prvního synchronního setkání v (25).
* **Značené průměry a (V).** `periodic_marked_firstHit_mean` má nezápornou omezenou periodickou značku s podporou na lichých jednotkách a periodu $M>0$. Limitou je $2\delta z D_z$ krát průměr značky na všech $M$ třídách. V `normalized_abs_mean` dělíme výrok `canonicalRho_mean_abs_native_trace` kladným $z$ a pomocí `odd_shortcut_periodic_syracuse_periodic` vyloučíme periodu v $T$. Součet je tentokrát přes $0\le k<K$. Kontroluje se i typ a axiomy `exists_uniform_canonicalRho_unit_floor`. Původní (V) je průměr absolutních odchylek. Kritický přechod k limitě jednotlivých hladin v novém důkazu probíhá přes (18) a (19).

## 3. Co z přímého důkazu kontroluje Window.lean

| Věta ve jmenném prostoru `Round2Window` | Přesný dosah |
|---|---|
| `single_visit` | Dvě návštěvy téhož bodu do času $t$ za konečné masky mají stejný čas. Platí pro libovolnou mapu. |
| `window_step` | (16) při nezáporných vahách, $S>0$, $10S\le t$ a přenesené horní mezi `push`. Konce intervalů jsou porovnány po odstranění jmenovatelů 2 a 50. |
| `telescope` | Konečný součet nerovností typu (16) má cenu prvního členu a součtu chyb, pokud poslední odečtený člen je nezáporný. Sčítatelnost konkrétních chyb se dokazuje v textu. |
| `scaled_error`, `layer_limit` | Pro $d=\lfloor t/10000\rfloor$ se z konvergence $H(n)/n$ a vymizení průměru rozdílů $h_t-h_i$ přes $t-2d<i\le t-d$ odvodí bodová limita. Hypotéza `close` obsahuje právě tento průměr, který dokazuje (19). |

Tyto výsledky jsou oddělené od původní analytické cesty i seznamem importů. Žádná vstupní hypotéza `push` ani `close` se nevydává za formálně ověřený odhad pro Collatzovu mapu.

## 4. Opakování kontroly

Použité verze jsou následující.

| Součást | Verze nebo SHA‑256 |
|---|---|
| Zdroj | [a7275d5a73814d3d9a400c6fe6577de9542b03a3](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/tree/a7275d5a73814d3d9a400c6fe6577de9542b03a3) |
| Lean | [v4.30.0-rc2](https://github.com/leanprover/lean4/releases/tag/v4.30.0-rc2), commit `3dc1a088b6d2d8eafe25a7cd7ec7b58d731bd7cc`, Linux x86_64 |
| Archiv `lean-4.30.0-rc2-linux.tar.zst` | `5b51625f154f0a13b37bd892f1d95f79e9fd5b9f0d095b4126215ee2bc8dbe86` |
| mathlib | [5450b53e5ddc75d46418fabb605edbf36bd0beb6](https://github.com/leanprover-community/mathlib4/tree/5450b53e5ddc75d46418fabb605edbf36bd0beb6) |
| `mathlib4/lake-manifest.json` | `71f9e393a23807b33a5369e8f45888debe0cb79e872188b8dfbe308175e6d90c` |
| `formal-stationary-envelope/source-manifest.json` | `c3a623f8f06ec66824099ca3b4e40e5448533c0dfb0ce389cee70e52879dc28c` |
| `formal-cylinder-energy/bundle-manifest.json` | `a8a9a4d0689840080a415dddb3d3e2d8e2e9a51c690b09791eae4cd492a74d0b` |

Příklad pro čisté prostředí s Git, elan a Pythonem od verze 3.10, spuštěný z kořene tohoto projektu. Příprava mathlib a sestavení potřebují několik GB disku. Počet souběžných procesů lze podle paměti snížit volbou `--jobs 1`.

```bash
work=$(mktemp -d)
git init "$work/upstream"
git -C "$work/upstream" fetch --no-tags --depth=1 \
  https://github.com/x1xhlol/collatz-two-coordinate-obstruction.git \
  a7275d5a73814d3d9a400c6fe6577de9542b03a3
git -C "$work/upstream" checkout --detach FETCH_HEAD
git init "$work/mathlib4"
git -C "$work/mathlib4" remote add origin https://github.com/leanprover-community/mathlib4.git
git -C "$work/mathlib4" fetch --no-tags --depth=1 origin \
  5450b53e5ddc75d46418fabb605edbf36bd0beb6
git -C "$work/mathlib4" checkout --detach FETCH_HEAD
elan toolchain install leanprover/lean4:v4.30.0-rc2
(cd "$work/mathlib4" && lake exe cache get)
lean_bin=$(cd "$work/mathlib4" && dirname "$(elan which lean)")
python3 research/round2-inputs/check_lean.py \
  --upstream "$work/upstream" --mathlib "$work/mathlib4" \
  --lean-bin "$lean_bin" --out "$work/out" --jobs 3
diff -u research/round2-inputs/lean-evidence.txt "$work/out/checks/lean-evidence.txt"
```

Skript nic nestahuje. `--inspect` kontroluje verze, manifesty, zdroje, referenční záznamy a množinu závislostí bez překladu. `--resume` dovoluje pokračovat ve vlastním výstupním adresáři po přerušení. Každý již existující objekt z požadované množiny musí mít správný SHA‑256. Změněný objekt způsobí chybu. Skript vždy znovu překládá oba soubory tohoto projektu.

**Rozsah sestavení.** Referenční záznamy jsou součástí [původního projektu](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/tree/a7275d5a73814d3d9a400c6fe6577de9542b03a3). Jejich SHA‑256 jsou přímo ve skriptu. U obálky se kontroluje i nulový návratový kód všech 3 242 referenčních příkazů. Stav `PASS` u obálky, energie, hustot a periodického sčítání je údaj autorů. Pro orientaci slouží [mapa vět o hustotách](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/basin-lean-claims.md) a [mapa vět o obálce](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/envelope-lean-claims.md).

Místní postup bere sjednocení všech rekurzivních importů šesti modulů z `Inputs.lean`. Skládá je do jedné cesty `LEAN_PATH` a na každý modul volá `lean -j1 -DwarningAsError=true` s kořenem zdrojů příslušného balíku. Ověřuje jednotlivé zdrojové soubory i výsledné soubory `.olean` podle zaznamenaných otisků. Souhrnný SHA‑256 v protokolu patří seznamu dvojic „otisk objektu, jméno modulu“ se dvěma mezerami, po řádcích podle jména včetně posledního LF.

Pro zdejší sestavení jsem získal zdroje z archivů GitHubu pro právě uvedené revize a osm závislostí mathlib podle manifestu. Pro mathlib a její závislosti jsem použil předem přeložené soubory z cache mathlib pro potřebné importy (3 574 položek). Při práci s archivem bez `.git` skript kontroluje otisk manifestu mathlib, při použití checkoutu navíc jeho HEAD. Překladač, jeho knihovny, cache mathlib a původ stažených archivů zůstávají součástí důvěryhodného základu. Jednotlivé příkazy překladu běžely podle dostupnosti importů až v sedmi procesech s pokračováním z místních mezivýsledků. Dodaný skript umožňuje stejnou kontrolu od prázdného adresáře.

## 5. Výsledek vlastního běhu

* Všechny položky obou zdrojových manifestů prošly kontrolou otisků. Ze zdrojů bylo nově přeloženo 1 614 modulů obálky a osm modulů energie. **Všech 1 622 výsledných objektů** se shodovalo s hodnotami SHA‑256 v původních záznamech. Otisk seřazeného seznamu je `9d2400164a25492b98ec1d062da4872b74d9a0e14a9c933d1ee04a7cbcfcacbd`.
* Překlad obou vlastních souborů proběhl s varováními jako chybami. Prošlo 42 kontrol typů v `Inputs.lean`. Všech 26 výpisů axiomů v tomto souboru a pět ve `Window.lean` obsahovalo pouze podmnožiny `propext`, `Classical.choice` a `Quot.sound`. Nebyla použita žádná nedokázaná deklarace typu `sorryAx`.
* Samostatný `leanchecker --verbose` dokončil kontrolu **17 modulů**. Šlo o oba vlastní moduly, šest přímých importů `Inputs.lean` a devět dalších důležitých zdrojů včetně T14, (J0), identifikace zákona, hodin podle zdroje, přirozených hustot a mezí. Jejich seznam je na konci [protokolu](lean-evidence.txt). U ostatních přeložených modulů jsme využili kontrolu při sestavení a shodu objektů s referencí. Úplná samostatná kontrola všech balíků jádrem se v tomto běhu neopakovala.

Z těchto výsledků lze přímo doložit existenci formálního důkazu `fixed_target` v daných definicích i existenci obou analytických vstupů. Způsob, jakým se v novém textu závěr získává s menším množstvím vstupů, je třeba hodnotit samostatně.
