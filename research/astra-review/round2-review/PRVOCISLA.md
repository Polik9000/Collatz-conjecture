# P1 | Společný seznam a váha celého stoupání

Předmětem je [X, PRIMES](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/PRIMES.md) proti [E5](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/PRIMES.md). Důkaz obstál při použití Yuovy věty 1.

Fixujme $n>0$ celé a $C>0$. Pro dost velké $N$ s různými $x_i=T^i(n)$ pro $0\le i<N$ položme $z=\ln N$. Vlna začíná na lichém $\mu=x_i$ po sudém vstupu nebo v čase 0, délka je $k=v_2(\mu+1)\ge2$. Po $k$ lichých krocích a dalších $g\ge1$ sudých krocích přijde liché $\nu$, případně až za horizontem. Pro jednu společnou množinu $S$ čítající $s$ lichých prvočísel, $\ln p\le z^C$, označme $L=\ln w$, $u=\prod_{p\in S}p^{v_p(w)}$, $b=w/u$, $r(w)=\ln b/\sqrt L$ pro $w>1$ a $r(1)=0$. Cílem je souběžně pro všechna reálná $t\ge1$ a $s\le c_0\sqrt{z/\ln z}$

$$\sum_{\rm vlny} k\,{\bf1}_{\min(r(\mu),r(\nu))\le t}
 \ll_{n,C}(s+1)\ln(s+2)t^2N/z.$$

## 1. Čas a účtování vracejících se mocnin

Při $\mu+1=2^k w_0$ je $2^g\nu+1=3^kw_0$. Každý potřebný čas je nejvýše $H=4(N+\lceil\log_2(n+1)\rceil+1)$ z $x_i\le2^i n$, $k\le i+\log_2(n+1)$ a $g\le\log_2 x_{i+k}$. Disjunktnost intervalů dává $\sum k,\sum g\le H$. Začátky mají různé hodnoty, cíle násobnost nejvýše dvě, neboť pouze poslední cíl může mít index aspoň $N$. Nepotřebujeme různost všech stavů prodloužené dráhy. Stačí omezit součty pro oba druhy konců zvlášť.

Pro $u\ge\sqrt w>1$ je $s\ge1$ a $\sum l_p\ge L/2$, kde $l_p=v_p(w)\ln p$. Vynechme jen příspěvky $l_p<L/(4s)$, jejich součet je nejvýše $L/4$. Každý ponechaný podíl patří právě do jednoho $(f/2,f]$, $f=2^{-j}$, $j\ge0$, $f\ge1/(4s)$. Rovnost na horním okraji je zahrnuta.

Pro dvě časově sousední návštěvy stejné skupiny $(p,f)$ s odstupem $d>0$ pišme dřívější hodnotu $w'$. Platí $\ln w'\ge L-d\ln2$ a $2^dw=3^a w'+R_d$. Zbytek je přísně kladný z lichého prvního vstupu a $R_d\le3^d-2^d$. Společná mocnina dělí $R_d$ i při $w'=w$ a při $p=3$. Proto

