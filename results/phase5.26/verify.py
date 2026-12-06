"""Exact finite checks. Suffix minima on truncated integer data are not global certificates."""
from fractions import Fraction


def branch(value, odd):
    return ((3 * value + 1) if odd else value) / 2


def suffix_minima(values):
    floors = list(values)
    for t in reversed(range(len(values) - 1)):
        floors[t] = min(values[t], floors[t + 1])
    return floors, [t for t, value in enumerate(values) if value == floors[t]]


def check_trace(values, bits, depths):
    floors, anchors = suffix_minima(values)
    assert len(set(values)) == len(values) == len(bits) + 1
    assert floors == sorted(floors)
    for t, odd in enumerate(bits):
        x, y = values[t:t + 2]
        multiplier = Fraction(3**odd, 2)
        correction = 1 + Fraction(odd, 3 * x)
        assert y == x * multiplier * correction
        assert (y / floors[t + 1]) / (x / floors[t]) == (
            multiplier * correction * floors[t] / floors[t + 1]
        )
    for a, end in zip(anchors, anchors[1:]):
        start, landing = values[a], values[end]
        assert bits[a] and start < landing <= (3 * start + 1) / 2
        assert all(x > landing for x in values[a + 1:end])
        assert all(x == landing for x in floors[a + 1:end + 1])
        if end > a + 1:
            assert not bits[end - 1] and values[end - 1] == 2 * landing
        rem, count, product = 0, 0, Fraction(1)
        for offset, odd in enumerate(bits[a:end]):
            rem = 3**odd * rem + odd * 2**offset
            count += odd
            product *= 1 + Fraction(odd, 3 * values[a + offset])
        length = end - a
        assert 2**length * landing == 3**count * start + rem
        assert product == 1 + rem / (3**count * start)
        assert landing / start == Fraction(3**count, 2**length) * product
        if 3**count < 2**length:
            assert Fraction(2**length, 3**count) < product

    for depth in depths:
        # Only horizons with enough independent look-ahead for every bit test.
        marks = [bits[t:t + depth] == [1] * depth for t in range(len(bits) - depth + 1)]
        total = [0]
        for marked in marks:
            total.append(total[-1] + marked)
        preamble = min(anchors[0], len(marks))
        for horizon in range(len(total)):
            if horizon <= preamble:
                assert total[horizon] == sum(marks[:horizon])
                continue
            completed = 0
            last = anchors[0]
            for a, end in zip(anchors, anchors[1:]):
                if end > horizon:
                    break
                completed += sum(marks[a:end])
                last = end
            assert total[horizon] == total[preamble] + completed + sum(marks[last:horizon])
    return len(anchors) - 1


def integer_cases():
    intervals = 0
    for start in list(range(1, 257)) + [2**k - 1 for k in range(5, 65)]:
        values, bits, seen = [start], [], {start}
        for _ in range(90):
            x = values[-1]
            odd = x % 2
            y = (3 * x + 1 if odd else x) // 2
            if y in seen:
                break
            values.append(y)
            bits.append(odd)
            seen.add(y)
        for t, x in enumerate(values[:-1]):
            for d in range(1, min(8, len(bits) - t) + 1):
                assert ((x + 1) % (1 << d) == 0) == all(bits[t:t + d])
        intervals += check_trace(list(map(Fraction, values)), bits, [1, 2, 4, 8])
    return intervals


def emit(values, bits, word):
    for odd in word:
        bits.append(odd)
        values.append(branch(values[-1], odd))


