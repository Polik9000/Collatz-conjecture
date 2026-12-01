# Stručné shrnutí česky

Projekt zkoumá Collatzovu posloupnost pomocí binárního zápisu lichých čísel a zrychlené operace a = v2(3x+1), S(x)=(3x+1)/2^a.

Přesný výsledek: každému předem zadanému konečnému vzoru exponentů (a1,...,ar) odpovídá právě jedna lichá zbytková třída modulo 2^(A+1), kde A je součet exponentů. Její hustota mezi lichými čísly je 2^-A. Odvození je v docs/mathematics.md a ověřují ho jednotkové testy.

První exponent lze u lichého čísla přečíst jako délku střídajícího se binárního zakončení, případně s implicitní úvodní nulou.

Co z toho neplyne: záporný průměrný logaritmický posun lineárního koeficientu v 2-adickém modelu není důkazem, že každé kladné celé číslo dosáhne jedničky. Projekt je experimentální, nikoli nový důkaz Collatzovy domněnky.
