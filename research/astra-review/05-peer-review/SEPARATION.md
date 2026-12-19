# Výška pouze v místech změn

**E3 · VERIFIED při standardní větě o podprostorech.** Řeší užší otázku položenou v B, mergers. Výška mezi změnami nemusí být malá. Jde o kvalitativní tvrzení bez vypočitatelného prahu v tomto důkazu.

## Pomocné lemma o částečných součtech

Mějme pro $T\to\infty$ pevný počet nenulových celých čísel $w_0,\dots,w_h$ velikosti nejvýše $2^{O(T)}$. Všechny počáteční součty včetně celého $F$ jsou nenulové. Nechť $d_0=0$ a pro $i>0$ nezáporné celé $d_i$ splňuje

$$
2^{d_i}\mid w_i,\qquad 2^{d_i}\mid \sum_{j<i}w_j.
$$

Položme $c_i=\log_2(|w_i|/3^{v_3(w_i)})-d_i\ge0$. Pak

$$
v_2(F)\le \sum_{i=0}^h c_i + o(T). \tag{1}
$$

**Důkaz.** Použijeme indukci podle počtu členů. Pro jeden je to jednoznačný rozklad na prvočinitele. V případě selhání vezměme posloupnost s přebytkem alespoň $\epsilon T$, $\epsilon>0$. Na nekonečné podposloupnosti zvolme zápis téhož $F=\sum_{i\in I}\lambda_i w_i$ pevnými nenulovými racionálními koeficienty s nejmenším možným počtem členů. Takový zápis existuje, protože úplný součet je jeden kandidát. Nechť $j=\min I$.

Je-li $j>0$, indukce pro **původní prefix** před $j$ dává $d_j\le\sum_{i<j}c_i+o(T)$. Pro $j=0$ platí totéž. Na souřadnicích z $I$ vezměme souřadnicové formy v nekonečnu a u 3. U 2 nahradíme souřadnici $j$ formou dávající $F$. Její koeficient u $j$ je nenulový. Logaritmus součinu norem všech forem při $|p|_p=p^{-1}$ je v základu dvě přesně

$$
-v_2(F)+d_j+c_j+\sum_{i\in I\setminus\{j\}}(d_i+c_i-v_2(w_i))
\le -v_2(F)+\sum_i c_i+o(T).
$$

To je nejvýše $-\epsilon T/2$ pro velká $T$. V dimenzi jedna je součin alespoň $|\lambda_j|_2$ podle součinové formule. Jinak má vektor normu nejvýše $2^{CT}$ pro pevné $C>0$, takže součin je nejvýše norma na mocninu $-\epsilon/(2C)$. Po zkrácení společným dělitelem $g$ se součin vydělí $(g|g|_2|g|_3)^{|I|}\ge1$ a pravá strana může pouze vzrůst. V [Evertseho zápisu Schlickeweiovy věty, věta 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) je počet forem u každého místa roven dimenzi, tedy požadovaná obecná poloha je nezávislost. Formy jsou pevné. Konečně mnoho vlastních racionálních podprostorů pokryje všechna řešení. Na nekonečné podposloupnosti lze tudíž vyjádřit jednu souřadnici ostatními s pevnými racionálními koeficienty. Dosazení odporuje minimalitě. Tím je (1) dokázáno.

Tato verze připouští nulové **nepočáteční** podsoučty. Požadavek na prefixy nelze vypustit. Pro $(1,-1,2^T)$ a $(0,0,T)$ by všechny náklady byly nulové.

## Změny na lichých hodinách

Nechť $X_i=U^i(y), Z_i=U^i(z)$ pro kladné liché zdroje, $a_i=v_2(3X_i+1)$, $b_i=v_2(3Z_i+1)$, $A_i=\sum_{t<i}a_t$, $B_i=\sum_{t<i}b_t$. Předpokládejme $j\to\infty$, $X_i\ne Z_i$ pro $0\le i\le j$, a množinu $I=\{i<j:a_i\ne b_i\}$ velikosti nejvýše pevné $h$. Při neprázdné $I$ předpokládejme navíc $\log_2(z+1)=O(A_j)$. Potom

$$
\boxed{\quad \max_{i\in I}\log_2(X_i+1)=o(A_j)
\ \Longrightarrow\
\log_2\left(\frac{|z-y|}{3^{v_3(z-y)}}\right)\ge A_j-o(A_j).\quad} \tag{2}
$$

Prázdné maximum bereme jako nulu. V (2) je důležitá otázka velikosti druhého zdroje. Samotná malost části mezery po odstranění trojek **neomezuje** její reálnou velikost. Proto pro tento silnější závěr vyžadujeme navíc $\log_2(z+1)=O(A_j)$, je-li $I$ neprázdná. Bez tohoto dodatečného požadavku platí vždy verze s $\log_2|z-y|$ vlevo. Přesná formulace s oběma předpoklady je uvedena též v katalogu.

