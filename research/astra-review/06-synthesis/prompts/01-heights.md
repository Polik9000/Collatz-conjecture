# H · Výšky a rostoucí přesnost

Pracuj česky jako nezávislý matematik a přísný recenzent v projektu [Polik9000/Collatz-conjecture](https://github.com/Polik9000/Collatz-conjecture). Zadání pokrývá směry 19–22. Výchozí otázka zní **Existuje při úniku $n$ a $\limsup F(t)/t=\infty$ omezení oscilací $p(t)$ či kladného indexu, které odporuje alespoň celé části režimů C3? Druhý cíl je horní hustota návštěv $x_i\equiv-1\bmod2^{d_N}$ menší než $(2\log_3 2-1)/16$ pro hloubku přesně z 5.22.**

## Co přesně číst

Základ M je [výchozí commit](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805) `3a95b0bc17deb45e6588c5090c756ea249f16805`. Znění oponentury E je [#57](https://github.com/Polik9000/Collatz-conjecture/commit/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784) `95ce15c3412a0d4ea2d479e3e66aba1f0beb6784`. Nové důkazy X jsou ve [zmrazeném stavu](https://github.com/Polik9000/Collatz-conjecture/tree/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis) `f4b26d01663b07e8b0d1300859fa0c939275557b`. Každý odkaz míří na samostatný objekt Git. Zkontroluj skutečné SHA, případnou novější main popiš odděleně. Není nutné slučovat otevřené větve.

- [M · docs/research-roadmap.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/research-roadmap.md) · [M · docs/phase5.22-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.22-report.md) · [M · docs/phase5.23-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.23-report.md) · [M · docs/phase5.24-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.24-report.md)
- [E · CLAIMS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CLAIMS.md) · [E · DIRECTIONS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/DIRECTIONS.md) · [E · PROOFS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/PROOFS.md)
- [B · visits/README.md](https://github.com/Polik9000/Collatz-conjecture/blob/14e1d9ef31a07bca58053071023b9fa5926fb99a/research/astra-review/02-continuation/visits/README.md)
- [C · HEIGHTS.md](https://github.com/Polik9000/Collatz-conjecture/blob/a10bc884d7d59b132990e15f12fbc605c3e20e1c/research/astra-review/03-alternatives/HEIGHTS.md)
- [X · HEIGHTS.md](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/HEIGHTS.md) · [X · checks.py](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/checks.py)

Doplňující primární zdroje najdeš zde. [rStation 28](https://rstation.ai/problems/collatz/papers/28)

## Konvence a překážka

Používej kladné celé vstupy, zkrácenou mapu $T(x)=x/2$ pro sudé a $(3x+1)/2$ pro liché. Na lichých je $a(x)=v_2(3x+1)$ a $U(x)=(3x+1)/2^{a(x)}$. Čas $U$ odpovídá $a(x)$ krokům $T$. Zachovej pevný start před každou limitou, pokud znění výslovně nepracuje s rodinou. Výsledek pro téměř všechna čísla sám o sobě neřeší žádnou pevnou výjimku.

Pro jednu pevnou neopakující se dráhu počítáme za všechny časy $F(t)=\#\{i:x_i\le e^t\}$ a podíl lichých $p(t)$. Při $c=\log_3 2,\ \beta=H_2(c)$ je $p_-\ge c$. H1 dává pro $p_->c$ při neomezeném $F/t$ exponenciální dolní růst s každým exponentem $s$ s $P(s)=(1-2^{-s})/(1-3^{-s})<p_-$. H2 realizuje homogenní bilance pro každý $0<s\le\beta$ současně na všech pevných modulech. H3 omezuje rychlost přiblížení k $P(\beta)$. Existence limity ani mocninná mez z 28 v3 se nepředpokládají.

## První úkol

Odvoď pro výškový pás $(X,2X]$ kapacitní omezení pro libovolnou množinu tříd modulo $2^h3^k$ s $h,k$ úměrnými $\ln X$. Každá třída má nejvýše $1+X/(2^h3^k)$ celých zástupců. Urči přesně, jakou kvantitativní chybu přenosu by porušil konkrétní model H2. Rozliš zamítnutí tohoto modelu a všech možných limit.

## Další postup

1. Zopakovat H1 a H3 pro jednostranné obálky se všemi koncovými členy. Přezkoušet možnou koncentraci při $p_-=c$.
2. Odvodit z dynamiky odhad souhrnné chyby při rostoucí přesnosti nebo zkonstruovat řídký konzistentní model přežívající daný test.
3. Převést jen prokázaný odhad na časy do $N$ a označené vysoké vstupy 5.22. I po omezení koncentrace vyhodnotit přechody mezi běhy zvlášť.

## Jak rozhodnout

**Skutečný úspěch.** Vyloučení neprázdného dosud dovoleného pásma pro všechny takové dráhy, skutečná nová mez oscilace nebo důkaz nedostatečnosti i konkrétního rostoucího testu.

**Kdy změnit směr.** Pokud je zapotřebí záměna limit pro pevný a rostoucí modul bez rychlosti, výsledek jen podmínit a přejít k odhadu chyby. Po konstrukci slučitelného modelu stejné bilance neopakovat.

**Kontroly.** Na useknutých cestách včetně prázdného pásma ponechat chybějící koncový obraz. Porovnat přesný přenos na smíšených modulech s chybně nepřeváženými bity. Zvlášť zkontrolovat extrémy c a 1.

**Rozsah a závislosti.** Vysoká matematická, malá až střední výpočetní. Samostatný první běh, závěr H1–H3 podléhá kontrole Q. Nepotřebuje V ani K.

## Co odevzdat

Odevzdej samostatný matematický text s úplným důkazem nebo prvním přesně označeným neplatným krokem, přehled závislostí s verzemi, reprodukovatelný kód a záporné kontroly, pokud používáš výpočet. U každého výsledku odděl logický důkaz, předpoklady, konečné ověření, empirii a otevřenou otázku. Porovnej nejbližší existující výrok a nepřisuzuj prvenství bez podkladu. Na závěr stručně vysvětli středoškolákovi, co se změnilo. Pracuj bez zásahů do main a předchozích PR, nic nemerguj.
