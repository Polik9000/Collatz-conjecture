# Neomezená hloubka při rostoucím počtu návratů

**Návrh věty pro odbornou kontrolu.** V notaci [5.38](../../../docs/phase5.38-report.md) a [5.39 §1](../../../docs/phase5.39-report.md) existuje pro každé dost velké celé $L$ alespoň řádově $2^{253L/256}$ různých $p\in P$ splňujících

$$
2^L<p<2^{L+2},\qquad J_\infty(p)>\left\lceil\frac{\log_2 p}{256}\right\rceil .
$$

Při každém pevném $J\ge1$ má navíc množina $p\in P$ s $J_\infty(p)>J$ kladnou dolní přirozenou hustotu mezi všemi kladnými čísly.

Tím se přechází od konečných příkladů do $J=68$ v propozici D k neomezeným hodnotám $J$ se **všemi** příchozími časy. Koeficient $1/256$ je zvolen pro jednoduché nerovnosti. Konečný poměr z příkladu $p=85387433$ je mnohem větší. Tvrzení připouští konečné zpoždění pro každý pevný zdroj a rovněž horní mez s větším násobkem logaritmu.

**Původ.** Používám záporný cyklus z [P7, věta 5 a §§2, 7](https://rstation.ai/problems/collatz/papers/178), podmínění modulo tři podle [P10, §1](https://rstation.ai/problems/collatz/papers/339) a odhad pro pozdní příchozí inspirovaný [P12, §8, (3)](https://rstation.ai/problems/collatz/papers/177/v1). P7 pracuje se všemi zdroji a P10 v hlavním příkladu s jiným záporným cyklem. Pro převod do $P$ je zásadní třída $1\bmod 3$. Níže znovu dokazuji všechny potřebné odhady včetně stejnoměrnosti pro rostoucí délku. Žádný číselný výsledek těchto preprintů není předpokladem. [Krátký program](verify_survival.py) ověřuje konečnou část racionální aritmetikou. Důkaz zatím neprošel nezávislou oponenturou ani formalizací.

## 1. Převod do pořadí projektu

Položme $X=2^L$, $J=\lceil(L+2)/256\rceil$, $r=J+1$, $K=\lfloor L/2\rfloor$. Alternativně můžeme ponechat $J$ pevné, vždy $r=J+1$. Zvolme celá $X\le y<2X$ ve třídě

$$
y\equiv1\pmod3,\qquad y\equiv-5\pmod{8^r}.
$$

Je jich $X/(3\cdot8^r)+O(1)$. Prvních $3r$ vstupních parit pro zkrácenou mapu $T$ je $(110)^r$. Na každém bloku je $T^3(x)+5=9(x+5)/8$. Píšeme $\lambda=9/8$, $y_i=\lambda^i(y+5)-5$ a $z=y_r=T^{3r}(y)$. Třídu lze ověřit přímo indukcí, neboť $-5\equiv3\bmod8$.

Ukážeme, že pro kladný podíl těchto $y$ neexistuje **žádný** kladný $s<y$ s $T^k(s)=z$ pro jakékoli $k\ge0$. Pak takové $s$ nezasáhne ani žádný předchozí bod této dráhy, protože stačí pokračovat po ní.

Položme $p=(4y-1)/3$. Je to liché číslo s $3p+1=4y$, tedy $p\in P$, $U(p)=y$ a $X<p<4X$ pro velké $L$. U každého $m\in P$, $m<p$, platí

$$
U(m)=(3m+1)/2^{a(m)}\le(3m+1)/4<y .
$$

Kdyby $m$ vstoupilo do okna po alespoň jednom kroku $U$, menší zdroj $s=U(m)$ by dosáhl $z$. Čas nula vyžaduje zvláštní argument. Okno po $J$ návratů obsahuje právě $y_0,\dots,y_J$ a $(3y_i+1)/2$ pro $i<J$ v příslušném pořadí. Všechna $y_i$ zde začínají dvěma lichými vstupy, protože máme o jednu trojici navíc. Tedy $a(y_i)=1$ a $y_i\notin P$. Mezilehlé stavy jsou alespoň $(3y+1)/2>p$. Ani vstup v čase nula neexistuje. Pozor na pravý okraj. Bod $z=y_{J+1}$ leží až za oknem a může být sudý. Od $y_J$ k němu pokračujeme po třech krocích $T$, bez požadavku na konečnou paritu. Kontrolní program zkouší obě možnosti na 112 příkladech. To dokazuje $J_\infty(p)>J$ pro každé takto chráněné $y$.

## 2. Příchody délky nejvýše K

Slovo délky $k$ s $a$ lichými vstupy působí jako $s\mapsto Gs+I/2^k$, kde $G=3^a/2^k$ a $0\le I\le3^k-2^k$. Horní mez plyne indukcí přidáváním bitu. Při $G<\lambda^r$ je rozdíl směrnic alespoň $2^{-k-3r}$. Pro $k\le K$ máme $3^k8^r<X$ pro velké $L$, neboť $3^5<2^8$ a $4/5+3/256<1$. Takové slovo proto nemůže převést $s<y$ na $z>\lambda^ry$.

Můžeme odstranit úvodní sudé kroky konkurenta a začít v lichém čísle. V čistě sudém případě nemůže hodnota vzrůst. Zbývající slovo má stále délku nejvýše $K$.

### Řez po nejvýše $2r$ lichých inverzích

Od $z$ jdeme nazpět po konkurenčním slově. Zpětné kroky jsou zdvojení a $(2v-1)/3$, je-li celočíselné. Protože $z\equiv-5\bmod3^{2r}$, prvních nejvýše $2r$ lichých inverzí je možných i od $-5$. Každá taková inverze spotřebuje jednu ternární číslici, zdvojení žádnou. Zastavíme hned po $2r$-té liché inverzi, nebo na začátku konkurenta, má-li jich méně. Na záporné dráze jsme v $-b$ s $b$ kladným lichým.

Na kladných velikostech působí podepsaná mapa sudým půlením a lichým krokem $(3v-1)/2$. Nechť cesta od $b$ k prvnímu zásahu 5 má délku $t$ a $a$ lichých kroků. Zbytek jsou celé oběhy $5,7,10,5$. Pro $b\ne5$ je před prvním zásahem každý lichý stav alespoň 7, neboť 1 ani 3 nedosáhnou 5. Proto

$$
\frac{3^a}{2^t}
=\frac5b\prod_{v\ \text{lichý před zásahem}}\frac{3v}{3v-1}
\le\frac5b(21/20)^a\le\frac5b\lambda^{a/2}.
$$

Poslední krok používá $(21/20)^2<9/8$. Pokud konkurent skončil při nejvýše $2r$ lichých inverzích, je jeho směrnice při $b\ne5$ menší než $\lambda^r$. Při $b=5$ může rovnost nastat jen pro $r$ úplných oběhů. To je původní slovo a prostota jeho afinní mapy vynutí $s=y$.

U delšího konkurenta má useknutá koncová část přesně $2r$ lichých kroků. Pak je $a$ sudé a pro $d=t-3a/2$ má tato část směrnici $\lambda^r2^{-d}$. Při $b\ne5$ je $2^{-d}\le5/b<1$, tedy $d\ge1$. Na skutečné dráze je stav řezu

$$
u=2^d(y+5)-b,
$$

jak plyne z rozdílu koncových hodnot $z-(-5)$ a stejné směrnice. Totéž platí pro hlavní případ $b=5,d=0$. Pro pevné $b$ je řez jednoznačný, neboť první zásah 5 je určen a počet zbývajících oběhů stanoví $2r$. Před řezem je nutná směrnice **větší** než $2^d$. Menší je vyloučena srovnáním celých slov výše. Rovnost by vyžadovala $3^{a'}=2^{k'+d}$ u neprázdného slova délky $k'$.

### Kolik tříd může být vyřazeno

Na rovnoměrném ternárním zbytku je zpětné slovo s $a'$ lichými kroky legální s pravděpodobností $3^{-a'}$. Zdvojení permutuje zbytky, lichá inverze vyžaduje jednu třídu a po dělení třemi opět nechává rovnoměrný zbytek. Zastavme při prvním striktním překročení směrnice $A\ge1$ v opačném pořadí kroků. Zastavená slova jsou bez vzájemných prefixů, a jejich součet pravděpodobností legality je nejvýše

