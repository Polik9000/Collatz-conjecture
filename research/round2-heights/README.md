# Výšky a rostoucí přesnost · kolo 2, směry 19–22

[Zadání H](https://github.com/Polik9000/Collatz-conjecture/blob/fb81e2a99ba154734cca9e01ee817cf6e86436e2/research/astra-review/06-synthesis/prompts/01-heights.md) · [Kapacita](KAPACITA.md) · [Dva bloky](DVA_BLOKY.md) · [Obálky](OBALKY.md) · [Návštěvy](NAVSTEVY.md) · [Zdroje a kontroly](OVERENI.md)

**První cíl má kladnou odpověď.** Předložený důkaz vylučuje celý interval kladných indexů délky $1/400$ u horního okraje C3. Přináší také omezení četnosti poklesů lichého podílu bez předpokladu jeho limity. **Druhý cíl zůstává částečný.** Pod požadovaný práh se podařilo dostat návštěvy po zásazích výškových intervalů s přesně omezeným počtem a šířkou. Zůstává možnost rozptýlených návštěv mimo ně.

Jde o matematický rukopis k nezávislé kontrole. Existence unikající dráhy se nikde neodvozuje. Závěry neřeší Collatzovu domněnku ani případ netriviálního kladného cyklu.

## Co se počítá

Pro $x_0=n\in\mathbb N$, $n\ge1$, je $x_{i+1}=T(x_i)$, kde $T(x)=x/2$ pro sudé $x$ a $(3x+1)/2$ pro liché. Jeden přechod $U(x)=(3x+1)/2^{a(x)}$ na lichých, $a(x)=v_2(3x+1)$, trvá přesně $a(x)$ kroků $T$. Všechny počty časů v tomto textu jsou na hodinách $T$. Start je před limitou pevný, kromě výslovně označených rodin a počítání všech zdrojů v intervalu.

* Podle výšky bereme $F(t)=\#\{i\ge0:x_i\le e^t\}$ přes **všechny** časy a $p(t)$ podíl lichých mezi nimi. $p_-$ a $p_+$ jsou spodní a horní limita. Předpokladem je únik, ekvivalentně vzájemná různost všech stavů.
* Podle času bereme pouze $0\le i<N$. Značka znamená $2^{d_N}\mid x_i+1$, tedy pro kladnou hloubku alespoň $d_N$ lichých vstupů od tohoto místa včetně. [N1](NAVSTEVY.md) obsahuje všechny podlahy s pevným fondem prvočísel $S$ a pevným celým $r\ge2$.
* Užíváme $c=\log_3 2$, vlnovou konstantu $c_w=2c-1$, $\beta=H_2(c)$ a $\sigma=\beta-1/400$. Zde $H_2(p)=-p\log_2p-(1-p)\log_2(1-p)$, s obvyklou nulovou hodnotou na krajích. Označení H2 bez argumentu odkazuje na model v syntéze X. Místní písmena v jednotlivých důkazech se definují znovu.

## Rozhodující výsledky

| Kde | Podmínky | Dokázaný závěr v rukopisu |
|---|---|---|
| [K1–K2](KAPACITA.md) | Různé celé stavy v $(X,2X]$ | Přesné minimum chyby v celkové variaci i se zaokrouhlením. Pro H2 např. při $s=0.9$, $h=\lfloor0.9\log_2X\rfloor$, $k=\lfloor0.1\log_3X\rfloor$ musí vzdálenost mířit k 1. |
| [K3](KAPACITA.md) | Libovolné $0<s<1$, kladné sklony se součtem pod $\min(s,1-s)$ | Jedna řídká množina celých čísel splní růst, kapacitu a souhrnný přenos s mocninně malou relativní chybou. Test tím sám index nevyloučí. |
| [D1–D6](DVA_BLOKY.md) | Standardní věta o podprostorech, bez hypotézy 28 v3 | Pro některé absolutní $\sigma_*<\sigma$ má jedna neopakující se dráha v každém intervalu šířky $W\ge1$ nejvýše $O(W^{\sigma_*})$ stavů. D6 dává též nepodmíněnou mez na počet dvojic obraz a počet lichých kroků při společném čase $j\ge20000\lceil\log_2 W\rceil$, $W\ge2$. |
| [O1–O4](OBALKY.md) | Únik a $\limsup F(t)/t=\infty$ | $p_-<P(\sigma)$, kde $P(s)=(1-2^{-s})/(1-3^{-s})$. Množina výšek $t$ s $p(t)\le P(\beta)-10^{-5}$ má horní hustotu v délce na ose $t$ větší než $1/6000$. Při $F(t)/t\to\infty$ platí i dolní hustota. |
| [O5–O6](OBALKY.md) | Únik, u O5 posloupnost $p(t_j)\to c$, u H3 neomezené $F/t$ | V kritických řezech se logaritmy modulo $\ln3$ rozloží rovnoměrně. O6 samostatně obnovuje H3 bez věty o podprostorech. |
| [N1–N4](NAVSTEVY.md) | Únik, přesné $d_N$ fáze 5.22 | Odhad (28) platí i pro celé dlouhé běhy a po krátkou dobu po návratu. Oddělené důsledky pro koncentraci $W$ a přechody $Q$ jsou v N4. |
| [N5](NAVSTEVY.md) | Proměnlivý kladný start, různé stavy na prefixu | Ustálení binárního reprezentanta samo nezajistí malé množství vzdálených návštěv. |
| [N6–N7](NAVSTEVY.md) | Únik, společné podposloupnosti časových měr | Pokrytá část atomu v $-1$ má hmotnost pod $0.0151$ vůči celému $N$. Je-li časová limita na podposloupnosti ergodická s podílem lichých větším než $c$, všechny pokryté časy na ní mají hustotu nula. |

### Co vylučuje index

Pravidelná variace $F(\ln X)$ s kladným indexem $s$ znamená $F(\ln(uX))/F(\ln X)\to u^s$ pro každý pevný $u>0$. Pak $\ln F(t)/t\to s$. Odhad D proto vylučuje

$$
s\in[\beta-1/400,\beta]=[0.9474555\ldots,0.9499555\ldots].
$$

Ani bez limity $p(t)$ na větvi s neomezeným $F/t$ nemůže spodní limita dosáhnout $P(\sigma)=0.7442954\ldots$. Převod zajišťuje přesný tok přes výšku a průměrování O2. Závěr platí pro všechny zákony rozdělení zbytků. K2 samostatně testuje konkrétní H2. Konstanta u velkého O a počáteční práh nejsou efektivní.

### Co přesně chybí u času

Před každým $N$ si smíme vybrat až $\lfloor N^{1/10000}\rfloor$ intervalů kdekoli, každý šířky nejvýše $N^{1.06001}$. Započteme označený čas, jestliže v něm nebo v předchozích $\lfloor\lceil1.06001\log_2 N\rceil/10\rfloor$ krocích nastal zásah jejich sjednocení. Horní limita tohoto počtu **děleného celým $N$** je menší než $0.0151$. Cílem je méně než $c_w/16=0.0163662\ldots$ pro všechny značky.

Pokud úplný cíl selže, na posloupnosti realizující horní limitu musí i po libovolném takovém výběru zbýt přes $N/800$ nezachycených značek pro všechna dost velká $N$ z této posloupnosti. Dosud chybí důvod, proč by to na jednom pevném kladném startu bylo nemožné. Samotné vyloučení koncentrace by stále ponechalo přechody mezi běhy a horní odhad jejich celkového přebytku.

## Co se změnilo pro středoškoláka

Představ si, že by jedna cesta už nikdy nezopakovala žádné číslo. Kolik různých čísel z této cesty by se vešlo třeba mezi milion a dva miliony? Nový odhad zpřísňuje pravidlo, jak rychle smí tento počet růst při zvětšování intervalu. První část posloupnosti sudých a lichých kroků totiž prozrazuje něco i o dalších krocích. V důkazu musíme počítat s tím, že obě části spolu souvisejí.

Druhá otázka se ptá, jak dlouho může cesta zůstávat v dlouhých řadách lichých čísel. Po návratech do vybraných intervalů už umíme dobu omezit. Stále ale může zbývat hodně času u obrovských čísel daleko od sebe. Právě zde důkaz končí.
