# Které předpoklady vstupují do M2 a M3

Všechny limity u jednotlivých cílů začínají volbou jednoho pevného kladného lichého cíle. Výjimky, u nichž cíl smí růst, mají výslovný supremální odhad. „Bez návratu“ znamená $U^jz\ne z$ pro každé celé $j\ge1$. U konečné masky se naopak zakazují pouze časy $1,\ldots,K$. Zkratky M2, M3 a M4 pocházejí z [X](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/MEETINGS.md).

## 1. Přímá cesta a externí kontrola

| Krok | Co přesně stačí | Kde se to prokáže |
|---|---|---|
| Společná míra obou řezů | Lichý cíl bez návratu. Při návratu se musí použít $H^*$. | [Rovnost (1) a rozklad návratů](NORMALIZACE.md) |
| $(B-H)/N\to0$, existence $D_z$ | Krátké úseky z vysokých lichých zdrojů, projekce ternární míry a první řádek [slabších odhadů](SLABSI.md). | [Věta 1](PRENOS.md) |
| Jednotná mez $h_t(y)\le C$ | Zákaz návratu do $t$ a druhý řádek slabších odhadů. Cíl může růst. | [Věta 2, (14)–(17)](HLADINY.md) |
| $h_t(z)\to\delta D_z$ | K předchozímu se přidá pevnost cíle, aby konečné zdroje zmizely. | [(18)–(19)](HLADINY.md) |
| Lokální M2 | Stejnoměrná integrovatelnost ternárních hustot, (T) a kontrola partnera dle §2 níže. | [§1 o setkáních](SETKANI.md) |
| První setkání v konečné množině až na malý zbytek | Rozptýlení značky, mez pro označené vysoké zdroje, maskovaná horní mez a rozpočet $\sum h_K\le 5(K+1)$ pod řezem. | [(11)](PRENOS.md), [(13)](HLADINY.md), [(25)](SETKANI.md) |
| Globální M2 | Lokální M2 na pevných cílech a (25). | [§2 o setkáních](SETKANI.md) |
| M3 jako limita konečných měr | K prostorové kontrole přibude časová bilance z §3 níže a lokální M2. | [(26)–(30)](SETKANI.md) |
| Kladnost jedné divergentní komponenty | Na ní stačí jediné $D_z>0$ a kladný součin podél jejího ocasu. | [(20)](KLADNOST.md) a [§4 o setkáních](SETKANI.md) |
| F pro přirozenou dolní hustotu a JF | Zvláštní odhad při pevném součtu (J0) stačí pro obojí. F má také samostatnou cestu v [B]. | [Důkaz (34)](JF.md), [kontrola Lean](LEAN.md) |

Přímá cesta k M3 tedy nepotřebuje přirozenou hustotu, žádné předepsané centrální pásmo ani samostatnou větu o inverzní nekonečné cestě. Analytický vstup T14 je obecná věta o konečných ternárních rozděleních, nikde v ní nevystupuje osud zadaného kladného startu. První dva řádky [tabulky oslabení](SLABSI.md) rozlišují skutečnou spotřebu rychlosti. Mluvíme o postačujících souborech vstupů a o místech jejich použití. Logická nezbytnost každé z těchto hypotéz pro pravdivost závěru není známa.

## 2. Kontrola partnera v M2 se dá ještě oslabit

Pro lokální výrok v součtu přes hladiny lze nahradit $\sup_t h_t(z)<\infty$ podmínkou
$$
 \lim_{L\to\infty}\limsup_{K\to\infty}
 \frac1K\sum_{t=1}^K h_t(z)^2{\bf1}_{h_t(z)>L}=0. \tag{I}
$$
Skutečně pro jednostranné ceny $0\le e_t\le h_t(z)$ platí
$$
 \frac1K\sum_{t\le K} e_t h_t(z)
 \le \frac{L}{K}\sum_{t\le K}e_t+
 \frac1K\sum_{t\le K} h_t(z)^2{\bf1}_{h_t(z)>L}.
