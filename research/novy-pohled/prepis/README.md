# Collatz jako program: pokus o automatický důkaz ukončení

Složka obsahuje vlastní pokus zopakovat a rozšířit přístup z článku
E. Yolcu, S. Aaronson, M. Heule: *An automated approach to the Collatz conjecture*
(CADE 2021, J. Automated Reasoning 2023, arXiv 2105.14697).
Vše bylo spočítáno na obyčejném počítači se 4 jádry, bez externích nástrojů typu AProVE nebo matchbox
(ty nebyly dostupné). Prover jsme si napsali sami v Pythonu (z3 pro převod na výrokovou logiku, CaDiCaL přes pysat jako SAT řešič).

## 1. O co jde, jednoduše

Collatzova hypotéza říká, že posloupnost T(n) = n/2 pro sudé n a T(n) = (3n+1)/2 pro liché n
vždy dojde do 1. Jinými slovy: „program“, který opakovaně počítá T, se pro každý vstup zastaví.

Informatici umí dokazovat, že se program zastaví, tak, že najdou **míru**: číslo přiřazené každému stavu,
které při každém kroku klesne a nemůže klesat donekonečna (přirozená čísla nejdou klesat do nekonečna).
Yolcu, Aaronson a Heule přepsali Collatzovu funkci jako **přepisovací systém na řetězcích**
a míru hledají automaticky počítačem.

**Jak vypadá řetězec.** Číslo zapíšeme jako slovo z písmen:

* `/` znamená počáteční jedničku (hodnota 1),
* `f` a `t` jsou dvojkové číslice 0 a 1 (x se změní na 2x, resp. 2x+1),
* `0`, `1`, `2` jsou trojkové číslice (x se změní na 3x, 3x+1, 3x+2),
* `.` označuje konec.

Například 5 = 101 ve dvojkové soustavě je `/ft.`. Pravidla systému (celkem 11):

* dynamická: `f.` → `.` (sudé číslo vydělíme dvěma) a `t.` → `2.` (z 2x+1 uděláme 3x+2 = (3n+1)/2),
* pomocná (hodnotu nemění, jen „přesouvají“ dvojkové číslice doprava přes trojkové):
  `f0→0f, f1→0t, f2→1f, t0→1t, t1→2f, t2→2t, /0→/t, /1→/ff, /2→/ft`.

Pokud se každý takový přepis vždy zastaví (systém „terminuje“), platí Collatzova hypotéza, a naopak.

**Jak se hledá míra.** Každému písmenu přiřadíme malou matici s přirozenými čísly (např. 3×3 s prvky 0 až 3).
Slovu pak odpovídá součin matic. Chceme, aby levá strana každého pravidla dávala „větší“ součin než pravá.
Hledání takových matic převedeme na obrovskou úlohu typu „splň všechny podmínky“ (SAT) a pustíme na ni SAT řešič.
Když se podaří pravidla zmenšovat jen některá, ta odstraníme a pokračujeme se zbytkem („rule removal“).
Druhý typ matic jsou **arktické matice**, kde místo + a × počítáme max a +.

Celý systém tímto způsobem dokázat nejde (to by byl důkaz hypotézy). Článek proto dokazuje **oslabené systémy**,
například systém bez jednoho pravidla, nebo tvrzení typu „neklesající trajektorie se nemůže vyhýbat zbytkové třídě r mod 4“.

## 2. Co jsme zopakovali

**Simulace je správná.** Skript `scripts/check_sim.py` a `scripts/check_sim2.py` ověřil pro všechna n < 10 000,
že přepisování (i při náhodném pořadí pravidel) počítá přesně T(n), skončí v řetězci `/.` (číslo 1)
a počet dynamických kroků je přesně počet kroků Collatzovy posloupnosti. Nalezeno 0 neshod. Totéž platí pro 3n-1.

**Prover funguje na jednoduchých příkladech.** Dokáže `ab→ba`, `ab→bba`, `abb→bba`, nedokáže (správně) `a→aa`.
Každý nalezený důkaz navíc znovu kontroluje nezávislý program v čistém Pythonu s přesnými celými čísly.

**Tabulka 1 z článku (systém T bez jednoho pravidla, 3n+1):** dokázali jsme **10 z 11** případů.

