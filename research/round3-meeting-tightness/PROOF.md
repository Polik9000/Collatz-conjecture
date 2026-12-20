# Pozdní setkání po vynechání začátku obou drah

Zachovávám [konvence](DEFINITIONS.md) i přesnou masku V. Dokazuji silnější lokální zákon než (30) a z něj omezení každého pokusu předpovědět stav na jedné příchozí větvi z druhé. Výsledek platí i na typické třídě M2. **Bez další podmínky na větve nedává menší hlavní člen pro celé časové okno.**

## 1. Výroky

Pro pevný neperiodický lichý cíl $z$, $0\le j\le t$, na $U^jv=z$ definujme dvě konečné míry

$$
 H^z_{t,j}(v)=W_j(v)h_{t-j}(v),\qquad
 B^z_j(v)=\delta W_j(v)D_v . \tag{1}
$$

Mimo vlákno jsou nulové. Stav $v$ určuje posledních $j$ kroků **včetně** všech jejich exponentů. První míra je přesný obraz vrstvy času $t$ po vynechání prvních $t-j$ odchodů. Má hmotnost $h_t(z)$. Druhá má hmotnost $\delta D_z$ podle (27) V. Po dělení touto hmotností, je-li kladná, jde o známý zákon pokračujících předků. Obě rodiny jsou konzistentní při zkracování pozorovaného úseku od počátku, podle rekurze, resp. (27). Pro rozdíly používáme součet absolutních hodnot.

**Věta 1 (rostoucí délka pozorování).** Pro každý takový $z$ a každé pevné $P>0$ platí pro celá $r\to\infty$

$$
 \limsup_{t\to\infty}\ \sup_{0\le j\le t-r}
 \|H^z_{t,j}-B^z_j\|_1 \ll_P r^{-P}. \tag{2}
$$

Zvláště pro libovolné $0\le r_t\le t$ s $r_t\to\infty$ lze ponechat všech $t-r_t$ posledních kroků a chyba je $o_z(1)$. Na jednotkovém $z$ je pro tuto konvergenci $r_t\to\infty$ i nutné. V (2) je nejprve limsup v $t$. Nedává rychlost $O_P(r_t^{-P})$ po diagonále.

**Věta 2 (jednotlivá první setkání).** Nechť $1\le j=t-r\le t\le K$. Zúžíme $\nu_K$ na $\tau=t$ a promítneme na $(Z,U^r q,U^r q')$, kde $q'$ je druhý zdroj. Tuto míru označme $N_{K,t,j}$. Na trojicích $(z,v,w)$ definujme

$$
 \Pi_j(z,v,w)=
 {\bf1}_{\{z\ {\rm divergentní},\ U^jv=U^jw=z,\ U^{j-1}v\ne U^{j-1}w\}}
 \delta^2 m(v)m(w). \tag{3}
$$

Na nepřípustných trojicích se výraz chápe jako nula bez vyhodnocování $m$. Pak

$$
 \|N_{K,t,j}-\Pi_j\|_1\longrightarrow0
 \quad\text{při}\quad t,\ K-t,\ r\to\infty . \tag{4}
$$

Konvergence platí po všech takových posloupnostech. Při existenci divergentní komponenty nelze v (4) připustit omezené $r$ ani na podposloupnosti. Hmotnost $\Pi_j$ je přesně $A$ pro **každé** $j\ge1$. Už $j=1$ tudíž dává

$$
 \nu_K(\tau=t)=A+o(1)\qquad(\min(t,K-t)\to\infty). \tag{5}
$$

To určuje i libovolné neprázdné množiny $I_K$ časů s $\min_{t\in I_K}\min(t,K-t)\to\infty$. Jejich cena je $(A+o(1))|I_K|$, včetně jednoprvkových množin. Slabá limita času sama toto neříká. Například střídání hmotností 2 a 0 má po dělení $K$ stejnou rovnoměrnou limitu jako konstantní 1.

**Věta 3 (kolik ternárních tříd může zachytit pozdní dvojice).** Nechť $t,K-t\to\infty$, $1\le j\le t$, $p\ge1$ a $j,p\to\infty$ libovolnou rychlostí. Délka $j$ se měří zpětně od setkání. Položme

$$
 M_{j,p}=\min\{p\ln3,\lambda j\}.
$$

Zvolme pevné $0<\epsilon<1$. Pro každý $K,t,z,q'$ smíme předepsat libovolnou množinu $S_{K,t,z,q'}$ nejvýše $\exp((1-\epsilon)M_{j,p})$ tříd modulo $3^p$. Je povolena závislost na **celé druhé dráze** i na společném pokračování. Potom stejnoměrně přes tyto výběry

