# Delší okno bez setkání s menším zdrojem

**E1 · VERIFIED jako matematický argument s konečným celočíselným lemmatem.** Výsledek této oponentury rozvíjí D, část SURVIVAL. Nezávislá kontrola je žádoucí hlavně u zkrácené ternární přesnosti v lemmatu 2. Světová priorita není ověřena.

## Věta a rozsah

Nechť $T$ půlí sudá čísla a lichá posílá na $(3x+1)/2$. Pro kladná lichá $x$ dejme $a(x)=v_2(3x+1)$, $U(x)=(3x+1)/2^{a(x)}$ a $P=\{x:a(x)\in\{2,3\}\}$. Pro $p\in P$ vyjdeme z $y=U(p)$. Počítadlo začíná nulou a zvýší se při každém odchodu s $a\ge2$. Okno $W_J$ končí **ihned po** $J$-tém takovém odchodu, včetně výsledku, a $W_0=\{y\}$. Označme $J_\infty(p)$ nejmenší $J$, pro které některé $m\in P$, $m<p$, má $U^k(m)\in W_J$ pro nějaké $k\ge0$. Prázdné minimum je $+\infty$.

Pro všechna dost velká celá $L$ a současně pro každé celé $1\le J\le\lceil(L+2)/60\rceil$ je při $X=2^L$ alespoň

$$
\frac{X}{384\cdot8^{J+1}}
$$

různých $p\in P$ v $(X,4X)$ s $J_\infty(p)>J$. Zejména alespoň řádově $2^{19L/20}$ čísel má zpoždění větší než $\lceil(\log_2 p)/60\rceil$. Pro pevné $J$ plyne kladná dolní přirozená hustota volbou největšího $X$ s $4X$ pod daným limitem. Dosazením původního $J=\lceil(L+2)/256\rceil$ dostáváme i exponent $253/256$ z D. Čísla pro různé délky se mohou měnit.

### Lemma 1. Převod mezi časy

Položme $r=J+1$, $\lambda=9/8$, $j=L-3r$. Vezměme všechna

$$
X\le y<2X,\qquad y\equiv1\bmod3,\qquad y\equiv-5\bmod 8^r.
$$

Je jich $2^j/3+O(1)$. Na bloku s paritou 110 se $x+5$ násobí $\lambda$. Proto $y_i=T^{3i}(y)=\lambda^i(y+5)-5$ pro $0\le i\le r$ a $z=y_r$. Přesněji pro $i<r$ je $y_i\equiv3\bmod 8$, takže $a(y_i)=1$ a $a((3y_i+1)/2)\ge2$. Pro $i<J$ je $y_{i+1}$ liché, takže na mezilehlém vrcholu je exponent přesně 2. Bod $z$ již může být sudý.

Jestliže žádný kladný zdroj $s<y$ nedosáhne $z$ po libovolném počtu kroků $T$, pak $p=(4y-1)/3$ vyhovuje. Skutečně $p$ je liché, $a(p)=2$, $X<p<4X$ a pro $m<p$ z $P$ máme $U(m)\le(3m+1)/4<y$. Vstup s $k\ge1$ by dal zakázaný zdroj $s=U(m)$, protože z okna lze po $T$ pokračovat až do $z$. Při $k=0$ mají všechny $y_i$ v okně exponent jedna a všechny mezilehlé vrcholy převyšují $p$. Tento krok vyžaduje blok navíc.

### Lemma 2. Krátcí konkurenti a přesnost po řezu

U každého dosažitelného $z$ s konkurentem zvolme nejmenší kladný zdroj $s$ vedoucí do $z$ a jeho první zásah v čase $k$. Máme $s<y<z$, $s$ liché a všechny mezistavy alespoň $s$. Rozdělme případy podle

$$
K=L-\lceil 3\log_2 L\rceil .
$$

Pro $k\le K$ označme $q$ počet lichých kroků, $G=3^q/2^k$. Tvrdím, že $G\ge\lambda^r$. Kdyby bylo menší, z afinního zbytku $0\le R\le3^k-2^k$ (indukce při přidání bitu) dostaneme
$z\le\lambda^r s+(3/2)^k$. Proto $s>y-(3/2)^K\ge X/2$ pro velká $L$. Ze součinu krokových poměrů a minimality $s$ nyní

$$
\lambda^r < z/s\le G\exp(K/(3s)),
\quad 0<1-G/\lambda^r=O(L/X).
$$