$$
A^{-2}\sum_{\text{zastavená slova}}3^{-a'}(3^{a'}2^{-k'})^2
=A^{-2}\sum (3/4)^{a'}(1/4)^{k'-a'}\le A^{-2}.
$$

Poslední součet používá hmotnosti disjunktních binárních válců. Pro legalitu stačí sjednocovací nerovnost. Nezávislost jednotlivých příchozích větví se nepředpokládá.

Při pevné třídě $u\equiv j\bmod3$ získáme mez $w_j A^{-2}$, kde $(w_0,w_1,w_2)=(0,3/4,3)$. Násobek tří dovoluje jen zdvojování. Ve třídě jedna je první krok nutně zdvojení, což zvyšuje další požadovanou směrnici na $2A$ a podmínění stojí nejvýše faktor tři. U třídy dvě použijeme samotný faktor tři.

Protože $y\equiv1\bmod3$, je $u\equiv-b\bmod3$ a faktor $2^d$ zachovává rovnoměrnost uvnitř této třídy. Hlavní případ stojí nejvýše $3/4$. Přičítáme pro každé možné $b\ge7$ nejvýše $w_{-b\bmod3}4^{-d}$. Přesný součet pro lichá $7\le b<2001$ při započtení všech prvních zásahů se sudým $a$ je $894465/4194304$. [Program](verify_survival.py) sleduje každé $b$ až k prvnímu zásahu nebo prvnímu opakování, bez umělého limitu. Zahrnuje i zásahy delší než potřebujeme. Zbytek je nejvýše

$$
75\sum_{b\ge2001,\ b\ \text{liché}}b^{-2}\le\frac{75}2\int_{2000}^\infty x^{-2}\,dx=\frac{75}{4000}
$$

podle konvexity. Zbývá tedy podíl alespoň $1/4-894465/4194304-75/4000>1/64$.

Všechny události, které potřebujeme pro slova délky nejvýše $K$, určuje $y\bmod3^K$. Pro každé $b$ lze sjednocení omezit na slova do této délky. Počítáme **jednou** výslednou množinu ternárních tříd, takže převedení na celá $y$ v předepsané binární třídě stojí aditivní chybu $O(3^K)$. Ta je $o(X/8^r)$ i při rostoucím $r$. Po vyloučení krátkých konkurentů zůstává alespoň $X/(192\cdot8^r)-O(3^K)$ možností.

## 3. Příchody delší než K

Zbývá prokázat, že nekonečný soubor delších slov nezničí tento výsledek. V každém zbývajícím neúspěšném případě vezměme **nejmenší** kladný zdroj $s$ dosahující $z$. Pak $s<y<2X$, první příchod má čas větší než $K$ a jeho předchozí stavy jsou všechny alespoň $s$, jinak by menší stav sám byl zdrojem.

Počet možných $s$ je $O(X^{0.985})$. Zdroje do $\sqrt X$ se do tohoto odhadu vejdou. U větších vyplývá z poměrů za prvních $K$ kroků s $a$ lichými vstupy

$$
1\le T^K(s)/s\le3^a2^{-K}\exp(K/(3\sqrt X)).
$$

Tedy pro velké $L$ platí $a>0.61K$, protože $3^{61}<2^{97}$. Počet těchto slov je nejvýše $2^{0.97K}$ podle binární entropie, neboť $100^{100}<2^{97}61^{61}39^{39}$. Každé slovo určuje jednu třídu modulo $2^K$. Celkem dostáváme $O(X2^{-0.03K})$ zdrojů.

**Počet zdrojů nelze rovnou zaměnit za počet cílů.** Vezměme sjednocení celých jejich drah a spočtěme různé stavy do $Y=C X^{1+1/1280}$ s pevnou dost velkou konstantou $C$. Všechny cíle tam leží, protože $\lambda^5<2$ a $r\le L/256+3$. Zobrazení $v\mapsto T^K(v)$ na celém sjednocení nemusí být prosté, protože dráhy se mohou spojit.

Seřaďme zdroje a každému přiřaďme jen nové stavy do prvního setkání s některou dřívější drahou nebo do prvního vlastního opakování. Vzniknou disjunktní jednoduché cesty, některé mohou být nekonečné. Z každé konečné cesty vyřaďme jejích **posledních** nejvýše $K$ stavů. Na zbytku je $v\mapsto T^K(v)$ prosté, protože obraz leží na téže disjunktní jednoduché cestě. Celková cena vyřazení je nejvýše $O(KX^{0.985})$.

Mezi zbývajícími $v\le Y$ je podle téhož počítání tříd nejvýše $O(Y2^{-0.03K})$ stavů s více než $0.61K$ lichými vstupy. Všechny ostatní se po $K$ krocích zobrazí do intervalu

$$
[1,\ Y2^{-0.03K}+(3/2)^K],
$$

podle afinního vzorce. Prostota omezuje jejich počet délkou tohoto intervalu. Celkový počet možných pozdních cílů je tedy

$$
O(KX^{0.985}+X^{1+1/1280-0.015}+X^{1/2})=o(X^{253/256}).
$$

Každý cíl $z$ odpovídá nejvýše jednomu $y$. Tím je pozdní ztráta zanedbatelná. Pro rostoucí $r$ je $X/8^r$ řádu $X^{253/256}$, pro pevné $r$ řádu $X$. V obou případech dostaneme tvrzení. Pro dolní přirozenou hustotu při pevném $J$ stačí pro každou velkou hranici $Z$ vzít největší $2^L$ s $4\cdot2^L\le Z$.

## 4. Kontroly a omezení

Spuštění v kořeni projektu je `python3 research/astra-review/04-literature/verify_survival.py`. Hlavní místa k nezávislé kontrole jsou přesná definice $J_\infty$, volba jednoho bloku navíc, pořadí inverzních kroků, faktor $3/4$ v hlavní třídě a odstranění konců cest při odhadu pozdních zásahů. Nelze nejprve poslat $X$ do nekonečna s pevným $r$ a pak bez stejnoměrného odhadu dosadit $r$ závislé na $X$.

Výsledek omezuje důkazy založené na krátkém okně. Nemění ekvivalenci v 5.39, propozici E. Každý zde vybraný zdroj může později sestoupit. Odpověď na otázku, zda některý konkrétní zdroj nikdy nesestoupí, se tím nezměnila.
