"""Exact arithmetic checks for remainder bounds in Rozier–Terracol.

For a fixed parity word v_0...v_(j-1), the affine iterate is
    T^j(n) = (3**q / 2**j) * n + E,
where q is the number of 1 bits. The remainder depends only on the word.
"""
from __future__ import annotations

from fractions import Fraction
from itertools import product


def remainder_from_parity_word(word: str) -> Fraction:
    """Return exact affine remainder E_j for a binary parity word."""
    if any(bit not in "01" for bit in word):
        raise ValueError("parity word must contain only '0' and '1'")
    remainder = Fraction(0, 1)
    for bit in word:
        if bit == "1":
            remainder = (3 * remainder + 1) / 2
        else:
            remainder /= 2
    return remainder


def coefficient_from_parity_word(word: str) -> Fraction:
    if any(bit not in "01" for bit in word):
        raise ValueError("parity word must contain only '0' and '1'")
    return Fraction(3 ** word.count("1"), 2 ** len(word))


def theorem_2_4_bounds(word: str) -> tuple[Fraction, Fraction]:
    """Return Rozier–Terracol Theorem 2.4 lower and upper remainder bounds."""
    if any(bit not in "01" for bit in word):
        raise ValueError("parity word must contain only '0' and '1'")
    j = len(word)
    q = word.count("1")
    if q == 0:
        return Fraction(0, 1), Fraction(0, 1)
    lower = Fraction(3**q - 2**q, 2**j)
    upper = Fraction(3**q - 2**q, 2**q)
    return lower, upper


def parity_word_of_start(n: int, length: int) -> str:
    """Return the first length input parities along the shortcut orbit."""
    if n < 1:
        raise ValueError("n must be positive")
    if length < 0:
        raise ValueError("length must be nonnegative")
    bits = []
    x = n
    for _ in range(length):
        odd = x & 1
        bits.append("1" if odd else "0")
        x = (3 * x + 1) // 2 if odd else x // 2
    return "".join(bits)


def all_words(length: int):
    """Yield every binary word of a fixed length."""
    if length < 0:
        raise ValueError("length must be nonnegative")
    for bits in product("01", repeat=length):
        yield "".join(bits)


def verify_remainder_bounds(max_length: int = 12) -> dict:
    """Exhaustively check Theorem 2.4 on every binary word up to max_length."""
    if max_length < 0:
        raise ValueError("max_length must be nonnegative")
    checked = 0
    for length in range(max_length + 1):
        for word in all_words(length):
            remainder = remainder_from_parity_word(word)
            lower, upper = theorem_2_4_bounds(word)
            if not lower <= remainder <= upper:
                raise AssertionError(
                    f"Theorem 2.4 bound failed for word={word!r}: "
                    f"{lower} <= {remainder} <= {upper}"
                )
            checked += 1
    return {
        "max_length": max_length,
        "words_checked": checked,
        "result": "all exact rational inequalities passed",
        "scope": "finite exhaustive check of the published theorem's bounds, not a proof of Collatz",
    }
