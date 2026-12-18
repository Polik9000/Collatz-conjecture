# S1–S2 · Kritická mez pro pozdní zásahy do oken E1

Používám [E1, lemmata 1–2](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/SURVIVAL.md) po vlastní [kontrole](E-CHECK.md). Následující argument mění rozhraní mezi krátkými a dlouhými cestami, počítá kandidáty podle všech prefixů a omezuje počet cílových stavů, které může jediná krátká část jedné dráhy odstranit. Nejde o výrok o jednom pevném věčně přežívajícím startu.

## Věta S1

Pišme $c=\log_3 2$, $\beta=H_2(c)=0.949955527\ldots$ a $X=2^L$. Nechť $P$ jsou kladné liché vstupy s $v_2(3x+1)\in\{2,3\}$. Od $U(p)$ počítejme odchody s exponentem alespoň dvě až po výsledek $J$-tého včetně. Za setkání platí zásah kteréhokoli stavu tohoto okna z $m\in P$, $m<p$, v libovolném čase $U$, včetně času nula.

Existuje absolutní konstanta $C$ taková, že pro všechna dost velká $L$ a zároveň všechna $J\ge1$ s
$$
r=J+1,\qquad j=L-3r\ge\beta L-\tfrac32\log_2 L+C \tag{S}
$$
existuje alespoň $2^j/384$ různých $p\in P\cap(X,4X)$ bez takového setkání. E1 mělo $J\le\lceil(L+2)/60\rceil$. Zde přípustný konec rozsahu dosahuje $(1-\beta)L/3+\tfrac12\log_2 L-O(1)$. Zlepšení lineární konstanty je malé. Při prodloužení okna klesá zaručený počet svědků. Pro každé původní $J$ se jeho mez zachovává.

## Krátké zásahy

Bereme stejné $y\in[X,2X)$, $y\equiv1\bmod3$, $y\equiv-5\bmod8^r$, $z=(9/8)^r(y+5)-5$, $p=(4y-1)/3$. Pro $r<L/100$ stačí původní E1. Dále $L/100\le r\le0.017L$ pro velká $L$, tedy $j\ge0.949L$. Volme $K=L-10$.

V krátké části E1 se mění dvě kontroly. Kdyby minimální konkurent měl $k\le K$ a sklon $G< (9/8)^r$, muselo by $0<1-G/(9/8)^r=O(L/X)$. Pro $q\ge2r$ lichých kroků je kladná mezera alespoň $2^{3r-K}$ (zde nutně $k>3r$). Pro $q<2r$ je alespoň $\min(2/3,3^{-2r})$. Obojí je nyní $\gg L^2/X$. Zůstává tedy rozklad z E1 s $G\ge(9/8)^r$.

Při prvním překročení stačí společná přesnost $Q\le(3/2)2^{K-3r}$, takže $Q/2^j\le3/2048$. Ve třídě $y\equiv1\bmod3$ přežívá z krátkého testu podíl nejméně $1/64$. V proměnné $(y+5)/8^r$ délky intervalu $2^j$ projde každý úplný blok $Q$ postupně všemi třídami. Proto zůstává nejméně $(2^j-Q)/192$. Neodečítáme za každý zakázaný vzor samostatnou chybu zaokrouhlení.

## Lemma o nejmenších zdrojích

Počet $s<2X$, pro něž $T^i(s)\ge s$ při každém $i\le K$, je
$$O(2^{\beta L} L^{-3/2}). \tag{1}$$
Zdroje $\le\sqrt X$ lze účtovat přímo. Pro větší položme $S_i=q_i-ci$, kde $q_i$ počítá liché kroky prefixu. Součin poměrů a $T^l(s)\ge s$ dávají $S_i\ge-K/(3s\ln3)\ge-1$ pro všechny prefixy. Každé slovo délky $K$ pokrývá nejvýše $2^{11}$ zdrojů. Počítejme slova pomocí pomocné pravděpodobnosti nezávislých Bernoulliho bitů parametru $c$.

