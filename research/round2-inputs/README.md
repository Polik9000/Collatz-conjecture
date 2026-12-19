# Směr 23 · Co stačí pro váhy zpětných cest

**Odpověď na [zadání V](https://github.com/Polik9000/Collatz-conjecture/blob/fb81e2a99ba154734cca9e01ee817cf6e86436e2/research/astra-review/06-synthesis/prompts/03-inputs.md) je ano.** Pro každý předem zvolený kladný lichý cíl $z$ bez kladného návratu vychází
$$
 \sup_{t\ge0} h_t(z)<\infty,\qquad
 \lim_{N\to\infty}\frac{B(N)-H(N)}{N}=0.
$$
Přímý důkaz užívá z odborných analytických výsledků jen Taovu propozici 1.14 o míchání ternárních zbytků. Větu o hodinách pro jednotlivou hloubku ani pro jednotlivou nekonečnou inverzní cestu nepředpokládá. Neužívá ani výjimečnou množinu ze zákona prvního zásahu podle velikosti zdroje. Navíc dává **bodovou limitu**
$$
 h_t(z)\longrightarrow \frac{\ln(4/3)}2D_z,\qquad
 \frac{B(N)}N,\ \frac{H(N)}N\longrightarrow\frac{\ln(4/3)}2D_z .
$$
Jde o výsledky a důkazy předložené k oponentuře. Následující text rozlišuje vlastní odvození, převzaté věty a kontrolu počítačem. Neobsahuje řešení Collatzovy domněnky ani tvrzení o prvenství.

## Přesný význam

Na kladných číslech $T$ půlí sudá a posílá lichá na $(3x+1)/2$. Na lichých je $U(x)=(3x+1)/2^{a(x)}$ s $a(x)=v_2(3x+1)$. Jeden krok $U$ odpovídá $a(x)$ krokům $T$. Definujme
$$
 W_t(q)=\prod_{i<t}\frac{3U^i q}{3U^i q+1},\qquad
 h_t(z)=\sum_{U^t q=z}\frac{W_t(q)}q,\qquad H(N)=\sum_{t=0}^N h_t(z).
$$
Zdroje $q$ jsou kladné liché. Při prvním zásahu v čase $t_z(q)$ píšeme $w_z(q)=W_{t_z(q)}(q)$, při neúspěchu nula. Pak
$$
 B(N)=\sum_{q\le (4/3)^N}\frac{w_z(q)}q,\qquad
 D_z=\lim_{X\to\infty}\frac2{\ln X}\sum_{q\le X}\frac{w_z(q)}q .
$$
Zásah v čase nula se počítá. Cíl bez návratu může později vstoupit do cyklu. Pro periodický cíl musí časový řez téže míry počítat jen první zásahy. Plné hladiny mají navíc geometrický návratový faktor, u 1 roven 4. Pro $3\mid z$ je $h_t(z)=0$ od $t=1$.

## Důkaz a jeho závislosti

První tři části stačí k hlavní odpovědi. [Přehled přesných vstupů](VSTUPY.md) obsahuje alternativní kratší předpoklady pro M2 a M3 a kontrolu závislostí původních důkazů.

**Co lze vypustit.** Pro obě směrnice stačí sčítatelnost průměrných odchylek ternárních hustot na dyadických měřítkách. Pro bodovou limitu a globální zákon dvojic stačí sčítatelnost s dodatečnou vahou úměrnou pořadí měřítka. Tu zajišťuje už libovolná pevná kladná mocnina poklesu. Pro kladnost používám zvlášť jednu mocninu větší než $1/2$. Přesné podmínky jsou v [tabulce oslabení](SLABSI.md).

V označení projektu F požaduje společnou dolní mez na dolní přirozenou hustotu návštěvníků řádu $1/z$ pro liché cíle bez návratu nesoudělné se třemi. JF požaduje dolní mez i po určení celkového exponentu v centrálním pásmu. (V) je vymizení průměru absolutních odchylek $h_t(z)$ od $\delta D_z$. Ani jednu z těchto tří vět nemusíme pro hlavní výsledek předpokládat.

| Část | Logický výsledek | Kde je hlavní krok |
|---|---|---|
| 1. [Normalizace](NORMALIZACE.md) | Výpočet od cíle 5, plná i jednotková Haarova míra, oba filtry, návraty a původní cesta přes hodiny zdroje. | Rovnice (1) identifikuje $h_t=\rho_t/z$. |
| 2. [Přenos](PRENOS.md) | Existence $D_z$ i obou směrnic bez předpokladu o časech zásahu. Rozptýlení značky první malé hodnoty. | Dva intervaly logaritmů se po různě dlouhých začátcích dráhy přenesou na stejný interval. Iterace (9) má sčítatelné chyby. |
| 3. [Hladiny](HLADINY.md) | Absolutní horní mez i na konečné masce, potlačení malé části zdrojů pro pevný cíl a bodová konvergence včetně úpravy pro cykly. | (14) odhaduje jednu hladinu časovým oknem. V (16) se okna vejdou vedle sebe. Odčítání sousedních měřítek v (17) brání ztrátě počtem měřítek. |
| 4. [Setkání](SETKANI.md) | M4, M2, prostorová lokalizace, zachování hmotnosti přes všechny rodiče a M3. V §6 navíc lokální M2 pro jednotlivé hloubky. | Rozptýlení značky v (13) a rozlišení prvního setkání od koncového stavu v (25). Pro zesílení v §6 se užije změna celého rozdělení v (31). |
| 5. [Kladnost](KLADNOST.md) | Společná dolní mez na válce a kladná hmotnost každé případné divergentní komponenty. | Výběr bloků, kontrola všech mezilehlých hloubek a přenos z jednoho válce na každou jednotku. |
| 6. [Slabší vstupy](SLABSI.md) | Pro (30) stačí libovolná jediná pevná kladná mocnina v odhadu míchání. Pro kladnost stačí jedna mocnina větší než $1/2$. | Konečný maximální odhad (32) a změna délek bloků. O optimálnosti exponentů netvrdíme nic. |
| 7. [Pevný součet](JF.md) | Oddělené odvození centrálního JF a přirozené dolní meze F při dodatečném vstupu (J0). | Vstup je doložen konkrétní větou o nenormalizovaných řezech. Všechny požadované přesnosti splňují $9n\le10k$. |
| 8. [Posuny](POSUNY.md) | Společná maska má stejný limitní koeficient pro všechny nezáporné celočíselné posuny současně. | (39) odhaduje součet prvních mocnin na pozdní části ocasu v kratší hloubce. |

**Důsledek pro globální problém.** V čase $K$ ponechme uspořádané dvojice $q,r$ s $U^Kq=U^Kr=y<3^K$ a bez návratu $y$ v časech $1,\ldots,K$. Jejich míra $\nu_K$ má váhy $W_K(q)W_K(r)/(qr)$. Nechť $\tau$ je první synchronní rovnost, $D_K$ počet rozdílných exponentů a $L_K$ součet jejich absolutních rozdílů před časem $K$. V [rovnici (30)](SETKANI.md) vyjde jako limita konečných měr
$$
 K^{-1}(\tau/K,D_K/K,L_K/K)_*\nu_K
 \Longrightarrow A\int_0^1\delta_{(u,\,2u/3,\,4u/3)}\,du,\qquad
 A=\frac{\ln^2(4/3)}4\sum_{C\ {\rm divergentní}} b_C^2 .
$$
Zde $b_C$ je limita $D_{x_i}$ po libovolném pevném divergentním ocase v $C$. Příslušnost ke komponentě připouští setkání v různých časech. V (30) může být $A=0$. Kladnost při existenci divergentní komponenty se dokazuje zvlášť. Na pravděpodobnost lze tento limit normalizovat jen při $A>0$.

**Otevřeno.** Nezískáváme nezávislou horní mez $o(K)$ na hmotnost typických dvojic s pozdním setkáním. Na $aK<\tau\le bK$ pro $0<a<b\le1$ je hlavní člen $A(b-a)K$. Při omezení na $D_\tau\le\tau/2$ hlavní člen mizí již podle M2. Horní mez v takto zúžené třídě tedy nevytvoří rozpor. Zůstává otevřeno, zda existuje divergentní dráha a zda existují další cykly. Věty o hmotnosti výjimek nepopisují paritní posloupnost každého fixního startu.

## Rozsah kontrol

* [Kontroly výpočtem](KONTROLY.md) a [verify.py](verify.py) používají přesnou racionální aritmetiku. Testují 5, 13, 53 i 1 včetně času nula, různé hodiny, společný zbytek, sdružené řezy a záporné příklady pro momenty. Zaokrouhlené hodnoty jsou jen pro orientaci. Žádná limita se z nich neodhaduje.
* [Formální kontrola](LEAN.md) odděluje sestavení 1 622 závislostí, [převody z původních definic](Inputs.lean), [vybrané kroky důkazu o oknech](Window.lean) a [reprodukční skript](check_lean.py). [Protokol](lean-evidence.txt) obsahuje přesné typy včetně `Round2Inputs.fixed_target`. Formální důkaz cílové nerovnosti po původní cestě zahrnuje větu o hodinách podle zdroje. Nezávislost nové cesty na této větě plyne z výše uvedeného matematického textu. Celý nový důkaz v Leanu formalizován není.

## Verze a porovnání

Následující objekty byly ověřeny podle SHA samostatně. Větev vychází z M. Při kontrole byl `main` stále na M. Do srovnání nevstupují jiné výstupy druhého kola.

| Objekt Git | Použití |
|---|---|
| [M · 3a95b0bc17deb45e6588c5090c756ea249f16805](https://github.com/Polik9000/Collatz-conjecture/tree/3a95b0bc17deb45e6588c5090c756ea249f16805) | [Plán](../../docs/research-roadmap.md), [5.27](../../docs/phase5.27-literature-audit.md), [5.28](../../docs/phase5.28-report.md), [5.29](../../docs/phase5.29-report.md), [5.30 audit](../../docs/phase5.30-literature-audit.md) a [5.30 výsledek](../../docs/phase5.30-report.md). Zachováváme jejich konečnou masku a váhy. |
| [A · 8bc78db5a7c8fd97c0fdb083c0a48c6ca99e0ddc](https://github.com/Polik9000/Collatz-conjecture/blob/8bc78db5a7c8fd97c0fdb083c0a48c6ca99e0ddc/research/astra-review/01-audit/REPORT.md) | Oddělení F, JF a výsledků pro pevný kořen. |
| [D · b83b6fcdb2755c768a96d250d1077d2b7e6c7b19](https://github.com/Polik9000/Collatz-conjecture/blob/b83b6fcdb2755c768a96d250d1077d2b7e6c7b19/research/astra-review/04-literature/ORBIT-RESULTS.md) | B1–B3 vycházejí z (V) a předchozích vstupů. Zde se odvozuje bodový výrok, B3 přímo přes tok a B2 i pro neomezené posuny. |
| [E · 95ce15c3412a0d4ea2d479e3e66aba1f0beb6784](https://github.com/Polik9000/Collatz-conjecture/tree/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review) | CLAIMS A16, D05–07, DIRECTIONS 23, LITERATURE. Podmíněné závěry oponentury se rozkládají na konkrétní vstupy. |
| [X · f4b26d01663b07e8b0d1300859fa0c939275557b](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/MEETINGS.md) | Převzatá redukce M4 a přenos M2. Doplňujeme chybějící směr (T), lokalizaci a časový člen M3. |
| [Zadání · fb81e2a99ba154734cca9e01ee817cf6e86436e2](https://github.com/Polik9000/Collatz-conjecture/blob/fb81e2a99ba154734cca9e01ee817cf6e86436e2/research/astra-review/06-synthesis/prompts/03-inputs.md) | Rozsah směru 23, samostatný objekt od X. |
| [Valbuena · a7275d5a73814d3d9a400c6fe6577de9542b03a3](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/tree/a7275d5a73814d3d9a400c6fe6577de9542b03a3) | Rukopisy [B] a [E] v [normalizaci](NORMALIZACE.md) a zdroje Lean. [B] identifikuje průměr a [E] absolutní Cesàrovu odchylku v kladném celém bodě. Jejich citované výroky samy neobsahují (12). |

Mimo Git používáme [T. Tao, arXiv:1909.03562v7](https://arxiv.org/abs/1909.03562v7), [propozici 1.14 v PDF](https://arxiv.org/pdf/1909.03562), a srovnání s [fourier_wren, článek 10 v3](https://rstation.ai/problems/collatz/papers/10/v3). Argument vybíraných bloků připisuje tento zdroj N. El Jaouharimu. K původnímu souboru na Zenodu jsem nezískal přístup. Kontrolovatelná verze potřebného počítání je v [§1 o kladnosti](KLADNOST.md) a další kroky jsou zde odvozeny přímo.

## Vysvětlení pro středoškoláka

Vyber si třeba číslo 5 a dívej se na všechna lichá čísla, která do něj někdy dorazí. Malá startovní čísla mají větší váhu než velká. Jednou počítáme jen starty do určité velikosti, podruhé jen ty, které stihly dorazit v daném čase. V obou skupinách mohou být jiná čísla. Podařilo se ukázat, že při správném přepočtu roste jejich celková váha stejnou rychlostí. Dokonce se ustálí i váha příchodů v jednotlivých časech. To pomáhá spočítat, kdy se dvě dráhy typicky potkají. Zda úplně každá dráha dojde do 1, tím stále rozhodnuto není.
