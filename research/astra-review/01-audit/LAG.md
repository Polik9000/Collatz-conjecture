# O jeden krok dál v 5.38 a o více kroků při velkém D

Jde o vlastní odvození při auditu. Zesílení je nové vůči [5.38, větě A](../../../docs/phase5.38-report.md#4-theorem-a-a-p-order-lag-bound-on-the-climb). Prioritu v literatuře netvrdím. Důkaz používá jen celá a racionální čísla. Výpočty níže nejsou potřeba pro větu 1.

## Věta 1 a její ostrost

Na kladných lichých číslech pišme $a(v)=v_2(3v+1)$, $U(v)=(3v+1)/2^{a(v)}$ a $P=\{v:a(v)\in\{2,3\}\}$. Nechť $y>1$ je liché, $D=v_3(y-1)\ge1$, $p=(4y-1)/3$. Pak $p\in P$ a $U(p)=y$. Položme $\ell=v_2(y+1)-1$. Počáteční stoupání obsahuje body $x_i=(3/2)^i(y+1)-1$ pro $0\le i\le\ell$, včetně vrcholu.

Jestliže $m\in P$, $m<p$, $r\ge1$ a $U^r(m)=x_i$, potom

$$r-i\ge D+2.$$

V 5.38 byla prokázána mez $D+1$. Příklad ze závěru tamního §4 je po tomto zesílení ostrý. Pro $y=103$ je $D=1$, $p=137$, $i=0$ a $121\to91\to137\to103$. Platí $a(121)=2$ a $3-0=1+2$. Věta dovoluje cesty procházející přes $p$. U prvního vstupu do samotného stoupání je to rovněž platný příklad. Podmínka $r\ge1$ zůstává nutná, viz $y=13,p=17,m=13$.

### Důkaz

Čteme cestu pozpátku. Pro $b\ge1$ pišme $P_b(v)=(2^bv-1)/3$. Zaznamenejme skutečné exponenty $b_1,\ldots,b_r$ v opačném pořadí, tedy $b_r=a(m)\ge2$. Nahraďme $y$ proměnnou $t$ a definujme

$$v_0(t)=(3/2)^i(t+1)-1,\qquad v_j(t)=P_{b_j}(v_{j-1}(t))=A_j(t+1)-C_j.$$

Zde $A_j=(3/2)^i2^{S_j}/3^j$, $S_j=\sum_{l\le j} b_l$, $C_0=1$ a $C_j=(2^{b_j}C_{j-1}+1)/3\ge1$. Platí $v_r(y)=m$. V dalším textu předpokládejme $m<p$.

1. Je-li $i>0$ a $b_1=1$, zkraťme společnou hranu. Oba indexy klesnou o jednu, rozdíl se nezmění. Délka cesty zůstane kladná díky $b_r\ge2$. Po všech zkráceních je buď $i=0$, nebo $b_1\ge3$, protože $x_i\equiv2\bmod3$ pro $i>0$.
2. Pro $i>0$ a $1\le j\le\min(i,r)$ platí $v_j(t)\ge4x_{i-j}(t)+1$ pro $t=1,y$, kde $x_s(t)=(3/2)^s(t+1)-1$. V prvním kroku použijeme $P_3=4P_1+1$, potom monotonii a $P_1(4v+1)=4P_1(v)+1$. Pokud $r\le i$, vyjde $m\ge4y+1>p$. Dále tedy $r>i$.
3. Pro $i\le j\le\min(r,i+D)$ jsou $v_j(1)$ kladná lichá celá čísla. Vskutku $v_j(y)-v_j(1)=2^{S_j-i}3^{i-j}(y-1)$ je celé a pro $j>i$ i sudé. Pro $j=i>0$ je také sudé, protože $S_i\ge i+2$. Při $i=j=0$ je $v_0(1)=1$. Pro $i>0$ vychází $v_i(1)\ge5$. Kladnost se pak zachová při každém celočíselném inverzním kroku.
4. **Dodatečný krok.** Jestliže $r-i\le D+1$, je ještě $v_{r-1}(1)$ kladné liché celé číslo. Poslední písmeno je alespoň 2. Tudíž $v_r(1)\ge1$, a pokud není rovno 1, je alespoň $7/3$. Zde vůbec nepotřebujeme celočíselnost poslední hodnoty.
5. Pro $v_r(1)\ge7/3$ plyne $A_r=(v_r(1)+C_r)/2\ge5/3$. V případě rovnosti $v_r(1)=1$ musí být $b_r=2$ a $v_{r-1}(1)=1$. Stejně zpět až do $i$ musí být všechna příslušná písmena 2, protože $2^b v=4$ pro liché kladné $v$ připouští jen $(b,v)=(2,1)$. Tím $i=0$ a $A_r=(4/3)^r\ge4/3$. V obou případech $m=v_r(1)+A_r(y-1)\ge1+(4/3)(y-1)=p$, spor. $\square$

## Věta 2. Přenos konečných kontrol na nekonečnou rodinu

Pro celé $h\ge1$ definujme $Z$ jako největší celé číslo s $Z+1<(8/3)(3/2)^h$. Předpokládejme, že každé kladné liché $z\le Z$ dojde do 1 v nejvýše $T$ krocích $U$. Vezměme nejmenší $L\ge0$ s $(4/3)^L\ge 2(3/2)^h$. Za podmínek věty 1 platí

$$D\ge T+L \quad\Longrightarrow\quad r-i>D+h.$$

Důkaz. Po zkrácení jako výše stačí vyloučit $r=i+D+s$ s $1\le s\le h$. Položme $j=i+D$ a $z=v_j(1)$. Je to kladné liché celé číslo. Pro $v\ge0$ platí $P_b(v)+1\ge(2/3)(v+1)$. Na posledních $s$ krocích tuto nerovnost použijeme jen tam, kde máme zaručenou nezápornost vstupů.

* Je-li $z>Z$, pak $(2/3)^s(z+1)\ge8/3$. Indukce po všech kratších úsecích tak drží každou mezihodnotu kladnou. Získáme $v_r(1)\ge5/3$, tedy $A_r\ge4/3$ a $m>p$.
* Je-li $z\le Z$, předchozích $D$ inverzních kroků mezi $v_i(1)$ a $z$ lze přečíst dopředu jako skutečné kroky $U$, neboť každý stav je kladný lichý. Proto $v_i(1)=U^D(z)=1$, což vynucuje $i=0$. Nejméně prvních $D-T$ inverzních písmen je 2. Zbývající část do $z$ zobrazuje 1 na $z\ge1$ a má směrnici alespoň 1. Skutečně i tato kratší kompozice má tvar $A(t+1)-C$, $C\ge1$. Tudíž $A_j\ge(4/3)^{D-T}$. Posledních $s$ kroků nyní aplikujeme výhradně v **původním bodě $y$**, kde jsou všechny mezihodnoty kladné. Dostaneme
  $$m+1\ge (2/3)^s(v_j(y)+1)\ge (2/3)^h(4/3)^{D-T}(y-1)\ge 2(y-1)>p+1,$$
  neboť $y\ge7$. To je opět spor. $\square$

### Konkrétní důsledky

[check.py](check.py) počítá hranice celočíselně, simuluje všechna potřebná lichá čísla a přeruší se při nedosažení 1. Vybrané řádky z [výstupu](checks.txt) jsou níže. Každý řádek platí pro **všechna** přípustná $y$ s uvedenou dolní mezí pro $D$.

| $h$ | $Z$ | nejdelší cesta $T$ | $L$ | stačí $D\ge$ |
|---:|---:|---:|---:|---:|
|2|4|2|6|8|
|5|19|6|10|16|
|10|152|44|17|61|
|20|8866|96|31|127|
|32|1150505|196|48|244|

Přímá kontrola navíc porovnala všechny menší zdroje z $P$ od 3 s $p<200000$, pro $a(p)=2$, všechny body stoupání a hloubky 1 až 18. Zdroj 1 zůstává v 1. Počítadlo 900018 měří dotazy na existenci menšího zdroje, nikoli počet různých dvojic.

Důsledek pro 5.39 je omezený. U hloubky $d\ge2$ stačí při konstrukci z věty C předepsat $y\equiv1\bmod 3^{d-1}$, ponechá-li se původní výšková podmínka (G) s $d$. Získá se třikrát menší modul. Pro $d\ge276$ stačí $3^{d-32}$ stejným postupem. Úspora je konstantní v logaritmu modulu pro pevné $h$. Nemění asymptotickou hranici koeficientů ani neřeší neomezené příchody. Přechod ke všem $h$ pomocí předpokladu, že každý konečný test jednou uspěje, by už předpokládal Collatzovu domněnku.

Kontrola zkráceného modulu v `shorter_modulus()` rekonstruuje nejmenší kladné začátky ve 36 kombinacích s okny 1, 2, 4 a 10 a hloubkami až 276. U šestnácti kombinací s hloubkou 2, 3, 4 nebo 6 navíc prochází zpětný strom z každého stavu okna. Větev z hodnoty $v$ s nejvýše $s$ zbývajícími kroky smí zahodit, když $(2/3)^s(v+1)\ge p+1$. Žádný její předek už nemůže být menší než $p$. U vyšších hloubek testuje realizaci slova a kongruenci, závěr o nepřítomnosti vstupů tam zajišťuje důkaz.
