# Konečné a záporné kontroly

Z kořene repozitáře spusťte

```sh
python3 research/round2-inputs/verify.py
```

Použil jsem CPython 3.12.16, stačí Python 3.10+ se standardní knihovnou. Skript odmítá optimalizační režimy vypínající `assert`. Nečte síť ani předpočítané tabulky. Všechny testy probíhají nad celými čísly a zlomky. Převody na desetinné číslo jsou pouze ve výpisu. Přesná verze algoritmů je v [verify.py](verify.py).

## 1. Dvě úplné rekurze a konečné cesty

Pro $0\le k\le6$ vzniká všech $3^k$ hodnot $\rho_k$ dvěma způsoby. První posílá celý zákon přes afinní větev. Na úrovni $k\ge1$ mají mocniny dvojky periodu $P=2\cdot3^{k-1}$. Sloučení nekonečné řady dává pro písmeno $1\le a\le P$ pravděpodobnost $2^{P-a}/(2^P-1)$. Druhý postup jde od cíle k rodičům. Při prvním přípustném exponentu $a$ je rodič $v=(2^ay-1)/3$, další jsou $4v+1$ a jeho iterace. Po $n=3^{k-1}$ takových krocích se třída modulo $n$ vrátí, protože $4^n\equiv1\bmod 3^k$. Je třeba dělit geometrickým faktorem $1-4^{-n}$. Kontroluje se rovnost obou celých vektorů i jejich projekcí, normování na jednotkách, levé strany (3) a rozklad (1).

| $z$ | $h_0$ | $h_1$ | $h_2$ | $h_6$ zaokrouhleně | $H^*(6)$ zaokrouhleně |
|---|---:|---:|---:|---:|---:|
| 5 | $1/5$ | $2/5$ | $4/35$ | 0,1403940818 | 1,5391734798 |
| 13 | $1/13$ | $1/13$ | $11/91$ | 0,1101166346 | 0,8985350815 |
| 53 | $1/53$ | $2/53$ | $22/371$ | 0,0165547650 | 0,2765057932 |
| 1 | $1$ | $1$ | $8/7$ | 0,9554199699 | 2,4621337704 |

Odděleně se pro $1\le k\le6$ a $A_k\le19$ porovnává výčet ze skutečných rodičů s dynamickým počítáním podle zbytku a součtu. Prošlo **1 193** cest přes čtyři cíle. Vynechaná hmotnost se porovnává s přesným ocasem součtu nezávislých geometrických exponentů po odstranění kongruence. U všech cest se ověřuje čas $k$ v $U$, $A_k$ ve zkráceném $T$, $A_k+k$ v obyčejné mapě a shoda obou výpočtů vah. Test prvního zásahu se zapíná pouze u prvních návštěv.

**Citlivost testu.** U 5 by vynechání rodičů dělitelných třemi odečetlo kladnou část již v první vrstvě. U 1 je nová část v čase jedna jen $1/4$. Test rozpozná chybnou záměnu za plnou hodnotu 1. Dráhy ze 13 a 53 se synchronně sejdou v 5 po jednom lichém kroku, ale mají do 5 ve zkrácené mapě tři a pět kroků. Společný obraz po dalším lichém kroku je 1, který na masce neprojde.

## 2. Řezy a výjimky

Pro lichá $q\le2^{14}$ se zaznamenají první návštěvy. Pro $N=0,\ldots,32$ se výškový test provádí jako $q3^N\le4^N$. Protože $(4/3)^{32}<2^{14}$, je výškový součet úplný. Časový součet $H^*_{\le2^{14}}$ je omezený zdroji. Do $N=6$ se ověřuje i jeho horní mez úplným $H^*$ z rekurze. V každém řezu je přesně
$$
 B-H^*_{\le2^{14}}
 =\text{váha pozdních pod výškovým řezem}
  -\text{váha brzkých nad výškovým řezem}
$$
v uvedeném vzorku. Z 33 řezů mělo následující množství kladný příslušný člen.

| $z$ | Pozdní | Brzké |
|---|---:|---:|
| 5 | 21 | 33 |
| 13 | 11 | 33 |
| 53 | 21 | 33 |
| 1 | 21 | 32 |

To je konečná empirická charakteristika vzorku. Nepředpokládá se shoda obou filtrů na jedné cestě a nevzniká z ní odhad rychlosti konvergence.

## 3. Setkání, společný zbytek a řezy při pevném součtu

* Pro $1\le K\le6$ a liché zdroje do 513 souhlasí přímé seskupení **2 340** uspořádaných dvojic včetně diagonály s odečtením shodných rodičů podle (26). Porovnává se každý čas a bod první rovnosti zvlášť. Počet se sčítá přes $K$.
* Pro dvě hloubky $1\le K\le6$, $K\le K+s\le12$ a liché zdroje do 257 souhlasí přímý součet přes páry se součtem součinů přes konce ve všech 57 případech. Ve 20 případech s $s>K$ byla váha nenulová. Pokud $K+s\le6$, porovná se i s úplným součtem. Syntetická smyčka délky tři zachytí omyl v délce masky. Není prohlašována za Collatzovu dráhu.
* Při $1\le d<m\le6$ a společném zbytku délky $0\le l\le6-m$ se pro čtyři cíle úplnou rekurzí na $|\rho_m-\rho_d|$ ověří obě strany odhadu $|\|P\|_1-\|Q\|_1|\le\|P-Q\|_1\le\|P\|_1+\|Q\|_1$ z (31). Z celkem 140 srovnání byla první nerovnost v 80 případech ostrá. Znalost pouhé celkové hmotnosti tedy v tomto typu argumentu nestačí.
* Pro $d=1,2$ se kontrolují podmíněné průměry na úrovních $d$ až $3d$ a slabá maximální nerovnost z důkazu (32) při všech dosažených prazích. Pro $n\le5$ a součty do 15 se testuje rozklad řezu přes každou hrubší přesnost a totožnost dvou výrazů oscilace v (J0). Nejde o test mocninné rychlosti v (J0). Diagonální zákon na třech dvojicích má obě marginály rovnoměrné a šest nulových atomů. I při správných marginálách může společná dolní mez selhat.
* Celočíselné a zlomkové kontroly zahrnují rezervy v exponenciálních odhadech, poměr délek v důkazu JF a polohy oken do $t=1000$. Obecné tvrzení o oknech je navíc v [Window.lean](Window.lean).

## 4. Proč první moment nestačí

V bloku $j\ge0$ délky $2^{2^j}$ opakujme dvojici $(1,1)$ pro sudé $j$ a $(0,2)$ pro liché $j$. Každý prefix se liší v součtu od své délky nejvýše o jednu. První průměr tedy konverguje k 1. Průměr čtverců na koncích bloků má podél sudých indexů limitu 1 a podél lichých 2, protože součet předchozích délek je zanedbatelný proti poslední délce. Posloupnost je omezená. Skript účtuje prvních devět bloků počtem opakování a kontroluje poslední dva průměry proti $1{,}01$ a $1{,}99$.

Samotná (V) bez další kontroly velkých hodnot také nestačí. K jedničkám přičtěme na indexech $j^3$ hodnotu $j$. Pro $J=\lfloor N^{1/3}\rfloor$ je průměr absolutních odchylek $J(J+1)/(2N)\to0$. Průměr čtverců však směřuje k $1+1/3$, neboť přibude i $\sum_{j\le J}j^2/N$. Kontrola používá $J=10,100,1000$. Oba příklady jsou výroky o posloupnostech. Nemodelují přípustnost nekonečné celočíselné Collatzovy cesty.
