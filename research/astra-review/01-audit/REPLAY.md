# Reprodukce a hranice kontrol

[Hlavní audit](REPORT.md) · [Katalog](CATALOG.md) · [Zesílená věta](LAG.md)

Příkazy se spouštějí v kořeni větve s auditem. Výzkumné podklady jsou ze stromu `3a95b0bc17deb45e6588c5090c756ea249f16805`. Použil jsem Python 3.12.16 bez optimalizace, pouze standardní knihovnu, pro jednu kontrolu g++ se standardem C++17. Nespouštět s `-O`, `PYTHONOPTIMIZE` ani `-DNDEBUG`. Příkazy níže používají dočasný adresář. Výstupy v historických souborech zůstávají nedotčeny.

## Vlastní kontroly

```bash
set -euo pipefail
A=research/astra-review/01-audit
D=$(mktemp -d)
python3 "$A/check.py" > "$D/checks"
g++ -std=c++17 -O3 "$A/records.cpp" -o "$D/records"
"$D/records" >> "$D/checks"
diff -u "$A/checks.txt" "$D/checks"
python3 "$A/rises.py" > "$D/rises"
tail -n +2 "$D/rises" | diff -u "$A/witnesses.txt" -
```

- [check.py](check.py) počítá přímo po krocích do 1. Pojistka 2000 vyvolá chybu. U všech 999999 zdrojů kontroluje po každém kroku až po první pokles shodu nerovností. U všech paradoxů porovnává trojice začátek, délka, počet lichých se třemi soubory. Kontroluje četnost běhů kombinatoricky, všech 842 řezů z 5.3, příklady k 5.38–39 a [dvě nové meze](LAG.md). Funkce recover používá historický model v dočasné kopii, pouze čte kernelové časy z measurements.json. Jde o kontrolu konzistence, nikoli nové měření.
- [records.cpp](records.cpp) ukládá množinu všech stavů navštívených dřívějšími členy P. Začne u 1. Pro další p sleduje U(p) do prvního průniku. Počítá dokončené přechody přes vrchol a přidá jedničku, pokud poslední hrana byla uvnitř stoupání. Tím přesně získá nejmenší štítek okna, protože štítky po cestě neklesají. Teprve pak doplní všechny nové stavy. Indukcí množina zahrnuje i všechny další následníky. Přetečení a příliš dlouhá cesta selžou. Výstup udává p, nový rekord a první společný stav, nikoli délku příchozí cesty. Neověřuje tabulku všech omezených hloubek. Výstup obou programů je v [checks.txt](checks.txt).
- [rises.py](rises.py) řeší dvě rozhodovací úlohy pro každý bod, průchod B a porušení B−1. Používá okno odvozené v [reportu](REPORT.md), ale přímo rekonstruuje kandidáta a jeho skutečnou dráhu. Neimportuje generátor ani původní ověřovač. Výsledek porovnává s hrubou silou pro N od 3 do 16. [witnesses.txt](witnesses.txt) obsahuje celá svědectví. Jeden bod lze zopakovat argumentem např. `2141`. Náročnější je paměť tabulky, jednotlivé body lze spouštět postupně.

## Původní programy

```bash
base=3a95b0bc17deb45e6588c5090c756ea249f16805
mkdir "$D/main"
git archive "$base" | tar -xf - -C "$D/main"
(
  cd "$D/main"
  export PYTHONPATH=src
  python3 -m unittest discover -s tests -v
  for i in {10..46}; do python3 "results/phase5.$i/verify.py"; done
  results/phase5.47/reproduce.sh
  python3 -m collatz_research.parity_words --max-length 80 --method pruned --out-dir "$D/r2"
  python3 -m collatz_research.run_bounds --max-runs 7 --out-dir "$D/r3"
  python3 -m collatz_research.run_realizers --out-dir "$D/r4"
  cmp results/phase2/parity_word_pruned_J80.csv "$D/r2/parity_word_pruned_J80.csv"
  for i in 3 4; do
    diff -qr -x README.md -x manifest.json "results/phase$i" "$D/r$i"
  done
)
arch=806e30c632e6283e87bf56cddca094ec0d7278b2
git fetch origin "$arch"
mkdir "$D/archive"
git archive "$arch" | tar -xf - -C "$D/archive"
(
  cd "$D/archive"
  export PYTHONPATH=src
  for i in {6..9}; do python3 "results/phase5.$i/verify.py"; done
)
```