$$
 \nu_K\{\tau=t,\ U^{t-j}q\bmod 3^p\in S_{K,t,Z,q'}\}=o(1). \tag{6}
$$

Pro seznamy do $\exp((1+\epsilon)M_{j,p})$ naopak existuje výběr zachycující $A+o(1)$. Jde o ostrý práh v prvním řádu logaritmu, bez tvrzení přímo v hraničním měřítku. Při $A=0$ jsou obě hmotnosti nulové v limitě. V (6) lze mít i $j=t$ bez vynechání začátku.

Například pro $0<a<b<1$ a libovolné $p_K\to\infty$ mají v tomto pruhu dvojice s $q\equiv q'\bmod 3^{p_K}$ hmotnost $o(K)$. Totéž platí pro shodu tříd v libovolném předepsaném odstupu $j=j(K,t)$ před setkáním rostoucím stejnoměrně do nekonečna. Lze vybrat i různé seznamy pro různé časy. Naopak výběr místa testu podle první dráhy po jejím spatření není součástí tohoto tvrzení.

### Vstupy a myšlenka

Budeme používat [auditované části V](AUDIT.md), zejména (4), (12), (18), (20), (27), (29), (Q) a maximální hodiny pro jednotlivé hloubky. Jedinou potřebnou specializovanou vnější větou je [Taova propozice 1.14](SOURCES.md) pro libovolný pevný exponent. Počítací nerovnost (R) z [auditu §4](AUDIT.md) je převzatá a tam znovu dokázaná.

Přímé sečtení chyby T14 při odstranění $r$ odchodů by stálo řádově $t r^{-P}$. To nepokrývá například $r=\lfloor\ln\ln t\rfloor$. V §2 přenášíme jen dosud **odmítnutou** část ternární funkce na další, delší blok. Její průměr rychle klesá a první přijatý blok už kontroluje supremum. V §3 navazujeme jednostranným odhadem, který prodlužuje příchody z vysokých stavů do libovolné hloubky. Absolutní konvergenci dává až kontrola celkových hmotností. Nikde nepředpokládáme bodovou konvergenci rovnoměrnou v rostoucím cíli.

## 2. Horní mez pro ternární test na vysoké části vrstvy

Pro velké celé $t$ použijme pás a délku

$$
 I_t=\{v\in\mathcal O:t/128\le s(v)\le22t\},\qquad
 l_t=\lfloor t/10000\rfloor .
$$

Označme $\mathcal G_t=\{v: U^iv\in I_t,\ 0\le i\le l_t\}$. Nechť $z$ je neperiodický lichý, $j\ge l_t$ a $1\le p\le l_t$. Pro každou nezápornou funkci $f$ na třídách modulo $3^p$ platí s absolutní konstantou

$$
 \sum_{\substack{U^j v=z\\v\in\mathcal G_t}}
 \frac{W_j(v)}v f(v)
 \ \ll\ p^3\langle f\rangle_p ,
 \qquad
 \langle f\rangle_p=3^{-p}\sum_{a\bmod3^p}f(a). \tag{7}
$$

**Důkaz.** Při přenosu o $d$ kroků od $v$ k $y=U^d v$ se funkce $f$ ve váze $W_d(v)/v$ mění na $\sum_w\mathcal T_w f$ ve váze $1/y$. Opravdu, pro každý přípustný inverzní vzor daného slova $w$ platí $y=\beta_w+\omega_w v$ a $W_d(v)/v=\omega_w/y$. Slova čteme od $y$ zpět. Pro kladné liché $y$ zaručuje příslušná kongruence všechny mezilehlé kladné liché inverze. Funkce na novém konci má přesnost $p+d$. Při omezení na libovolnou rodinu slov je její plný průměr přesně $\langle f\rangle_p$ krát součet $2^{-A(w)}$ v rodině. To platí i pro nekonečný doplněk konečné rodiny nezáporným součtem.

Je-li nynější přesnost $k$, zkusíme délku $d=20k$. Přijímáme slova s

$$
 1.9d\le A(w)\le2.1d,\qquad \beta_w\le d^2.
$$

Pro geometrický výběr má doplněk hmotnost $\eta_k\le C e^{-cd}+1/(3d)$, protože $\mathbb E 2^{-G}=1/3$ dává $\mathbb E\beta_w=d/3$. Přijatá část má $O(k)$ možných součtů a $3^k\omega_w\le1$ z $20(1.9\ln2-\ln3)>\ln3$. Nerovnost (R) proto dává pro libovolnou aktuální nezápornou funkci $g$ horní mez $C k^3\langle g\rangle_k$ na přenesenou přijatou část **v každém výstupu**. Součet do cíle $z$ ve zbývající hloubce $n$ ji násobí nejvýše $h_n(z)\le C_0$, včetně $n=0$.

Začneme s $k_0=p$, $g_0=f$. Dokud celková spotřeba včetně nového bloku nepřesáhne $l_t$, započteme přijatou část uvedenou horní mezí a přeneseme dál pouze odmítnutou. Tedy

$$
 k_{i+1}=21k_i,\quad
 \langle g_{i+1}\rangle_{k_{i+1}}=\eta_{k_i}\langle g_i\rangle_{k_i},
 \quad \ell_i=k_i-p .
$$

Zde $\ell_i$ je celková délka před blokem $i$. Stačí při této horní mezi zahodit všechny podmínky na dosavadní vysoké stavy a ponechat pro poslední zbytek jen jeho aktuální stav v $I_t$. Příslušný čas je pro dané $i$ jednoznačný. Přijetí v jednotlivých krocích rozděluje původní slova podle prvního přijatého bloku. Nepředpokládáme nezávislost bloků na vlákně.

Zvolme $p_0$ tak velké, že $\eta_k\le21^{-4}$ pro $k\ge p_0$. Je-li $p\ge p_0$, stojí všechny přijaté části dohromady nejvýše $C p^3\langle f\rangle_p\sum_{i\ge0}21^{-i}$. V okamžiku zastavení $k=k_i$ splňuje $k-p\le l_t<21k-p$, tedy $t\ll k$ a $k\le2l_t$. Na $I_t$ máme $3^k<e^{\lambda t/128}$. Zapomenutím cíle, odhadem zbývajícího součinu jedničkou a počítáním po vrstvách $[Y,2Y)$ dostaneme pro zbytek nejvýše

$$
 C t\langle g_i\rangle_k\le C' k\,21^{-4i}\langle f\rangle_p
 \le C' p\langle f\rangle_p .
$$

Toto zahrnuje i nulový počet bloků. Pro $p<p_0$ přímo použijeme $\|f\|_\infty\le3^{p_0}\langle f\rangle_p$ a omezenost $h_j(z)$. Tím je (7) dokázáno.

## 3. Jednostranné prodloužení na vysokých cílech

Položme $d_x=\lfloor x/100000\rfloor$ pro velká celá $x$. Pro každé pevné $P>0$ dokážu

$$
 \sum_{\substack{v\in I_x\\v\ {\rm neperiodický}}}
 \big(h_{d_x}(v)-\delta D_v\big)_+\ll_P x^{-P}. \tag{8}
$$

Znaménko je důležité. Chybějící příchody z malých počátků při růstu cíle tímto odhadem nekontrolujeme.

**Důkaz.** Pišme $d=d_x$, $b=\lfloor d/2\rfloor$, $x'=x+b$ a pro nezápornou funkci $a$ na lichých stavech

$$
 (\mathcal L^b a)(v)=\sum_{U^b w=v}W_b(w)a(w).
$$

Operátor je kladný a nezvyšuje součet hodnot, neboť každý $w$ má jediný obraz. Ukážeme komponentovou nerovnost

$$
 {\bf1}_{I_x}h_d\le
 \mathcal L^b({\bf1}_{I_{x'}}h_{d_{x'}})+e_x,\qquad
 e_x\ge0,\quad\|e_x\|_1\ll_P x^{-P}. \tag{9}
$$

Začněme úplnou vrstvou $U^d q=v\in I_x$. Z $Uu\le2u$ je $s(q)\ge x/128-d\ln2/\lambda>x/150$. Nad $s(q)>23x$ by bylo $q>v2^{6d}$ a všechny tyto příspěvky přes $I_x$ stojí $O(x(64/81)^d)$ podle geometrického ocasu. Na zbytku lze užít (4) V na omezeném počtu intervalů od $R=x/150$, neboť $d\le R/100$. Mimo celkovou hmotnost $O_P(x^{-P})$ tedy $w=U^{d-b}q$ splňuje

$$
 s(w)=s(v)+b+O(x^{2/3}) .
$$

Leží tudíž v $I_{x'}$ pro všechna dost velká $x$, protože $b\asymp x$ a oba okraje mají lineární rezervu. Po rozkladu vrstvy zůstává $\mathcal L^b({\bf1}_{I_{x'}}h_{d-b})$. Na tomto pásu můžeme $h_{d-b}$ nahradit $h_{d_{x'}}$ za součtovou chybu $O_P(x^{-P})$. Vskutku $3^{d_{x'}}<e^{\lambda x'/128}$ a na $O(x)$ dyadických vrstvách stojí podle T14 s exponentem $P+2$ součet $|\rho_{d-b}-\rho_{d_{x'}}|/w$ nejvýše $O_P(x(d-b)^{-P-2})$. Kladnost a kontrakce dávají (9).