Avšak $G/\lambda^r=3^{q-2r}2^{3r-k}$. Je-li $q\ge2r$, kladná mezera je alespoň $2^{-K}\ge L^3/X$. Je-li $q<2r$ a $k\ge3r$, je poměr nejvýše $1/3$. Při $q<2r$, $k<3r$ je mezera alespoň $3^{-2r}\gg L^3/X$. Všechny tři možnosti jsou sporné. Právě zde je využit nejmenší zdroj i pro **krátké** slovo.

Přečtěme slovo pozpátku od $z$ a zároveň od $-5$. Operace jsou $v\mapsto2v$ a $v\mapsto(2v-1)/3$. Druhá spotřebuje jednu ternární číslici, první žádnou. Díky $z\equiv-5\bmod 3^{2r}$ je záporná větev celočíselná do $2r$ lichých inverzí. Zastavíme po poslední z nich nebo na začátku slova, nastal-li dříve. Tam je záporná hodnota $-b$ s kladným lichým $b$, protože poslední provedená inverze je lichá.

Na velikostech záporných čísel je lichý krok $(3v-1)/2$. Z $b$ do prvního zásahu 5 vede jednoznačná cesta délky $t$ s $a$ lichými kroky, pak následují celé oběhy $5,7,10,5$. Jestliže $b\ne5$, jsou liché vstupy před zásahem alespoň 7 (1 a 3 do 5 nevedou). Tedy

$$
3^a/2^t=(5/b)\prod_{\text{liché vstupy }v}3v/(3v-1)
 \le (5/b)(21/20)^a\le(5/b)\lambda^{a/2}.
$$

Při $q\le2r$ by sklon celého slova byl příliš malý, kromě přesně $r$ oběhů od 5. Ty vynucují původní slovo a $s=y$ prostotou afinního předpisu. Zbývá $q>2r$. Zde $a$ je sudé, $d=t-3a/2$ je celé, koncová část má délku **$3r+d$** a sklon $\lambda^r2^{-d}$. Pro $b=5$ je $d=0$, jinak $2^{-d}\le5/b<1$. Z rozdílu dvou afinních obrazů je kladný stav v řezu
$u=2^d(y+5)-b\equiv-b\bmod3$. Zbylá neprázdná část potřebuje sklon striktně nad $2^d$, rovnost znemožní lichý krok a jednoznačnost prvočíselného rozkladu.

V obráceném čtení od $u$ zastavme při prvním překročení $2^d$. Pro spotřebovanou délku $h$ a počet lichých inverzí $a'$ je poslední násobek $3/2$. Proto

