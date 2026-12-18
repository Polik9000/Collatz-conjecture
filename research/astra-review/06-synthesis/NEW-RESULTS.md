# Vlastní výzkum v syntéze

[Zpráva](REPORT.md) · [Kontrola E1–E5](E-CHECK.md) · [Nezávislá oponentura k zadání](prompts/00-review.md)

Jde o návrhy vět s důkazy. Žádná z položek označených H, R, M, P, S, K níže dosud nemá nový nezávislý posudek ani formální verifikaci. Písmena v tomto adresáři nejsou čísla fází. „Nový“ znamená přírůstek vůči porovnaným verzím projektu. Otázku priority v literatuře hodnotím samostatně v [REPORT.md](REPORT.md).

## Co se podařilo posunout

| Text | Výsledek oproti vstupům | Rozhodující předpoklad a hranice |
|---|---|---|
| [H1](HEIGHTS.md) | Klasifikace pomocí dolní a horní limity. Je-li dolní podíl lichých podle výšky nad $c=\log_3 2$, počet pod $e^t$ roste buď lineárně v $t$, nebo zdola alespoň exponenciálně i v posunutých oknech. | Jedna pevná neopakující se dráha. Není třeba existence limity podílu. Dotyk $c$ může druhou část zneúčinnit. |
| [H2](HEIGHTS.md) | Pro každý přípustný kladný mocninný exponent existuje společný zákon na všech pevných modulech vyhovující lineárním bilancím následníků. | Skutečný protipříklad k dostatečnosti těchto rovnic. Není to konstrukce kladné celočíselné dráhy. |
| [H3](HEIGHTS.md) | Na nelineární větvi $\limsup t[P(\beta)-p(t)]\ge3P'(\beta)/2$. Pohyblivá exponenciální váha využívá logaritmickou úsporu v počtu stavů. | Přímo dokázaná verze pro interval od nuly, širší odhad počtu stavů byl znám. Pevný odstup neplyne. |
| [R1–R4](ROTATIONS.md) | Krátce periodické úseky snesou i volné úseky s mnoha nulami. Počet odlišných exponentů roste rychleji než $\log_2(N/B)$ při $N/B\to\infty$. U cyklu s $u$ lichými vstupy má nejvýše $u^{o(1)}$ rotací cenu do $C\log u$ pro každou pevnou konstantu. | Věta o podprostorech v pevné dimenzi, pro aplikaci v minimu cyklu i polynomiální odhad. R3 má blízkou předlohu. Jednotlivé dlouhé posuny zůstávají. |
| [M1](MEETINGS.md) | Při prvním synchronním setkání v čase $t$ a nejvýše $(1-\epsilon)\log_{\log_2 3}t$ neshodách je celá harmonická váha nejvýše $\exp(-c_\epsilon t^\epsilon)$. | Elementární, bez přijetí hypotézy o úniku či hustotách. Nezasahuje lineární počet neshod. |
| [M2–M4](MEETINGS.md) | Pro vážené dvojice před setkáním dostáváme společný empirický zákon exponentů, včetně odchylek na prefixech. Při globálních vstupech se k limitě času $u$ připojí souřadnice $2u/3$ a $4u/3$ pro počet a velikost změn. | M4 umožňuje u pevného cíle nahradit maximální hodiny omezeností vrstev a jedním porovnáním dvou řezů spolu s Taovou oscilací. Globálně ještě 5.29 a D–B3. Pravděpodobnostní čtení vyžaduje kladnou limitní hmotnost. |
| [P1](PRIMES.md) | Na obou koncích vln se faktor $(s+1)^2$ z E5 snižuje na $(s+1)\ln(s+2)$. Přípustný je malý pevný násobek $\sqrt{\ln N/\ln\ln N}$. | Jeden společný seznam, omezení velikosti prvočísel, Yuova věta. Výsledek dává horní mez, požadovaná opačná dynamická nerovnost chybí. |
| [S1–S2](SURVIVAL.md) | Při $X=2^L$ vydrží bez zásahu z libovolné hloubky nejméně $2^{L-3(J+1)}/384$ vybraných startů až do $J\le(1-\beta)L/3+\tfrac12\log_2 L-O(1)$ v přesném smyslu (S). | S1 navazuje na ověřená lemmata E1. Další lineární zlepšení S2 vyžaduje externí (R). Start se mění s oknem. |
| [K1](E-CHECK.md) | Pro aritmetiku 117 i 122 stačí rekurze se třemi počátečními výškami. Počet výchozích hodnot klesá z pěti na tři. | Jde o zjednodušení důkazu. Není doložen kratší čas jádra ani pokles počtu tabulkových vstupů. |

## Jak testy rozhodují

- Změna převážení v H2 poruší přesné součty. Správná verze projde 19 800 rovnicemi včetně smíšených modulů. Obecnou překážku dokazuje konstrukce, ne velikost testu.
- Pro R1 bylo ověřeno 12 384 rozkladů s nenulovými prefixy, z toho 140 s čistě nulovou volnou částí. Test neověřuje asymptotickou větu o podprostorech.
- U cíle 5 je 32 976 uspořádaných párů v přesně vymezených ořezech do hloubky 5 a exponentu 8. Váhy prvního setkání souhlasí s rozdílem kumulativních čtverců. Při řezu na liché zdroje pod 4096 vidíme u 1 924 návštěvníků oba směry rozdílu mezi řezy M4. Nelze jeden směr prostě zahodit. Konstanty z nezávislých binárních tříd jsou kontrolami normalizace, nikoli odhadem limit z těchto malých stromů.
- U P1 bylo otestováno 31 627 návratů v relativních skupinách. U S1 prošlo 81 prvních překročení a 151 blízkých návratů do ternární třídy. Výpočet slov s bariérou do 256 je proti přímému výčtu porovnán do 13. H3 má 37 376 konečných kontrol rozdělení zdrojů.
- V [cyklovém výpočtu](cycles.py) je kontrola 117 po vynechání bodu 2141 záporná. Stejná aritmetika necertifikuje 123 s mřížkou 122 ani 136 s T. To odmítá extrapolaci metody. O existenci cyklů těchto velikostí test nerozhoduje.

## Reprodukce

Z adresáře tohoto dokumentu, Python 3.10 nebo novější, standardní knihovna, zapnutá tvrzení.

```sh
set -eu
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
python3 -B checks.py > "$tmp/checks"
diff -u checks.txt "$tmp/checks"
python3 -B cycles.py > "$tmp/cycles"
diff -u cycles.txt "$tmp/cycles"
```

[checks.py](checks.py) · [checks.txt](checks.txt) · [cycles.py](cycles.py) · [cycles.txt](cycles.txt) · [grids.json](grids.json) · [replay.txt](replay.txt)

Krátká reprodukce kontroluje uložené protokoly a přesnou aritmetiku. Pro nové vyhledání všech 22 mezí pro 122 v úplném klonu použijte níže uvedený postup s Git, Bash, C++17 a GMP. Stažení nemění pracovní větev. Dlouhou část není potřeba opakovat při každé úpravě textu.

```sh
git fetch origin refs/pull/56/head refs/pull/57/head
git cat-file -e '14e1d9ef31a07bca58053071023b9fa5926fb99a^{commit}'
git cat-file -e '95ce15c3412a0d4ea2d479e3e66aba1f0beb6784^{commit}'
bash replay.sh
```

Při posunu hlav PR musí být v klonu stále dostupné uvedené objekty. [Obal](replay.sh) používá zmrazené původní zdroje B a E. [Rozsah této kontroly](E-CHECK.md) rozlišuje převzaté vyhledávání a vlastní kontrolu výpočtu.