Iterujeme $x_0=x$, $x_{i+1}=x_i+\lfloor d_{x_i}/2\rfloor$. Pro velké $x$ roste $x_i$ alespoň geometricky s absolutním kvocientem větším než 1. Složené chyby tedy mají součet $O_P(x^{-P})$ nezávisle na počtu iterací $n$. Po vynechání posledního indikátoru je hlavní člen nejvýše $h_{x_n-x+d_{x_n}}$ z přesné semigrupové identity. Pro **pevné** $x$ je v $I_x$ jen konečně mnoho bodů. Proto můžeme v součtu kladných částí rozdílu na této pevné množině neperiodických bodů nechat $n\to\infty$ podle (12) V. Vychází (8), bez směny limity s rostoucím cílem.

## 4. Důkaz věty 1

Nechť $1\le r\le d_t$ a $j=t-r$. Zdrojová míra v $h_t(z)$ je až na $o_z(1)$ v $t/64\le s(q)\le20t$ podle (18) V a geometrického ocasu. Na tomto rozsahu stojí porušení (4) V až do $r+l_t$ kroků $o(1)$, protože $d_t+l_t\le t/6400$ a lze začít s $R=t/64$. Všechny stavy od $v=U^r q$ do $U^{l_t}v$ jsou na dobré části v $I_t$. Tedy

