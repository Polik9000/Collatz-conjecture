# Stručné shrnutí česky

Projekt zkoumá Collatzovu posloupnost dvěma způsoby:

- původní Collatzova mapa pro počítání úplného počtu kroků do 1;
- zrychlená Syracuseova mapa, která mezi lichými čísly přeskočí všechna dělení dvěma.

Pro liché x definujeme:

    a = v2(3x + 1)
    S(x) = (3x + 1) / 2^a

Hodnota a říká, kolikrát se po operaci 3x+1 dělí dvěma, než vznikne další liché číslo.

## Co jsme zjistili a co je již známé

Konečné vzory exponentů určují přesné zbytkové třídy modulo mocniny dvojky. První exponent lze přečíst ze střídajícího se binárního zakončení lichého čísla. Tyto vlastnosti ale nejsou novým objevem projektu: patří do klasické teorie parity-vektorů, 2-adické dynamiky a Syracuseových valuací. Podrobnosti a odkazy jsou v [rešerši předchozí literatury](prior-work.md).

Záporný průměrný logaritmický posun lineárního koeficientu v 2-adickém modelu také není důkazem, že každé kladné celé číslo dosáhne jedničky.

## Aktuální výzkumný směr

Přidali jsme program, který pro každé počáteční číslo sleduje:

- okamžik, kdy koeficient 3^d / 2^k poprvé klesne pod 1;
- první skutečný okamžik, kdy se hodnota posloupnosti dostane pod počáteční číslo;
- počet lichých kroků a počet souvislých běhů lichých vstupů do tohoto okamžiku.

Tomuto tématu se říká Terrasova domněnka o koeficientním čase zastavení. Je to známý otevřený problém, nikoli náš nový objev.

Pro čísla 2 až 100 000 jsme v konečném testu nenašli žádný rozdíl mezi koeficientním časem zastavení a prvním skutečným poklesem. Nejdelší koeficientní čas byl 135 pro číslo 35 655; příslušný parity-vektor měl 32 souvislých běhů lichých vstupů.

To je pouze výpočet v konečném rozsahu. Není to důkaz Terrasovy ani Collatzovy domněnky. Další kroky jsou popsané v [plánu výzkumu](research-roadmap.md).
