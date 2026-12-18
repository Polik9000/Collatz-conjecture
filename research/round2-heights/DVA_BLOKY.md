# 2. Mocninná mez z dvojice závislých bloků

**Věta D.** Nechť $T$ je zkrácená Collatzova mapa na kladných celých číslech a $\mathcal O$ množina stavů jedné nekonečné neopakující se dráhy. Položme

$$
\lambda=\log_2 3,\quad c=1/\lambda,\quad
\beta=H_2(c),\quad g=1/400,\quad \sigma=\beta-g.
$$

Existuje absolutní $\sigma_*<\sigma$ takové, že stejnoměrně v dráze a v poloze reálného intervalu $I$ délky $W\ge 1$ platí

$$
\#(\mathcal O\cap I)\ll W^{\sigma_*}. \tag{D}
$$

Stačí uvažovat zprava uzavřený, zleva otevřený interval, u jiných konvencí lze přidat 1. Číslo $\sigma=0.9474555\ldots$ je konkrétní použitelný exponent. Počáteční práh ani absolutní konstanta nejsou efektivní. Věta netvrdí existenci takové dráhy.

**Vztah k literatuře.** [Lyapunov Weaver, rStation 28 v3](https://rstation.ai/problems/collatz/papers/28/v3), §8.1 (P2), uvádí stejný typ úspory s blíže neurčeným kladným rozdílem a pokrývá také konečné cykly jako množiny. Odtud pochází námět přenosu rozdílů přes dvě prvočísla (§7.3) a využití entropie součtu bitů s přenosy (§§7.2, 7.5). Níže **nepředpokládáme** žádný výsledek toho rukopisu. Dokazujeme přímo mez pro vybranou množinu slov s explicitním rozdílem $1/400$. Podmíněné kopírování jednoho bloku dovoluje závislost mezi oběma bloky. Číselnou rezervu získáme vyčíslením ztrát při obnově zbytků. Neprokazujeme všechna tvrzení rukopisu ani prvenství.

## D1. Aritmetická separace

Použijeme standardní Schlickeweiovu větu o podprostorech ve tvaru [Bilu, Theorem 2.3, str. 4](https://arxiv.org/pdf/0907.2098#page=4). Pro konečnou množinu míst včetně nekonečna a dvojici nezávislých racionálních lineárních forem v každém místě leží nenulové celočíselné vektory, u nichž je součin všech příslušných absolutních hodnot nejvýše $\|\mathbf x\|_\infty^{-\epsilon}$, v konečném sjednocení vlastních racionálních podprostorů. $\epsilon>0$ i formy se fixují předem. Normalizace je $|p|_p=p^{-1}$. Primitivita se nevyžaduje.

**Lemma.** Nechť $m\to\infty$, $0\le V\le 2m$, $cm-o(m)\le n\le2m$, $K$ je pevné. Pro celá čísla

$$
D=2^{V+m}u-3^n v\ne0,\qquad
|u|\le K3^n2^{-m},\quad |v|\le K2^V
$$

platí $|D|\ge2^{m-o(m)}$. Přesněji při libovolné předepsané jednotné ztrátě $o(m)$ v dolní mezi $n$ a každém $\epsilon>0$ je nakonec $|D|>2^{(1-\epsilon)m}$.

**Důkaz.** Při nulové souřadnici je to přímé z dolních mezí na $2^{V+m}$ a $3^n$. Jinak dejme $X_1=2^{V+m}u$, $X_2=3^n v$. Volme $X_1-X_2,X_1$ v nekonečnu a souřadnicové formy u 2 a 3. Pro případné porušení je součin shora omezen

$$
|D|\,|X_1|\,2^{-V-m}3^{-n}\le K|D|2^{-m}\le K2^{-\epsilon m}.
$$

Norma je $\le K2^{2m}3^{2m}$, takže stačí použít větu s nějakým menším pevným kladným exponentem. Na každé z konečně mnoha možných přímek s oběma souřadnicemi nenulovými je $v_2(X_1)-v_2(X_2)$ konstantní. Zde je rozdíl alespoň $m-\log_2 K$. Spor dokazuje lemma i jeho uniformitu. V případě $D=0$ se žádná separace nepožaduje.

## D2. Slova bez velkého poklesu

Pro slovo $w$ délky $l$ označme $r_i$ počet jedniček v prvních $i$ bitech, $r=r_l$ a

$$
R(w)=\sum_{0\le i<l,\ w_i=1}2^i3^{r-r_{i+1}}.
$$

Přímou indukcí $2^lT^l x=3^r x+R(w)$, $0\le R(w)\le3^l-2^l$ a $R(AB)=3^{r_B}R(A)+2^{|A|}R(B)$. Každé slovo určí jeden zbytek $x\bmod 2^l$ a obráceně, jak se také vidí postupným přidáváním $2^i$, které přepne další bit. Při pevném $r$ je kód $w\mapsto R(w)\bmod 2^l$ po bitech od nejnižšího trojúhelníkový. Z rovnosti $R(w)\equiv-3^r x\bmod 2^l$ a lichosti koeficientu se v každé pozici získá bit parity nebo jeho doplněk podle předchozích bitů. Zejména při stejném $r$ různé celé paritní bloky dávají různá $R$.

Uvažujme interval délky $2^{2m}$ kdekoli a vstupy $x$ v něm, jejichž prvních $3m$ kroků splňuje

$$
r_i\ge ci-10\log_2 m\qquad (0\le i\le3m). \tag{6}
$$

**Tvrzení.** Horní limita logaritmu maximálního počtu těchto kladných celých vstupů v základu dvě, děleného $2m$, je ostře menší než $\sigma$. U nulového počtu čtěme logaritmus jako $-\infty$.

Předpokládejme opak. Vyberme rostoucí posloupnost $m$ a intervaly s alespoň $2^{2m(\beta-g)-o(m)}$ takovými vstupy. Podržme nejpočetnější skupinu se stejnými počty jedniček v prvním a druhém bloku délky $m$. Je jen $(m+1)^2$ možností. Vyberme rovnoměrně **z této skupiny**. Nejde o předpoklad náhodnosti dráhy. První dva bloky označme $A,B$, jejich počty $r_A,r_B$. Dále

$$
r_A=(c+a)m,\quad r_B=(c+b)m,\quad z=a+b,\quad
r=r_A+r_B,\quad y=T^{2m}x,\quad Y=y\bmod 2^m.
$$

Zde $a,b$ značí odchylky četností pouze v tomto důkazu. Po výběru podposloupnosti je můžeme v asymptotických nerovnostech nahradit limitami s chybou $o(1)$. Z (6) platí v limitě $a,z\ge0$, zatímco $b$ může být záporné. Protože ve vstupním intervalu je nejvýše jeden zástupce každé třídy modulo $2^{2m}$, máme pro Shannonovu entropii v bitech

$$
H(A,B)\ge (2\beta-2g)m-o(m).
$$

Použijeme konstanty

$$
L=\log_2(c/(1-c)),\quad C=2/\ln2,\quad d=2c-1.
$$

Z $H_2''(p)\le-4/\ln2$ plyne

$$
H_2(p)\le\beta-L(p-c)-C(p-c)^2. \tag{7}
$$

Řetězové pravidlo a konkávnost tedy dávají $H(A)/m\le\beta-La-Ca^2$ a $H(B)/m\le\beta-Lb-Cb^2$, zvláště $Lz\le2g+o(1)$. Dalších $m$ bitů je bijektivním kódem $Y$ a jejich součet je z (6) alespoň $(c-z)m-o(m)$. Tečna v (7) dává

$$
H(Y)/m\le\beta+Lz+o(1). \tag{8}
$$

## D3. Co skutečně odhalí rostoucí modul

Při daném $B$ vylosujme další $A'$ podmíněně nezávisle se stejným podmíněným zákonem jako $A$. Oba páry $(A,B),(A',B)$ leží ve skupině. Značme odpovídající veličiny $x',y',Y'$ a $\Delta=R(A)-R(A')$. Dokážeme