**Důkaz.** Bez změn plyne $2^{A_j+1}\mid z-y$ ihned z rozdílu koncových lichých hodnot. Jinak $y\le 2^{A_i}X_i$ na každé změně, takže $\log_2(y+1)=O(A_j)$. Pro slabší závěr můžeme při hledání sporu předpokládat $|z-y|<2^{A_j}$, což zajistí i omezení $z$. Ze $3v+1\le4v$ plyne $B_j\le \log_2 z+2j=O(A_j)$ a všechny stavy mají $O(A_j)$ bitů.

Označme $\Delta_i=Z_i-X_i$. Přesný rozklad je

$$
2^{B_j}\Delta_j=3^j(z-y)+
\sum_{i\in I}3^{j-i-1}2^{B_i}(2^{a_i}-2^{b_i})X_{i+1}.
$$

Vezměme celé členy pravé strany v časovém pořadí. Před členem pro změnu $i$ je prefix roven $3^{j-i}2^{B_i}\Delta_i\ne0$. Protože $3\Delta_i=2^{b_i}Z_{i+1}-2^{a_i}X_{i+1}$ s různými exponenty a lichými konci, lze vzít $d=B_i+\min(a_i,b_i)$. Vyhovuje i změnovému členu samotnému. Při omezeném počtu členů fixujeme jejich počet na podposloupnosti. Z (1) pro $T=A_j$ dostáváme

$$
B_j\le \log_2(|z-y|/3^{v_3(z-y)})+
\sum_{i\in I}\left(|a_i-b_i|+\log_2 X_{i+1}\right)+o(A_j).
$$

Po odečtení $B_j-A_j$ zůstává u změn cena $\log_2 X_{i+1}+2(a_i-b_i)_+$. Protože $a_i\le\log_2(3X_i+1)$ a $X_{i+1}\le2X_i$, je její součet $o(A_j)$. To dokazuje obě verze. Čas těsně před koncem nepotřebuje žádnou výjimku. Původní B–M má $A_j=O(j)$ z výšky $y$ a $A_j\ge j$, proto znovu dostává původní chybu $o(j)$.

**Důsledek pro jednu unikající dráhu.** Pro pevné $y$ stačí vybrat jen dvojice s výškou na změnách omezenou společným $\epsilon_j j$, $\epsilon_j\to0$. V rozsahu $z\le2^{Cj}$ je $B_j\le(C+2)j$, počet možných slov je polynomiální a $B_j\ge A_j-o(j)$, neboť poklesy exponentů na změnách jsou malé. Jedno slovo určí třídu modulo $2^{B_j+1}$. První přítomný člen $z$ přispívá $1/z\le2^{-A_j+o(j)}$ dle (2) a pevnosti $y$. Další nejvýše $(1+Cj)2^{-B_j}$ dohromady. Sečtením zůstává $2^{-A_j+o(j)}$. Stejnoměrnost chyby plyne sporem výběrem porušující posloupnosti. Netýká se dvojic po prvním setkání ani neomezeného počtu změn.

## Důsledek pro rotace s malým počtem změn exponentů

Nechť primitivní kladné cykly mají délky $n\to\infty$ na hodinách $T$, $u$ lichých míst a nejvyšší stav $M$. Srovnejme lichou posloupnost s netriviální rotací v lichém čase, která má nejvýše pevné $h$ neshod exponentů za oběh. Pak

$$
n\le \tfrac32 h\log_2 M+o(n). \tag{3}
$$

Tedy zejména při $\log M=o(n)$ musí **nevážený** počet změn růst do nekonečna rovnoměrně ve všech posunech. Obecný případ tím vyřešen není.

**Důkaz.** Nejmenší stav má $\log_2(\min x)=O(\log n)$ z Lagariasovy nerovnosti (viz [rozbor rotací](PROOFS.md)). Maximální stav má tudíž $O(n)$ bitů. Dvojice různých fází se nikdy nesetká synchronně. Pro každé pevné $d$ zopakujeme $d$ oběhů, v (1) použijeme měřítko $n$, nejvýše $dh$ změn a $A_{du}=B_{du}=dn$. Předchozí odhad před odečtením, aplikovaný v obou orientacích a zprůměrovaný, dává

$$
dn\le \log_2 M+
d\sum_{i\in I}\bigl(|a_i-b_i|+\tfrac12\log_2(X_{i+1}Z_{i+1})\bigr)+o_d(n),
$$

kde $I$ nyní označuje změny v jednom oběhu. Každý člen je nejvýše $\log_2 M+2+|a_i-b_i|-(a_i+b_i)/2\le\tfrac32(\log_2 M+2)$, protože $3X_i+1,3Z_i+1\le4M$. Vydělíme $dn$, vezmeme horní limitu rozdílu obou stran (3) po normalizaci $n$ a až potom pošleme $d$ do nekonečna. Omezení $\log_2 M/n=O(1)$ stačí. V důkazu se nezvětšuje dimenze při jedné aplikaci věty.

