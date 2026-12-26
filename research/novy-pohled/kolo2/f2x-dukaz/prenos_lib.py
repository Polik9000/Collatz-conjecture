"""Spolecne funkce: Collatz s omezenym prenosem (stejna definice jako prenos.c)."""

def addc(a, b, c):
    """a + b, prenos smi urazit nejvys c pozic (c < 0: neomezene). Presne, Python int."""
    s, k, t = a ^ b, (a & b) << 1, 0
    while k and (c < 0 or t < c):
        s, k = s ^ k, (s & k) << 1
        t += 1
    return s

def T(n, c, d):
    if n % 2 == 0:
        return n >> 1
    if d > 0:
        return addc(n, (n << 1) | 1, c) >> 1      # 3n+1 = n + (2n+1)
    return addc(n ^ 1, n << 1, c) >> 1            # 3n-1 = (n-1) + 2n

def carry_rounds(a, b):
    """kolik kol prenosu je potreba, aby ADD byl presny"""
    s, k, t = a ^ b, (a & b) << 1, 0
    while k:
        s, k = s ^ k, (s & k) << 1
        t += 1
    return t

def needed_c(n, d):
    """nejmensi c, pri kterem T_c(n) = T(n) (pro liche n)"""
    if n % 2 == 0:
        return 0
    if d > 0:
        return carry_rounds(n, (n << 1) | 1)
    return carry_rounds(n ^ 1, n << 1)
