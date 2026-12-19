# M · Váha dvojic s typickým počtem změn

Pracuj česky jako nezávislý matematik a přísný recenzent v projektu [Polik9000/Collatz-conjecture](https://github.com/Polik9000/Collatz-conjecture). Zadání pokrývá směry 24, 27. Výchozí otázka zní **Může u téže vážené míry $\nu_K$ nastat $o(K)$ na pásu $K/3<\tau\le2K/3$, $|D_\tau/\tau-2/3|<0.01$, kde M3 za svých předpokladů předpovídá $AK/3+o(K)$?**

## Co přesně číst

Základ M je [výchozí commit](https://github.com/Polik9000/Collatz-conjecture/commit/3a95b0bc17deb45e6588c5090c756ea249f16805) `3a95b0bc17deb45e6588c5090c756ea249f16805`. Znění oponentury E je [#57](https://github.com/Polik9000/Collatz-conjecture/commit/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784) `95ce15c3412a0d4ea2d479e3e66aba1f0beb6784`. Nové důkazy X jsou ve [zmrazeném stavu](https://github.com/Polik9000/Collatz-conjecture/tree/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis) `f4b26d01663b07e8b0d1300859fa0c939275557b`. Každý odkaz míří na samostatný objekt Git. Zkontroluj skutečné SHA, případnou novější main popiš odděleně. Není nutné slučovat otevřené větve.

- [M · docs/research-roadmap.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/research-roadmap.md) · [M · docs/phase5.28-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.28-report.md) · [M · docs/phase5.29-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.29-report.md) · [M · docs/phase5.30-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.30-report.md) · [M · docs/phase5.32-report.md](https://github.com/Polik9000/Collatz-conjecture/blob/3a95b0bc17deb45e6588c5090c756ea249f16805/docs/phase5.32-report.md)
- [E · CLAIMS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/CLAIMS.md) · [E · DIRECTIONS.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/DIRECTIONS.md) · [E · SEPARATION.md](https://github.com/Polik9000/Collatz-conjecture/blob/95ce15c3412a0d4ea2d479e3e66aba1f0beb6784/research/astra-review/05-peer-review/SEPARATION.md)
- [B · mergers/README.md](https://github.com/Polik9000/Collatz-conjecture/blob/14e1d9ef31a07bca58053071023b9fa5926fb99a/research/astra-review/02-continuation/mergers/README.md)
- [D · ORBIT-RESULTS.md](https://github.com/Polik9000/Collatz-conjecture/blob/b83b6fcdb2755c768a96d250d1077d2b7e6c7b19/research/astra-review/04-literature/ORBIT-RESULTS.md)
- [X · MEETINGS.md](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/MEETINGS.md) · [X · checks.py](https://github.com/Polik9000/Collatz-conjecture/blob/f4b26d01663b07e8b0d1300859fa0c939275557b/research/astra-review/06-synthesis/checks.py)

Doplňující primární zdroje najdeš zde. [Tao, propozice 1.14](https://arxiv.org/pdf/1909.03562) · [tao-basin-densities](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex) · [positive-stationary-envelope](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex)

## Konvence a překážka

Používej kladné celé vstupy, zkrácenou mapu $T(x)=x/2$ pro sudé a $(3x+1)/2$ pro liché. Na lichých je $a(x)=v_2(3x+1)$ a $U(x)=(3x+1)/2^{a(x)}$. Čas $U$ odpovídá $a(x)$ krokům $T$. Zachovej pevný start před každou limitou, pokud znění výslovně nepracuje s rodinou. Výsledek pro téměř všechna čísla sám o sobě neřeší žádnou pevnou výjimku.

Uspořádané dvojice $q,r$ mají váhu $W_K(q)W_K(r)/(qr)$, $W_K$ je součin $3x/(3x+1)$ přes liché odchody. Společný cíl $y=U^Kq=U^Kr<3^K$ se nesmí vrátit do $K$ kroků. Čas $\tau$ je první synchronní rovnost včetně nuly, $D_t$ počet odlišných exponentů, $L_t$ součet absolutních rozdílů před $t$. M1 odstraňuje řídké neshody. Za (T) z M4, omezeností vrstev a prostorovou lokalizací dává M2 typické podíly $2/3,4/3$. M3 potřebuje též D–B3, včetně (V). Pro spor je nutné $A=\ln^2(4/3)\sum b_C^2/4>0$ při úniku.

## První úkol

Přepiš přesně zmíněný řez podle prvního cíle $z$ a dvojice různých rodičů. Izoluj člen závislý na společném pokračování délky $K-\tau$. Ověř, zda navržené omezení není po fixaci $z$ stejné pro všechny příchozí páry a automaticky splněné při úniku.

## Další postup

1. Přezkoumat výjimky M4 a přenos z jednotlivců na páry. Protokol V má oddělit ověřené a stále podmíněné vstupy.
2. Odvodit horní mez na typické třídě se stejnou maskou. Srovnat s kladným příspěvkem dvou pevných rodičů, bez přenosu E3 přes první rovnost.
3. Pokud se podmínka redukuje na vlastnost samotné odchozí dráhy, dokázat přesnou větu o této redukci. Jako samostatný cíl zvážit profil na více souřadnicích.

## Jak rozhodnout

**Skutečný úspěch.** Opravdu protichůdné odhady pro tutéž veličinu za prověřených vstupů, nebo věta vymezující celou třídu neúčinných ořezů. Samostatnou hodnotu má publikovatelný přenos M2–M4.

**Kdy změnit směr.** Nepokračovat s malým počtem změn, samotným odhadem O(K) či globální horní mezí bez společného konce. Při nulovém A nepoužívat pravděpodobnostní normalizaci.

**Kontroly.** Na cíli 5 s rodiči 13 a 53 a na cyklickém cíli 1 ověřit první rovnost odečtením kumulativních vah. Uvést, kdy konečný ořez vynechá část nekonečných vláken. Kontrolovat diagonálu i přechod k limitě.

**Rozsah a závislosti.** Velmi vysoká důkazní, střední výpočetní. Spustit po Q a místním auditu V. Globální interpretace čeká na celý V.

## Co odevzdat

Odevzdej samostatný matematický text s úplným důkazem nebo prvním přesně označeným neplatným krokem, přehled závislostí s verzemi, reprodukovatelný kód a záporné kontroly, pokud používáš výpočet. U každého výsledku odděl logický důkaz, předpoklady, konečné ověření, empirii a otevřenou otázku. Porovnej nejbližší existující výrok a nepřisuzuj prvenství bez podkladu. Na závěr stručně vysvětli středoškolákovi, co se změnilo. Pracuj bez zásahů do main a předchozích PR, nic nemerguj.
