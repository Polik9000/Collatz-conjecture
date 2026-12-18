# H1–H3 · Růst bez limity parity a meze reziduální metody

Výchozí [C3](https://github.com/Polik9000/Collatz-conjecture/blob/a10bc884d7d59b132990e15f12fbc605c3e20e1c/research/astra-review/03-alternatives/HEIGHTS.md) a [oponentura §§1–2](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/PROOFS.md). Zde jsou vlastní odvození. Vše platí pro **jeden pevný** kladný start s neopakující se dráhou. Existence takové dráhy je otevřená.

## 1. Přesná otázka

Počítejme přes všechny časy zkrácené mapy $T$. Nechť $F(t),O(t)$ jsou počty všech, resp. lichých stavů do $e^t$ včetně, $p(t)=O(t)/F(t)$ pro velká $t$. Označme

$$
a=\ln 2,\quad b=\ln(3/2),\quad c=a/(a+b),\quad
\beta=H_2(c),\quad p_-=\liminf p(t),\quad p_+=\limsup p(t).
$$

$H_2$ je binární entropie v bitech. Pro $s>0$ napišme $P(s)=(1-2^{-s})/(1-3^{-s})$. Funkce je přísně rostoucí od $c$ do 1, neboť jde o pravděpodobnost $v\le a$ při hustotě úměrné $e^{-sv}$ na $[0,a+b]$. Pišme $\delta$ pro inverzi s krajními hodnotami $\delta(c)=0,\delta(1)=+\infty$.

**Věta H1.** Bez předpokladu existence limity platí $p_-\ge c$ a následující výroky.

1. Je-li $F(t)/t$ shora omezené, pak $F(t)\asymp t$. Pokud navíc $p_->c$, vyjde níže uvedená ostrá horní mez na lineární koeficient.
2. Je-li $\limsup F(t)/t=\infty$ a $p_->c$, pak pro každé $c<p_0<p_-$ existují $C,T>0$ takové, že
   $$F(t+v)\ge C e^{\delta(p_0)v}F(t)\qquad (t\ge T,\ v\ge0).$$
   Zejména $\liminf\ln F(t)/t\ge\delta(p_-)$ a $p_-\le P(\beta)$ (přibližně $0.74457$). Dokonce $p(t)\ge P(\beta)$ **nemůže platit nakonec** v této větvi.
3. Pro $p_+<p_1<1$ platí po zvětšení $T$ opačný odhad $F(t+v)\le C' e^{\delta(p_1)v}F(t)$ pro všechna $t\ge T,v\ge0$. Je-li $p_+=1$, tento závěr neuplatňujeme. Když $p_-=c$ a $F(t)/t$ není omezené, nelze z bodu 2 odvozovat kladný exponent. Například při $\liminf\ln F(t)/t=0$ a neomezeném $F(t)/t$ musí $p_-=c$.
4. V lineární větvi při $p_->c$ platí
   $$\frac1{p_+(a+b)-a}\ \le\ \liminf F(t)/t\ \le\ \limsup F(t)/t\ \le\ \frac1{p_-(a+b)-a}.$$
   Vzorec se čte i při $p_+=1$.

Jde o klasifikaci pomocí nerovností. Nevylučuje oscilace při dotyku kritické hodnoty ani nedává pravidelnou variaci při dvou různých mezích. C3 zůstává silnější při znalosti limity.

## 2. Důkaz H1

Pro $j$ kroků, $q$ lichých, je $2^j T^j(x)=3^qx+R$ s $0\le R\le3^j-2^j$ indukcí. Slovo délky $j$ určuje jediný zbytek modulo $2^j$ odečtením dvou afinních rovností. Pro $x\le2^j$ a $q\le cj-3$ je obraz pod $2^{j-1}$ pro velká $j$. Ostatních slov je $O(2^{\beta j}/\sqrt j)$ podle Stirlinga a geometrické majoranty binomického ocasu. Posun o $j$ je na dráze prostý. Sčítáním přes dyadické škály vyjde
$F(t)\ll e^{\beta t}/\sqrt t$ pro velká $t$, tedy i $\sum 1/x_i<\infty$.

Počítání následníků dává $F(t)=F(t+a)-O(t+a)+O(t-b)+{\bf1}_{x_0\le e^t}-R(t)$, kde $R$ odečítá liché vstupy s $3x\le2e^t<3x+1$. Integrál $R$ je konečný díky $\sum 1/x_i<\infty$. Integrací z $-\infty$ proto

$$
\int_{-b}^{a}O(t+u)\,du-\int_0^a F(t+u)\,du=t+O_{x_0}(1). \tag{H}
$$

Levá strana je nejvýše $(p(t)(a+b)-a)F(t)$ monotonií obou paritních počtů. To dává $p_-\ge c$, $F(t)\ge(t-O(1))/b$ i dolní mez v bodu 4.

Pro pevné $p\in(c,1)$ zaveďme
$$
Q_p f(t)=p\int_{-b}^0f(t+u)\,du-(1-p)\int_0^a f(t+u)\,du.
$$
Při $p(t)\ge p$ nakonec máme $Q_pF(t)\le t+C_0$ pro všechna dost velká $t$. Při $p(t)\le p$ obráceně $Q_p F(t)\ge t-C_0$. V prvním případě odečtěme přímku $\ell(t)=t/d+B$, $d=p(a+b)-a>0$, s $Q_p\ell=t+C_0$. Takové $B$ existuje, protože $Q_p1=d$. V druhém případě lze přímo použít $Q_pF\ge0$ pro velká $t$.

**Znaménko se přenese na monotónní průměr.** Položme $s=\delta(p)$. Obě míry $p e^{su}du$ na $[-b,0]$ a $(1-p)e^{su}du$ na $[0,a]$ mají stejnou kladnou hmotnost $m$, přesně z rovnice pro $P(s)$. Po normalizaci zvolme nezávislé $U,V$ s těmito dvěma zákony. Definujme
$$
J_f(t)=\mathbb E\int_{t+U}^{t+V} e^{-sw}f(w)\,dw .
$$
Je lokálně absolutně spojitý a skoro všude $J'_f(t)=-e^{-st}Q_pf(t)/m$ podle integrální věty a Fubiniho věty na kompaktech. Při dolní mezi parity tedy $J_{F-\ell}$ nakonec neklesá. Při horní mezi $J_F$ nakonec neroste. Pro $D=\mathbb E\int_U^V e^{-su}du>0$ vždy

$$
D e^{-st}F(t-b)\le J_F(t)\le D e^{-st}F(t+a).
$$

Je-li $F(t)/t$ neomezené, $J_{F-\ell}(t)$ je někdy pozdě kladné (posuň velké $t$ o $b$), pak je omezené zdola kladnou konstantou. Odtud $F(t)\gg e^{st}$. Teď už $J_{F-\ell}\ge J_F/2$ nakonec a porovnání v $t+b$ a $t+v-a$ dává bod 2 pro $v\ge a+b$ s konstantou $e^{-s(a+b)}/2$. Menší $v$ pokrývá monotonie. Stejný důkaz funguje pro eventualitu $p(t)\ge P(\beta)$ s $s=\beta$, což vylučuje faktor $1/\sqrt t$ v odhadu shora. Limita $p_-=P(\beta)$ sama takto vyloučena není. Pro horní mez srovnej $J_F(t+v+b)$ s $J_F(t-a)$, čímž vznikne faktor $e^{s(a+b)}$.

V lineární větvi $J_{F-\ell}$ konverguje k nule, musí tedy být nakonec nekladné. Dostaneme $D e^{-st}F(t-b)\le J_\ell(t)=D e^{-st}(t/d+O(1))$. Pošleme $p\uparrow p_-$ a dostáváme bod 4 včetně $p_-=1$. Tím je důkaz úplný.

## 3. H2 · Co mohou vyloučit všechny pevné moduly současně

**Přesný negativní výsledek.** Pro každý $0<s\le\beta$ existuje konzistentní rodina pravděpodobností $\mu$ na všech konečných zbytcích splňující homogenní bilance následníků s mocninným profilem $X^s$ a lichou hmotností $p=P(s)$. Při předpokládaném společném profilu $F_r(\ln X)\sim\mu(r) F(\ln X)$ čtěme zápis jako limitu poměru i pro nulové hmotnosti. Bilance požadované na každé třídě $A$ jsou
$$
\mu(A)=2^s\mu(x\ {\rm sudé},Tx\in A)+(2/3)^s\mu(x\ {\rm liché},Tx\in A). \tag{R}
$$
Na kladných číslech se malá aditivní oprava při posunu výšky dotkne nejvýše jednoho vstupu. Zdroj i tato chyba po normalizaci vymizí. Rovnice s pevným posunem výšky vzniknou násobením stejným faktorem. Netvrdíme, že konvergence všech tříd plyne z C3.

**Konstrukce.** Na dvojstranné řadě bitů zvolme nezávisle budoucí bity $i\ge0$ s pravděpodobností jedničky $p$ a minulé $i<0$ s pravděpodobností $q=p(2/3)^s$, takže $1-q=(1-p)2^s$. Při čtení v nule:

- Budoucí bity kódují jediné $x$ v $\mathbb Z_2$ díky paritní bijekci po každé délce. Po aplikaci $T$ kód odhodí první bit.
- Na $\mathbb Z_3$ složme z minulosti mapy $L_i(x)=(3^{b_i}x+b_i)/2$ v pořadí od nejstarší k nejnovější. Změna vzdáleného počátku zmizí modulo $3^d$ po $d$ jedničkách, kterých je skoro jistě dost. Nová poslední mapa je přesně aktuální krok. Reziduum je jednotka, neboť po poslední jedničce následují jen půlení.
- Ostatní prvočíselné souřadnice mají nezávislou Haarovu míru, na každé úrovni rovnoměrnou. Obě mapy ji zachovávají. Čínská věta o zbytcích složí společný zákon na každém modulu.

Převážení bitu v čase 0 faktory z (R) změní jeho rozdělení z $p$ na $q$, součet vah je jedna. Po posunu je z něj nejnovější minulý bit a všechny nezávislosti zůstávají. Tím je (R) dokázána **pro všechny moduly najednou**, včetně smíšených. Například modulo 3 je hmotnost třídy 2 rovna $1/(2-q)$ a třídy 1 rovna $(1-q)/(2-q)$ podle geometrické délky posledního běhu nul.

Konstrukce není jediná kladná celočíselná dráha ani model všech omezení z různých měřítek. Vyvrací konkrétní možnost získat spor jen z linearit (R), jejich konzistence a kladnosti. Testovat je třeba například četnost při rostoucí přesnosti spolu s počtem skutečně dostupných reprezentantů. Zkouška [checks.py](checks.py) používá racionální váhy na obou koncích, kontroluje projekce a porušení při chybném převážení.

## 4. H3 · Jak těsně se lze držet u krajní parity

Na větvi $\limsup F(t)/t=\infty$ platí bez existence limity
$$
\limsup_{t\to\infty}t\,[P(\beta)-p(t)]\ \ge\ \tfrac32P'(\beta)=0.16377\ldots . \tag{H3}
$$
Kombinujeme pohyblivou verzi H1 s logaritmickou úsporou v počítání stavů. Tato úspora samotná už je v silnější intervalové verzi [Weaver 28 v3, (24)](https://rstation.ai/problems/collatz/papers/28). Přidávám krátký důkaz potřebné verze pro interval od nuly, aby zde nebyla závislost na neprověřené mocninné větě z téhož rukopisu.

**Počítání.** Ukážeme $F(j\ln2)\ll 2^{\beta j}(j+1)^{-3/2}$. Pro každý čas $0\le i\le j$ dejme
$$d_i=D+\lceil 2\log_2(1+\min(i,j-i))\rceil.$$
Pokud $T^ix\le2^{j-d_i}$ pro některé $i$, stojí takové vstupy celkem nejvýše $\sum_i F((j-d_i)\ln2)$ z prostoty pro každý pevný posun. Pro dost velké $j$ jsou všechna $d_i\le j/2$. Při silné indukci tedy tato část spotřebuje nejvýše
$$2^{3/2}\cdot 2\cdot 2^{-\beta D}\sum_{l\ge1}l^{-2\beta}$$
násobek cílové meze, což při pevném dost velkém $D$ nastavíme pod $1/2$.

U všech ostatních $x\le2^j$ je každý stav větší než $2^{j/2}$. Součin korekcí má logaritmus $o(1)$ a v notaci [S1, lemma o nejmenších zdrojích](SURVIVAL.md) platí
$$S_i\ge-cd_i-1\ge-A-B\ln(1+\min(i,j-i))$$
pro pevné $A,B>0$. Použijeme stejný tříčástový argument s touto pomaleji klesající bariérou. Zde je potřebná úprava důkazu.

U centrované procházky z S1 je pro $a_0\ge0$ a pevné $B$ pravděpodobnost přežití do $m$ nad $-a_0-B\ln(1+i)$ nejvýše $C_B(a_0+1)/\sqrt m$. Nechť $\tau$ je první porušení. Hrubá konstantní bariéra z S1 dává
$\Pr(\tau>i)\ll(a_0+1+B\ln(1+i))/\sqrt i$.
Proto $\mathbb E\ln(1+\tau)\ll_B a_0+1$ součtem přírůstků logaritmu proti ocasům. Zastavení v $\tau\wedge n$ dává $\mathbb E[S_n{\bf1}_{\tau>n}]\le a_0+1+B\,\mathbb E\ln(1+\tau)$. Na dalších $m-n$ krocích, $n=\lfloor m/2\rfloor$, použijeme konstantní bariéru s rezervou $S_n+a_0+B\ln(1+m)$ na přeživších. V průměru je čitatel $O_B(a_0+1)$ z posledního odhadu a z $\ln(1+m)\Pr(\tau>n)\ll_B a_0+1$ pro $m\ge2$. To je požadovaná mez. Funguje i pro opačná znaménka.

Při $S_j\in[-A+h,-A+h+1)$, $h\ge0$ celé, tedy začátek stojí $O(j^{-1/2})$, obrácený konec $O((h+2)j^{-1/2})$ a střed dalších $O(j^{-1/2})$. Po změně váhy na počet slov se opět sečte geometrická řada. Jednomu slovu odpovídá nejvýše jeden zdroj. Tím je indukce uzavřena zvětšením společné konstanty včetně konečného začátku. Po zaokrouhlení $F(t)\ll e^{\beta t}t^{-3/2}$.

**Pohyblivý parametr.** Kdyby (H3) neplatilo, pro nějaké $0<r<3/2$ by nakonec $p(t)\ge P(s(t))$ při $s(t)=\beta-r/t$ podle Taylorova vzorce a přísné kladnosti derivace. Přesněji potřebujeme na celém $[t-b,t+a]$ dolní mez $P(s(t))$. Tu dostaneme volbou $r$ s ostrou rezervou, protože změna $s$ na tomto intervalu je $O(t^{-2})$. Podle H1 s pevným parametrem už $F$ roste alespoň exponenciálně. Zvolme $f(t)=F(t)-Lt$ pro dost velké pevné $L$. Pak $f>0$ nakonec a $Q_{P(s(t))}f(t)\le0$, neboť koeficient lineární části $Q_{P(s(t))}(Lt)$ je $L(P(s(t))(a+b)-a)$, stejnoměrně větší než 1.

Pišme $Y_s(t)=e^{st}J_f(t)$ s parametrem $s$ v obou rozděleních. Při pevném $s$ platí $\partial_tY_s=sY_s-Q_{P(s)}f/m_s$. Navíc $|\partial_sY_s|\le C Y_s$ pro $s$ poblíž $\beta$ a velká $t$. Vskutku v integrálu přes $U,V$ a $U<w<V$ jsou hustoty úměrné $e^{sU},e^{sV}$ a integrand $e^{-sw}f(t+w)$. Logaritmické derivace kladných faktorů jsou na pevných intervalech omezené a $f$ je nezáporná. Derivace v $t$ vychází z integrovaných konců jako v H1, jejich integrály jsou spojité i pro lokálně omezenou schodovitou $F$, takže lze použít řetězové pravidlo. Odtud
$$
\frac{d}{dt}\ln Y_{s(t)}(t)\ge s(t)-C|s'(t)|.
$$
Integrace vynutí $Y_{s(t)}(t)\gg e^{\beta t}t^{-r}$. To odporuje $Y_{s(t)}(t)\ll F(t+a)\ll e^{\beta t}t^{-3/2}$. H3 je dokázáno. Nedává pevný odstup. Pokud by se navíc přijal mocninný odhad (P1) z Weaver 28 v3, prostota a H1 by daly silnější $p_-\le P(\beta-\gamma)$ pro nějaké $\gamma>0$. Tuto dodatečnou větu zde nepřebírám jako ověřenou.
