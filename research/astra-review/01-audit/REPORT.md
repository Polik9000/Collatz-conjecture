# Co výzkum skutečně dokázal

**Nezávislý matematický audit, 17. prosince 2026** · [výchozí main, 3a95b0bc17deb45e6588c5090c756ea249f16805](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805) · větev **astra/research-audit**

[Chronologie a klasifikace po fázích](CATALOG.md) · [Důkaz zesílení 5.38](LAG.md) · [Reprodukce a rozsah auditu](REPLAY.md) · [Číselné kontroly](checks.txt) · [Svědci pro tři vzestupy](witnesses.txt)

## 1. Verdikt

Největší hodnotu má [věta no_114_cycle_barina_only](../../../lean/MCycles/NoRhin114.lean#L38-L40). **Pokud každé kladné číslo nejvýše $2^{71}$ dojde do 1, musí každý netriviální kladný cyklus mít alespoň 115 lokálních minim.** Výsledek platí i pro potenciální cykly s astronomickým počtem kroků, pokud mají málo minim. Hypotéza je konečná a byla předmětem publikovaného výpočtu. V projektu zůstává vstupem. Z tohoto výsledku samotného neplyne žádný zákaz úniku do nekonečna.

Druhou hodnotnou částí je identifikace argumentů, které nerozliší kladný celočíselný počátek od posloupnosti měnících se počátků. Třetí je sada konkrétních omezení jedné hypotetické unikající dráhy. **Nic z prověřeného nepřináší současně vyloučení všech netriviálních cyklů a všech neperiodických drah.** Ani jeden uvedený protipříklad k metodě není protipříkladem ke Collatzově domněnce.

| Výrok | Verdikt | Co přesně jsem ověřil |
|---|---|---|
| 593 paradoxních oken z 550 začátků při přímém prohledání do milionu | Přesný konečný výsledek | Vlastní iterace, všech sedm skupin. Žádné tvrzení o zdrojích nad limitem. |
| 588 oken délky nejvýše 80 při neomezeném počátku | Výpočetně prokázáno v daném rozsahu | Zkontrolované kritérium ořezu a zopakovaný původní běh. |
| Nejvýše sedm běhů lichých vstupů dává právě 38 oken | Podmíněno publikovanou mezí a korektním konečným průchodem | Kontrola klíčového řezu, reprodukce všech buněk, vlastní ověření nalezených výskytů. |
| Omezená váha téměř hladkých začátků vln | Doložená implikace s diofantickým vstupem | Kontrola rozdělení podle výšky a součtu mezer v 5.12. Externí větu Yu nepřezkumuji od základu. |
| Zpětné hustoty a transport 5.27–36 | Směs podmíněných a elementárních výsledků | Odděluji závislosti a aritmetiku. Není doložen vznik dostatku nové hmoty. |
| Dvě chyby v argumentech 5.38–39 | Vyvráceny konkrétní věty uvnitř důkazů | Protipříklady 13 a 97, opravy níže. Závěry o prvním poklesu zůstávají. |
| $B_3(2141)=2159$ | Přesná konečná věta | Vlastní celočíselné vyhledávání, obě nerovnosti, přímá kontrola svědka. |
| $m\ge115$ za předpokladu hX | Formálně ověřená implikace podle zkontrolovaných zdrojů a historie Lean | Prověřil jsem definice, vazby, log úlohy a shodu zdrojů. Nové úplné sestavení jsem nedělal. |
| Předpokládané zrychlení či cena $m\ge115$ | Model a dílčí měření | Model zopakován, celý nový ověřovač neexistuje. |

Písmena A, B, C a D popisují splnění tehdejšího zadání. Neměří sílu důkazu. Dobře to ilustruje 5.42, kde nesplněný cíl rychlosti provází skutečné rozšíření věty. V 5.23–36 naopak řada označení B nepředstavuje postupné zmenšování množiny možných protipříkladů. Některé fáze přesněji popsaly stejnou hypotetickou dráhu.

## 2. Mapa závislostí

Šipka označuje podstatný vstup nebo motivaci, přerušovaná šipka změnu otázky. Číslování vyjadřuje historii. Závěrečná věta v Lean nepotřebuje většinu fází 5.1–39.

```mermaid
flowchart TD
  A["1–2 · Parita a afinní zbytek"] --> B["3–4 · Počet běhů"]
  A --> C["5.1 a 5.3 · Poměry a řezy"]
  B -.-> D["5.4–14 · Prvočísla a váha vln"]
  D --> E["5.15 · Součet korekcí"]
  E --> F["5.16–22 · Výška a okna"]
  F --> G["5.23–26 · Atom a hluboké návštěvy"]
  E --> H["5.27–30 · Zpětný přenos"]
  X["Externí hustoty a stopy"] --> H
  E --> I["5.31–32 · Kopie slov"]
  H --> J["5.33–36 · Kapacita a první vstupy"]
  I -.-> J
  X --> J
  J -.-> K["5.37–39 · Menší zdroj"]
  E --> K
  K -.-> L["5.40 · Cyklová větev"]
  M["Hercher, Alick, Marshall"] --> L
  M --> N["5.41–42 · Dva a tři vzestupy"]
  L --> N
  N --> O["5.43–44 · Alespoň 115 minim"]
  P["Bařina hX a Gelfondův odhad"] --> O
  N --> Q["5.45–47 · Cena certifikátů"]
```

**Dvě základní logické kontroly.** Označme $T(n)=n/2$ pro sudá a $(3n+1)/2$ pro lichá. Mapa $U$ přeskočí všechny následující půlící kroky až k lichému číslu. Obě mapy dávají stejnou otázku o dosažení 1, mají však různé hodiny. Opakování stavu v deterministické dráze vynutí periodický ocas. Bez opakování každá konečná množina nakonec zmizí z dráhy, tedy $x_t\to\infty$. To zdůvodňuje rozdělení problému. Naopak samotné nedosažení 1 divergenci nezaručuje.

Pro všechna $n>1$ stačí existence okamžiku s $T^j(n)<n$. Silná indukce je platná, protože se snižuje počáteční celé číslo. Tato podmínka je ale také nutná. Totéž platí o setkání s libovolnou menší dráhou. Je-li vysvětleno pouze to, že by takové setkání stačilo, chybí právě existenční věta.

## 3. Od místních pravidel k paradoxům

### Afinní jádro a řezy

Po $j$ krocích s $q$ lichými vstupy platí $2^j T^j(n)=3^qn+R$. Připojení nuly ponechá $R$, jednička dává $3R+2^j$. Každé slovo určí právě jednu třídu modulo $2^j$. Každá ze dvou možností dalšího bitu vybere jednu ze dvou nadtříd, protože rozdíl obrazů vstupů vzdálených o $2^j$ je liché $3^q$. To je současně důkaz existence i jednoznačnosti. Pravděpodobnost válce konečného slova vyplývá z počítání tříd. Nezakazuje výjimku mezi kladnými celými čísly.

Při $D=2^j-3^q>0$ a posunu $d=T^j(n)-n\ge0$ musí $Dn=R-2^jd$. Proto $d\equiv R3^{-q}\pmod D$, s jedinou třídou i při $D=1$. Nejmenší nezáporné $d$ dává největší kandidátní $n$. Je-li $R-2^jd\ge3D$, je to celé $n\ge3$ a původní rovnice modulo $2^j$ vynutí správné slovo. Horní mez $n<2^j$ se používá k jednoznačnosti paradoxního počátku. Pro $d=0$ zbývá přesně rovnice cyklu. Konečnost všech takových oken by vyloučila i opakované oběhy.

U [5.3](../../../docs/phase5.3-report.md#L25-L57) posun počátku o $2^j$ posune mezistav po $k$ krocích o $3^a2^{j-k}$. Předchozí člen posloupnosti od nejmenšího kladného realizátoru je nekladný a zůstane nekladný. Nejmenší kladný mezistav proto odpovídá témuž začátku $c$. Rozdíl od přenesené meze je $3^a(c-B)/2^k$. Pro extrémní mez stačí řez v $k=1$, kde je přesná. Potvrdil jsem 842 řádků včetně zlomků. Zpřísnění by muselo přinést informaci nezávislou na původní mezi.

### Úplnost a běhy

U [prořezávání](../../../src/collatz_research/parity_words.py#L354-L392) dává každé kontrakční prodloužení mez $n\le aR+b$ s nezápornými koeficienty. Maximum každého koeficientu zvlášť dává bezpečnou, někdy slabší mez. V [hlavní smyčce](../../../src/collatz_research/parity_words.py#L435-L489) se nejprve zkontroluje aktuální uzel a zahodí se pouze potomci při ostrém překročení nebo nemožné kontrakci. Nejmenší přípustné $n$ respektuje i třídy 0, 1, 2. Ve fázi 1 byla chyba posouvání jmenovatele opravena už v [1cd91ba](https://github.com/Polik9000/Collatz-conjecture/commit/1cd91ba). Přímá kontrola dává nejdelší první pokles 176 kroků mezi 2 a milionem.

| $(j,q)$ | (8,5) | (27,17) | (46,29) | (54,34) | (65,41) | (73,46) | (92,58) |
|---|---:|---:|---:|---:|---:|---:|---:|
| Počet | 5 | 50 | 231 | 2 | 244 | 56 | 5 |

Prvních šest sloupců je 588. Pět posledních případů má délku 92, tudíž žádný rozpor s 593. Přímý průchod do 1 stačí, protože odtud už není návrat na hodnotu alespoň 3. Vlastní minimum kumulativního percentilu počtu běhů je $15338536/132713007\approx11{,}56\,\%$. Počet slov s právě $k$ běhy je $\binom{q-1}{k-1}\binom{j-q+1}{k}$ rozdělením jedniček do neprázdných bloků a výběrem mezer. Percentil nevylučuje budoucí extrém.

**Nejsilnější raný krok.** V [důkazu 3, §§3–6](../../../docs/run-growth-bounds.md#L141-L467) je $\Lambda=j\ln2-q\ln3>0$. Pro $z=x+1$ je lichý krok přesně násobení $3/2$. Celý sudý běh přidá proti prostému půlení v logaritmu méně než $1/x_{\rm konec}$. Jelikož $z_j\ge z_0$, součet těchto oprav je alespoň $\Lambda$. Existuje tedy konec sudého běhu $s$ s $x_s<(k+1)/\Lambda$. Ani na kraji okna se tím nerozřízne lichý běh.

Položme $\theta=\log_2 3$, $G_k=1+\theta+\dots+\theta^{k-1}$. Každý lichý běh má délku nejvýše $\log_2 z$ ze své počáteční výšky a končí s hodnotou posunuté proměnné nejvýše $z^\theta$. Pro $k_2$ běhů za řezem dostaneme $z_0\le z_j\le z_s^{\theta^{k_2}}$. Pro předchozích $k_1$ tak vychází dohromady
$$q\le (\theta^{k_2}G_{k_1}+G_{k_2})\log_2 z_s=G_k\log_2 z_s.$$
Důkaz nepotřebuje rovnost krajů. Při externí mezi $\Lambda\ge j^{-13{,}3}$ je pravá strana pro pevné $k$ nejvýše řádu $\log j$, zatímco $\Lambda<k+1$ vyžaduje lineární růst $q$. Tím je zdůvodněn konečný sken. Pro $k=7$ je certifikovaný práh 12001. Klasifikace [0, 0, 5, 5, 5, 9, 38](../../../results/phase3/classification_summary.csv) je kumulativní. Nezávislý průchod malých počátků potvrzuje nalezené hodnoty, nikoli tento práh.

Ve [fázi 4](../../../docs/phase4-report.md#L45-L60) je zásadní odlišit splnitelné jednotlivé kongruence, uvolněné nerovnosti a úplnou dynamiku. Konstrukce s geometrickým růstem vyvrací dostatečnost vybraných nerovností. Nevylučuje ostřejší teorém využívající jejich společnou přesnou rekurenci. Nevidím oporu pro obecné tvrzení, že lineární dolní mez je nemožná.

## 4. Vlny, odchylky a vysoké návštěvy

**5.4–5.14.** Je-li $x_t\to\infty$, součin poměrů dává
$$\log x_N=\log n+q_N\log3-N\log2+\sum_{t<N,\ x_t\ {\rm liché}}\log(1+1/(3x_t)).$$
Na různých stavech poslední součet nepřevyšuje třetinu harmonického součtu do $N$. Proto $\liminf q_N/N\ge\log_3 2$. Nejvýše $N-q_N+1$ začátků lichých běhů dává dolní mez $c=2\log_3 2-1$ na podíl vstupů ve vlnách délky alespoň dvě. Tento odhad sám neurčuje, které prvočinitele nese začátek vlny.

Pro pevný konečný fond prvočísel $S$ pišme začátek $\mu=ub$, kde $u$ obsahuje všechny mocniny prvočísel z $S$, $L=\log\mu$. Způsobilost znamená $\log b\le\sqrt L$. Když výrazná část dvou začátků leží ve stejném prvočísle, společná mocnina dělí **kladný** afinní zbytek mezi nimi, menší než $3^d$ pro vzdálenost $d$. Pozitivita vychází z lichého prvního vstupu. Porovnáním výšek faktorem $2^d$ a sečtením mezer po barvách vyjde pro velké způsobilé začátky $\sum L=O_{n,S}(N)$. První návštěva každé barvy se započítá zvlášť.

V [5.12 §2](../../../docs/phase5.12-report.md#L12-L39) s $z=\log N$ dává $L\le z^2/4$ jen $\sqrt N$ možností pro $b$ krát polynom v $z$. Nad touto hranicí už počet omezuje součet $L$. Mezi $z^2/4$ a $z^4$ lze pro $k\log2\le\sqrt L$ použít $k=O(L/z)$. Jinak $b<2^k$ a $ub=-1\bmod 2^k$ určuje nejvýše jedno $b$ pro každou dvojici $(u,k)$. Nad $z^4$ vstupuje [Yuova mez](../../../docs/phase5.4-report.md#L103-L125), díky níž $k/L=O_S(\log L/\sqrt L)$. To skutečně dává počet $O_{n,S}(N/\log^2 N)$ a plnou váhu $O_{n,S}(N/\log N)$. Hranice mohou záviset na pevném zdroji a fondu. Způsobilost patří začátku vlny, nikoli nově rozloženým vnitřním hodnotám.

**Logická cena mostu.** Pod tímto horním odhadem výrok „každá unikající dráha má nějaký pevný fond s kladnou horní limitou podílu“ je ekvivalentní neexistenci unikajících drah. Jeden směr je spor s horní mezí, druhý je prázdná univerzální kvantifikace. Nenahrazuje vyloučení cyklů. Volit $S=S_N$ nelze. Pozdější momentové věty správně zvyšují nutnou velikost vnějšího kofaktoru, což je slučitelné s únikem.

**Co se ztratilo mimo main.** Pro $(110)^m$ platí $8^m(x_{3m}+5)=9^m(n+5)$. Příslušné zdroje existují pro každé $m$, jediný společný 2-adický počátek je $-5$. V [archivní 5.8 §4](https://github.com/Polik9000/Collatz-conjecture/blob/806e30c632e6283e87bf56cddca094ec0d7278b2/docs/phase5.8-report.md#L63-L117) je korektní klíčový přechod k pevné dimenzi. Nejprve se zafixuje počet dovolených odchylek $m$, pak jejich typy na podposloupnosti. Dlouhý čistý blok dodá malou 2-adickou normu nenulové lineární kombinace. Součin hodnot lineárních forem je omezen konstantou krát $(729/4096)^j$. Závislost souřadnic řeší minimální počet členů téže kombinace, v dimenzi jedna zbývá kladný dolní odhad. Se standardní větou o podprostorech tak okna s poměrem $K=1+4(m+1)$ obsahují nakonec více než $m$ odchylek. Po sečtení vyjde dolní limita $E_J/\log J$ alespoň $(m+1)/\log K$ pro každé pevné $m$, tedy nekonečná. Nelze v původním argumentu bez další práce volit $m=m(J)$. Ani superlogaritmický počet odchylek nemusí tvořit kladný podíl.

### 5.15–24. Vlastní zlepšení výškové meze

Na jedné nekonečné neopakující se dráze je $T^j$ prosté na množině jejích stavů, i když na všech číslech prosté není. To je důvod, proč funguje [5.15 §4](../../../docs/phase5.15-report.md#L54-L64). Označme $F_m$ počet jejích stavů do $2^m$. Následující krátké zesílení **nevyžaduje externí větu o hustotách**.

**Tvrzení.** $F_m\le7\cdot 2^{19m/20}$ pro každé celé $m\ge0$. Pro $m\ge4$ dejme $p=6309/10000$ a rozdělme první $m$ parit podle počtu jedniček $q$.

- Pro $q\le pm-2$ je obraz nejvýše $3^q+(3/2)^m\le2^m(1/9+(3/4)^m)\le2^{m-1}$, protože $3^{6309}<2^{10000}$. Na stejné dráze takových stavů není víc než $F_{m-1}$.
- Pro $q>pm-2$ má každé slovo pomocnou váhu $p^q(1-p)^{m-q}\ge((1-p)/p)^2\,2^{-mH_2(p)}$. Váhy všech slov dávají 1. Paritní kód na $[1,2^m]$ je prostý, takže zbývá nejvýše $3\cdot2^{19m/20}$ případů. Použil jsem $(p/(1-p))^2<3$ a $H_2(p)<19/20$, kde $H_2$ je binární entropie.

Dostáváme $F_m\le F_{m-1}+3\cdot2^{19m/20}$. Pro $m<4$ stačí triviální odhad, dále indukce využije $7\cdot 2^{-19/20}<4$. Přesný certifikát entropie je $10000^{10000}<2^{9500}6309^{6309}3691^{3691}$. [Kontrola](check.py) ověřuje nerovnosti celými čísly a velikosti obou skupin pro $4\le m\le400$. Důkaz indukcí platí bez omezení.

**Důsledek pro 5.24.** Pro hloubku $D=d_N$ z [5.24 §§1–2](../../../docs/phase5.24-report.md#L7-L37) platí $2^D\le3^D=O_{S,r}(N^{1/1024})$ z tamních definic. Počet značek $2^D\mid x_t+1$ s
$$x_t+1\le 2^D N^{21/20}$$
je tedy $O_{S,r}(N^{0{,}999})$ už počítáním **všech** stavů pod touto mezí. Exponent je nejvýše $(19/20)(21/20+1/1024)=0{,}998427734375$. Zaokrouhlení výšky na další mocninu dvou přidá konstantu. To zlepšuje $25/24$ na $21/20$ při uvedené malé hloubce. Obecná dvouparametrová nerovnost (1) v 5.24 má nadále samostatnou hodnotu. Nejde o rekord řídkosti. [Rukopis o kompresi intervalů, §6 a §8.1](https://rstation.ai/problems/collatz/papers/28/v2) uvádí silnější odhady pro obecné intervaly. Zde jde o samostatný důkaz s malou explicitní konstantou a použití v repozitáři.

**Co přesně ještě chybí.** Sečtením po dyadických intervalech dostaneme i z původní 5.15 konečný součet $1/x_t$. Odtud je logaritmická korekce omezená a součin $3x_t/(3x_t+1)$ má kladnou limitu. Tento fakt spojuje dopřednou a zpětnou větev. Neomezuje však shora $q_t\log3-t\log2$. V 5.18–20 mohou vysoká okna stále tvořit buď četné přechody, nebo soustředění v dlouhých vlnách. I kdyby se podařilo vyloučit druhou možnost, první stále není spor.

U [5.21 §3](../../../docs/phase5.21-report.md#L38-L49) lze ověřit čtvercovou mez přímo. Pro vybrané počty $d_i$ s celkem $W$ z celkového $F$ platí $d_i\le\rho(F-W+\sum_{j<i}d_j)+e$ při vstupním odhadu (1). Vynásobení $d_i$ a součet dává $(1+\rho/2)\sum d_i^2\le \rho(FW-W^2/2)+eW$. To neomezuje součet mnoha malých podílů pod požadovaný práh.

### Proč 5.23–26 nic definitivně neuzavírají

V [5.23, větě 2](../../../docs/phase5.23-report.md#L72-L116) je $\Omega$ kompaktní množina limit empirických měr a $U_D=-1+2^D\mathbb Z_2$ současně otevřená i uzavřená. Proto $\limsup_N H_D(N)/N=\max_{\mu\in\Omega}\mu(U_D)$. Vyberme maximalizátory pro rostoucí $D$ a konvergentní podposloupnost. Pro každou pevnou menší hloubku je limitní míra jejího okolí alespoň limitou maxim. Spojitost míry shora dá totéž pro průnik $\{-1\}$. Opačná nerovnost platí pro každou míru přímo. Tím je zdůvodněno maximum bez nepřípustné záměny limit. Pro pohyblivou hloubku z toho dostáváme jen horní mez. Formulaci „strictly stronger“ chápu jako rozdíl mezi nulovým a malým atomem u obecných měr. Existence pozitivního celočíselného zdroje, který by tyto vlastnosti rozlišil, prokázána není.

V 5.25 zpětný krok s jedním lichým vstupem dovoluje pro každý lichý cíl nesoudělný se třemi dvě ze tří přípustných mezer do šesti, které zachovají nesoudělnost se třemi. Po $m$ opakováních existuje $2^m$ cest a jen $5m+1$ časů. Při stejném čase musejí být zdroje různé díky determinismu. Tím je doložen skutečný konečný mechanismus, který nedovolí ztotožnit určený konec s jediným zdrojem. V 5.26 se navíc rozdělí reálná a binární souřadnice. Sledovat pouze dokončené exkurze je nebezpečné, protože poslední může tvořit téměř celé dosavadní pozorování. Žádný z těchto příkladů nespojuje všechny souřadnice jednoho kladného zdroje po nekonečný čas.

## 5. Zpětné větve a menší zdroje

### 5.27–36. Rozhoduje první vstup

Zde je potřeba rozlišit tři různé externí vstupy. [F v 5.27](../../../docs/phase5.27-report.md#L5-L15) požaduje dolní hustotu návštěvníků nejméně $c_0/y$ se **stejným** $c_0>0$ pro všechny příslušné neperiodické liché cíle nesoudělné se třemi. Pouhá kladnost pro každý cíl zvlášť nestačí. [5.28–30](../../../docs/phase5.29-literature-audit.md) dále používají existenci přirozených hustot, identifikaci vážených limit a zákon zpětných cest. [JF v 5.33–34](../../../docs/phase5.34-literature-audit.md) vyžaduje uniformní dolní mez i po určení celkového součtu exponentů v centrálním pásmu. Z dolní meze pro součet přes všechna pásma tento závěr neplyne. Nepovažuji tyto vstupy za ověřené jen proto, že na ně odkazuje předchozí fáze. Zvláště u pracovních rukopisů je hodnocení podmíněné.

Při pevném kořeni se váha délky $k$ s celkovým exponentem $B$ násobí $3^k2^{-B}$. Po dělení cílem je to převrácená hodnota zdroje krát součin korekcí. Odečtení jediné sledované větve v [5.27 §1](../../../docs/phase5.27-report.md#L17-L36) je nezbytné. Zbylí předci ve stejné hloubce jsou nesrovnatelní, jinak by cíl měl vlastní návrat. Jejich množiny návštěvníků jsou disjunktní. Pro libovolnou konečnou podmnožinu lze použít F, potom supremum konečných součtů. Není zapotřebí předpokládat spočetnou aditivitu přirozené hustoty. Přírůstky po jednotlivých místech se rovněž sečtou nejvýše na 1. Kladná limita součinu z 5.15 tak zaručuje stejnoměrnou Cauchyovu podmínku pro posunuté profily v §2. Profil může pořád jen přenášet starou větev.

**Co zůstane bez F.** V [5.31 §4](../../../docs/phase5.31-report.md#L43-L65) shodné slovo délky $k$ vynutí $v\equiv x_j\bmod 3^k$. Pro dostatečné $k\ge j$ je $x_j<3^k$ a mezi bočními rodiči chybí právě tento zástupce. Do $H=(3^k)^{2/(1-\alpha)}$ proto součet $1/v$ nepřekročí $(1+\log H)3^{-k}$. Nad $H$ stačí řídkost z 5.15 a nejvýše logaritmicky mnoho rodičů jednoho cíle do dané výšky. Výsledek $O((1+k)3^{-k})$ po započtení vah dává exponenciální ztrátu v rozsahu tamní (2). Pokud do součtu vrátíme $x_j$, klíčový krok selže. Právě zde je matematický rozdíl mezi kopírováním a rozmanitými novými vstupy. Ani vyloučení všech blízkých kopií z 5.32 nedává horní mez na celou novou hmotu.

V [5.36 (3)](../../../docs/phase5.36-report.md#L25-L32) se odměna za nezávislé konečné certifikáty sčítá v měřítku $G_i/x_i$. Je-li $G_i$ jen konstantní, součet je podle 5.15 konečný. Dokonce i libovolně velké hodnoty na řídké podposloupnosti nemusejí vést k rozporu. Rozhodující by byla dostatečně velká **vážená suma**. Tím se vysvětluje opakování B.

### 5.37–39. Co obstojí po opravě

Položme $P=\{p\text{ liché}:v_2(3p+1)\in\{2,3\}\}$. Každý lichý zdroj se po konečně mnoha krocích s exponentem 1 dostane k vrcholu $q$ s exponentem alespoň 2. Při exponentu alespoň 4 má $(q-1)/4$ stejný obraz a o dva menší exponent. Iterací vznikne člen $P$ ve stejné komponentě. Je tedy legitimní zvolit nejmenší nekonvergující $p\in P$, pokud nějaký existuje. Žádný menší člen $P$ se s ním nemůže setkat. Naopak při platnosti domněnky postačí setkání s 1. **Existence libovolného konečného okna s libovolnou příchozí hloubkou pro každý $p>1$ v $P$ je přesně původní problém.** V [5.39, tvrzení E](../../../docs/phase5.39-report.md#L75-L83) je vhodné definovat minimum prázdné množiny jako $+\infty$.

Původní větu A z 5.38 lze zesílit. Pro $y=U(p)\equiv1\bmod3$, $y>1$, $p=(4y-1)/3$, $D=v_3(y-1)$ a setkání menšího člena $P$ po $r\ge1$ krocích s bodem $i$ na počátečním stoupání z $y$ vychází **$r-i\ge D+2$**. Poslední zpětný exponent je nejméně dvě, takže poslední formální hodnota v bodě 1 již nemusí být celá. Tím získáme jeden krok navíc. Svědek $121\to91\to137\to103$ dokazuje ostrost. Pro $D\ge244$ dokonce platí $r-i>D+32$ díky konečné kontrole malých pomocných hodnot. [Úplný důkaz, přesné hypotézy a dopad na CRT](LAG.md).

[Nezávislé sčítání](records.cpp) dostalo všech 15 rekordů $J_\infty$ pod $10^8$. Poslední je $p=85387433$, zpoždění 69, první společný stav 39772919. Tato jediná hodnota vyvrací univerzální okna $J(p)\le c\ln p$ pro $c<69/\ln(85387433)$. Nevylučuje asymptotickou mez s výjimkami. Naproti tomu konstrukce 5.39 C dává nekonečně mnoho výjimek, ale jen pod její přesnou hranicí $c_D\ln6+c_J(2+\lambda)\ln2<1$, $\lambda=\ln(4/3)/\ln(3/2)$. Případ $c_J=0$ se v důkazu koroláru C1 pokryje volbou $J=1$ a monotónností oken. Samotný předpis $J=\lfloor(c_J/c_D)D\rfloor$ by tehdy vyšel nula mimo hypotézu C. Výrok s logaritmickou mezí implikuje domněnku, přísnou logickou neekvivalenci nepovažuji za dokázanou.

## 6. Cyklová větev 5.40–47

### Přenos od definice po větu

V [připnutých definicích](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/Defs.lean#L37-L66) jde o zkrácenou mapu $T$ a dosažení 1 nějakou iterací. [numLocalMin](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/Statements.lean#L52-L55) počítá liché hodnoty se sudým cyklickým předchůdcem. Vstup do lichého běhu je právě místní minimum. Perioda $p$ nemusí být primitivní, protože věta kvantifikuje přes všechny kladné periody včetně nejmenší. Vyloučení 1 a 2 odstraňuje celý triviální cyklus. Mezi „pod $2^{71}$“ a „nejvýše $2^{71}$“ není mezera, rovnost řeší 71 půlení.

1. Pokud cyklus obsahuje hodnotu z ověřeného rozsahu, determinismus a hX jej nutí obsahovat 1. Každý netriviální cyklus proto leží celý nad mezí.
2. Pro pevné $m$ omezí [mOK3D_sound_eff](../../../lean/MCycles/NoRhinEff.lean#L121-L164) počet lichých kroků zdola a přes ceilOK shora. Zkontrolované racionální intervaly a Fareyův průchod redukují poměr periody k počtu lichých na seznam tvarů. Neúspěch průchodu by zanechal zakázanou značku (0,0). Pro každý zbývající tvar je vyžadován platný certifikát sporu s mezemi vzestupů. Pouhý seznam nalezený generátorem by nestačil.
3. [Gelfond100](../../../lean/MCycles/Gelfond100.lean) spolu s převodem na EffMeasure nahrazuje předpoklad RhinBound. [NoRhin113](../../../lean/MCycles/NoRhin113.lean#L29-L65) přidává 112 a 113. Pro 114 přibývá [grid3_114_ok](../../../lean/MCycles/Grid3_114.lean), data114_ok a kontrola stropu. [Poslední implikace](../../../lean/MCycles/NoRhin114.lean#L19-L40) spojí dolní mez 114 s vyloučením rovnosti. Podrobnosti o archivních úlohách a zdrojové shodě obsahuje [reprodukce](REPLAY.md).

Klíčový rozdíl vůči 5.40 je omezení sousedních vzestupů společně. Změna vstupní výšky sama neodstranila problematický konvergent se jmenovatelem 205632218873398596256. V 5.41 se u 92 po přidání dvou vzestupů změní výsledek odhadu. Pro 114 je kritický další bod se třemi vzestupy. Počet minim a počet lichých kroků nelze zaměňovat.

### Nezávislá úplná kontrola sedmi třívzestupových mezí

Nechť $n=2^ka-1$ je liché, $0<n<2^N$, $a$ liché a $A=N-k$. Po prvním vzestupu následuje $l=v_2(3^ka-1)$ půlení. Další vzestup má délku $j$ a další mezera délku $t$. Při délce třetího vzestupu $b$ platí
$$3^ka+2^l-1=2^{l+j}a_1,\qquad 3^j a_1+2^t-1=2^{t+b}a_2.$$
I kdyby se v testu nepožadovala lichost $a_1$, vynucuje ji druhá rovnice. Sudé $a_2$ dává nanejvýš podhodnocenou délku posledního vzestupu. Vyhledávání skutečných maxim tedy postačuje.

Předpokládejme $k+j+b>B$, dejme $K=k+j$, $w=B+3-N$ a $c_u=3^{-u}$ v příslušné binární třídě. Vyloučení $a_1$ dává
$$a\equiv X-Y\pmod{2^{l+j+t+b}},\qquad X=c_k(1-2^l),\quad Y=2^{l+j}c_K(2^t-1).$$
Protože $t\ge1$, exponent je alespoň $M=l+A-1+w$. Pro $A=0$ je jen $a=1$. Pro $l\ge A$ nebo $j\ge A$ určuje první rovnice $a$ už modulo $2^A$, kde pro všechny $l\ge A$ stačí jediný zástupce $l=A$. Tyto kraje program počítá přímo.

Uvnitř máme $1\le l,j<A$ a $d=N-K-1\ge0$. Položme $P=l+A-1$. Vzhledem k $0<a<2^A\le2^P$ se horní $w$ bitů $Y$ po posunu o $P$ musejí rovnat horním bitům $X$ nebo jejich předchůdci modulo $2^w$. Je to obyčejná půjčka při odečítání. Klíč pro $Y$ je $\lfloor c_K(2^t-1)/2^d\rfloor\bmod 2^w$. U všech $t\ge d+w$ se **celé** $Y\bmod 2^M$ nemění. Stačí tak jedna tabulka pro všechny dotazy. Po shodě kódu se v [rises.py](rises.py) vypočte nejmenší zbytek $X-Y$ modulo $2^M$, zahodí se nepřípustná výška a z kandidáta se znovu spočtou skutečné délky. Žádné rozhodnutí nestojí na pravděpodobnosti kolize. Přesnost předpočítaných inverzí $2N+w+2$ bitů překrývá všechna použitá okna.

| $N$ | ostré $B_3(N)$ | délky na svědkovi |
|---:|---:|---|
|731|747|151 + 570 + 26|
|767|785|501 + 136 + 148|
|845|866|66 + 163 + 637|
|1185|1203|607 + 71 + 525|
|1244|1268|36 + 895 + 337|
|1371|1390|751 + 173 + 466|
|2141|2159|1240 + 707 + 212|

Pro každé $N$ byl vyloučen součet nad $B$ a nalezen vstup přesahující $B-1$. Jeho délky se ověřily krokováním $T$. U posledního bodu vyšlo i stejné číslo jako v archivu. Nezávislost je na úrovni implementace a přímé rekonstrukce kandidáta. Binární okno je příbuzné [Join3.key](../../../lean/MCycles/Join3.lean#L319) a [ověření 5.42](../../../results/phase5.42/verify.py). Není to druhý nezávislý důkaz všech ostatních částí cyklové věty.

**5.45–47.** Přísně seřazený seznam přípustných navzájem různých klíčů o přesné velikosti konečné domény pokrývá celou doménu jen tehdy, když klíč zahrnuje i identitu položky a hodnota je jednoznačně ověřena. Samotný počet nebo kontrolní součet nestačí. Z [5.47](../../../docs/phase5.47-report.md) vychází při $N=845$ z měření Join3 1359,52 CPU s, z toho 1071,44 s jádra. Poměr vůči modelu C′ je 0,85–1,33 při CPU proti CPU, 0,75–1,25 pro jádro. Interval obsahuje 1 a zůstává pod cílem 1,5. Není to statistický interval spolehlivosti. U 1371 je i základna přepočtená z jiného stroje. Nelze z toho odvozovat asymptotickou nemožnost rychlejšího ověření.

## 7. Chyby, nepřesnosti a jejich dopad

| Místo | Nález | Oprava a rozsah dopadu |
|---|---|---|
| [5.38 §3, ř. 39](../../../docs/phase5.38-report.md#L39) | Součin samotných $4^{-h_i}$ se obecně nerovná $2^{a_j-a_0}$. Pro $p=13$ je $U(p)=5$, $a(5)=4$, ořez dává 1. Odstraněný faktor je $1/4$, zatímco poměr krajů je $2^{2-3}=1/2$. | Správně je $\prod 4^{-h_i}=2^{\sum_i(a_{i+1}-g_i-1)}$. Poměr krajů plyne **přímo** dělením identit $3F^j(p)+1=2^{a_j}\rho_j$ a $3p+1=2^{a_0}\rho_0$. Test poklesu i věta A přežívají. |
| [5.38, ř. 7](../../../docs/phase5.38-report.md#L7) | Tvrzení, že každý konkrétní člen neomezené rodiny jednou klesne, není doloženo. | Uvádět jen ověřené příklady a pevné konečné přežití. Ani změna počátku mezi testy, ani existence konečné předepsané části nezaručuje pozdější pokles všech členů. |
| [5.39, důkaz E1](../../../docs/phase5.39-report.md#L27-L32) | „Pod $p$ právě když $j\ge j^*$“ je nepravdivé. $97\to73\to125$ pod $F$, přitom $j^*=1$. V témže odstavci se pro první stoupání bez omezení použije $p=(4y-1)/3$, ač může platit $p=(8y-1)/3$. | Použít jen implikaci $F^j(p)<p\Rightarrow j\ge j^*$ a existenci v $j^*$. Pro první vnitřní bod stačí $(8x_i-1)/3>(8y-1)/3\ge p$. První možný štítek zůstává stejný. |
| [5.36, úvod a §1](../../../docs/phase5.36-report.md#L3-L14) | Úvod mluví o největším konečném součtu. V definici je správně supremum. Žádné konečné optimum tohoto typu neexistuje. | U kořene nesoudělného se třemi existuje nekonečně mnoho přípustných exponentů dávajících rodiče nesoudělného se třemi, periodicky modulo 6 podle $2^ey\bmod9$. Mimo konečně mnoho užitých prvních hran a jednu zakázanou lze přidat další kladnou jednopísmennou větev. Porovnání do konstanty a konečná aproximace nejsou dotčeny. |
| [5.43](../../../docs/phase5.43-report.md#L3-L12), [preprint](../../../docs/preprint/main.tex) | „Pouze hX“ lze snadno zaměnit za bezpodmínečné ověření. Starší texty uvádějí různé stavy generátorů a sestavy. | Uvádět plnou implikaci a konkrétní běh 5.44. Z jiných publikovaných či neformálních hodnot automaticky neplyne srovnatelný stupeň kontroly. |
| [5.47](../../../results/phase5.47/verify.py#L38-L49) | Samostatné volání ověřovače na čerstvé kopii vyžaduje rozbalené logy a generátory přepisují pracovní kopie. | Spustit dodaný reproduce.sh v izolovaném úplném stromu. Logy jsou v archivu. Žádná ztráta dat ani rozpor čísel. |

Dřívější opravy zohledňuji v aktuálním znění. Příklady zahrnují podmínku $r\ge1$ přidanou v [ffaff21](https://github.com/Polik9000/Collatz-conjecture/commit/ffaff21), korekci nákladů o tři řády v [5.45 §5.2](../../../docs/phase5.45-report.md#L332) a oddělení času CPU od času jádra v [84bf99b](https://github.com/Polik9000/Collatz-conjecture/commit/84bf99b). Nejde o nové chyby finálního výpočtu. V posuzovaných klíčových krocích jsem nenašel důkaz domněnky skrytý za chybným označením NO-GO ani chybu, která by sama vyvracela hlavní cyklovou implikaci.

## 8. Originalita a doporučené pořadí dalších prací

**Priorita má různé významy.** Paritní kódování a afinní iterace jsou klasické. [Rozier a Terracol](https://doi.org/10.1016/j.disc.2026.115167) a [jejich rukopis](https://arxiv.org/abs/2502.00948) jsou nutný výchozí bod pro paradoxní okna. Reprodukce soupisu má kontrolní hodnotu. Řez ve fázi 3, okna odchylek v 5.8, vážený odhad 5.12 a vyřazení bočních kopií 5.31 jsou vhodní kandidáti na samostatná lemmata. U žádného jsem neprokázal literární prioritu. U prvočísel je nutné srovnat přesný typ váhy i s [prací o návratech prvočíselných mocnin](https://rstation.ai/problems/collatz/papers/138).

Pro cykly jsou srovnávacími body [Hercherova práce o 91](https://arxiv.org/abs/2201.00406), [oprava](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/corrigendum.pdf), [Bařinův výpočet](https://doi.org/10.1007/s11227-025-07337-0), [Alick](https://github.com/justinalick/collatz-m-cycles-101-lean/tree/d18959450f9acb5c0fa8c54310bc799a636d7db4) a [Marshall](https://github.com/LeeMarshall1113/collatz-m-cycles/tree/4c5dfafd793e408578ef41d1608aee876587e40d). Oproti převzatému formálnímu základu 111 je přínosem kontrola 112–114, nový ověřovač a konkrétní certifikáty. Důkaz Gelfondovy meze je převzatý. Marshall rozlišuje vyšší výpočetní výsledky od formálního důkazu. Existují i [sekundární zprávy o tvrzení do 130](https://vibemathlab.com/news/collatz-conjecture-m-cycles-130-density-claim-2026-12), jeho primární podklady se mi nepodařilo prověřit. Žádné tvrzení o světovém rekordu nepovažuji za dostatečně podložené.

| Směr | První rozhodující test | Kdy práci ukončit nebo změnit |
|---|---|---|
| 1. Nezávislá kontrola 114 | Zafixovat zdroje, nástroj a manifest. Na jiném stroji přehrát MCycles114 včetně výpisu axiomů. Nechat rozebrat matematický přechod od tvarů k omezení vzestupů. | Dokud není prokázána odlišnost vůči vyšším veřejným tvrzením, prezentovat výsledek jako konkrétní formální rozšíření. |
| 2. Levnější certifikát | Oddělit výpočet kandidáta modulo $2^M$ z tohoto auditu od ověření úplnosti seznamů. Na 325 a 845 měřit celou cestu v jádře i spotřebu paměti. Testovat vynechaný prvek, duplicitu, hraniční mezery a B−1. | Pokud stále dominuje plošný průchod nebo chybí důkaz úplnosti, nezačínat nákladný běh pro 115. |
| 3. Zpoždění při příchodu menší dráhy | Formalizovat větu 1 z LAG.md. Poté minimalizovat pomocné prahy věty 2 podle možných posledních exponentů. Zkoumat, zda lze získat rostoucí přídavek bez předpokladu konvergence všech malých čísel pro každý práh. | Samotné vyřazování dalších krátkých cest ztěžuje hledání menšího zdroje. Pro důkaz je současně nutný nový mechanismus zaručující existenci delší cesty. |
| 4. Pevný zdroj a výška | Využít zesílení v §4 a podmínit vysoké návštěvy tím, že následují po dřívějším vstupu stejné dráhy. Cílem je odhad i nad rostoucím prahem, rovnoměrný při všech velkých horizontech. | Jakmile odhad znovu jen spočítá nízké stavy nebo dovolí jiný počátek pro každé N, nezavírá mezeru. |
| 5. Zpětná aritmetika bez přenášené hmoty | Odděleně auditovat F, JF a limitní věty pro pevný kořen. Pak spočítat disjunktní konečné rodiny z 5.36 a testovat přímo součet $G_i/x_i$, včetně rodin z 5.35 jako negativní kontroly. | Kladný přírůstek v každém místě ani vysoký počet reprezentací sám nestačí. Bez dolní meze na dostatečně velký celkový součet jde jen o další nutnou podmínku. |

Za nejlépe připravený výstup pro odbornou kontrolu považuji cyklovou implikaci a ostrou mez pro tři vzestupy. Pro vlastní další matematickou práci je přístupnější věta o zpoždění. Pokud je cílem výhradně celá domněnka, samotné navyšování počtu minim ani další sčítání podmíněných vět B nemá vyřešený přechod k univerzálnímu závěru.