| vynechané pravidlo | náš výsledek | čas |
|---|---|---|
| `f.→.` | dokázáno, matice 3×3, prvky 0..2 | 11 s |
| `t.→2.` | dokázáno, 1×1 | 0,2 s |
| `f0→0f` | dokázáno, až 5×5 | 237 s |
| `f1→0t` | dokázáno, 2×2 | 0,8 s |
| `f2→1f` | dokázáno, 2×2 | 0,9 s |
| `t0→1t` | dokázáno, 3×3 | 14 s |
| `t1→2f` | dokázáno, 3×3 | 25 s |
| `t2→2t` | dokázáno kombinací arktických 2×2 a přirozených 3×3 matic | 4 s |
| `/0→/t` | dokázáno, 3×3 | 6 s |
| `/1→/ff` | dokázáno, až 4×4 | 67 s |
| `/2→/ft` | **nedokázáno** (článek: 4×4, 7,5 s) | vzdáno po 372 s |

Náš prover je tedy pomalejší a slabší než ten v článku (ten používá chytřejší kódování čísel do SAT a 8 paralelních řešičů),
ale princip funguje.

**Zbytkové třídy (věty 4.9 a 4.10 článku).** Systém „všechna dynamická pravidla kromě třídy r“ terminuje, právě když
každá nekonečná trajektorie musí někdy navštívit třídu r. Výsledky pro 3n+1 (stejné systémy jako v článku):

* mod 4: třídy 1, 2, 3 dokázány (2 s až 40 s), třídu 0 jsme nedokázali (článek ano).
* mod 8: třídu 6 jsme dokázali (21 s), třídy 2, 3, 4 (článek je dokázal) a třídy 0, 1, 5, 7 jsme nedokázali.
  Třídy 1, 5, 7 jsou v článku otevřené problémy s odměnou 500 dolarů.

## 3. Rozhodující test: 3n+1 proti 3n-1

Funkce (3n-1)/2 má cykly 5 → 7 → 10 → 5 a cyklus délky 17 začínající 17. Celý systém pro 3n-1 proto **neterminuje**.
Pokud metoda „nevidí“ rozdíl mezi +1 a -1, nemůže nikdy dokázat celou hypotézu. Postavili jsme proto stejné systémy
pro 3n-1 (jediná změna: `t.→1.` místo `t.→2.`) a porovnali.

**Systém T bez jednoho pravidla.** Pro 3n-1 jsme u 5 z 11 podsystémů našli konkrétní nekonečný přepis (smyčku)
z čísla 5 o 7 krocích: bez pravidla `f0→0f`, `f2→1f`, `t0→1t`, `t2→2t` a `/1→/ff`. Cyklus 5 → 7 → 10 totiž
tato pravidla vůbec nepotřebuje. Pro 3n+1 jsme všech těchto 5 podsystémů dokázali. Zbylé podsystémy pro 3n-1:
`t.→1.`, `f1→0t`, `t1→2f`, `/0→/t` dokázány, `f.→.` a `/2→/ft` nedokázány.

**Zbytkové třídy, „zkrácená“ verze (všechny třídy přes T).**

| tvrzení | 3n+1 | 3n-1 |
|---|---|---|
| nevyhne se třídě 0 mod 4 | nedokázáno | **nepravda** (cyklus 5, 7, 10 má zbytky 1, 3, 2) |
| nevyhne se třídě 1 mod 4 | dokázáno (19 s) | dokázáno (3 s) |
| nevyhne se třídě 2 mod 4 | dokázáno (12 s) | dokázáno (116 s) |
| nevyhne se třídě 3 mod 4 | dokázáno (4 s) | nedokázáno za 200 s |

**Verze z článku (sudé třídy přes C(n) = 3n+1, liché přes T):** mod 4 dává pro obě znaménka totéž
(1, 2, 3 dokázány, 0 ne). Mod 8, třída 6: pro 3n+1 dokázáno za 21 s, pro 3n-1 jsme za 19 minut důkaz nenašli,
přestože žádný známý cyklus 3n-1 se třídě 6 v této verzi nevyhýbá. To je zajímavý náznak, ale ne důkaz rozdílu,
protože neúspěch hledání nic nedokazuje.

