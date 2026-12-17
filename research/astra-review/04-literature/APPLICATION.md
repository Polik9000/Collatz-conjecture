# Lze se stávajícími tabulkami dojít až k 117 minimům?

**Ano, pod níže vypsanými vstupy.** Toto je návrh matematického důkazu s reprodukovatelným racionálním výpočtem. V repozitáři zůstává formálně ověřená mez 114. Zde se nedokazuje výpočet do $2^{71}$ ani správnost tabulek. Nedovozuji světovou prioritu pro číslo 117. Vyšší neformální výsledky popisuje [bibliografie](BIBLIOGRAPHY.md#cykly). Přínosem pro projekt je krátká cesta od **již existujících** certifikátů k silnějšímu tvrzení bez dalšího bodu Join3.

## 1. Přesné tvrzení a účet předpokladů

Pro $T(n)=n/2$ při sudém $n$ a $T(n)=(3n+1)/2$ při lichém $n$ předpokládejme následující tři vstupy.

1. Každé kladné $n\le2^{71}$ dojde do 1. To je `hX` v [NoRhin114.lean](../../../lean/MCycles/NoRhin114.lean). Postačuje i slabší vstup, že každý prvek netriviálního kladného cyklu převyšuje $2^{71}$.
2. Pro každý pár $(N,B)$ v `B2`, resp. `B3` [kontrolního programu](verify_restart.py) platí, že od každého kladného lichého $n<2^N$ mají první dva, resp. tři úseky po sobě jdoucích lichých vstupů dohromady délku nejvýše $B$. Jsou to přesně [Marshallova grid111](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/Collatz/MCycleGrid111.lean) a [projektová grid3_114](../../../lean/MCycles/Grid3_114Def.lean). Používají se pouze horní meze. Poslední mez je $B_3(2141)\le2159$.
3. Pro přirozená $p,K$ a $K\ge10^{100}$ platí $|p\log2-K\log3|>\exp(-K/2^{80})$. Viz [Gelfond100.lean](../../../lean/MCycles/Gelfond100.lean), `effMeasure100`.

Druhý a třetí vstup jsou matematické věty používané v sestavení 5.43–44. Pro tento samostatný důkaz jsou importy. Jejich důkazy tu neopakuji. Cílem budoucí formalizace je ponechat v signatuře pouze první vstup.

**Tvrzení.** Za těchto předpokladů má každý netriviální kladný cyklus alespoň **118** lokálních minim v nejmenší periodě. Totéž platí pro každou její kladnou násobnou periodu.

**Původ metody.** Řetězení vychází z [Marshall, METHOD §§2–4](https://github.com/LeeMarshall1113/collatz-m-cycles/blob/4c5dfafd793e408578ef41d1608aee876587e40d/METHOD.md) a z Alicka. Rozříznutí cyklu ve více malých minimech vychází z [freelan_lab, č. 206, důsledek 4.4 a lemma 4.7](https://rstation.ai/problems/collatz/papers/206/v1). Rozdělení podle příspěvků k $\Lambda$ má obdobu v [č. 247](https://rstation.ai/problems/collatz/papers/247). Nepřebírám jejich výstupní meze, tabulky, odhady pomocí 3-adických logaritmů ani programy. Níže je úplná potřebná verze argumentu, včetně volby šesti intervalů pro $K$. Výpočet tak nevyžaduje generování 58 826 případů odhadovaných pro $m=117$ v 5.44 §5.

## 2. Od součinu po řetězec

Předpokládejme spor s $1\le m\le M=117$. Nechť $p$ je perioda, $K$ počet lichých vstupů a $n_i$ cyklický seznam $m$ lokálních minim. Jde přesně o liché vstupy po sudém vstupu. Máme $k_i=v_2(n_i+1)$ lichých kroků a potom $\ell_i\ge1$ sudých. Položme $x_i=\log_2(n_i+1)$, $\delta=\log_2 3$, $D=1584962501/10^9>\delta$. Potom $k_i\le x_i$, $\sum k_i=K$ a

$$
2^{\ell_i}n_{i+1}+1=(3/2)^{k_i}(n_i+1).
$$

Vynásobením poměrů přes periodu a použitím $\log(1+u)<u$ dostáváme

$$
0<\Lambda=p\log2-K\log3
=\sum_i\left[\log(1+1/n_i)-\log(1+1/(2^{\ell_i}n_{i+1}))\right]
<\sum_i1/n_i .
$$

Kladnost plyne po cyklickém přeznačení druhého součtu. Z identity také $n_{i+1}+1\le((3/2)^{k_i}(n_i+1)+1)/2$. Proto

$$
x_{i+1}\le x_i+(\delta-1)k_i-1+2^{-70}\le D x_i.
$$

Přidaný logaritmus je nejvýše $1/((n_i+1)\log 2)<2^{-70}$. Pro $r=2,3$ sečteme první nerovnost přes $r$ úseků. Pokud $x_i\le N$, máme $n_i<2^N$ i při rovnosti. Tabulka tedy dává $x_{i+r}\le x_i+(D-1)B-r+r2^{-70}$.

Pro práh $T_0$ nastavme $Y_0=T_0$, $Q=2^{40}$ a $[u]^+=\lceil Qu\rceil/Q$. Definujme $Y_j$ jako nejmenší z možností

- $[D Y_{j-1}]^+$,
- $Y_{j-r}+[(D-1)B]^+-r+1/Q$ pro $r\in\{2,3\}$, $j\ge r$ a řádky s $N\ge Y_{j-r}$.

Platí $3\cdot 2^{-70}<1/Q$. Indukcí od libovolného $n_i<2^{T_0}$ tedy $x_{i+j}\le Y_j$. Každý kandidát je horní mez, proto lze vzít minimum. Program počítá přímo celá čísla $QY_j$.

## 3. Více počátků téhož řetězce

Označme $S_L(t)=\sum_{j=0}^{L-1}Y_j$ pro $Y_0=t$. Je-li alespoň $s\ge1$ minim menších než $2^t$, vybereme právě $s$ z nich. Rozřízneme cyklus na oblouky kladných délek $L_i$, včetně počátečního minima a bez koncového. Pak

$$
K\le\sum_{i=1}^{s}S_{L_i}(t)
\le S_{M-s+1}(t)+(s-1)t . \tag{1}
$$

Druhá nerovnost vyžaduje neklesající $Y_j$. Program to pro každý potřebný řetězec ověřuje až do nejdelší možné délky $M-s+1$. Přesun jednoho členu z kratšího oblouku délky $a>1$ do delšího délky $b\ge a$ změní součet o $Y_b-Y_{a-1}\ge0$. Nakonec zbývá jeden dlouhý oblouk a $s-1$ jednoprvkových. Doplnění do $M$ součet nezmenší. Pokud by $s>m$, je spor již v počtu minim.

## 4. Jen šest odhadů lineární formy

Označme

$$
A=4640282259296926456,\quad B=27444133206411171953,
$$

$$
C=205632218873398596256,\quad H=7941964418702608664581 .
$$

Každý řádek platí pro **všechna** $1\le K<L$ a všechna $p$ s $\Lambda>0$.

| $L$ (otevřená mez) | $2^{71}\Lambda$ je větší než |
|---|---:|
| $A$ | 117 |
| $B$ | 63,6 |
| $C$ | 8,03 |
| $H$ | 0,21 |
| $10^{23}$ | $1/2000$ |
| $10^{100}$ | $10^{-79}$ |

**Certifikát.** Najdeme sousedy $a/b<\delta<c/e$, $cb-ae=1$, $b+e\ge L$. V celočíselné bázi $(c,e),(a,b)$ pišme $(p,K)=u(c,e)+v(a,b)$. Protože $p/K>\delta$, máme $u=bp-aK\ge1$. Je-li $v\ge1$, pak $K\ge b+e$, což je vyloučeno. Tudíž $v\le0$ a $\Lambda\ge c\log2-e\log3$. Není třeba předpokládat, že $p,K$ jsou nesoudělná. Argument zahrnuje i $K<e$.

Funkce `gaps` konstruuje sousedy medianty od $1/1,2/1$. Pro $r=3,2$ rozvíjí $\log((r+1)/(r-1))$ do prvních 420 členů kladné řady $2\sum_{j\ge0}r^{-2j-1}/(2j+1)$. Zbytek je nejvýše první vynechaný člen dělený $1-r^{-2}$. Intervaly se zaokrouhlí ven na mřížku $10^{-230}$. Každé znaménko je ověřeno oddělenými racionálními mezemi. Neurčité porovnání zastaví výpočet.

## 5. Uzavření všech intervalů

Čísla ve třetím sloupci jsou stropy pravé strany (1), včetně krátkých oblouků. Srovnávají se s dolní hranicí příslušného intervalu.

| Práh $t$ | Zaručený počet $s$ | Strop odhadu pro $K$ | Menší než |
|---:|---:|---:|---:|
| 85 | 64 | 110403308 | $A$ |
| 85 | 9 | 10811500021502744695 | $B$ |
| 85 | 3 | 171395692515464947139 | $C$ |
| 74 | 1 | 171404296447880205872 | $C$ |
| 75 | 2 | 171401028361546354550 | $C$ |
| 128 | 1 | 1714071506368280918907 | $H$ |
| 360 | 1 | 26782650522553500022491 | $10^{23}$ |

1. **$K<A$.** Součet reciprokých hodnot po vynásobení $2^{71}$ je menší než 117, ve sporu s první mezí.
2. **$A\le K<B$.** Nejvýše 63 minim pod $2^{85}$ by dalo nanejvýš $63+54/2^{14}<63{,}6$. Musí jich být alespoň 64. První řádek dá spor.
3. **$B\le K<C$.** Nejvýše osm by dalo $8+109/2^{14}<8{,}03$. Použijeme druhý řádek.
4. **$C\le K<H$.** Stačí jedna ze tří možností. Buď jsou alespoň tři minima pod $2^{85}$, nebo existuje minimum pod $2^{74}$, nebo jsou alespoň dvě pod $2^{75}$. Kdyby neplatila žádná, nanejvýš dvě malá minima mají škálované příspěvky nejvýše $1/8$ a $1/16$, ostatní dohromady nejvýše $117/2^{14}$. Součet je menší než $0{,}21$. Řádky tři až pět vylučují všechny možnosti.
5. **$H\le K<10^{23}$.** Bez minima pod $2^{128}$ je škálovaný součet nejvýše $117/2^{57}<1/2000$. Použijeme šestý řádek.
6. **$10^{23}\le K<10^{100}$.** Bez minima pod $2^{360}$ je součet nejvýše $117/2^{289}<10^{-79}$. Použijeme poslední řádek.
7. **$K\ge10^{100}$.** Začněme v nejmenším prvku $n_0$. Jednokrokový odhad dává $K\le G\log_2(n_0+1)$, $G=\sum_{j=0}^{116}D^j<5\cdot10^{23}$. Tedy $n_0\ge2^{K/G}-1\ge 2^{K/G-1}$ a

   $$
   \Lambda<234\exp(-K\log2/G)<\exp(-K/2^{80}).
   $$

   Poslední nerovnost plyne z $(0{,}69/G-2^{-80})10^{100}>10>\log234$. To odporuje vstupu 3.

Tím je tvrzení za uvedených předpokladů dokázáno. Žádný krok nepoužívá pravděpodobnostní model orbit.

## 6. Reprodukce a možnost vyvrácení

V kořeni repozitáře spusťte `python3 research/astra-review/04-literature/verify_restart.py`. Nepoužívejte `-O`. Python používá pouze standardní knihovnu. Program ověřuje konečné nerovnosti, pořadí řetězců a za přítomnosti souboru z 5.43 znovu iteruje svědka délky $1240+707+212=2159$. Svědek ověřuje jen opačnou nerovnost k horní mezi.

Pro délku 118 a práh 74 vychází $S_{118}(74)>C$. Také vynechání bodu $(2141,2159)$ už dává $S_{117}(74)>C$. Jsou to kontroly citlivosti konkrétního postačujícího kritéria. O existenci cyklu ani o nutnosti určité tabulky pro jiné důkazy nevypovídají.

Nejlevnější další audit má znovu odvodit znaménko $v$ v §4, přečíst význam `TwoRiseBound` a `ThreeRiseBound` z jejich zdrojových deklarací, zkontrolovat přepis tabulek, rozklad na oblouky a převod $G$ do exponentu. Při formalizaci použít přímo existující seznamy a důkazy jejich správnosti. Dokud nový term neprojde jádrem Leanu a auditem závislostí, nelze změnit formální mez 114.