$$
 H^z_{t,j}(\mathcal O\setminus\mathcal G_t)=o_z(1)
$$

stejnoměrně pro uvedená $r$. Na $\mathcal G_t$ přejděme z $h_r(v)$ na $h_{d_t}(v)$. Z (7) pro $f_k=|\rho_{k+1}-\rho_k|$ na úrovni $k+1$ je cena ve váze $W_j$ nejvýše

$$
 C\sum_{k=r}^{d_t-1}(k+1)^3\langle f_k\rangle_{k+1}
 \ll_P \sum_{k\ge r} k^{3-(P+5)}\ll_P r^{-P}.
$$

Zde se použila T14 pro sousední přesnosti, bez odhadu chyby na bodě. Každý předek neperiodického $z$ je neperiodický. Pro přechod z $h_{d_t}(v)$ na $\delta D_v$ ve směru kladného přebytku stačí (8) při $x=t$, protože $W_j(v)\le1$. Dostáváme

$$
 \sum_v(H^z_{t,j}(v)-B^z_j(v))_+\le o_z(1)+O_P(r^{-P}) .
$$

Hmotnosti mají rozdíl $h_t(z)-\delta D_z=o_z(1)$. Z identity $\|a-b\|_1=2\sum(a-b)_++\|b\|_1-\|a\|_1$ pro nezáporné míry plyne oboustranný odhad. Další zkrácení obou měr stejnou projekcí normu nezvětší, což pokrývá i $r>d_t$ a supremum v (2). Nejprve lze zafixovat jakkoli velké $r$, poté nechat $t\to\infty$ a nakonec $r\to\infty$. Tím je dokázána i verze pro libovolně pomalu rostoucí vynechanou délku.

### Proč omezený začátek nestačí

Nechť $z$ je neperiodická jednotka a $0\le r\le R$ pro pevné $R$. Z důkazu (Q) máme pro neperiodický $v$ a každé $k\ge1$

$$
 \delta D_v\ge(\alpha/2)h_k(v).
$$