**Co z toho plyne.** Metoda „vidí“ znaménko, ale jen tam, kde pro 3n-1 existuje **skutečný krátký cyklus**.
To je očekávané: když existuje smyčka, žádná míra existovat nemůže, takže prover musí selhat. Všude, kde žádný cyklus
nepřekáží, dopadají obě znaménka podobně. Pro celou hypotézu by metoda musela najednou vyloučit všechny možné cykly
i všechny utíkající trajektorie, a nic v našich ani v autorových datech nenaznačuje, že se k tomu dá postupně přiblížit.

## 4. Pokus jít dál a co se pokazilo

* **Chyba, kterou jsme chytili.** První verze arktických matic používala tvar M·x ⊕ v (max-plus s posunem).
  Ten není v max-plus algebře přísně monotónní: posun v může „přebít“ zbytek a míra pak neklesá.
  S touto chybou prover „dokázal“ všech 8 tříd mod 8 pro 3n+1, včetně tří otevřených problémů za 500 dolarů,
  a dokonce i tvrzení pro 3n-1. Právě rozpor s literaturou nás upozornil na chybu. Opravili jsme to na čisté
  arktické matice (Koprowski a Waldmann), všechny dotčené výpočty přepočítali a staré výsledky označili jako neplatné
  (`logs/mod8_NEPLATNE_affinni_arctic_bug.log`). Ponaučení: automatický „důkaz“ bez nezávislé kontroly kritéria nic neznamená.
* **Nová formulace pro 3n-1.** Výsledky v tabulkách výše pro 3n-1 (třídy 1, 2 mod 4 a podsystémy bez `t.→1.`, `f1→0t`,
  `t1→2f`, `/0→/t`) jsou pokud víme nové, ale matematicky jsou slabé. U zbytkových tříd říkají jen, že trajektorie 3n-1,
  která se dané třídě vyhýbá, skončí pod 4. U podsystémů jde jen o vlastnost přepisovacího systému, ne o čísla.
* **Otevřené třídy mod 8 pro 3n+1 (1, 5, 7) a třída 7:** zkoušeli jsme přirozené matice až 5×5 a arktické až 4×4,
  každou konfiguraci 30 s, celkem kolem 4 minut na třídu. Bez úspěchu. Autoři na podobné úlohy vynaložili tisíce CPU hodin, také bez úspěchu.
* **Metoda dependency pairs** (`scripts/dp_prover.py`) je implementovaná a funguje na malých příkladech,
  ale na těžkých případech (`t2→2t`) nepomohla.
* Celkový výpočetní čas byl zhruba 3,5 hodiny na 3 jádrech, většinu zabraly neúspěšné pokusy.

## 5. Verdikt

**Slibnost: 1 ze 3.**

Přístup je elegantní a poctivý: každý nalezený důkaz je ověřitelný certifikát. Zopakovali jsme jádro článku
(10 z 11 podsystémů, část vět o zbytkových třídách). Test 3n+1 proti 3n-1 ale ukazuje hlavní slabinu:
metoda rozliší znaménka jen přes existenci konkrétních malých cyklů. Těžká část hypotézy (vyloučit velké cykly
a utíkající trajektorie) se v ní projeví jako stále větší matice a stále těžší SAT úlohy, a žádný výsledek
nenaznačuje, že by se ta propast dala překonat. Jako nástroj na dokazování dílčích tvrzení
(například o zbytkových třídách) to smysl má, jako cesta k úplnému důkazu spíš ne.

## Soubory

* `scripts/systems.py`: přepisovací systémy pro 3n+1 a 3n-1, rozdělení podle zbytků mod 4 a mod 8.
* `scripts/check_sim.py`, `scripts/check_sim2.py`: kontrola, že systém počítá Collatzovu funkci.
* `scripts/matrix_prover.py`: hledání přirozených a arktických maticových interpretací přes SAT, odstraňování pravidel,
  nezávislé ověřovače důkazů.
* `scripts/dp_prover.py`: metoda dependency pairs.
* `scripts/loopfinder.py`, `scripts/loops_minus.py`: hledání smyček (důkaz, že systém neterminuje).
* `scripts/table1.py`, `scripts/targeted.py`: tabulka 1. `scripts/modk.py`: zbytkové třídy (`STYLE=full` pro zkrácenou verzi).
* `logs/`: surové výstupy všech běhů. Skripty mají napevno cestu `/home/claude/prepis`, kterou je potřeba upravit.