| Co jsem spustil | Výsledek a rozsah |
|---|---|
| Unit testy | 141 prošlo, 33,12 s. Jediná verze Pythonu. |
| 5.6–9 ze samostatné revize | 4/4 prošly. Např. 5.8 dalo při 128 blocích nejméně 118 odchylek v testu 8192 zdrojů. |
| 5.10–46 | 37/37 prošlo s výchozími argumenty včetně kompletní 5.46. U 5.39 výchozí limit milion, 5.42 a 5.43 bez volby --all. Velké body jsou místo toho zahrnuty v nezávislé kontrole. |
| 5.47 | Přímý verify.py bez rozbalení selže na logs/smj46_sort_10000_b.log. [Dokumentovaný postup](../../../results/phase5.47/reproduce.sh) nad úplným čistým archivem prošel, 101 záznamů, 31 generovaných souborů, model shodný. První pokus jen s kopií adresářů 5.45–47 neměl všechny závislosti generátoru. |
| 2 | 316394405 uzlů, 393,411 s. CSV shodné po bajtech, JSON se liší jen časem. |
| 3 | COMPLETE, 2442294660 vykázaných kroků skenu, 1539 přeživších buněk pro K=7. Všechny výsledky shodné kromě metadat manifestu. |
| 4 | Všech pět experimentálních souborů shodných, včetně E2 s numerickým řazením. Manifest se liší. |

Spuštění téhož programu může zopakovat tutéž chybu. U fáze 3 jsem nezávisle potvrdil 38 výskytů a jejich hodnoty v malém soupisu. Vyloučení všech dalších kandidátů mimo soupis závisí na matematické mezi a na původním skenu. U 5.47 se reprodukuje zpracování uložených logů. Závěr o rychlosti vyžaduje měření celého konkurenčního ověřovače.

## Audit Lean a původu dat

- [Běh 49217939882](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49217939882) měl úspěšné fáze sestavení, [úloha 152334936616](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49217939882/job/152334936616) selhala na chybějícím MCycles.olean. Čistá sestava navazovala na první fázi předchozího pokusu, nikoli na dřívější úspěšnou sestavu projektu. Takto je třeba chápat slovo „čistá“ v [5.44 §3](../../../docs/phase5.44-report.md).
- V [následném auditu 152379231097](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49485262190/job/152379231097) jsem četl přímo log. Checkout byl `35d1fe30a92b3cc29c19496b86e523edb31220db`, závislost `4c5dfafd793e408578ef41d1608aee876587e40d`. Pro grid3_114_ok, data114_ok, no_114_cycle_of_floor_eff, no_114_cycle_2_71_eff a no_114_cycle_barina_only výstup uvádí pouze propext, Classical.choice a Quot.sound. Hypotéza funkce se v seznamu axiomů neobjevuje.
- Kontrola zdrojů mezi tímto během a výchozím commitem neukázala žádnou změnu v příkazu níže. Změny pod lean/ se týkají dev, README a NOTICE. Hledání výrazů jako sorry, native_decide, axiom, unsafe, skipKernelTC a addDecl v 6664 souborech lean/MCycles/*.lean včetně podsložek nic nevrátilo. To samo o sobě nedokazuje korektnost.
- Porovnal jsem připnutý Marshallův zdroj s místními kopiemi. Po úvodním komentáři a nahrazení kořenového importu čtyřmi moduly je obsah NoRhin stejný. Od definice EffMeasure100 přes konec důkazu effMeasure100 je místní blok obsažen v Gelfond/Main.lean. Cyklus importů ve zdroji vede z Collatz.lean přes Gelfond.Main a NoRhin zpět na Collatz. Jde o problém sestavení upstreamu.
- Nový úplný běh Lean jsem neprovedl. Lokálně nebyly lean ani lake. Původní sestava podle 5.44 spotřebovala 75,6 CPU hodiny. Nekontroloval jsem samostatně korektnost jádra Lean, všech závislostí, všech 14785 tvarů, generátorů po souboru ani Bařinovu distribuovanou verifikaci. Nepouštěl jsem nový nákladný workflow. Návod je v [lean/README.md](../../../lean/README.md), cílem musí být **MCycles114**.

```bash
git diff --exit-code 35d1fe30a92b3cc29c19496b86e523edb31220db "$base" -- \
  lean/MCycles lean/MCycles.lean lean/MCycles114.lean lean/lakefile.toml \
  lean/lake-manifest.json lean/lean-toolchain
```

## Historie a výběr

Základem je 238 commitů dosažitelných z main, z nich 191 bez merge a 47 záznamů na linii prvních rodičů včetně počátečního. Prošel jsem historii předmětů commitů, pořadí integrací, popisy relevantních PR a vybrané opravy. Katalog pokrývá hlavní otázky všech nalezených fází. Samostatně jsem načetl uzavřené #8 s dalšími sedmi commity proti main. #9–11 se sloučily do jeho větve. #13 se dostalo přes #12. Zkontroloval jsem též status a záměr #48. Nemám důkaz existence samostatné 5.2. Nečetl jsem výsledky souběžných auditů, jiné pracovní větve, každou diskusi či každý historický diff. Kontrola příloh a článků byla výběrová. Podrobná ruční kontrola se zaměřila na argumenty výslovně rozebrané v reportu a LAG.md. Katalog není osvědčením každé dílčí nerovnosti.
