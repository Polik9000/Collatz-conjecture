"""Exact arithmetic primitives for Collatz and the accelerated Syracuse map."""
from collections.abc import Iterable


def collatz_step(n: int) -> int:
    if n < 1:
        raise ValueError("n must be positive")
    return n // 2 if n % 2 == 0 else 3 * n + 1


def v2(n: int) -> int:
    if n < 1:
        raise ValueError("v2 is defined for positive integers")
    return (n & -n).bit_length() - 1


def accelerated_step(n: int) -> tuple[int, int]:
    if n < 1 or n % 2 == 0:
        raise ValueError("n must be positive and odd")
    value = 3 * n + 1
    a = v2(value)
    return value >> a, a


def first_exponents(n: int, count: int) -> tuple[int, ...]:
    if n < 1 or n % 2 == 0 or count < 0:
        raise ValueError("n must be positive odd and count non-negative")
    result = []
    for _ in range(count):
        n, a = accelerated_step(n)
        result.append(a)
    return tuple(result)


def alternating_binary_suffix_length(n: int) -> int:
    if n < 1 or n % 2 == 0:
        raise ValueError("n must be positive and odd")
    bits = bin(n)[2:]
    length = 1
    for i in range(len(bits) - 1, 0, -1):
        if bits[i] == bits[i - 1]:
            break
        length += 1
    else:
        length += 1
    return length


def total_stopping_time(n: int, max_steps: int | None = None) -> int:
    if n < 1:
        raise ValueError("n must be positive")
    seen, steps = set(), 0
    while n != 1:
        if n in seen:
            raise RuntimeError(f"repeated value {n} before 1")
        if max_steps is not None and steps >= max_steps:
            raise TimeoutError("step limit reached")
        seen.add(n)
        n = collatz_step(n)
        steps += 1
    return steps


def affine_constant(pattern: Iterable[int]) -> int:
    p = tuple(pattern)
    if not p or any(a < 1 for a in p):
        raise ValueError("pattern must contain positive exponents")
    prefix, result = 0, 0
    for j, a in enumerate(p):
        result += 3 ** (len(p) - j - 1) * (1 << prefix)
        prefix += a
    return result


def pattern_residue_class(pattern: Iterable[int]) -> tuple[int, int]:
    p = tuple(pattern)
    if not p or any(a < 1 for a in p):
        raise ValueError("pattern must contain positive exponents")
    A = sum(p)
    modulus = 1 << (A + 1)
    inverse = pow(pow(3, len(p), modulus), -1, modulus)
    residue = ((1 << A) - affine_constant(p)) * inverse % modulus
    return residue, modulus


def exact_first_exponent_residue(k: int) -> tuple[int, int]:
    if k < 1:
        raise ValueError("k must be positive")
    modulus = 1 << (k + 1)
    return ((1 << k) - 1) * pow(3, -1, modulus) % modulus, modulus


def pattern_occurs(n: int, pattern: Iterable[int]) -> bool:
    p = tuple(pattern)
    return first_exponents(n, len(p)) == p


def affine_iterate(n: int, pattern: Iterable[int]) -> int:
    p = tuple(pattern)
    if n < 1 or n % 2 == 0 or not pattern_occurs(n, p):
        raise ValueError("n does not realize the requested pattern")
    numerator = 3 ** len(p) * n + affine_constant(p)
    return numerator // (1 << sum(p))