$$
H(\Delta\mid Y-Y')\le\lambda a m+o(m),\qquad
H(B\mid Y,A,A')\le\lambda z m+o(m). \tag{9}
$$

Rozdíl $Y-Y'$ se počítá v $\mathbb Z/2^m\mathbb Z$. Z (6) pro každý sčítanec v $R(A)$ platí $i+\lambda(r_A-r_{i+1})\le m+\lambda a m+O(\log m)$. Pro $R(B)$ použijeme $i+\lambda(r-r_{m+i+1})\le m+\lambda z m+O(\log m)$. Proto

$$
0\le R(A)\le 2^{m+\lambda a m+O(\log m)},\qquad
0\le R(B)\le 2^{m+\lambda z m+O(\log m)}.
$$

Při porovnání libovolných dvou vstupů v celé skupině je rozdíl $x$ nejvýše $2^{2m}$ v absolutní hodnotě a rozdíl $y$ nejvýše $3^r+(3/2)^{2m}\le 2\cdot3^r$ nakonec. Používáme zde $r\ge 2cm-O(\log m)$. Velikost levého kraje intervalu do odhadu nevstupuje.

* Pro jeden pár se společným $B$ přesně platí
  $2^{2m}(y-y')=3^r(x-x')+3^{r_B}\Delta$.
  Tedy $3^{r_B}\mid y-y'$. Porovnejme dva takové páry se stejným $Y-Y'$, i s různými hodnotami $B$. Rozdíl jejich rozdílů $y-y'$ je dělitelný $2^m3^{r_B}$, po dělení jej označme $u$. Rozdíl rozdílů $x-x'$ označme $v$. Rozdíl obou $\Delta$ je $2^{3m}u-3^{r_A}v$ s $|u|\le4\cdot3^{r_A}2^{-m}$, $|v|\le2\cdot2^{2m}$. Různé hodnoty $\Delta$ mají podle D1 s $V=2m,n=r_A$ rozestup alespoň $2^{m-o(m)}$. V uvedeném rozsahu se jich tedy vejde nejvýše $2^{\lambda a m+o(m)}$.
* Pro stejné $A,Y$ u dvou vstupů $x,\tilde x$ dělí $2^m$ jak $x-\tilde x$, tak $y-\tilde y$. Po odečtení a dělení $2^m$ máme
  $R(B)-R(\tilde B)=2^{2m}u-3^r v$,
  kde $u=(y-\tilde y)/2^m$, $v=(x-\tilde x)/2^m$. Zde $|u|\le2\cdot3^r2^{-m}$, $|v|\le2^m$. Použijme D1 s $V=m,n=r$. Stejné $R(B)$ znamená stejné $B$ díky pevnému $r_B$. V tomto vlákně tedy zbývá nejvýše $2^{\lambda z m+o(m)}$ možností $B$, a dodatečné podmínění na $A'$ počet nezvýší.

Entropie je nejvýše logaritmus počtu možností, což dokazuje (9). Odhad připouští i rovné celé obrazy a více párů se stejným $\Delta$. Počítání rozestupů by bez celočíselných rovností a omezení **rozdílů** $x,y$ nebylo oprávněné.

## D4. Entropie bez předpokladu nezávislosti bloků

Všechna podmínění jsou na konečných množinách. Používáme $H(U,V)=H(U)+H(V\mid U)$, nezápornost podmíněné entropie a pokles entropie podmíněním. První rovnost je rozepsání logaritmu společné pravděpodobnosti, poslední vlastnost plyne z konkávnosti $-x\log_2 x$. Položme

$$
u_i=\Pr(A_i=1\mid B,A_0,\ldots,A_{i-1})
$$

jako náhodnou veličinu podle odhalené historie a obdobně $u_i'$ pro $A'$. Potom $\sum_i\mathbb E(u_i-c)=am$. Z (7) součtem po bitech a z dolní meze na $H(A\mid B)=H(A,B)-H(B)$ vyplývá

$$
\frac C m\sum_i\mathbb E(u_i-c)^2
\le 2g-Lz-Cb^2+o(1). \tag{10}
$$

Při výpočtu entropie $\Delta\bmod 2^m$ od nejnižšího bitu podmiňme každý bit navíc na $B$ a obě předchozí paritní historie. Ty určují všechny nižší bity rozdílu i přenos. Pod tímto podmíněním jsou oba nové paritní bity nezávislé. Podle D2 má bit rozdílu, případně jeho doplněk, pravděpodobnost jedničky

$$
\frac{1-(1-2u_i)(1-2u_i')}{2}.
$$

Platí $H_2((1-t)/2)\ge1-t^2$ pro $|t|\le1$. Skutečně $1-H_2((1-t)/2)$ má řadu $\sum_{j\ge1}t^{2j}/((2j)(2j-1)\ln2)$ získanou integrací logaritmické řady, s kladnými koeficienty o součtu 1 podle spojitosti v 1. Součin čtverců je nejvýše průměr čtvrtých mocnin a obě historie mají stejný zákon. Pro $0\le u\le1$ navíc

$$
(2u-1)^4\le d^4+8d^3(u-c)+7(u-c)^2.
$$

Po odečtení tečny je koeficient u čtverce $4[(2u-1)^2+2d(2u-1)+3d^2]\le4(1+2d+3d^2)<7$. Řetězové pravidlo, podmínění a (10) proto dávají

$$
\frac{H(\Delta)}m\ge 1-d^4-8d^3a-\frac7C(2g-Lz-Cb^2)-o(1). \tag{11}
$$

Druhá část informace zůstává v $B$. Z podmíněné nezávislosti kopií a subaditivity

$$
\begin{aligned}
H(B\mid A,A')&= H(B)+2H(A\mid B)-H(A,A')\\
&\ge 2H(A,B)-H(B)-2H(A)\\
&\ge m[\beta-4g+L(a+z)+C(2a^2+b^2)]-o(m).
\end{aligned} \tag{12}
$$

Kritický krok spojuje obě meze. Dvojice $(Y,Y')$ určuje $(Y-Y',Y)$ a obráceně. Přidání $\Delta$ k první souřadnici stojí nejvýše první chybu v (9). Ve druhé souřadnici je třeba ošetřit, že $Y-Y'$ může o $B$ něco prozradit i při známých $A,A'$. Pro pevné $A,A'$ je $\Delta$ pevné a platí

$$
2^{2m}(y-y')=3^r(x-x')+3^{r_B}\Delta.
$$

Z toho je $x-x'$ jednoznačně určeno modulo $2^{2m}$. Rozdíl v intervalu šířky $2^{2m}$ má pro tento zbytek nejvýše dvě možnosti (oba krajní body současně do intervalu nepatří). Každá určuje $y-y'$ přesně. Tedy $H(Y-Y'\mid A,A')\le1$. Nyní

$$
\begin{aligned}
2H(Y)&\ge H(Y,Y')=H(Y-Y')+H(Y\mid Y-Y')\\
&\ge H(\Delta)-\lambda a m+H(Y\mid A,A')-1-o(m)\\
&\ge H(\Delta)+H(B\mid A,A')-\lambda(a+z)m-o(m).
\end{aligned} \tag{13}
$$

Poslední krok využívá druhou část (9). Prosté nahrazení $H(Y\mid Y-Y')$ výrazem $H(Y\mid A,A')$ bez této kontroly by obecně neplatilo.

## D5. Číselný spor a indukce

Z (8), (11)–(13) po dělení a přechodu k limitám dostaneme

$$
1-d^4-\beta\le
(4+14/C)g+(\lambda-L+8d^3)a+
(\lambda+L-7L/C)z-2Ca^2-(C+7)(z-a)^2. \tag{14}
$$

Použijeme pouze racionální nerovnosti

$$
0.6309<c<0.631,\quad 0.77<L<0.78,\quad
\lambda<1.585,\quad 2.88<C<2.89,\quad \beta<0.95.
$$

Také $1/C=\ln2/2>0.693/2$. Lze je ověřit porovnáním mocnin a řadou pro $\ln2$ (viz ověřovač). Proto $0\le z\le 2g/L<0.0065$, $0\le a$, $0<d<0.262$. Levá strana (14) je větší než $0.04528$. Na pravé straně jsou koeficienty u $g,a,z$ po řadě menší než $8.87,0.96,0.5$. Po roznásobení posledního čtverce zahodíme nekladný člen v $z^2$. Koeficient u $a$ je pak nejvýše $0.96+2(2.89+7)0.0065<1.09$. Doplněním na čtverec je pravá strana nejvýše

$$
8.87/400+0.5\cdot0.0065+
\frac{1.09^2}{4(3\cdot2.88+7)}<0.0445.
$$

To je spor. Dokázali jsme ostrost horní limity v D2, tedy existenci pevného $\rho$ mezi touto limitou a $\sigma$, přičemž můžeme vzít $\rho>0.9$. Nakonec je počet v D2 nejvýše $2^{2m\rho}$ pro každou polohu intervalu.

**Přechod k jedné dráze.** Označme $G(W)$ supremum počtu stavů v intervalu šířky $W$ přes polohy a neopakující se dráhy (přidejme možnost prázdné množiny). Při $W=2^{2m}$ zbývají vstupy, které porušují (6). Pro každý pevný čas $i\le3m$ a počet $r_i$ při porušení leží všechny jejich obrazy v intervalu šířky nejvýše

$$
3^{r_i}2^{-i} W+(3/2)^i\le W m^{-10\lambda}+(3/2)^{3m}\le 2Wm^{-10\lambda}
$$

pro velká $m$, protože $(3/2)^3<4$. Při pevném posunu jsou obrazy na jedné takové dráze různé. Zvětšeme případně šířku na $3Wm^{-10\lambda}$ pro okraje. Je $O(m^2)$ dvojic $(i,r_i)$. Dostáváme

$$
G(W)\le W^\rho+O(m^2)G(3Wm^{-10\lambda}).
$$

Zaokrouhlení argumentu nahoru na mocninu čtyř přidá faktor nanejvýš 4. V silné indukci s cílem $G(W)\le K W^\rho$ je koeficient u $K W^\rho$ z druhého členu $O(m^{2-10\lambda\rho})<1/2$ nakonec. Zvolme $K\ge2$ i pro konečný začátek podle počtu celých bodů. Zaokrouhlení obecné šířky dokazuje (D) s $\sigma_*=\rho$. Žádná limita přes různé počáteční hodnoty se nepřenáší na časový průměr jedné výjimky.

**Alternativní verze pro konečné kontroly.** Do D2–D5 po (14) není potřeba prostota obrazů. V poslední indukci je naopak zásadní. Na konečné cestě lze pevný posun pro danou vrstvu počítat jen při dostatečném pokračování s navzájem různými obrazy. Důkaz o všech měřítkách používá nekonečnou neopakující se dráhu.