## Alternativní důkaz B–D a C2

Pro skutečné paritní okno délky $L$ s pevným maximálním počtem periodických dílů, maximální periodou $o(L)$ a $\log_2(x+1)=O(L)$ napišme pro základní slovo $v$ délky $d$ s $q$ jedničkami
$r_v=R_v/(2^d-3^q)$, kde $2^dT^d(x)=3^qx+R_v$ na jeho třídě. Racionální pevný bod se při čtení slova otáčí. Ze vztahu $2r'=3^b r+b$ a lichosti jmenovatelů plyne správná parita $b$. Nesmí být dosažen v žádném vstupu do dílu. Podmínka je automatická na neopakující se dráze a při periodách kratších než primitivní kladný cyklus.

Označme $D$ součin podepsaných jmenovatelů před krácením, $Q$ celkový počet jedniček, $Q_i$ počet jedniček od řezu $t_i$ dál, $r_i^-,r_i^+$ původní a nový referenční bod při řezu. Pak

$$
2^LD(x_L-r_{\rm end})=3^QD(x-r_v)+\sum_i2^{t_i}3^{Q_i}D(r_i^- -r_i^+).
$$

Každý prefix před řezem je nenulový násobek $2^{t_i}$, protože rozdíl se v předchozím dílu jen násobil nenulovými faktory. Totéž platí na konci s $2^L$. Nulové skoky vynecháme. Jelikož $0\le R_v\le3^d-2^d$ a dílů je omezeně, mají $D$ a všechny vyčištěné rozdíly referenčních bodů $o(L)$ bitů. V (1) položíme $d_i=t_i$. Všechny skoky tak stojí dohromady $o(L)$. První člen stojí nejvýše $\log_2(|Z|/3^{v_3(Z)})+o(L)$ pro $Z=(2^d-3^q)x-R_v$ prvního slova. To dává C2 bez ořezávání konce. Pro slabší tvrzení B stačí v případě sporu $\log_2 x\le(1-\epsilon)L$, takže výškový předpoklad nechybí. Ostrost ukazuje $2^L-1$ na slově samých jedniček. Bez zákazu zásahu stačí 1 na periodě 10.

### Původnost a kontrola

Jádro argumentu vychází z archivní 5.8 a B–C. Blízké [rStation 276 v2](https://rstation.ai/problems/collatz/papers/276) používá vyvážené změny uvnitř intervalů stejných binárních hodin. Zde se délky binárních úseků mohou rozcházet. [rStation 15 v2](https://rstation.ai/problems/collatz/papers/15/v2) již používá rušení s chráněným počátkem. Nepřisuzuji prioritu obecné metodě. Přínosem v projektu je (1) pro nenulové prefixy, odstranění mezipoloh z hypotézy B a důsledek (3). Pro další kontrolu je vhodné formalizovat konečnou indukci při přijaté větě o podprostorech a zvlášť porovnat přesný koeficient s pracemi o růstu cyklového maxima.

## E4. Protipříklad k odstranění výškové podmínky ve verzi bez trojek

**VERIFIED.** Pro každé $j\ge3$ vezměme $y=1$ a $z=1+10\cdot9^m$. Zvolme $m$ mezi $2^{2j-4}$ a $2^{2j-3}-1$ tak, aby

$$15\cdot9^m\equiv-1\pmod{2^{2j-1}}.$$

Prvek $-1/15$ je jednotka rovná 1 modulo 8. Mocniny 9 tvoří právě tuto podgrupu jednotek, protože $v_2(9^{2^s}-1)=s+3$ indukcí čtvercováním. Zadaný interval má délku řádu prvku 9 a obsahuje právě jedno řešení.

První exponent druhé dráhy je 1 a $Z_1=2+15\cdot9^m\equiv1\bmod2^{2j-1}$. Jestliže $v\equiv1\bmod2^t$, $t\ge3$, pak $a(v)=2$ a $U(v)-1=3(v-1)/4$. Zbývajících $j-1$ exponentů je tedy 2 a všechny stavy druhé dráhy zůstávají přísně nad 1. První dráha stojí v 1, má $A_j=2j$ a k jediné změně dojde v čase 0. Avšak

$$\log_2(|z-y|/3^{v_3(z-y)})=\log_2 10.$$

Podmínka na velikost druhého zdroje ve **zesílené** verzi (2) má tedy skutečný obsah. Tento příklad neporušuje B–M ani slabší verzi (2) pro celou mezeru. Používá stále tutéž první dráhu, která není unikající. Pro hypotetickou unikající první dráhu zde takový protipříklad netvrdím. [Kontrola](counterexample.py) používá modulární zvedání do $j=128$ a přímé dráhy do $j=9$. Tento argument využívá tutéž elementární grupu jako C4, tentokrát pro problém z B–M.