$$
Pro libovolnou toleranci zvolíme nejprve $L$, pak dost malou cenu $\xi$ postupných řezů v [§1](SETKANI.md), až pak $K\to\infty$. Při $e_t$ se součtem $o(K)$ stačí pevné $L$ a pak $L\to\infty$. Všechny kroky s platbou za partnera mají právě tuto podobu. Při počítání na zbývajících dvojicích máme přímo součinovou majorantu. Podmínka (I) je skutečně slabší na úrovni posloupností, například hodnoty $j$ v časech $2^j$ a nuly jinde jsou neomezené, ale součet čtverců do $K$ je $O((1+\log K)^3)$.

Opačný problém je v (T). Bez (T) argument M4 z rychlých příchodů dává pouze $\liminf(B-H)/N\ge0$. Pro uzavření průměrovaného argumentu používáme i opačné znaménko. Přímý důkaz (8) toto znaménko dodává před jakýmkoli použitím M4. Samotné (I) nenahrazuje stejnoměrnou mez pro pohyblivý cíl v důkazu lokalizace.

## 3. Menší časový vstup pro M3

Izolujme poslední potřebný údaj. Při (25) a lokálním M2 stačí, aby pro každý pevný divergentní $z$ existovalo
$$
 a_z=\lim_{K\to\infty}\frac1K\sum_{t=1}^K\Phi_t(z),
 \qquad
 \sum_{z\ {\rm divergentní}} W_\infty(z)^2a_z=A .
$$
Dále se vyžaduje zanedbatelnost konečných striktně předperiodických částí po dělení $K$ a diagonály, jakož i případů s pevným periodickým cílem. Pro první stačí (I), protože pro každý pevný počet posledních časů je součet čtverců dělený $K$ nejvýše součet příspěvku $O(L^2/K)$ a ocasu z (I). Pro zbývající dvě stačí $\sum q^{-2}<\infty$ a maska. Pro každý $u<1$ se v součtu do $\lfloor Ku\rfloor$ mohou $W_{K-t}(z)^2$ nahradit stejnoměrně limitou. Nezápornost $\Phi_t$ a její Cesàrova limita omezí poslední pruh $uK<t\le K$ po dělení $K$ hodnotou $(1-u)a_z+o(1)$. Dostaneme časovou distribuční funkci $Au$ postupem z [§5](SETKANI.md). K tomuto kroku není nutná bodová konvergence každého členu.

**Alternativa přes (V).** Předpokládejme vedle (I) pro každý pevný divergentní cíl
$$
 K^{-1}\sum_{t<K}|h_t(z)-\delta D_z|\to0, \tag{V}
$$
dále (27), (29) a uvedený prostorový řez. Ořezáním na $h_t\le L$ plyne z (V) konvergence průměru čtverců k $\delta^2D_z^2$, protože na této části je rozdíl čtverců nejvýše $(L+\delta D_z)$ krát absolutní odchylka. Zbytek kontroluje (I) pro $L>\delta D_z$. Funguje to také pro každého pevného rodiče a konečnou změnu počátku indexování. U přechodu z rozsahu $t<K$ na $t\le K$ plyne $h_K^2/K\to0$ opět z (I).

Pro konečnou množinu rodičů $F$ položme $R_t=h_t(z)-\sum_{v\in F}c(v)h_{t-1}(v)\ge0$. Ocas čtverců v (26) je nejvýše $h_t(z)R_t$. Jeho horní Cesàrova limita je nejvýše
$$
 L\delta\left(D_z-\sum_{v\in F}c(v)D_v\right)
 +\limsup_K K^{-1}\sum_{t=1}^K h_t(z)^2{\bf1}_{h_t(z)>L}.
$$
Nejprve vyčerpáme rodiče při pevném $L$ podle (27), potom použijeme (I). Vyjde $a_z=\delta^2(D_z^2-\sum_{Uv=z}c(v)^2D_v^2)$. Rovnice (29) nyní přesně identifikuje $A$. Tato cesta nepředpokládá společný násobek $D_y$ jako horní mez pro všechny členy všech větví. Hlavní důkaz dostává přímo silnější (12) a (28). Ani v jedné cestě se neodvozuje druhý moment pouze z prvního.

