# R1–R4 · Kolik exponentů se musí lišit

Podklady jsou [C1](https://github.com/Polik9000/Collatz-conjecture/blob/a10bc884d7d59b132990e15f12fbc605c3e20e1c/research/astra-review/03-alternatives/CYCLES.md), [C2](https://github.com/Polik9000/Collatz-conjecture/blob/a10bc884d7d59b132990e15f12fbc605c3e20e1c/research/astra-review/03-alternatives/PIECES.md) a [E3, lemma (1)](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/SEPARATION.md). Kontrola lemmatu je v [E-CHECK.md](E-CHECK.md). Zde je důležitý **počet** změn exponentů $a_i=v_2(3X_i+1)$ na hodinách $X_{i+1}=U(X_i)=(3X_i+1)2^{-a_i}$. Každá změna má cenu jedna bez ohledu na délku dělení.

## R1. Částečně předepsaný úsek

Uvažujme skutečný úsek délky $L\to\infty$ na hodinách $T$ s počáteční hodnotou $x$ o $O(L)$ bitech. Rozdělme jej na omezený počet neprázdných dílů dvou druhů.

- Pravidelné díly jsou počátky opakování binárního slova délky $o(L)$. Při vstupu nesmí stav souhlasit s racionálním pevným bodem příslušného celého slova.
- Ve volných dílech je dohromady $q$ jedniček a celková délka $D$. Na počtu nul nezáleží.

Pak pro $\alpha=\log_2 3$ platí

$$L-D\le\log_2(x+1)+\alpha q+o(L). \tag{R1}$$

Ve volných dílech se mohou vyskytovat dlouhé série nul s nepravidelně rozmístěnými jednotlivými jedničkami. Zachování koeficientu jedna u $D$ je podstatné.

**Důkaz.** Přiřaďme každé hranici dílů referenční hodnotu $r_i$, při vstupu do pravidelného dílu pevný bod jeho periody $R_v/(2^{|v|}-3^{|v|_1})$, jinak nulu, a na konci nulu. Všechny mají čitatele i jmenovatele o $o(L)$ bitech. Totéž platí pro obraz této reference na konci pravidelného dílu, neboť se protočí jen část jedné periody. Pro díl délky $l_i$ s $q_i$ jedničkami označme $F_i$ jeho afinní větev. Pak pro skutečné hraniční stavy $x_i$ platí

$$
2^{l_i}(x_{i+1}-r_{i+1})=3^{q_i}(x_i-r_i)+C_i,\qquad
C_i=2^{l_i}(F_i(r_i)-r_{i+1}).
$$

Nechť $P$ je součin všech (lichých) jmenovatelů referencí včetně protočených. Má $o(L)$ bitů. Rozviňme přes všechny díly od $x=x_0$ a vynásobme $P$. Počáteční člen je $3^Q P(x-r_0)$ s $Q=\sum q_i$. Další sčítance jsou $3^{Q_{>i}}2^{t_i}PC_i$, kde $t_i$ je čas začátku dílu a $Q_{>i}$ počet jedniček po něm. Vynecháme nulové členy. Prefix před členem je $3^{Q_{\ge i}}2^{t_i}P(x_i-r_i)\ne0$, konečný součet $2^L P x_{\rm end}\ne0$. Pro pravidelný díl použijeme v E3 **$d_i=t_i+l_i$**. Dělitelnost prefixu touto vyšší mocninou plyne také z koncové identity, protože součet i přidaný člen jsou jí dělitelné. Cena členu po odečtení $d_i$ a odstranění trojek je $o(L)$.

Pro volný díl použijeme $d_i=t_i$. Zde $C_i=R_i-2^{l_i}r_{i+1}$ s $R_i$ součtem nejvýše $l_i$ členů velikosti nejvýše $2^{l_i}3^{q_i}$. Po vyčištění je cena nejvýše $l_i+\alpha q_i+o(L)$. První člen stojí nejvýše $\log_2(x+1)+o(L)$. Všechny členy mají $O(L)$ bitů. E3(1) dává $L\le\log_2(x+1)+D+\alpha q+o(L)$. Dimenze je pevná na podposloupnosti. Tím je (R1) dokázáno.

## R2. Superlogaritmický počet neshod u krátkých posunů

Pro nenávratnou kladnou dráhu nebo primitivní kladný cyklus s $u$ lichými vstupy počítejme
$$d_N(h)=\#\{0\le i<N:a_i\ne a_{i+h}\},\qquad B=1+h+\log_2(X_0+1).$$
Zde $h\ge1$, v cyklu $h<u$ a slovo se čte periodicky. Symbol $d_N(h)$ zde nesouvisí s hloubkou v 5.22. Pro každou posloupnost takových oken s $N/B\to\infty$ dostáváme

$$\boxed{\quad d_N(h)/\log_2(N/B)\longrightarrow\infty.\quad} \tag{R2}$$

**Důkaz.** Vezměme disjunktní úplná okna lichých indexů $[j,2j)$, kde $j$ začíná na $\lceil\sqrt{NB}\rceil$ a zdvojnásobuje se do $2j\le N$. Počet je $\tfrac12\log_2(N/B)+O(1)$. Na všech $h=o(j)$ a $\log_2(X_j+1)\le(\alpha-1)j+o(j)$, neboť $U(x)+1\le(3/2)(x+1)$. Délka binárního rozvinutí okna je $L=\sum_{i=j}^{2j-1}a_i$ mezi $j$ a $2j+\log_2 X_j=O(j)$ ze $3x+1\le4x$.

Kdyby minimální počet neshod na těchto oknech nerostl, vyberme podposloupnost s omezeným počtem. Rozdělme na shodné úseky a jednotlivé neshody. Po dalším výběru mají všechny délky v lichých indexech dělené $j$ limitu, protože úseků je omezeně mnoho. Ty s nulovou limitou včetně jednotlivých změn prohlásíme za volné. Mají $q=o(j)$ jedniček, ale mohou mít řádově $j$ nul.

Každý zbývající shodný úsek má délku alespoň $\eta j$ při nějakém pevném $\eta>0$. Je periodický s periodou $h$ v exponentech, tedy v binárním zápisu s periodou $P$ rovnou součtu prvních $h$ exponentů tohoto úseku. Obsahuje alespoň $\lfloor\eta j/h\rfloor$ plných kopií. Odtud **$P=O(h)=o(j)$** i při neomezené velikosti jednotlivých exponentů. Zásah pevného bodu by znamenal skutečný návrat po $h$ lichých krocích, v obou případech vyloučený. (R1) by tedy dalo
$$j-o(j)\le L-D\le(\alpha-1)j+o(j),$$
spor, protože $\alpha<2$. Minimální počet neshod roste. Sečtením dostáváme (R2).

**Důsledek pro cykly.** Začněme v minimu. Podle C1 a publikované polynomiální meze lineární formy má minimum $O(\log n)$ bitů, $u\le n\le2u$ při nejmenší binární periodě $n$. Položme $N=u$. Pro každý nenulový posun s $\ell=\min(h,u-h)=o(u)$ tedy počet neshod roste rychleji než $\log(u/(\ell+\log u))$. Záměna posunu za opačný zachovává počet neshod na celém oběhu. Totéž po dělení pevnou konstantou platí, má-li **nějaký pevný násobek** posunu nenulovou kruhovou vzdálenost $o(u)$, z trojúhelníkové nerovnosti. Zvláště pro $\ell\le u^{1-\epsilon}$ vychází $\omega(\log u)$. To zahrnuje jednotkový posun, ale pro něj existují i jiné argumenty o počtu běhů.

## R3. Nutná jediná velká změna u zbývajících rotací

Nechť $m$ je minimum a $D=\max_i|a_i-a_{i+h}|$, $d=d_u(h)$, $\Delta=n\ln 2-u\ln3$. V cyklu má $Y_i=\log_2(X_{i+h}/X_i)$ nulový průměr a variaci nanejvýš $dD+2\Delta/\ln2$. Proto má absolutní hodnotu nejvýše poloviny této meze. Začněme v $X_0=m$. Obě počáteční hodnoty plus jedna jsou nejvýše $2^H$ pro $H=\log_2(m+1)+dD/2+\Delta/\ln2$. Po $t$ lichých krocích mají nejvýše $H+(\alpha-1)t$ bitů v logaritmické míře. Shodný úsek délky $l$ nutí dělitelnost nenulového rozdílu alespoň $2^l$. Po přidání jedné změny dostaneme $t+l+1\le\alpha t+H+1$. I s fiktivním koncovým krokem tedy
$$
u+1\le (H+1)\sum_{j=0}^d\alpha^j. \tag{R3}
$$
Proto už **elementárně** při omezeném $d$ musí $D=\Omega_d(u)$, neboť $\Delta\le(1+\ln n)/3$ a minimum je polynomiálně omezené. Existence jediného exponentu této velikosti je silnější nezbytná podmínka než pouhé exponenciální maximum stavů. Číselný koeficient E3b pro maximum se tím obecně nezlepšuje.

### Co zůstává

Přesný půlobrat $h=u/2$ nemá krátký nenulový pevný násobek. Ani iracionální limita $h/u$ takový násobek neposkytuje. R3 nevylučuje jednotlivá dělení délky úměrné periodě. V R2 nelze nechat násobek posunu volně růst a zachovat tvrzenou rychlost. Přímý spor by vyžadoval i opačnou podmínku vynucenou celočíselností. Srovnání s [Weaver 15 v2](https://rstation.ai/problems/collatz/papers/15/v2) je nutné zejména pro submocninné posuny. Jeho kvantitativní slovníky mohou pokrýt části rozsahu. Zde se používá kvalitativní E3, volná část s malým počtem lichých kroků a libovolný poměr $N/B$ jdoucí do nekonečna. Priorita zůstává otevřená.

## R4. Důsledek pro celý soubor posunů

Pro každé pevné $C>0$ má množina posunů s $d_u(h)\le C\log_2 u$, **včetně nuly**, velikost $u^{o(1)}$ podél všech výše uvedených posloupností cyklů. Dva různé prvky mají podle trojúhelníkové nerovnosti rozdíl s nejvýše $2C\log_2 u$ neshodami. Pro libovolné pevné $0<\epsilon<1$ tedy jejich kruhová vzdálenost nakonec přesahuje $u^{1-\epsilon}$ podle R2. Sečtením mezer je počet nejvýše $u^\epsilon$. Mez je kvalitativní a nezaručuje ani dvě různé takové rotace.

**Srovnání po dohledání předchůdce.** V [projektu stgoa, krátké rotace, důsledky 2, 3 a 5](https://github.com/stgoa/collatz/blob/07a0b5f833b023ce847e7eae05e54e1b0eabada7/areas/cycles/results/short-rotation-mismatch-growth/README.md) je již explicitní logaritmická mez pro krátké posuny, kombinování vzdáleností rozdílem a [vynucení velkého písmene](https://github.com/stgoa/collatz/blob/07a0b5f833b023ce847e7eae05e54e1b0eabada7/areas/cycles/results/largest-letter-rho-reduction.md). R3 ani princip balení posunů si tedy nenárokují původnost. Pro $h\le u^{1-\epsilon}$ má tam logaritmický koeficient závislost na $\epsilon$. V R2 lze při každém pevném $\epsilon$ převýšit libovolný pevný koeficient, bez výpočetního prahu. V R4 lze nejdřív fixovat libovolné $C$, až pak volit libovolně malé $\epsilon$. Zda totéž už neplyne z jiného textu, zůstává otevřeno. [Otázka pro všechny posuny](https://github.com/stgoa/collatz/blob/07a0b5f833b023ce847e7eae05e54e1b0eabada7/areas/cycles/questions/rotation-distance-growth.md) zůstává nezodpovězena.
