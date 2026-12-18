# Kladnost bez podmínění na celkový exponent

**Původ a rozsah.** Toto je rekonstrukce argumentu vybíraných bloků N. El Jaouhariho s jinou volbou parametrů. Opírám se o konkrétní znění pomocných lemmat v [fourier_wren, článek 10 v3, §2 a dodatek A](https://rstation.ai/problems/collatz/papers/10/v3), kde je připsán [původní práci](https://doi.org/10.5281/zenodo.23377671). Původní soubor ze Zenoda se mi nepodařilo načíst. Níže je celý potřebný argument. Stačí **marginální** (3) z [přenosu](PRENOS.md). Volíme plnou normalizaci $\rho$, takže všechny plné průměry základních hustot jsou 1. Nepřebírám důkaz o sdruženém zákonu z článku 10 ani si nenárokuji prvenství pro mez na válce.

## 1. Věta o válcích

Existuje $\alpha>0$ takové, že
$$
 \rho_n(y)\ge\alpha\qquad (n\ge1,\ 3\nmid y). \tag{20}
$$

**Přenos slova.** Na $G_k=\mathbb Z/3^k\mathbb Z$ pišme $\langle f\rangle_k$ pro aritmetický průměr. Kladné slovo $w=(a_1,\ldots,a_d)$ má součty $S_i$, $A=S_d$, koeficient $\omega_w=3^d2^{-A}$ a posun $\beta_w=\sum_{i=1}^d 3^{i-1}2^{-S_i}$. Jeho afinní zobrazení $\phi_w(x)=\beta_w+\omega_w x$ je injekce $G_k\to G_{d+k}$ s obrazem jedné třídy modulo $3^d$. Definujme $T_w f$ na obraze jako $\omega_w f(x)$ v bodě $\phi_w(x)$ a jinde nulu. Tento operátor na funkcích se liší od zkrácené mapy $T$.

Platí $T_{uv}=T_u T_v$, neboť $\phi_{uv}=\phi_u\circ\phi_v$. Operátory komutují s vytažením funkcí na jemnější úroveň, jak je vidět redukcí rovnice pro jediný vzor. Dále $\langle T_w f\rangle_{d+k}=2^{-A}\langle f\rangle_k$ a
$\rho_{d+k}=\sum_{|w|=d}T_w\rho_k$ podle rozkladu nezávislé řady.

**Počet zástupců.** Pro konečnou rodinu $\Gamma$ délky $d$, kde $\beta_w\in[0,B]$, $\omega_w\le\Omega$ a součet $A$ nabývá nejvýše $L$ různých hodnot, platí
$$
 \left\|\sum_{\Gamma}T_w f\right\|_\infty
 \le L(B+3^k\Omega)\langle |f|\rangle_k . \tag{21}
$$
Pro $d=0$ přichází v úvahu pouze prázdné slovo. Jeho operátor je identita a $\|f\|_\infty\le 3^k\langle|f|\rangle_k$. Prázdná rodina dává nulu. Dále nechť $d\ge1$. Fixujme celočíselného zástupce $Y$ výstupu a jeden součet $A$. Položme $b_w=2^A\beta_w$. Jde o liché celé číslo, protože pouze poslední člen je lichý. Pro $d\ge2$ má $b_w-3^{d-1}$ dvojkovou valuaci $a_d$, protože po vydělení $2^{a_d}$ zbude lichý čitatel kratšího slova. Postupně tak získáme celé slovo včetně posledního zbývajícího písmene ze známého součtu. V jedné skupině jsou proto celočíselné vzory $(2^A Y-b_w)/3^d$ různé. Leží v intervalu délky $B/\omega_w$ a v dané třídě modulo $3^k$ je jich nejvýše $1+B/(3^k\omega_w)$. Vynásobení společnou $\omega_w$ a součet přes třídy a skupiny dávají (21).

## 2. Výběr s rostoucími délkami $1,2,3,\ldots$

V bloku délky $j$ připusťme součet v $[1.9j,2.1j]$. Pravděpodobnost odmítnutí $r_j\ll e^{-c j}$ plyne z exponenciálních momentů jako v lemmatu 1. Blok samých dvojek je vždy přijat. Nezávislost bloků a $\sum r_j<\infty$ tedy dávají $p_*=\prod_{j\ge1}(1-r_j)>0$.

Nechť $\Gamma_j$ skládá přijaté bloky délek $1,\ldots,j-1$, $d_j=j(j-1)/2$, $k_j=\lceil j^{3/2}\rceil$, $Q_j=d_j+k_j$. Označme $T_{\Gamma_j}=\sum_{w\in\Gamma_j}T_w$. Na $G_{Q_j}$ definujme $g_j=T_{\Gamma_j}\rho_{k_j}$. Platí $0\le g_j\le\rho_{Q_j}$ a $\langle g_j\rangle\ge p_*$. Pro $w\in\Gamma_j$ máme
$$
 \omega_w\le\exp(-c_1d_j),\qquad c_1=1.9\ln2-\ln3>0,\qquad
 \beta_w\le \sum_{i\ge1}e^{-c_1d_i}2^i=:B<\infty.
$$
Vskutku samotný blok délky $i$ má posun nejvýše $\sum_{u=1}^i3^{u-1}2^{-u}\le 2^i$ a při skládání se násobí koeficientem všech předchozích bloků. Pro $k\le j+k_{j+1}=o(d_j)$ je $3^k\exp(-c_1d_j)$ omezené a různých součtů je $O(j^2)$. Z (21) dostaneme normu z průměru absolutní hodnoty do suprema nejvýše $Cj^2$ s jedinou konstantou.

Při porovnávání vždy vytáhněme kratší funkci redukcí na delší přesnost. Pro $k=j+k_{j+1}$ platí
$$
 g_{j+1}-g_j=T_{\Gamma_j}(\rho_k-\rho_{k_j}-R_j),
$$
kde $R_j$ je příspěvek odmítnutých slov délky $j$ s koncovou funkcí $\rho_{k_{j+1}}$. Je nezáporný a jeho průměr je $r_j$. Z (3) s $A=3$ proto
$$
 \|g_{j+1}-g_j\|_\infty\ll j^2(k_j^{-3}+r_j),
$$
což je sčítatelné. Stejně pro $Q_j\le n<Q_{j+1}$ platí
$$
 \rho_n\ge T_{\Gamma_j}\rho_{n-d_j},\qquad
 \|T_{\Gamma_j}\rho_{n-d_j}-g_j\|_\infty\ll j^2k_j^{-3}.
$$
Druhý krok vyplňuje mezery mezi vybranými hloubkami a nelze ho vypustit.

Zvolme pevné $J$ tak velké, že součet chyb od $J$ včetně posledního kroku pro libovolné $j\ge J$ je menší než $p_*/2$. Z průměru existuje $y_*$ na úrovni $q=Q_J$ s $g_J(y_*)\ge p_*$. Pro každé $n\ge q$ tedy na **všech** zdviženích $y_*$ platí $\rho_n\ge p_*/2$.

## 3. Z jednoho válce ke kladné hmotnosti

Pro libovolnou jednotku $y$ zvolme $1\le a\le2\cdot3^q$ s $2^ay\equiv 1+3y_*\pmod {3^{q+1}}$. Dvojka generuje jednotky, protože lichá mocnina není 1 modulo tři a $v_3(4^m-1)=1+v_3(m)$ plyne geometrickým součtem pro $3\nmid m$ a postupným umocňováním na třetí. Rekurze pro $\rho_{n+1}$ má proto pro $n\ge q$ člen nejméně $3\cdot2^{-2\cdot3^q}p_*/2$. V konečně mnoha menších hloubkách jsou všechny jednotkové hodnoty kladné. Stačí indukce volbou jednoho ze tří po sobě jdoucích přípustných exponentů, jejichž vzory mají různá rezidua modulo tři. Tím je (20) dokázáno. Z důkazu nevyvozuji použitelnou číselnou hodnotu $\alpha$.

**Důsledky.** Pro pevnou neperiodickou lichou jednotku $z$ dávají (20), (1) a první moment (8)
$$
 D_z\ge \frac{\alpha}{\delta z}.
$$
Pro periodickou lichou jednotku $y$ zvolme neperiodickou jednotku $s$ s $Us=y$ a $a(s)\le6$ jako v §4 [normalizace](NORMALIZACE.md). Nikdo, kdo zasáhne $s$, nemohl dříve projít $y$. Proto $D_y\ge c(s)D_s\ge 3\alpha/(64\delta y)$. Tak dostáváme společnou dolní mez i (Flog), protože $w_z\le{\bf1}_{\mathcal B_z}$. **Přirozenou** dolní hustotu F z logaritmické netvrdíme. Pro zdejší aplikaci ji není třeba převzít.

Pro kladnost příspěvku jednotlivé unikající komponenty stačí ještě méně. Postačí jeden její lichý bod s $D_z>0$ a kladnost nekonečného součinu na jeho pokračování. Viz [globální důkaz](SETKANI.md). Odhad (20) takový bod zajišťuje na každé hypotetické divergentní komponentě, neboť po jednom kroku $U$ je obraz jednotka. Nikde se neurčuje sdružená hmotnost při předepsaném celkovém exponentu. Z dolní meze součtu přes exponenty bez dalšího neplyne JF.
