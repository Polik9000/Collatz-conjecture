# Independent brute-force oracle written by the implementation reviewer from the
# specification only, without reading the project source. Copied verbatim from the
# reviewer's workspace; see docs/phase2-report.md (review log).
"""Independent naive brute-force oracle for parity words of the Collatz shortcut map.

Written from the specification only (no project source consulted).
Exact integers / Fractions only; no floats, no modular inverses, no closed forms.
"""
from fractions import Fraction


def T(n):
    if n <= 0:
        raise ValueError("n must be a positive integer")
    return n // 2 if n % 2 == 0 else (3 * n + 1) // 2


def parity_word(n, j):
    """String e_0 e_1 ... e_{j-1}, e_t = T^t(n) mod 2, by direct simulation."""
    out = []
    x = n
    for _ in range(j):
        out.append('1' if x % 2 else '0')
        x = T(x)
    return ''.join(out)


def endpoint(n, j):
    """T^j(n) by direct simulation."""
    x = n
    for _ in range(j):
        x = T(x)
    return x


def ones(word):
    return sum(1 for c in word if c == '1')


def E_fraction(word):
    """E_0 = 0; E(v0) = E(v)/2; E(v1) = (3E(v)+1)/2, as exact Fractions."""
    e = Fraction(0)
    for c in word:
        if c == '0':
            e = e / 2
        elif c == '1':
            e = (3 * e + 1) / 2
        else:
            raise ValueError("bad letter %r" % c)
    return e


def R_int(word):
    """R(v) = 2^j E_j(v); asserted to be an integer."""
    r = E_fraction(word) * (2 ** len(word))
    assert r.denominator == 1
    return r.numerator


def n0_bruteforce(word):
    """Unique n in [1, 2^j] with parity word `word`, found by linear search.

    Raises if there is not exactly one."""
    j = len(word)
    hits = [n for n in range(1, 2 ** j + 1) if parity_word(n, j) == word]
    if len(hits) != 1:
        raise AssertionError("word %r has %d representatives" % (word, len(hits)))
    return hits[0]


def n0_table(j):
    """Brute-force table word -> n0 obtained by simulating every n in [1, 2^j].

    Equivalent to n0_bruteforce for each word, but one pass. Checks that the
    map n -> word is a bijection onto all 2^j words."""
    table = {}
    for n in range(1, 2 ** j + 1):
        w = parity_word(n, j)
        if w in table:
            raise AssertionError("word %r hit twice (%d, %d)" % (w, table[w], n))
        table[w] = n
    assert len(table) == 2 ** j
    return table


def all_words(j):
    if j == 0:
        return ['']
    return [format(i, '0%db' % j) for i in range(2 ** j)]


def admissible_starts(word, R, n0):
    """All n >= 3, n = n0 (mod 2^j), with (2^j - 3^q) n <= R; [] if 3^q >= 2^j."""
    j = len(word)
    q = ones(word)
    d = 2 ** j - 3 ** q
    if d <= 0:
        return []
    res = []
    n = n0
    while d * n <= R:
        if n >= 3:
            res.append(n)
        n += 2 ** j
    return res


def word_records(j, table=None):
    """List of dicts for all 2^j words of length j."""
    if table is None:
        table = n0_table(j)
    recs = []
    for w in all_words(j):
        n0 = table[w]
        R = R_int(w)
        recs.append({
            'word': w, 'j': j, 'q': ones(w), 'R': R, 'n0': n0,
            'm0': endpoint(n0, j),
            'admissible_starts': admissible_starts(w, R, n0),
        })
    return recs


def paradoxical_pairs_direct(N, J):
    """All (n, j, q, T^j(n)) with 3 <= n <= N, 1 <= j <= J, 3^q < 2^j, T^j(n) >= n."""
    out = []
    for n in range(3, N + 1):
        x = n
        q = 0
        for j in range(1, J + 1):
            if x % 2:
                q += 1
            x = T(x)
            if 3 ** q < 2 ** j and x >= n:
                out.append((n, j, q, x))
    out.sort()
    return out


def paradoxical_pairs_per_word(J):
    """Union over all words of length 1..J of their admissible starts,
    each verified by direct simulation. Returns sorted (n, j, q, endpoint)."""
    out = []
    for j in range(1, J + 1):
        for rec in word_records(j):
            for n in rec['admissible_starts']:
                assert parity_word(n, j) == rec['word']
                m = endpoint(n, j)
                assert 2 ** j * m == 3 ** rec['q'] * n + rec['R']
                assert m >= n
                out.append((n, j, rec['q'], m))
    out.sort()
    return out


def conditional_sums(j):
    """{q: (count, sum R, sum R^2)} over all words of length j."""
    acc = {q: [0, 0, 0] for q in range(j + 1)}
    for w in all_words(j):
        R = R_int(w)
        a = acc[ones(w)]
        a[0] += 1
        a[1] += R
        a[2] += R * R
    return {q: tuple(v) for q, v in acc.items()}