def stage(values, bits, lengths, wait):
    m = values[-1]
    a = len(bits)
    for k in lengths:
        emit(values, bits, [1] * k + [0])
    horizon = len(bits)
    peak = values[-1]
    level, g = 5 * m / 4, 0
    while 2 * level <= peak:
        level *= 2
        g += 1
    while True:
        below = values[-1] < level
        emit(values, bits, [1, 1, 0] if below else [0])
        if below and values[-1] >= level and len(bits) - horizon >= wait:
            break
    assert wait <= len(bits) - horizon <= wait + 24
    emit(values, bits, [0] * g)
    assert 5 * m / 4 <= values[-1] < 3 * m / 2
    assert min(values[a + 1:-1]) > values[-1]
    for depth in [3, 5, 9]:
        # End in zeros; later bits cannot extend an odd suffix.
        ascent = sum(max(0, k - depth + 1) for k in lengths)
        marked = sum(all(bits[t:t + depth]) for t in range(a, len(bits)))
        assert marked == ascent
        assert horizon - a - marked <= len(lengths) * (depth + 1)
    return horizon


def rational_cases():
    # Scaled packet counts and waiting clocks exercise several consecutive stages.
    values, bits, anchors = [Fraction(100)], [], [0]
    for count, wait in [(5, 97), (9, 250), (12, 340)]:
        stage(values, bits, list(range(4, count + 4)), wait)
        anchors.append(len(bits))
    assert suffix_minima(values)[1] == anchors
    assert all(value.denominator == 2**t for t, value in enumerate(values))
    check_trace(values[:160], bits[:159], [2, 3, 8])

    # The proof allows arbitrary holding budgets. Check a full quadratic wait.
    values, bits = [Fraction(100)], []
    lengths = [4, 5, 6]
    n = sum(k + 1 for k in lengths)
    assert stage(values, bits, lengths, n * n) == n
    assert len(bits) >= n * n and suffix_minima(values)[1] == [0, len(bits)]

    # Full first ascent J=(0+10)^2. Exercise the exact power cutoff at
    # several depths, including horizons clipping an increasing packet.
    climb_values, climb_bits = [Fraction(100)], []
    for k in range(4, 104):
        emit(climb_values, climb_bits, [1] * k + [0])
    full = len(climb_bits)
    for cut in (37, 511, full - 20, full):
        for depth in (3, 8, cut.bit_length()):
            low = high = 0
            for t in range(cut):
                if climb_bits[t:t + depth] != [1] * depth:
                    continue
                scaled = (climb_values[t] + 1) / 2**depth
                # T <= T^(25/24) <= T^2 for T >= 1.
                if scaled > cut**2:
                    high += 1
                elif scaled <= cut or scaled**24 <= cut**25:
                    low += 1
                else:
                    high += 1
            assert low <= 5 * (depth + 2 * cut.bit_length()) + 1
            if cut == full and depth == 3:
                assert 10 * high > 9 * full

    # Compare symbolic marks to divisibility on a positive integer lift.
    source, modulus, state = 0, 1, 0
    odd_count = 0
    for odd in bits:
        if state % 2 != odd:
            source += modulus
            state += 3**odd_count
        assert state % 2 == odd
        state = (3 * state + 1 if odd else state) // 2
        odd_count += odd
        modulus *= 2
    x = source + modulus
    for t, odd in enumerate(bits):
        assert x % 2 == odd
        for d in (1, 3, 7):
            if t + d <= len(bits):
                assert ((x + 1) % 2**d == 0) == all(bits[t:t + d])
        x = (3 * x + 1 if odd else x) // 2

    values, bits = [Fraction(100)], []
    for k in range(4, 28):
        emit(values, bits, [1] * k + [0])
    floors, _ = suffix_minima(values)
    for t in range(len(bits) - 1):
        if bits[t:t + 2] == [1, 1]:
            assert floors[t] == values[t]
    # Directly check the one-run variant's ascent with no initial trailing zero.
    for k in range(10, 25):
        m = Fraction(100)
        y = (Fraction(3, 2)**k) * (m + 1) - 1
        level, g = 5 * m / 4, 0
        while 2 * level <= y:
            level *= 2
            g += 1
        y /= 2
        while y < level:
            y = (9 * y + 5) / 8
        assert 5 * m / 4 <= y / 2**g < 3 * m / 2


if __name__ == "__main__":
    intervals = integer_cases()
    rational_cases()
    print(f"316 distinct integer prefixes, {intervals} finite suffix intervals, "
          "rational stages, clipped counts and binary lifts passed.")