$$
3^{a'}\le (3/2)2^{h+d}\le (3/2)2^{K-3r}.
$$

**Společná přesnost.** Stačí jediné $Q=3^{\lfloor\log_3((3/2)2^{K-3r})\rfloor}$ pro všechna $b$. Legalitu takového slova určuje $u\bmod3^{a'}$ a tedy $y\bmod Q$. Bereme jen $b$ s možnou délkou koncové části, případně počtem oběhů, a zastavená slova délky nejvýše $K-3r-d$. Toto je nadmnožina všech krátkých překážek. Platí $Q=O(2^j/L^3)$, zatímco hrubá přesnost $3^K$ by teď byla příliš velká.

Pro rovnoměrný ternární zbytek je legalita jednoho takového slova četností $3^{-a'}$, neboť při liché inverzi je potřebná jedna třída ze tří a po vydělení zbývají rovnoměrné číslice. Zastavená slova jsou bez vzájemných prefixů. Pro práh $A\ge1$ proto součet četností nepřevyšuje
$A^{-2}\sum (3/4)^{a'}(1/4)^{h-a'}\le A^{-2}$.
Součet vpravo je hmotnost disjunktních binárních válců. Žádné tvrzení o nezávislosti legalit nepotřebujeme. Pod podmínkou $u\equiv l\bmod3$ stojí odhad nejvýše $w_l A^{-2}$ pro $w=(0,3/4,3)$. Ve třídě 0 se lze jen zdvojovat. Ve třídě 1 je první inverze zdvojení, další práh tedy $2A$, podmínění stojí nejvýše faktor 3. Ve třídě 2 stačí faktor 3.

Pro každé $b$ je konec při pevném $r$ jednoznačný. Násobení $2^d$ zachovává rovnoměrnost uvnitř třídy. Hlavní případ $b=5$ stojí nejvýše $3/4$. Další ztráta pro lichá $7\le b<2001$ se sudým $a$ je
$\sum w_{-b\bmod3}4^{-d}=894465/4194304$.
Nezávislý výpočet v [survival.py](survival.py) uchovává již rozřešené cesty přímo na záporných celých číslech. Opakování před zásahem znamená, že k němu nikdy nedojde. Každý start skutečně skončil. Pro větší lichá $b$ je ztráta nejvýše $75\sum b^{-2}\le75/4000$ integrací přes intervaly šířky 2 se středy v $b$ a konvexitou. Zbývá podíl alespoň $377339/20971520>1/64$. Počítáme **jednou** sjednocení příslušných tříd modulo $Q$ v jedné binární třídě. Zbývá alespoň $2^j/192-O(Q)$ možností.

### Lemma 3. Pozdní cíle jsou řídké i při rostoucím okně

Zdrojů $s<2X$ s $k>K$ je $o(2^j/L)$. Do $\sqrt X$ je to okamžité. Jinak ze skutečnosti $T^K(s)\ge s$ a ze součinu poměrů dostaneme pro velká $L$ více než $0.6309K$ lichých vstupů, neboť $3^{6309}<2^{10000}$ a chyba v logaritmu je nejvýše $K/(3\sqrt X)$. Jejich slov je nejvýše $2^{\beta K}$ pro $\beta=H_2(6309/10000)<19/20$, jak plyne sečtením binomických vah. Každé určuje jednu třídu modulo $2^K$ s $O(L^3)$ zástupci. Rozhoduje **ostrá** nerovnost pro $\beta$ a $j\ge19L/20-O(1)$.

Sjednocení všech drah takových zdrojů rozložme v libovolném pevném pořadí na disjunktní jednoduché cesty. U každé přidáváme stavy do prvního vlastního opakování nebo vstupu do sjednocení předchozích drah, bez bodu setkání. Odstraníme posledních nejvýše $j$ stavů každé konečné cesty. Cena je $o(2^j)$ a posun o $j$ je na zbytku prostý, protože obraz ještě leží na téže disjunktní cestě.

Zde využijeme i tvar **cílů**. Platí $z=9^r v-5$ pro celá $v=(y+5)/8^r$ v intervalu délky $2^j$. Parita délky $j$ určuje $z\bmod 2^j$, tedy též $v\bmod2^j$. V polootevřeném intervalu určuje přímo $v$. Cílů s více než $0.57j$ lichými vstupy je tudíž nejvýše $2^{j H_2(0.57)}=o(2^j)$. Ostatní mají obraz nejvýše

$$
O\left(2^{L+r/5-(1-(8/5)\,0.57)j}+(3/2)^j\right)=o(2^j).
$$

Použili jsme $\lambda^5<2$, $3^5<2^8$ a $1+1/300-0.088\cdot19/20<19/20$. Prostota nyní omezuje i počet těchto cílů. Každý odečtený cíl odpovídá jedinému $y$. Po odečtení všech chyb z lemmatu 2 zůstává pro velká $L$ alespoň $2^j/384$, rovnoměrně ve zvoleném rozsahu. Tím je věta dokázána.

## Co ověřit dál

Předchůdci jsou [D](https://github.com/Polik9000/Collatz-conjecture/blob/b83b6fcdb2755c768a96d250d1077d2b7e6c7b19/research/astra-review/04-literature/SURVIVAL.md) a [rStation 178](https://rstation.ai/problems/collatz/papers/178), kde se počítá setkání ze všech menších startů na hodinách $T$. V této větě se měří návraty v pořadí $P$. Klíčové úpravy vůči D jsou minimalita i pro krátké slovo, přesnost daná **prvním** překročením po odečtení délky konce a řídkost cílů přímo v jejich aritmetické posloupnosti. Kontrola [výstupu](survival.txt) pro malé vstupy netestuje asymptotický práh. Pro další revizi doporučuji ověřit lemma 2 na zbytcích modulo $3^{a'}$ indukcí podle délky, samostatně přepočítat konečný součet a zkusit odstranit faktor $L^3$ bez záměny limit. Výsledek vylučuje univerzální krátká okna. I všichni takto nalezení kandidáti mohou později dojít do 1.