Pro $v\equiv-1\bmod3^k$ je v $\rho_k(v)$ obsaženo slovo samých jedniček, neboť příslušná inverze $(2v-1)/3$ zmenšuje přesnost shody s $-1$ nejvýše o jednu. Tedy $\rho_k(v)\ge(3/2)^k$. Zvolme pevné $k$ s $(\alpha/2)(3/2)^k\ge4\cdot3^R$. Na této třídě máme

$$
 H^z_{t,j}(v)\le B^z_j(v)/4,\qquad j=t-r. \tag{10}
$$

Přitom daná třída má pod $B^z_j$ hmotnost oddělenou od nuly pro všechna dost velká $j$. Opravdu, $F(v)=4v+1$ zachovává $Uv$ a mění $W_j(v)/v$ na čtvrtinu pro $j\ge1$. Z $F^a(v)-v=(4^a-1)(3v+1)/3$ plyne $v_3(F^a(v)-v)=v_3(a)$ pro $a>0$. Mezi prvními $3^k$ hodnotami včetně $v$ je tedy každý zbytek právě jednou. Pošleme každé $v$ ve vlákně do vybrané třídy. Každá z $3^k$ iterací je prostá, takže cena v této třídě v původní vrstvě je aspoň

$$
 (3^k)^{-1}4^{-(3^k-1)} h_j(z).
$$

Přenesené body jsou jednotky a $B^z_j(v)\ge\alpha W_j(v)/v$ podle (20) a (12) V. Proto stačí $h_j(z)\to\delta D_z>0$. To dokazuje nutnost ve větě 1. Konstrukce funguje i při určeném jednotkovém posledním rodiči $u$ a $j\ge2$ s náhradou $h_j(z)$ za $c(u)h_{j-1}(u)$, jelikož mění pouze první odchod.

## 5. Důkaz věty 2 a překážka pro testy společného pokračování

Pro $j\ge1$ značí $R_j(v,w)$ indikátor $U^{j-1}v\ne U^{j-1}w$. Na vlákně $U^jv=U^jw=z$ platí přesná rovnost měr

$$
 N_{K,t,j}(z,\cdot,\cdot)=
 {\bf1}_{F_K}(U^{K-t}z)\,W_{K-t}(z)^2\,
 R_j\, (H^z_{t,j}\otimes H^z_{t,j}). \tag{11}
$$

Pro periodický bod se zde $H$ chápe jen podle prvního vzorce (1). Různost v předposledním stavu vylučuje veškeré dřívější rovnosti, i kdyby nastaly na vynechané části. Součin se bere před tímto omezením.

Pro pevný divergentní $z$ nahradíme oba činitele $H$ za $B$ podle (2). Chyba v normě je nejvýše $(h_t(z)+\delta D_z)\|H^z_{t,j}-B^z_j\|_1$. Maska pro velká $K$ prochází a $W_{K-t}(z)\to W_\infty(z)$. Protože $W_\infty(z)W_j(v)=W_\infty(v)$, dostaneme přesně (3). Pro každý jiný pevný $z$ maska při $K-t\to\infty$ nakonec selže. Skutečná hmotnost na každém $z$ je pro všechny $j,t,K$ majorizována sčítatelnou $g(z)$ z (Q). V (3) je hmotnost při daném $z$ přesně $\delta^2b(z)$ u divergentního bodu, jinak 0. Stačí k tomu seskupit oba součty podle jejich posledních rodičů pomocí zachování $m$. Jejich součet přes $z$ je $A$ podle (29) V. V normě tedy můžeme vybrat konečnou hlavu nezávisle na všech délkách, provést právě dokázanou náhradu na ní a nakonec nechat zbytek klesnout k nule. To dokazuje (4) a (5). U $j=1$ jde přímo o spojení Q3 s (12) V, bez nutnosti věty 1.

Je-li $A>0$, zvolme divergentní jednotku $z$ a dva různé jednotkové rodiče $u,u'$, kteří existují podle popisu rodičů a trojice sourozenců v auditu. Na podposloupnosti $r\le R$ je $j\to\infty$. Omezme první faktor na posledního rodiče $u$ a třídu z (10), druhý jen na rodiče $u'$. Poslední podmínka dává v prvním vzorci (1) druhému faktoru hmotnost $c(u')h_{t-1}(u')\to\delta c(u')D_{u'}>0$, v druhém vzorci přesně tuto limitu. První faktor má podle (10) nejvýše čtvrtinu referenční hmotnosti, která je oddělena od nuly. Zbývající poměr $W_{K-t}(z)^2/W_\infty(z)^2$ jde k 1. Na dané události je tedy pro velká $t,K-t$ skutečná hmotnost nejvýše polovinou referenční hmotnosti s kladnou dolní mezí. To dokazuje nutnost. Při $A=0$ už (5) zaručí (4) pro jakýkoli $j$.