Pro centrovanou procházku s přírůstky velikosti nejvýše 1 a rozptylem $\sigma^2=c(1-c)>0$ je pravděpodobnost, že neklesne pod $-a$ po $m$ kroků, nejvýše $C_1(a+1)/\sqrt m$ pro $a\ge0$. Skutečně zastavme při prvním poklesu pod $-a$, dosažení $B=\sqrt m$ nebo v čase $m$. Z nulové střední hodnoty zastaveného součtu je pravděpodobnost horního výstupu nejvýše $(a+1)/(B+a+1)$. Čas $\tau$ je omezený a $\sigma^2\mathbb E\tau=\mathbb E S_\tau^2\le(a+1)(B+1)$ z intervalu $[-a-1,B+1]$ a nulové střední hodnoty. Pravděpodobnost $\tau=m$ je tedy $O((a+1)/\sqrt m)$. Stejný důkaz funguje pro opačná znaménka.

Rozdělme kroky na tři nezávislé části téměř stejné délky. Při $S_K\in[h,h+1)$, $h=-1,0,1,\ldots$, musí první část zůstat nad $-1$ včetně, poslední čtená pozpátku s opačnými přírůstky nad $-h-2$ včetně, protože $S_{K-i}-S_K\ge-1-S_K$. Po fixaci obou konců je požadovaná pravděpodobnost střední části $O(K^{-1/2})$ z maximální binomické atomové hmotnosti (Stirling). Dohromady $O((h+3)K^{-3/2})$. Slovo má pravděpodobnost $2^{-\beta K}(c/(1-c))^{S_K}$. Po přepočtu na počet slov se zbývající geometrická řada s faktorem $h+3$ sečte, protože $c>1/2$. To dokazuje (1). Toto je počítání všech slov s bariérou, nikoli pravděpodobnostní hypotéza o skutečné dráze.

## Lemma o rozestupech

