# P · Vážené meze pro rostoucí fond prvočísel

Pracuj česky jako nezávislý matematik a přísný recenzent v projektu [Polik9000/Collatz-conjecture](https://github.com/Polik9000/Collatz-conjecture). Zadání pokrývá směry 15. Výchozí otázka zní **Je nutný logaritmický faktor v $\sum_{u\ge\sqrt w}\ln w\ll_n (s+1)\ln(s+2)N$ z P1? Lze řídit současné návraty různých valuací bez třídění do všech velikostních skupin?**

## Co přesně číst

Základ M je [výchozí commit](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805) `3a95b0bc17deb45e6588c5090c756ea249f16805`. Znění oponentury E je [#57](https://github.com/Polik9000/Collatz-conjecture/commit/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784) `95ce15c3412a0d4ea2d479e3e66aba1f0beb6784`. Nové důkazy X jsou ve [zmrazeném stavu](https://github.com/Polik9000/Collatz-conjecture/tree/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis) `f4b26d01663b07e8b0d1300859fa0c939275557b`. Každý odkaz míří na samostatný objekt Git. Zkontroluj skutečné SHA, případnou novější main popiš odděleně. Není nutné slučovat otevřené větve.

- [M · docs/research-roadmap.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/research-roadmap.md) · [M · docs/phase5.4-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.4-report.md) · [M · docs/phase5.12-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.12-report.md) · [M · docs/phase5.14-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.14-report.md)
- [E · CLAIMS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CLAIMS.md) · [E · DIRECTIONS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/DIRECTIONS.md) · [E · PRIMES.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/PRIMES.md)
- [X · PRIMES.md](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/PRIMES.md) · [X · E-CHECK.md](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/E-CHECK.md) · [X · checks.py](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/checks.py)

Doplňující primární zdroje najdeš zde. [Yu 1999, věta 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf) · [rStation 138](https://rstation.ai/problems/collatz/papers/138) · [rStation 182](https://rstation.ai/problems/collatz/papers/182)

## Konvence a překážka

Používej kladné celé vstupy, zkrácenou mapu $T(x)=x/2$ pro sudé a $(3x+1)/2$ pro liché. Na lichých je $a(x)=v_2(3x+1)$ a $U(x)=(3x+1)/2^{a(x)}$. Čas $U$ odpovídá $a(x)$ krokům $T$. Zachovej pevný start před každou limitou, pokud znění výslovně nepracuje s rodinou. Výsledek pro téměř všechna čísla sám o sobě neřeší žádnou pevnou výjimku.

U různých stavů do $N$ účtuj plnou délku $k=v_2(\mu+1)\ge2$ maximálního lichého běhu začínajícího před N. $\nu$ je první následující lichý vstup po sudé mezeře, i za horizontem. Pro jednu společnou množinu $S$ o $s$ lichých prvočíslech polož $u=\prod_{p\in S}p^{v_p(w)}$, $b=w/u$, $r(w)=\ln b/\sqrt{\ln w}$, $r(1)=0$. E5 a P1 omezují váhu s $\min(r(\mu),r(\nu))\le t$. P1 předpokládá $\ln p\le(\ln N)^C$ a $s\le c_0\sqrt{\ln N/\ln\ln N}$. Samotný součet výšek v první části na těchto podmínkách nezávisí.

## První úkol

Pro jednu barvu $p$ modeluj návratové časy a $l_i=v_p(w_i)\ln p$. Platí $\min(l_i,l_j)<(j-i)\ln3$ v časech $T$ a $\ln w_j\le\ln w_i+(j-i)\ln2$. Zkus vynutit ztrátu $\ln s$ v této relaxaci dyadickou hierarchií, při respektování omezení součtu přes různé barvy.

## Další postup

1. Oddělit postačitelnost návratových mezer od přesné aritmetiky afinního zbytku.
2. Pro skutečné dráhy použít společnou dělitelnost zbytku několika prvočísly. V každém případě účtovat stejnou plnou váhu na obou koncích.
3. Odděleně zkontrolovat konstantu Yuovy věty, pohyblivou bázi a hraniční velikost fondu. Posoudit možnost kratšího samostatného textu.

## Jak rozhodnout

**Skutečný úspěch.** Silnější uniformní horní mez, ostrá překážka přesně formulované relaxace nebo nová dynamická dolní mez na stejnou váhu v nekruhové třídě.

**Kdy změnit směr.** Nepředpokládat kladné zachycení pevnou množinou. Pokud relaxace ztrátu vynucuje, stejný součet nepřeskupovat bez nové dělitelnosti. Nezaměnit lokálně volené fondy za jeden společný.

**Kontroly.** Exaktní porovnání mocnin v malých dráhách, prázdná množina, w=1, předposlední a poslední vlna, dlouhé mezery, přechod mezi výškovými pásmy, násobnost posledního cíle.

**Rozsah a závislosti.** Střední až vysoká matematická, malá výpočetní. Po kontrole Q nezávislé na ostatních. K článku potřebuje bibliografické porovnání.

## Co odevzdat

Odevzdej samostatný matematický text s úplným důkazem nebo prvním přesně označeným neplatným krokem, přehled závislostí s verzemi, reprodukovatelný kód a záporné kontroly, pokud používáš výpočet. U každého výsledku odděl logický důkaz, předpoklady, konečné ověření, empirii a otevřenou otázku. Porovnej nejbližší existující výrok a nepřisuzuj prvenství bez podkladu. Na závěr stručně vysvětli středoškolákovi, co se změnilo. Pracuj bez zásahů do main a předchozích PR, nic nemerguj.