**Kladnost.** Z $m(z)=W_\infty(z)D_z$, jeho monotónnosti na každém ocase a (29) plyne, že $b_C>0$ právě tehdy, když v $C$ existuje alespoň jeden lichý bod s $D_z>0$. Na každém divergentním ocase leží lichá jednotka. Mez (20) a (8) zajišťují její kladnou váženou hustotu. Alternativně F stačí při započtení kladné společné dolní meze na $W$ pro neopakující se dráhy. Rekurence pro počet stavů do $2^k$ v [§4](SETKANI.md) má absolutní konstanty, tedy $\sum 1/x$ je na všech těchto drahách omezen jednou konstantou. Každý návštěvník divergentního cíle má takovou dráhu. Kladnost hmotnosti komponenty sama nevytváří horní mez, která by její existenci vyloučila.

## 4. Co by se převzalo spolu s citací

[B] a [E] v tomto odstavci jsou [dva primární rukopisy](NORMALIZACE.md), nikoli oponentura projektu. Číslování podle jejich zdrojových značek chrání proti změně sazby.

| Výrok | Předpoklady a použití | Omezení závěru |
|---|---|---|
| [B] prop:ct-weighted-density, thm:ct-natural-density-upgrade | Pevný kladný cíl, první zásah v $T$, všechny zdroje. Přechod mezi logaritmickou a přirozenou hustotou vyžaduje pro silnější směr další důkaz. | Pro $B$ stačí logaritmický výrok a rozklad zdrojů podle mocniny dvou. |
| [B] prop:ct-time-law, lem:ct-endpoint-tail, thm:ct-canonical-identification | Identifikace používá výjimky nulové logaritmické hustoty mezi lichými zdroji, exponenciální ocas, přepočet prvního zásahu a návratový faktor. | Citace celé identifikace již obsahuje zákon hodin podle zdroje. Sama netvrdí bodovou limitu jednotlivých $\rho_k$. |
| [B] thm:ct-inverse-height-clock a 5.30 §§1–2 | Pevný jednotkový kořen bez návratu. Přenos pravděpodobnosti pokračující cesty na konečné cesty používá společnou dolní mez. Nejednotkové listy vyžadují zvláštní přesun $q\mapsto4q+1$ s vahou dělenou čtyřmi. | Jiný zákon než prop:ct-time-law. V hlavním důkazu se nepoužívá. |
| [B] thm:ct-inverse-linear-basin-floor, lem:ct-packing, prop:ct-first-hit-depth-bound | Dolní mez pro jednotky, absolutní porovnání vážené a nevážené hustoty, výběr jednoho předka s exponentem nejvýše 6. | Výstup $64D_z/b_*$ se týká první návštěvy. Pro plnou hladinu je nutná maska nebo součet přes návraty. |
| [B] prop:ct-basin-boundary, lem:ct-cylinder-head-mass, prop:ct-masked-energy-cut | Vyloučení všech malých předků včetně času nula, absolutní rozpočet první mocniny a maskovaná mez. | Řez podle koncového stavu neidentifikuje místo první synchronní rovnosti. |
| [E] prop:marked, thm:envelope, cor:integer, cor:cylinders | Značený průměr používá omezenou nezápornou periodickou funkci podporovanou na lichých jednotkách, příslušnou větu pro zdroje a jejich hodiny. Stopa v kladném celém bodě je $\delta G_z zD_z$. | Po dělení $z$ bez návratu dostaneme (V). Rovnost reprezentantů skoro všude by sama nestačila. Značka $L_M$ v našem důkazu nemusí být periodická. |
| [fourier_wren, čl. 10 v3](https://rstation.ai/problems/collatz/papers/10/v3), věty 1 a 2 | Společný zákon při předepsaném součtu vyžaduje kontrolu oscilace jednotlivých řezů. | [Dodatek JF](JF.md) využije jen blízké přesnosti z (J0) a ošetří i poslední kratší blok. |

Formální kontrola původních výroků a přepočtu je popsána v [LEAN.md](LEAN.md). Rozdíl mezi logickou a počítačovou kontrolou je podstatný zvlášť u posledního řádku, kde je formalizován vstup (J0) a přenos do centrálního pásma je dokázán v textu.