Na libovolné jednoduché cestě se v úseku délky $j$ nachází nejvýše absolutně omezený počet našich cílů. Jsou-li $z,z'=T^d z$ dva z nich a $1\le d\le r$, pak
$$3^{2r}\mid 5\cdot2^d-5\cdot3^q+R_d,$$
protože oba cíle jsou $-5\bmod3^{2r}$. Absolutní hodnota pravé strany je nejvýše $11\cdot3^d<3^{2r}$ pro velká $r$, tedy nula. Stejné slovo proto vede z $-5$ zpět do $-5$. Je skutečně přípustné, neboť integrální konec afinního slova vynutí paritu všech kroků redukcí po jednom modulo 2. Z cyklu $-5,-7,-10$ vychází $d=3l$ a $(z'+5)/(z+5)=(9/8)^l<2$. Tedy $l\le5$. V každém úseku o délce $r$ leží všechny cíle nejvýše 15 kroků od prvního. Jelikož $j/r\le100$, dostáváme tvrzení.

## Dokončení

U pozdního konkurenta vezměme nejmenší kladný zdroj vedoucí do cíle a první zásah. Všechna jeho prvá $K$ pokračování jsou alespoň tak velká jako on, takže platí (1). Sjednocení drah těchto zdrojů rozložme postupně na jednoduché disjunktní cesty, každou ukončíme těsně před již přítomným stavem nebo vlastním opakováním. Posledních $j$ stavů každé konečné cesty stojí podle lemmatu o rozestupech dohromady nejvýše $C_2 2^{\beta L}L^{-3/2}$ **cílů**. Na zbytku je posun o $j$ prostý.

Stejně jako v E1 parita délky $j$ určí $v=(y+5)/8^r$ modulo $2^j$ z $z=9^r v-5$, tedy v daném polootevřeném intervalu určí $v$ celé. Nad $0.57j$ lichými vstupy je cílů nejvýše $2^{j H_2(0.57)}=o(2^j)$. Ostatní mají obraz $O(2^{L+r/5-0.088j}+(3/2)^j)=o(2^j)$, protože $1+0.017/5<1.088\cdot0.949$. Prostota tento odhad přenese na počet. V (S) zvolme $C$ tak velké, že $C_2 2^{-C}<1/1024$. Z $(1-3/2048)/192-1/1024>1/384$ vychází požadovaná mez po odečtení $o(2^j)$. Každému cíli odpovídá jediné $p$. Konec okna a vstup v čase nula pokrývá E1, lemma 1.

Testy [checks.py](checks.py) kontrolují konečnou aritmetiku, dělitelnost, dynamické počítání slov i okraje. Nedávají efektivní práh pro $C,L$ ani důkaz, že mez (S) je optimální. Bariéra počítání podle všech minimálních zdrojů je konkrétní ztráta. U ještě delších oken by bylo třeba kontrolovat, které zdroje skutečně dosáhnou předepsané ternární třídy.

## S2 · Podmíněné překročení lineární konstanty

Stačí následující přesně oddělený vstup pro původní zdroje, bez požadavku rovnoměrnosti v poloze intervalu.

**(R)** Pro některá pevná $0<\delta<10^{-3}$ a $\gamma>0$ má nejvýše $O(2^{(\beta-\gamma)L})$ kladných zdrojů $s<2^{L+1}$ v prvních $T=L+\lfloor\delta L\rfloor$ krocích aspoň $cT-2$ lichých vstupů. Toto by plynulo z [Weaver 28 v3, §8.3 (R16)–(R20)](https://rstation.ai/problems/collatz/papers/28) použitím na dva intervaly délky $2^L$, volbou dost malého pevného $\delta$ po volbě $\beta<d<1$ a pohlcením faktoru $L$ do poloviny úspory. Plnou kontrolu zdrojového odhadu (R4) zde nemám. Kratší efektivní odhad (24) je jiná věta.

**Závěr za (R).** Existuje $\epsilon>0$ takové, že závěr S1 platí pro všechna $j\ge(\beta-\epsilon)L$. Důvod, proč nelze jen dosadit cizí výsledek, je časová mezera mezi $K=L-10$ a $T$. Tu pokryje vysoká poloha koncového cíle.

Zvolme $\epsilon$ tak malé, že $j\ge0.949L$, tedy $r\le0.017L$, a řešme jako v S1 jen $r\ge L/100$. Při minimálním konkurentovi s prvním zásahem v čase $K<k\le T$ máme $z\ge X(9/8)^r$. Podle afinního vztahu, $s<2X$ a zbytku nejvýše $(3/2)^k=o(X)$ je
$$q_k\ge ck+c\,r\log_2(9/8)-O(1).$$
Proto $q_K-cK\ge c\,r\log_2(9/8)-(1-c)(k-K)-O(1)\ge0.0005L$ pro velká $L$. Slova délky $K$ tím ztratí pevnou mocninu, protože $H_2(c+0.0005)<\beta$. Každé stojí nejvýše $2^{11}$ zdrojů a každý zdroj pokryje nejvýše $T+1$ cílů do tohoto času.

U zásahů po $T$ je nejmenší zdroj buď $\le\sqrt X$, nebo jej neklesnutí pod vlastní start a součinový odhad zařadí do (R). Na disjunktní cesty rozložíme pouze dráhy těchto zdrojů. Jejich konce stojí $O(j(2^{L/2}+2^{(\beta-\gamma)L}))$ cílů i bez lemmatu o rozestupech. Všechno ostatní kryje poslední argument S1. Stačí volit
$$0<\epsilon<\min\{\beta-0.949,\gamma,\beta-H_2(c+0.0005)\}.$$
Dostaneme $o(2^j)$ z obou nových ztrát. Znovu se nemění kvantifikátor přes $p$. Jde o podmíněnou aplikaci externího rukopisu s vlastním mezikrokem, nikoli o druhý nezávislý důkaz (R).