### Přesný dosah pro pozdní testy

V libovolném vnitřním pruhu nechť $1\le j(K,t)\le t$ a $\min_t(t-j(K,t))\to\infty$. Pro každé $t$ vyberme libovolný test s hodnotami v $[0,1]$ měřitelný z $z$, obou posledních $j(K,t)$ úseků a celého dalšího vývoje ze $z$. Tento vývoj je deterministický. Pro součet přes pruh lze skutečné míry nahradit $\Pi_{j(K,t)}$ se souhrnnou chybou $o(K)$ **stejnoměrně přes testy**. Jinak by šlo vybrat časy porušující (4). Zvláště pro test $f_{K,t}(z)$ závisející jen na společném pokračování a časech dostaneme

$$
 \int_{aK\le\tau\le bK} f_{K,\tau}(Z)\,d\nu_K
 =
 \delta^2\sum_{z\ {\rm divergentní}} b(z)
       \sum_{aK\le t\le bK} f_{K,t}(z)+o(K). \tag{12}
$$

Levý člen je $o(K)$ právě tehdy, když pro každý pevný $z$ s $b(z)>0$ je jeho vnitřní součet $o(K)$. Nutnost plyne z nezápornosti, postačitelnost ze sčítatelnosti. Pro test ověřující nutnou vlastnost všech divergentních pokračování vychází opět celý hlavní člen. Konkrétně ani omezení počtu návštěv daného výškového intervalu na jedné neopakující se dráze z #59 nemění počet příchozích dvojic při daných $t,z$, pokud takto pouze ověřujeme vlastnost společné dráhy. Počet návštěv v hodinách $T$ by navíc musel být vyhodnocen na skutečném čase $A_{K-t}(z)$.

I v (5), (11) a (12) lze při pevných tolerancích ponechat jen typické dvojice M2. Pro pevnou neperiodickou hlavu je cena porušení $o_z(1)$ v jednotlivém čase podle §6 V, pro zbytek součet $g(z)$ přes ocas. Tím je celková ztráta $o(1)$ při $t,K-t\to\infty$. Nejde o tvrzení při libovolně rychle se zužujících tolerancích.

## 6. Důkaz věty 3

Omezíme nejprve na pevné neperiodické $z$. Pro každý $t\ge j$ je míra stavu $v=U^{t-j}q$ při příchodu do $z$ v čase $t$ rovna $H^z_{t,j}$. Potřebujeme odhad její hmotnosti na krátkém seznamu tříd, **stejnoměrný i v rozdílu** $t-j$.

Pro $t>j$ máme díky (Q) a jeho důkazu

$$
 H^z_{t,j}\le (L_*/\delta) B^z_j . \tag{13}
$$

To využívá pouze neperiodické předky. Pro $t=j$ ponecháme přímo $H^z_{j,j}$. Ve výpočtu pro $B^z_j$ ji smíme nahradit $H^z_{j+m,j}$ až na $o_z(1)$ v normě podle (2), kde

$$
 m=\lfloor\sqrt{\min(j,p)}\rfloor .
$$

Pro přímý případ $t=j$ použijeme v následujících odhadech $m=0$. V obou případech $m=o(j)$ a $m=o(p)$. Pro libovolné pevné $0<\theta<\epsilon\lambda/2$ můžeme až na $o_z(1)$ ponechat jen

$$
 |\ln v-\lambda j|\le\theta j,\qquad v\in\mathcal G_j . \tag{14}
$$

Skutečně, maximální hodiny V v hloubce $j+m$ v čase $m$ dávají první omezení po absorbování pevného $\ln z$. Na následujících $l_j$ krocích dávají i druhé, protože referenční logaritmy jsou $\ln z+\lambda(j-i)$ pro $0\le i\le l_j$. Stačí začít s pevnou menší tolerancí. V každém bodě je $H^z_{j+m,j}(v)\le3^m W_j(v)/v$.

