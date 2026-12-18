# P1 · Váha obou konců vlny pro větší společný seznam prvočísel

Tento text zpřesňuje [E5, zejména (1)–(4)](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/PRIMES.md). Pozadí tvoří [5.4](../../../docs/phase5.4-report.md), [5.12](../../../docs/phase5.12-report.md) a [5.14](../../../docs/phase5.14-report.md). [Kontrola](E-CHECK.md) upřesňuje použitou verzi Yuovy věty.

## Věta

Fixujme $n>0$, $C>0$. Na prefixu délky $N$ s různými vstupy $x_i=T^i(n)$ pišme $z=\ln N$. Vlna začíná v $i<N$ na začátku dráhy nebo po sudém vstupu, má lichý začátek $\mu=x_i$ s $k=v_2(\mu+1)\ge2$, po něm $k$ lichých kroků, $g\ge1$ sudých kroků a lichý cíl $\nu=x_{i+k+g}$, třeba za horizontem. Vždy účtujeme celé $k$. Nechť $S$ je jedna společná množina $s$ lichých prvočísel, $\ln p\le z^C$. Pro liché $w>1$ položme $L=\ln w$, $u=\prod_{p\in S}p^{v_p(w)}$, $b=w/u$, $r(w)=\ln b/\sqrt L$, dále $r(1)=0$.

Existuje $c_0=c_0(n,C)>0$ takové, že pro $s\le c_0\sqrt{z/\ln z}$ a všechna $t\ge1$ současně
$$
\boxed{\sum_{i<N,\ {\rm začátek}} k\,{\bf1}_{\min(r(\mu),r(\nu))\le t}
 \ll_{n,C}(s+1)\ln(s+2)\,t^2 N/z.} \tag{P1}
$$
Seznam lze vybrat dodatečně. Oproti E5 jde o faktor $(s+1)\ln(s+2)$ místo $(s+1)^2$ a malý pevný násobek hraniční velikosti místo malého $o$. Nezískáváme libovolný násobek ani odlišný seznam na každou vlnu.

## 1. Účtování podle podílu prvočísla na výšce

Časy všech událostí leží do $H=4(N+\lceil\log_2(n+1)\rceil+1)$, jak plyne z $x_j\le 2^j n$, $k\le i+\log_2(n+1)$ a $g\le\log_2 x_{i+k}$. Běhy i následné mezery jsou disjunktní v rámci svého typu. Součty $k$ i $g$ jsou nejvýše $H$. Začátky a cíle řešme odděleně, s násobností hodnot nejvýše dvě (nejvýše poslední cíl je za prefixem).

Pro $u\ge\sqrt w$, $s\ge1$ má $l_p=v_p(w)\ln p$ součet alespoň $L/2$. Odhoďme $l_p<L/(4s)$, čímž ztratíme nejvýše $L/4$. Zbylé dvojice $(w,p)$ rozdělme pro každé $p$ podle
$$f/2<l_p/L\le f,\qquad f=1,1/2,1/4,\ldots,\quad f\ge1/(4s).$$
U po sobě jdoucích výskytů téže dvojice $(p,f)$ v časové vzdálenosti $d$ je $L_{\rm před}\ge L-d\ln2$. Společná mocnina prvočísla dělí kladný zbytek $R_d<3^d$ (první vstup lichý). Proto
$$
(f/2)(L-d\ln2)\le\min(l_{p,{\rm před}},l_p)<d\ln3,
\qquad l_p\le fL\le (2\ln3+\ln2)d.
$$
Za první výskyt stačí $O_n(H)$, mezery jedné skupiny mají součet nejvýše $H$. Na každé prvočíslo tedy zaplatíme $O_n(H\ln(s+2))$, po sečtení
$$
\sum_{w>1,\ u\ge\sqrt w}L\ll_n (s+1)\ln(s+2)N. \tag{1}
$$
Pro prázdný fond je součet nula. Tato část nepoužívá Yua, velikost prvočísel ani omezení růstu $s$. Rozdíl proti volbě jediné barvy v E5 spočívá v platbě skutečného $l_p$ a v udržení všech významných příspěvků.

## 2. Kontrola hranice stejnoměrnosti

Z Yuovy věty jako v E5 při $s\le\sqrt{z/\ln z}$ plyne pro některé pevné $D=D(n,C)\ge1$
$$k\le M(1+\ln b),\qquad \ln M\le D(s+1)\ln z.$$
K tomu stačí, že počet aktivních bází je nejvýše $s+2$, jejich prvočíselné výšky jsou $O(1+z^C)$, faktor $\ln B$ pro exponenty je $O_n(z)$ a logaritmus konstanty pro $h$ bází je $O(h\ln(h+2))$. Jediná obecná báze $b$ se vyjme. Vezměme
$$W=\sqrt{z\ln z},\qquad c_0=\min(1/16,1/(16D)).$$
Pro velká $N$ máme $\ln M\le W/8$ a $sW\le z/16$. Tato dvojice pevných rezerv postačí. Při $t\ge\sqrt z/2$ je výsledek triviální. Jinak dejme $A=z^2/(4t^2)>4t^2$. V každé orientaci počítáme jen $r(w)\le t$.

- Pro $L\le A$ (včetně $w=1$) máme $b\le\sqrt N$, nejvýše $(1+A/\ln2)^s$ možností $u$ a náklad $k\le M(1+z)$. Celkem $N^{1/2+o(1)}$, včetně násobnosti.
- Pro $A<L\le e^W$ je $u\ge\sqrt w$. Pišme $\ell=2$ na začátku, $\ell=3$ na konci. Při $k\ln\ell\le t\sqrt L$ platí $k/L\le2t^2/(z\ln\ell)$, použijeme (1). Ze zbývajících cílů vyjmeme $g>zk$ za cenu $\le H/z$. Jinak $b<\ell^k$ a kongruence $ub\equiv-1\bmod2^k$, resp. $2^gub\equiv-1\bmod3^k$ určí nejvýše jedno $b$. Ve druhém případě je $3\nmid\nu$. Nyní $k\le e^{W/8}(1+\sqrt z\,e^{W/2})\le e^W$ a v případě potřeby $g\le ze^W$. Včetně ceny $k$ je hrubá mez $2(1+e^W/\ln2)^s z e^{3W}\le\exp(z/16+o(z))$.
- Pro $L> e^W$ platí $k/L\le e^{W/8}(e^{-W}+\sqrt z\,e^{-W/2})=o(1/z)$. Stačí opět (1).

Součet obou orientací dokazuje (P1). Žádný faktor $O(sW)$ s neurčenou konstantou se na hranici nepokládá za $o(z)$.

## 3. Následek a omezení

Při úniku je plná váha vln nejméně $(2\log_3 2-1-o(1))N$ podle počtu lichých vstupů a odečtení singletonů. Pro každou uvedenou volbu $S$ tedy alespoň polovina plné váhy pro velké $N$ splňuje na obou koncích
$$r(w)>\epsilon_{n,C}\sqrt{z/((s+1)\ln(s+2))}$$
při dost malém pevném $\epsilon_{n,C}>0$. Na hranici $s\asymp\sqrt{z/\ln z}$ roste práh řádově jako $(z/\ln z)^{1/4}$. K vyloučení úniku by byl stále třeba protisměrný dynamický odhad. [Weaver 138, §2](https://rstation.ai/problems/collatz/papers/138) používá návraty při pevné absolutní valuaci, [182](https://rstation.ai/problems/collatz/papers/182) pracuje s opakovaným použitím dělitelů. Zde se třídí relativně k výšce a platí délka přicházejícího běhu. Priorita konkrétní kombinace zůstává otevřená.
