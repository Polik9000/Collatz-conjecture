# Collatzova domněnka v projektu Polik9000

**Rešerše, mapa původnosti a návrhy dalších výsledků · 17. prosince 2026**

| Údaj | Hodnota |
|---|---|
| Repozitář | [Polik9000/Collatz-conjecture](https://github.com/Polik9000/Collatz-conjecture) |
| Výchozí revize `main` | [`3a95b0bc17deb45e6588c5090c756ea249f16805`](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805) |
| Větev | `astra/research-literature` |
| Povaha práce | Odborná rešerše a čtyři matematické přílohy k oponentuře. Dosavadní výsledky projektu se nemění. |

## Hlavní závěr

Nejsilnějším hotovým výsledkem projektu je **formální vyloučení netriviálních kladných cyklů s nejvýše 114 lokálními minimy za jediného explicitního výpočetního předpokladu**. Zvláštní hodnotu má dokázaná správnost rychlejšího ověřovače trojic vzestupů uvnitř Leanu. Jde o konkrétní přínos k počítačové teorii čísel. Vyšší číselné meze už byly oznámeny v neformálních rukopisech. Nezjistil jsem spolehlivý podklad k tvrzení o světovém prvenství.

Za nejlepší samostatné analytické téma považuji **časově vážené odhady pro začátky lichých běhů s omezenými prvočiniteli** v 5.4 a 5.12–14. Nejsilnější část měří délku předchozího běhu podle rozkladu čísla až za následující mezerou. Tento rozdíl se ztrácí při pouhém počítání navštívených čísel. Druhým kandidátem je počet běhů v obecných paradoxických oknech.

**K důkazu celé domněnky chybí dva druhy kontroly.** Pevná dolní mez počtu minim neřeší cykly s libovolně mnoha minimy. U úniku do nekonečna schází omezení dlouhodobého chování jednoho předem zvoleného kladného čísla. Vysoká hustota úspěšných startů stále dovoluje výjimku. Podmíněné popisy takové výjimky v projektu jsou užitečné, ale zatím jsou navzájem slučitelné.

### Co lze získat hned z přečtené literatury

| Výsledek tohoto rozboru | Co se mění | Na čem závěr stojí |
|---|---|---|
| [Delší čekání na menší zdroj](SURVIVAL.md) | Pro nekonečně mnoho $p\in P$ vychází $J_\infty(p)>\lceil\log_2 p/256\rceil$. Pro každé pevné $J$ je dolní hustota přeživších kladná i bez omezení hloubky. | Nově sepsaný důkaz s [krátkou přesnou kontrolou](verify_survival.py). Vychází z [P7](https://rstation.ai/problems/collatz/papers/178), [P10](https://rstation.ai/problems/collatz/papers/339) a [P12](https://rstation.ai/problems/collatz/papers/177/v1), potřebné odhady dokazuje znovu. Bez hypotézy o divergenci. |
| [Řetězec minim do 117](APPLICATION.md) | Stávající tabulky postačují pro vyloučení do 117, pokud se řetězec restartuje ve více malých minimech. | Přebírá `hX`, dokázané odhady dvojic a trojic a `effMeasure100`. [Racionální výpočet](verify_restart.py) prošel. Nová část dosud nemá důkaz v Leanu. |
| [Počet běhů a odchylek](DICTIONARY.md) | Dolní mez řádu $\log j\log\log j$ pro počet běhů v každém paradoxickém okně. Analogická mez pro odchylky od 110. | Podmíněno [V10](https://rstation.ai/problems/collatz/papers/15/v2), u oken navíc [P1](https://www.sciencedirect.com/science/article/abs/pii/S0012365X26001913), propozicí 6.3. První překročení koeficientu je jen zvláštní případ. |
| [Výška návštěv a energie](ORBIT-RESULTS.md) | V 5.24 lze nahradit $25/24$ exponentem $21/20$. U 5.28–29 lze určit druhý moment, smíšený moment při posunu $O(K)$ a při kladné limitní hmotě rovnoměrný zákon času spojení. | První část je elementární. Druhá vyžaduje předpoklady 5.27–29 a silnější větu [I6](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex) o střední absolutní odchylce. |

Toto jsou návrhy odvozené během rešerše. U žádného není ověřena priorita ani dokončena nezávislá matematická oponentura. **Úplný přehled po fázích** poskytuje [ORIGINALITY.md](ORIGINALITY.md). [BIBLIOGRAPHY.md](BIBLIOGRAPHY.md) obsahuje 56 komentovaných položek, včetně primárních textů, autorských verzí, oprav, zdrojového kódu a omezení přístupu.

## 1. Co bylo porovnáváno

Výchozím bodem byly [plán výzkumu](../../../docs/research-roadmap.md), původní zprávy a jejich důkazy, matematické definice, testy, vybrané experimenty, ověřovací programy, [rukopis o cyklech](../../../docs/preprint/main.tex) a rozhodující deklarace Leanu. Starší úvod repozitáře nestačí k určení poslední fáze. Na uvedené revizi jsem sledoval fáze 2–4, 5.1, 5.3–5.5 a 5.10–5.47. Úvodní experimenty jsou zahrnuty v porovnání s katalogem Roziera a Terracola.

Zprávy 5.6–5.9 jsem četl zvlášť na archivním [commitu `806e30c632e6283e87bf56cddca094ec0d7278b2`](https://github.com/Polik9000/Collatz-conjecture/tree/806e30c632e6283e87bf56cddca094ec0d7278b2/docs). Nezapočítávám je do obsahu výchozího stromu. U **5.2** se nepodařilo ověřit původní zprávu ani podle pojmů *balanced half* a *one swap*. Nepřiděluji jí výsledek z druhé ruky. Výstupy ostatních souběžných auditů Astra nebyly použity.

Vyhledávání zahrnovalo časopisy a jejich errata, autorské archivy, arXiv, univerzitní práce, Springer, Project Euclid, Cambridge Open Engage, Hexagon, aiXiv, rStation a veřejné zdrojové repozitáře. Od klasických přehledů a bibliografií [A2](https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf) a [A3](https://arxiv.org/abs/2111.02635) jsem postupoval k původním tvrzením a porovnával i novější práce pod jinými názvy. Vedle jmen autorů byly rozhodující výrazy *coefficient stopping time*, *paradoxical sequences*, *local maxima*, *rises*, *S-parts*, *prime-power returns*, *periodic dictionary*, *inverse Syracuse law*, *first landing*, *smaller-source merger*, *m-cycles* a *verified 2-adic certificates*.

Při čtení jsem rozlišoval mapu, čas, počátek, množinu, přes niž se průměruje, a to, zda se smí měnit zdroj s délkou. Shoda některého vzorce k přiznání stejného výsledku nestačí. Rešerše není úplnou certifikací všech důkazů ani vyčerpávajícím přehledem všech jazyků a neveřejných databází.

## 2. Převod terminologie

Základní mapa je $T(x)=x/2$ pro sudá a $T(x)=(3x+1)/2$ pro lichá $x$. U obvyklé nezkrácené mapy $C$ je lichý krok $3x+1$. Stejných $j$ kroků mapy $T$ s $q$ lichými vstupy odpovídá $j+q$ krokům mapy $C$. Na lichých stavech je $U(x)=(3x+1)/2^{v_2(3x+1)}$. Jeden krok $U$ stojí $v_2(3x+1)$ kroků $T$. Ve vzorcích bez označeného základu je logaritmus přirozený.

| Projekt | Standardní význam a mez platnosti |
|---|---|
| parity word, realizer, canonical source | Itinerář podle parity, jeho celočíselná realizace a nejmenší kladný zástupce určené třídy modulo $2^j$. Nulová třída má nejmenší kladný prvek $2^j$. |
| paradoxical window, near-cycle | Okno se směrnicí $3^q/2^j<1$ a koncem alespoň ve výšce začátku $n>2$. Jde o podmínku na konec. Cestou mohl nastat pokles. Posun nula znamená návrat. |
| rise, one-run, wave | Maximální běh lichých vstupů. Vlna je jen běh délky $k\ge2$. V cyklu počítáme i běhy délky jedna a spojíme konce periodického slova. |
| good block, defect, aligned 111 | Pevné rozdělení parit do trojic. Blok 110 je jedna otočka záporné periody $-5,-7,-10$. Odchylka je jiná trojice. Překrývající se výskyty 111 mají jinou četnost. |
| eligible, pool, outside cofactor | Pro pevnou konečnou množinu prvočísel $S$ je $[\mu]_S$ část čísla podporovaná na $S$, $b_S=\mu/[\mu]_S$. Kritérium $\log b_S\le\sqrt{\log\mu}$ připouští i prvočinitele mimo $S$. |
| clipped, full, incoming weight | Čas v pozorovaném úseku, celá délka běhu začatého před koncem, případně jeho délka přiřazená až následujícímu lichému začátku. Ořez a přesun váhy nejsou zaměnitelné. |
| junction, cocycle, residual level | Přechod od minima k minimu. Při $g$ sudých krocích je $2^g\mu'+1=(3/2)^k(\mu+1)$. Opravená hladina $A_t=\log n+q_t\log3-t\log2-\log[x_t]_S$ se od $\log b_S(x_t)$ liší o nasčítanou logaritmickou opravu. $J_i$ je menší z hladin dvou konců. |
| good origins, deep mark | V 5.19–21 čas začátku vysokého okna s dalšími podmínkami. V 5.22–24 je značka návštěva třídy $x_t\equiv-1\bmod2^D$. Ani jedno obecně neznamená trojici 110. |
| atom, mask, energy | V 5.23 atom limitní empirické míry v $\mathbb Z_2$. V 5.27–29 normalizovaná hmotnost ternárního válce $h_K(y)=3^K\Pr(B_K=y\bmod3^K)/y$. Maska vylučuje návrat do $K$. Energie je součet čtverců přes ponechané liché cíle. |
| spine, bypass, bin, fresh entry | Vybraná dopředná dráha, přírůstek množiny předků boční větví, třída určená počtem lichých kroků a součtem exponentů, první vstup na vybranou dráhu. |
| peak, P-order, delay | Zkrácený reprezentant vrcholu s $a=v_2(3p+1)\in\{2,3\}$. Na obrazech je pořadí určeno $2^{a}U(p)=3p+1$. $J_\infty$ počítá návraty do chvíle, kdy okno zasáhne menší člen $P$ v libovolném příchozím čase. |
| TwoRiseBound, ThreeRiseBound, Join3 | Uniformní maximum součtu délek dvou či tří po sobě jdoucích lichých běhů od lichého $n<2^N$. Join3 je formálně zdůvodněný algoritmus pro filtrování trojic pomocí zabalených celočíselných polí. |

## 3. Co světová literatura skutečně říká

### 3.1 Paradoxická okna jsou přímá cesta, její konečný test má omezenou sílu

Z vět [A1](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/30/3/101028/a-stopping-time-problem-on-the-positive-integers) a [A2](https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf) dostáváme afinní popis a úplný konečný kód podle parit. Rozier a Terracol ([P1](https://www.sciencedirect.com/science/article/abs/pii/S0012365X26001913), věta 3.2 a důsledek 3.3) dávají skutečnou implikaci od **konečnosti všech paradoxických oken** ke Collatzově domněnce. To je silnější vazba na hlavní problém než úspěch libovolného konečného prohledávání.

Ve verzi v5 pracují věty 1.3 a 5.3 se dvěma osami. Je přesně 593 případů pro $n\le4614$. Žádný další není mezi $4615$ a $2.8\cdot10^{19}$ včetně. Nezávisle je vyloučeno $93\le j\le301993$ bez omezení zdroje. Projekt ve fázi 2 reprodukuje 588 případů při $j\le80$ s jiným způsobem úplného prořezání. Větší uváděná mez [P5](https://rstation.ai/problems/collatz/papers/231) je výsledek preprintu s dalším výpočetním vstupem.

První pokles hodnoty a první pokles směrnice jsou dvě různé zastavovací doby. Preprinty [P3](https://hexagonmath.org/2611.00459v4) a [P9](https://rstation.ai/problems/collatz/papers/143/v1) vylučují porušení rovnosti při malém počtu běhů **a konečném prvním překročení**. I při přijetí obou zůstávají delší úseky po dřívějším sestupu. Totéž omezení má využití [P11](https://rstation.ai/problems/collatz/papers/224). Samostatný smysl fáze 3 je v rozdělení obecného úseku uvnitř. [DICTIONARY.md](DICTIONARY.md) tento argument používá dvakrát.

### 3.2 Pevná orbita je jiný problém než rozdělení počátečních čísel

[A5](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/almost-all-orbits-of-the-collatz-map-attain-almost-bounded-values/1008CC2DF91AF87F66D190C5E01C907F), věta 1.3, říká, že pro každou předem zvolenou $f(n)\to\infty$ má množina startů s minimem pod $f(n)$ logaritmickou hustotu jedna. Neříká to pro pevnou mez 1 ani pro jeden výjimečný zdroj. Přirozená hustota jedna by sama ani jednu mezeru nevyplnila. [A6](https://arxiv.org/pdf/2402.03276) zpřesňuje typický počáteční vývoj. [A9](https://aixiv.science/abs/aixiv.260814.000001) a [I8](https://rstation.ai/problems/collatz/papers/6) uvádějí různé novější výsledky o přirozené hustotě, zatím je vedu jako preprinty.

Věta 1.2 [V1](https://cervantes.erdospublish.org/archive/2026/udt.2026.21.openvl/UDT.2026.1.00001/divergent-trajectories-in-the-3x-1-problem-and-a-s-units-equation.pdf) je přímý předchůdce práce s vlnami. Srovnání je třeba dělat na stejných číslech. Dělitelé $\mu+1$ a dělitelé $\mu$ jsou dvě různé informace. V 5.4 se pro $X(X+1)$ aplikuje [V3](https://irma.math.unistra.fr/~bugeaud/travaux/BuEvGy-AAdef.pdf), věta 2.1(i), a na druhou stranu se cena opakované velké prvočíselné mocniny platí časovou vzdáleností. Pro explicitní úsporu nastupuje [V2](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/89/4/110761/p-adic-logarithmic-forms-and-group-varieties-ii) v počtu bází závislém na $S$. Nelze z toho vyvodit stejný odhad pro libovolně rostoucí $S_N$.

Pro srovnání s [V6](https://rstation.ai/problems/collatz/papers/138) je rozhodující drobný krok v [5.12](../../../docs/phase5.12-report.md). Při dané hladké části $u$ a délce $k$ musí $ub\equiv-1\bmod2^k$. V intervalu $1\le b<2^k$ je nejvýše jediná možnost. Tento argument v prostředním rozsahu výšek vede od řídkých návratů k účinnému odhadu celkové délky. U [5.14](../../../docs/phase5.14-report.md) se navíc cíl váží délkou předchozího běhu. To bych zpracoval jako jedinou ucelenou větu se dvěma důsledky. Závěr o vybrané části času nemá opačnou implikaci. Hypotetická unikající dráha může trávit potřebný čas mimo každé pevné $S$.

### 3.3 Inverzní stromy dávají silnější informace, než používala fáze 5.28

Monografie [I1](https://link.springer.com/book/10.1007/BFb0095985) a článek [I2](https://www.aimsciences.org/article/doi/10.3934/dcds.2003.9.771) zachycují program kladné hustoty předků. U [I3](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/109/33/81918/bounds-for-the-3x-1-problem-using-difference-inequalities), věty 6.1, jde o růst alespoň $X^{0.84}$ pro pevný cíl nesoudělný se třemi a dost velké $X$. Rozdíl mezi tímto tvrzením a dvěma pozdějšími zesíleními je zásadní.

| Vstup | Přesný rozdíl | Stačí pro 5.27? |
|---|---|---|
| [I3](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/109/33/81918/bounds-for-the-3x-1-problem-using-difference-inequalities) | Mocninná dolní mez s exponentem pod jednou | Ne |
| [I4](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/), znění evidované v registru | Kladná dolní hustota s konstantou závislou na cíli | Sama nestačí |
| [I5](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex), uniformní mez pro jednotky, nebo [I9](https://rstation.ai/problems/collatz/papers/10/v3) věta 1 | Dolní mez $c/y$ se společným $c>0$ pro příslušné cíle | Ano, při přijetí tvrzení v dané normalizaci |
| [I9](https://rstation.ai/problems/collatz/papers/10/v3) věta 2 | Mez pro současně předepsaný cíl a součet exponentů v centrálním okně | Silnější vstup pro 5.30–36. Nevyplývá ze samotné uniformní hustoty. |

V 5.27 znamená $D$ dolní hustotu návštěvníků. V 5.28 označuje $D_y$ váženou hustotu prvního zásahu. Převod vyžaduje kontrolu vah a počáteční sudé části. V [ORBIT-RESULTS.md](ORBIT-RESULTS.md) je proto vypsána i normalizace s faktorem $\lambda=\tfrac12\log(4/3)$.

V [5.28](../../../docs/phase5.28-report.md) §3 správně zaznívá, že první moment neurčuje druhý. Nedávný rukopis [I6](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex), důsledek `cor:integer`, dodává pro pevný cíl konvergenci **průměru absolutních odchylek**. Spolu se stejnoměrnou aproximací profilu v [5.27](../../../docs/phase5.27-report.md) to již stačí. Pro každou divergentní komponentu $C$ se označí $b_C$ limitní vážená hustota podél jejího ocasu. Nový podmíněný výsledek dává

$$
\frac{E_K}{K}\longrightarrow\frac{\log^2(4/3)}4\sum_C b_C^2.
$$

Dokonce zůstává stejná limita pro součin ve dvou hloubkách $K,K+s$, stejnoměrně pro $0\le s\le RK$ a pevné $R$. Při kladné limitě je vážený čas prvního synchronního spojení po dělení $K$ asymptoticky rovnoměrný. Existence limity odpovídá na dílčí otázku. K vyloučení divergence by bylo třeba nezávisle ukázat její nulovost. Ani pak by nebyla vyloučena další periodická komponenta.

### 3.4 Skutečný posun v negativních výsledcích

Ve fázi [5.39](../../../docs/phase5.39-report.md) byly známy nekonečné protipříklady proti společně omezené hloubce a oknu. Při zcela volné hloubce existoval počítačový doklad pro nejvýše 68 návratů. To je podstatný rozdíl. Selhání libovolné pevné délky konkurenční dráhy nevylučuje existenci mnohem pozdějšího příchodu.

[Příloha o zpoždění](SURVIVAL.md) využívá v jiné roli tentýž záporný cyklus jako 5.7. Volí $y\equiv-5\bmod8^r$ a zároveň $y\equiv1\bmod3$. Pak $p=(4y-1)/3$ leží v $P$ a každý menší $m\in P$ splňuje $U(m)<y$. Stačí tedy chránit dráhu $y$ proti všem menším startům. Tím lze přenést techniky [P7](https://rstation.ai/problems/collatz/papers/178) a [P10](https://rstation.ai/problems/collatz/papers/339) do specifického uspořádání projektu. Samostatně se musí vyřešit vstup v čase nula a ztráta z velmi pozdních příchodů. Argument pro druhou část využívá nápad z [P12](https://rstation.ai/problems/collatz/papers/177/v1) a odhad počtu stavů sjednocení mnoha drah. Vyjde nekonečná rodina se zpožděním alespoň logaritmického řádu při neomezené hloubce.

To mění výzkumnou otázku. Zvyšování pevného limitu 68 již není rozhodující. Smysl má hledat nejlepší asymptotickou konstantu, případně dráhy se zpožděním rostoucím rychleji než logaritmus. Ani takový výsledek pro měnící se počátky by nebyl divergentní orbitou.

### 3.5 Cykly, externí výpočty a jádro Leanu

Počítá se počet maximálních vzestupů za jednu periodu. Není to počet všech lichých kroků, délka periody ani velikost nejmenšího prvku.

| Pramen | Vyloučeno do $m$ včetně | Jakou má údaj oporu |
|---|---:|---|
| [C2](https://math.deweger.net/papers/%5B35%5DSidW-3n%2B1-ActaArith%5B2005%5D.pdf), věta 3(b) | 68, pozdější autorská verze 75 | Článek z roku 2005 a oddělená autorská aktualizace z roku 2010 |
| [C3](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html), věta 23 | 91 | Recenzovaný článek. [Oprava](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/corrigendum.pdf) se týká důkazu věty 21. V závěru 91 zůstává. |
| [C7](https://hexagonmath.org/pdf/2612.00599v2), věta 1.1 | 100 | Preprint a zdrojový kód s Padého aproximacemi a Bařinovým předpokladem |
| [C5](https://github.com/justinalick/collatz-m-cycles-101-lean/tree/d18959450f9acb5c0fa8c54310bc799a636d7db4) | 101 | Veřejný zdroj Lean, Bařina a Rhin. [5.41](../../../docs/phase5.41-report.md) je statická kontrola plus omezený nezávislý přepočet. |
| [C6](https://github.com/LeeMarshall1113/collatz-m-cycles/tree/4c5dfafd793e408578ef41d1608aee876587e40d) | 111 | Výrok s `hX`. Na čteném commitu je problém s importy. V README jsou též větší neformální výpočty. |
| [5.42](../../../docs/phase5.42-report.md) | 113 | Záznam sestavení s `hX` a dodatečnou mírou typu Rhin |
| [5.43](../../../docs/phase5.43-report.md) a [5.44](../../../docs/phase5.44-report.md) | **114** | Lean, `no_114_cycle_barina_only`. Vstup `hX`. |
| [Tato práce](APPLICATION.md) | **117** | Matematický argument s racionální kontrolou a importy z 5.43–44. Dosud bez nové formální věty. |
| [C8](https://rstation.ai/problems/collatz/papers/206/v1) a [C9](https://rstation.ai/problems/collatz/papers/247) | 166 a 168 | Neformální preprinty s rozsáhlou aritmetikou. C9 přidává 167 a 168 k předchozímu výsledku. Nezávislý přepočet chybí. |

**Skutečné předpoklady.** V [NoRhin114.lean](../../../lean/MCycles/NoRhin114.lean) je $hX$ tvrzení o dosažení 1 pro všechna $0<n\le2^{71}$. [C4](https://link.springer.com/article/10.1007/s11227-025-07337-0) pokrývá ostrou nerovnost, hraniční mocnina dvou je triviální. Konečný výpočet není součástí důkazu v Leanu. Věta má tvar implikace z `hX`. Výpis použitých axiomů tuto hypotézu neodstraňuje. Zdařilý formální důkaz implikace a důvěra v Bařinův výpočet jsou dva samostatné důvody k přijetí výsledku.

V Marshallově [kořenovém souboru](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz.lean), [Gelfond.Main](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/Gelfond/Main.lean) a [NoRhin](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/NoRhin.lean) na revizi `4c5dfafd` tvoří importy cyklus. Projekt 5.43 odděluje nezbytné soubory se změnou importů. To je chyba sestavitelnosti konkrétní revize. Sama nevyvrací matematickou větu.

**Rozhodující vlastní práce.** [Join3.lean](../../../lean/MCycles/Join3.lean) dokazuje nutnou shodu krátkých klíčů pro případné porušení a umožňuje porovnat mnoho polí najednou uvnitř aritmetiky přirozených čísel. Konečná přesná kontrola probíhá na přeživších. U bodu $(2141,2159)$ rozlišujme [horní mez](../../../lean/MCycles/Grid3_114.lean) od [svědka](../../../results/phase5.43/witness_2141_2159.txt) pro opačnou nerovnost. Toto je reprodukovatelný výsledek i tehdy, bude-li potvrzena vyšší číselná mez jinou metodou.

**Proč nyní nekupovat větší výpočet.** V [5.44](../../../docs/phase5.44-report.md) §5 je pro $m=117$ odhad 14 400–24 400 CPU hodin při předpokládaném pokračování původní metody. Není to dolní mez složitosti. [APPLICATION.md](APPLICATION.md) rozděluje cyklus ve více minimech vynucených velikostí $\Lambda$ a seskupuje celé intervaly jmenovatelů pomocí sousedů ve Fareyově posloupnosti. Potřebuje sedm krátkých řetězců a již ověřené tabulky. Úsporu času souvislého sestavení lze vyčíslit až po formalizaci. Záporný výsledek [5.47](../../../docs/phase5.47-report.md) o řazení a slučování se týká konkrétního ověřovače. Při změně argumentu nemusí být vůbec potřeba další bod.

## 4. Doporučené pořadí další práce

### I. Nezávisle prověřit neomezenou příchozí hloubku v 5.39

**První kontrola.** Přepsat [SURVIVAL.md](SURVIVAL.md) jako důkaz se třemi lemmaty. První má spojovat přesné okno $P$ včetně nulového času s obyčejným setkáním. Druhé má kontrolovat ztrátu v předepsané ternární třídě. Třetí má odhadovat počet opožděných cílů pro celou množinu zdrojů. V každém důkazu musí růst $r$ spolu s $L$.

**Kritérium úspěchu.** Získat pro všechna dost velká $L$ kladnou konstantu před $2^{253L/256}$ a nezávisle reprodukovat racionální odhad. Pokud selže stejnoměrnost, zachovat jen závěr o každém pevném $J$, pokud jeho důkaz obstojí. Pro zesílení srovnat s [P7](https://rstation.ai/problems/collatz/papers/178), větami 2–3, na stejném intervalu a se stejným omezením modulo tři. Při změně záporného cyklu znovu ověřit všechny vrcholy kvůli hloubce nula.

### II. Formalizovat mez 117 před generováním dalších tabulek

**První kontrola.** Nad seznamy `grid111` a `grid3_114` dokázat v Leanu abstraktní nerovnost pro rozdělení cyklu do oblouků, pro kterou stačí monotónnost konkrétních konečných řetězců. Potom zvlášť formalizovat šest racionálních odhadů lineární formy. [C8](https://rstation.ai/problems/collatz/papers/206/v1) a [C9](https://rstation.ai/problems/collatz/papers/247) jsou zdrojem myšlenky rozdělení. [C7](https://hexagonmath.org/pdf/2612.00599v2) nabízí jinou kontrolu velkých jmenovatelů, kdyby stávající efektivní míra přestala stačit.

**Kritérium úspěchu.** Výrok tvaru `no_117_cycle_barina_only` se stejnou definicí periody a pouze `hX` v předpokladech, čisté sestavení a audit axiomů. Kontrolní případy mají selhat při odstranění poslední meze pro tři vzestupy a při naivní změně 117 na 118. Pokud se nepodaří řetězec přenést, doložit přesný neplatný přechod dříve, než se obstará další výpočet.

### III. Připravit krátký analytický článek o vážených návratech

**První kontrola.** Napsat 5.4 A–D a 5.12–14 jako samostatný text bez pozdějších hypotéz. Začít přesnou dvojicí odhadů pro počet a délku, přidat pohyblivý práh i příchozí váhu. Vypsat závislost konstant na $n$, počtu prvočísel a jejich výškách. Porovnat přímo s [V1](https://cervantes.erdospublish.org/archive/2026/udt.2026.21.openvl/UDT.2026.1.00001/divergent-trajectories-in-the-3x-1-problem-and-a-s-units-equation.pdf), [V2](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/89/4/110761/p-adic-logarithmic-forms-and-group-varieties-ii), [V3](https://irma.math.unistra.fr/~bugeaud/travaux/BuEvGy-AAdef.pdf) a [V6](https://rstation.ai/problems/collatz/papers/138) na témže příkladu. Za další cíl zvolit předem určené pomalu rostoucí množiny $S_N$.

**Kritérium úspěchu.** Buď explicitní třída růstu $S_N$ s $F_{S_N,n}(N)=o(N)$ a kontrolovanými konstantami, nebo přesný důkaz, která složka odhadu ji zastaví. Růst počtu bází u Yua ani počet možností hladké části nelze schovat do symbolu $O_S$. Ani úspěch sám nedá opačnou dolní mez.

### IV. Omezit použití kvantitativní věty o podprostorech na dva slovníky

**První kontrola.** V [DICTIONARY.md](DICTIONARY.md) jsou zapotřebí pouze exponenty kódované opakováním $(2)$ nebo $(1,2)$. Zkontrolovat celočíselnou větu 1 v [V10](https://rstation.ai/problems/collatz/papers/15/v2) přímo proti [V11](https://annals.math.princeton.edu/2013/177-2/p04), důsledku 1.3, včetně nákladů na primitivní zkrácení a podprostory s nulovými podsoučty. U obecných oken je potřeba odhad začínající uvnitř okna. Odhad pro první překročení z [P9](https://rstation.ai/problems/collatz/papers/143/v1) sám nestačí.

**Kritérium úspěchu.** Efektivní dolní mez $\gg\log j\log\log j$ pro všechna paradoxická okna z ověřených vstupů. Pokud V10 neobstojí, zachovat samostatnou explicitní logaritmickou mez fáze 3. Fáze 4 omezuje argumenty založené jen na růstu velikosti. Zde se používá i skutečné celočíselné slovo, takže se tím její překážka neporušuje.

### V. Oddělit hotovou kontrolu momentu od otevřené otázky úniku

**První kontrola.** Pro [I5](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex) a [I6](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex) provést samostatný audit analytického řetězce a formálních souborů pro neperiodický lichý cíl. Zahrnout masku, normalizaci Haarovy míry a čas prvního zásahu. Pokud projde, využít [výsledky B1–B3](ORBIT-RESULTS.md) k porovnání váženého rozdělení časů se samostatným počítáním dvojic ze [5.32](../../../docs/phase5.32-report.md) a [5.33](../../../docs/phase5.33-report.md).

**Kritérium úspěchu.** Pro jedinou pevnou komponentu najít nezávislou horní mez pro energii v jednom časovém intervalu kladné relativní délky, která je ostře menší než příspěvek předpovězený rovnoměrným zákonem. Například globální odhad $o(K)$ na jednom takovém intervalu by za použitých předpokladů vyloučil divergenci. To je otevřený cíl. Obecný odhad $O(K)$ ani malá hmotnost krátkých časových úseků jej neřeší. Pro posuny $s/K\to\infty$ chybí i stejnoměrný přenos samotného průměru.

## 5. Co jsem znovu ověřil

| Kontrola | Výsledek a omezení |
|---|---|
| Python, výchozí revize | `PYTHONPATH=src python3 -m unittest discover -s tests -v` prošlo ve staženém pracovním výběru včetně potřebných dat. Celkem 141 testů. To nepokrývá každý samostatný výzkumný program. |
| [Datový soupis fáze 3](../../../results/phase3/known_sequences_diagnostics.csv) | Přímá iterace znovu potvrdila podmínky, počty lichých vstupů a běhů u všech 593 různých dvojic. Celkem 550 zdrojů, 38 řádků s nejvýše sedmi běhy. Ověření řádků samo nezaručuje úplnost. |
| [Program fáze 5.39](../../../results/phase5.39/verify.py) | Prošel s výchozím limitem $10^6$. Největší nalezené $J_\infty=39$ při $p=939497$. Větší soupis do $10^8$ jsem neopakoval. |
| [Nová kontrola přeživších](verify_survival.py) | Přechod mezi časy na 112 příkladech včetně sudých konců, výpočet prvních zásahů na záporné dráze, hlavní a vedlejší třídy, racionální odhad zbývajícího podílu $377339/20971520>1/64$ a entropické nerovnosti. |
| [Nová kontrola minim](verify_restart.py) | Ověřeno všech šest intervalů a sedm řetězců, mez pro velká $K$, negativní kontroly a konstanty části A o výškách. Odděleně porovnáno všech 105 řádků dvojic a 13 řádků trojic s deklaracemi ve zdrojích včetně pořadí. Přímá iterace svědka dává $1240+707+212=2159$. Horní meze tabulek se přebírají. |
| Historie Lean | [Běh 5.43](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49115383035) uspěl. U [následného auditu](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49217939882/job/152334936616) chyběl `MCycles.olean`. [Opakovaný audit](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49485262190/job/152379231097) po opravě importu a s hotovými moduly uvádí u `Collatz.no_114_cycle_barina_only` jen `propext`, `Classical.choice` a `Quot.sound`. Četl jsem protokoly a deklarace. Nové zhruba 27hodinové sestavení jsem neprováděl. |

Oba nové programy používají standardní knihovnu Pythonu 3.10 nebo novějšího. Spouštějí se v kořeni projektu bez optimalizace `-O`.

```sh
python3 research/astra-review/04-literature/verify_survival.py
python3 research/astra-review/04-literature/verify_restart.py
```

## Konečné hodnocení

Projekt už má výsledky, které stojí za to ukázat odborníkům i bez řešení hlavní domněnky. Doporučuji oddělit článek o ověřených certifikátech od článku o vážených návratech. Oba mají konkrétní matematické tvrzení, srovnatelný předchozí výsledek a vymezené předpoklady. U prvního je cenná přesnost počítačového důkazu, u druhého způsob, jak se délka běhu spojuje s prvočíselným rozkladem vzdálenějšího stavu. Nové odvození pro $J_\infty$ bych poslal na samostatnou oponenturu jako první.

Nejméně podložené by bylo tvrzení, že množství navazujících fází samo ukazuje blízkost řešení. Některé pozdější fáze prokazují, že předchozí cíle vyžadují novou informaci. To je užitečný vědecký výsledek, pokud je jasně uvedeno, kterou přesnou implikaci vyvracejí a kde zůstává skutečná mezera.