$$\frac f2(L-d\ln2)\le\min(l_p',l_p)<d\ln3,\qquad
l_p\le fL\le(2\ln3+\ln2)d.$$

Pro zápornou levou mez je první nerovnost automatická. Za první výskyt v každé skupině platíme $\ln n+H\ln2$, časové mezery téže skupiny mají součet nejvýše $H$. Za každé prvočíslo je skupin $O(\ln(s+2))$. Při sčítání vrátíme faktor 4 za vynechané malé příspěvky. Tedy

$$\sum_{u\ge\sqrt w,\ w>1}L\ll_n (s+1)\ln(s+2)N. \tag{1}$$

Pro $s=0$ je součet prázdný. Tento krok nepoužívá mez na velikost prvočísel ani Yuovu větu. Nesprávné by bylo účtovat každý návrat celým $L$ místo $l_p$.

## 2. Přesná specializace Yuovy věty

[Kunrui Yu, Acta Arithmetica 89 (1999), 337–378](https://doi.org/10.4064/aa-89-4-337-378), [s. 337–339](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf), věta 1, (1.2), (1.5), (1.8)–(1.10). Přímé otevření PDF na této adrese selhalo. Znění hypotéz jsem porovnal v indexovaných stranách původního článku a v [dostupném přepisu](https://paperzz.com/doc/7955773/p-adic-logarithmic-forms-and-group-varieties-ii). Růst konstanty stačí ověřit i z explicitního důsledku na s. 337, nezávisle na sazbě (1.10).

| Místo | Začátek | Cíl |
|---|---|---|
| Prvočíslo $\ell$, těleso | $2,\ \mathbb Q(\zeta_3)$ | $3,\ \mathbb Q(i)$ |
| Tvar $\Xi$ | $\mu^2-1$ | $(2^g\nu)^2-1$ |
| Proč $\Xi\ne0$ | $\mu\ge3$ | $g\ge1$ i pro $\nu=1$ |
| Dolní mez valuace | $v_2(\Xi)\ge v_2(\mu+1)=k$ | $v_3(\Xi)\ge v_3(2^g\nu+1)\ge k$ |
| Báze | aktivní $p\in S$ a případně $b>1$ | totéž pro $\nu$, navíc 2 |
| Jednotky | $\mu$ liché | $3\nmid\nu$ z rovnice vlny |

V obou případech je stupeň tělesa 2, $e=1$, $f=2$, protože $X^2+X+1$ je ireducibilní a separabilní modulo 2 a $X^2+1$ modulo 3, příslušné generátory dávají celé prsteny. Požadované kořeny jednotky z (1.2) jsou přítomny. Valuace na racionálních celých tedy nepotřebuje další faktor. Pro $h$ aktivních bází platí $1\le h\le s+2$. Exponenty jsou dvojnásobky příslušných valuací, u $b$ exponent 2 a u cíle u báze 2 exponent $2g$. Lze zvolit $B\ge3$ jako maximum 3 a absolutních hodnot exponentů, $\ln B=O_n(z)$. Žádná podmínka minimality valuace posledního exponentu z věty 2 se zde neuplatní.

Výška v (1.5) pro celé $\alpha$ je $\max(\ln|\alpha|,\ln\ell)$, tedy pro prvočísla $O(1+z^C)$, pro jediný kofaktor $O(1+\ln b)$. V (1.10) je $\omega_q(h)/(h-1)!\le h/2^{h-1}$, zbytek při pevném místě má logaritmus nejvýše $O(h\ln(h+2))$. Stejný řád je patrný z faktoru $(20\sqrt{h+1}\,[K:\mathbb Q])^{2(h+1)}$ na s. 337. Silnější (1.11) nepotřebujeme. Dostáváme

$$k\le M(1+\ln b),\qquad \ln M\le D(s+1)\ln z$$

s pevným $D=D(n,C)\ge1$ při $s\le\sqrt{z/\ln z}$. Neabsorbujeme pohyblivou výšku $b$ do konstanty a nepoužíváme žádný starší odhad s implicitním indexem $S$.

## 3. Hraniční velikost a všechny prahy

Volme $W=\sqrt{z\ln z}$ a $c_0=1/(16D)$. Pak $sW\le z/16$ a $\ln M\le W/16+D\ln z\le W/8$ pro dost velká $N$. Včetně rovnosti na hranici. Pro $t\ge\sqrt z/2$ stačí $\sum k\le H$. Jinak $A=z^2/(4t^2)>4t^2$. V každé orientaci sčítáme jen $r(w)\le t$.

1. Pro $L\le A$ je $b\le e^{z/2}$, možností $u$ nejvýše $(1+A/\ln2)^s$. I s násobností a vahou $M(1+z)$ vyjde $N^{1/2+o(1)}$, neboť $s\ln z=O(W)=o(z)$. Zahrnut je i cíl 1.
2. Pro $A<L\le e^W$ je $\ln b\le t\sqrt L<L/2$. Při $k\ln\ell\le t\sqrt L$ je $k/L\le2t^2/(z\ln\ell)$, takže stačí (1). Ze zbývajících cílů vyjmeme $g>zk$ za cenu $\le H/z$. Jinak $b<\ell^k$ a kongruence $ub\equiv-1\bmod2^k$, případně $2^gub\equiv-1\bmod3^k$, určuje nejvýše jednu možnost $b$ při pevných $u,k$ a u cíle také $g$. U cíle se $g$ nesmí vypustit, již $\mu=3$ má $k=2,g=3,\nu=1$ a $1\not\equiv-1\bmod9$. Platí $k\le e^{W/8}(1+\sqrt z\,e^{W/2})\le e^W$. Včetně počtu $g$, násobnosti a váhy je mez $2(1+e^W/\ln2)^s z e^{3W}$. Její logaritmus je nejvýše $sW+O(s+W+\ln z)\le z/16+o(z)$. Žádný neurčitý násobek $sW$.
3. Pro $L>e^W$ opět $u\ge\sqrt w$ a $k/L\le e^{W/8}(e^{-W}+\sqrt z\,e^{-W/2})=o(1/z)$. Stačí (1).

Součet obou orientací dává P1 se stejnou konstantou pro všechny seznamy i prahy. U hypotetického úniku je počet lichých vstupů aspoň $N\log_3 2-O_n(\ln N)$ z logaritmů kroků a harmonické meze pro různé stavy. Odečtením nejvýše jednoho samostatného lichého vstupu na každý sudý plus jeden okraj zůstane plná váha aspoň $(2\log_3 2-1-o(1))N$. Dostatečně malé pevné $\epsilon_{n,C}$ ve volbě $t=\epsilon_{n,C}\sqrt{z/((s+1)\ln(s+2))}$ tedy ponechá aspoň polovinu váhy s oběma poměry nad prahem. Při maximálním řádu seznamu je tento práh řádu $(z/\ln z)^{1/4}$. Horní odhad výjimek nevytváří opačnou dolní mez.

## Srovnání po tvrzeních

M 5.13–14 dávají obě orientace pro pevný fond. E5 má kvadratický faktor a malé $o$ pro velikost fondu. [Weaver 138 v1](https://rstation.ai/problems/collatz/papers/138) §2 používá společné mocniny v čitateli návratu. Důsledek 4 a zejména věta 7, (35a)–(35c), již obsahují **také** řád $s\log(s+1)$ a relativní test hladké části. Jejich veličina je počet lichých stavů, v (35c) s pevnou relativní mezí. Integrace ocasu s odhadem úměrným $1/L$ by při přímočarém součtu přes výšky přidala logaritmickou ztrátu. Zde se přes skupiny účtuje přímo součet $L$ a pak plná délka přicházejícího lichého běhu i při výběru podle cíle. [182 v1, věta 1](https://rstation.ai/problems/collatz/papers/182) omezuje dříve použité mocniny při prvním překročení výšky. Z těchto srovnání neplyne prvenství P1 ani priorita samotného faktoru.