* Jestliže $p\le l_j$, použijeme (7) při parametru $j$ s indikátorem vybraných tříd. Pro libovolný seznam velikosti $s_0$ vyjde cena na (14) nejvýše $C3^m p^3s_0 3^{-p}$. Zde $M_{j,p}=p\ln3$, takže při předepsaném rozsahu seznamu mez mizí. Faktor $p^3$ je důležitý místo obecného $O(j)$ pro pomalu rostoucí $p$.
* Jestliže $p>l_j$, má jedna třída v rozsahu (14) součet reciprokých hodnot nejvýše $C(j3^{-p}+e^{-(\lambda-\theta)j})$. Plyne to porovnáním klesající funkce $1/v$ na postupu s krokem $3^p$ s integrálem a prvním členem. Po násobení $3^m s_0$ první část klesá exponenciálně v $j$, protože $p>j/10000$ a $s_0\le3^{(1-\epsilon)p}$. Druhá část také, neboť $s_0\le e^{(1-\epsilon)\lambda j}$ a $\theta<\epsilon\lambda/2$.

Odhad platí pro každý seznam včetně výběru podle druhého zdroje, protože při daném $z$ a pevné druhé dráze můžeme v horní mezi zahodit požadavek různých posledních rodičů. Za partnera pak platíme nejvýše $h_t(z)$ a společná váha je nejvýše 1. Při součtu přes $z$ použijeme na **původním** omezení na první rovnost (Q), nikoli součet přes uvolněné součiny. Konečné periodické cíle nakonec vypadnou. To dokazuje (6).

Pro opačnou část, je-li $p\ln3\le\lambda j$, vybereme všechny třídy. Jinak vezmeme třídy všech lichých $v\le\exp((1+\epsilon)\lambda j)$. Počet se vejde do rozpočtu. V druhém případě (13) a (14) ukazují, že vynechaná hmotnost je $o_z(1)$ při každém pevném neperiodickém $z$, včetně samostatně ošetřeného $t=j$. Stejným součtem a (5) dostáváme $A+o(1)$.

### Důsledek pro jednu hypotetickou komponentu

Pro libovolnou pevnou divergentní jednotku $z$ a dva různé jednotkové rodiče $u,u'$ stojí při $t,K-t\to\infty$ tyto konkrétní poslední hrany

$$
 \delta^2 m(u)m(u')+o(1)>0\quad\text{pro dost velké časy}.
$$

Je to (4) při $j=1$. Na každém takovém páru musí mít **i po určení druhé dráhy v pravidle výběru** všechny seznamy z (6) mizející absolutní a zde též relativní úspěšnost v míře dvojic. To je průměr přes druhou dráhu, bez tvrzení o pravděpodobnosti při každém jednotlivém druhém startu. Požadujeme-li např. shodu s jednou z $3^{0.99p}$ předpovědí při $p\ln3\le\lambda j$, zůstane $o(1)$ i pro libovolně pomalu rostoucí $p$. Omezení na takovou podtřídu nelze použít jako horní mez na celek.

## 7. Hranice pokroku

Tento postup sleduje první rovnost, pokračování obou větví a informace o jejich ternárních třídách. Odhad pro řídké neshody z #58 již míří mimo typickou třídu. Samotné výšky na společné dráze mají přesnou překážku (12). Při výběru podle druhé větve dává (6) novou horní mez, ale chybí důvod, proč by malé seznamy měly zachytit kladný podíl skutečné hmotnosti na některé divergentní větvi. Právě zde končí argument. V [NEXT](NEXT.md) vymezuji jeden konkrétní další test.

Kladný výsledek má i kontrolu proti příliš široké formulaci. Při $z=5$, $u=13$, $u'=53$ před společným pokračováním platí stejná kladná limita $\delta^2 c(u)c(u')D_uD_{u'}$ a stejné vymizení pro krátké seznamy. Dráha z 5 přitom po jednom kroku dosáhne 1. Na skutečné pozdní masce tento příklad po dalším kroku vypadne. Vlastnost pouze příchozích větví tedy sama nerozeznává únik. Konkrétní aritmetický vstup by musel využít odchozí dráhu způsobem, který dává informaci o příchozí větvi.

Závěry jsou relativní vůči uvedenému stavu repozitáře. Srovnání s literaturou je v [SOURCES](SOURCES.md). Nejsou tvrzením o světovém prvenství, řešení úniku ani vyloučení dalších cyklů.
