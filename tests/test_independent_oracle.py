"""Compare the project's collatz_research modules against the independent oracle.

Run with the project suite: python -m unittest discover -s tests
Skips if collatz_research.parity_words / remainder_stats are not importable.
"""
import os
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import oracle_bruteforce as O  # noqa: E402

try:
    from collatz_research import parity_words as PW
    _PW_ERR = None
except Exception as exc:  # pragma: no cover
    PW, _PW_ERR = None, exc
try:
    from collatz_research import remainder_stats as RS
    _RS_ERR = None
except Exception as exc:  # pragma: no cover
    RS, _RS_ERR = None, exc

KEYS = ('j', 'q', 'R', 'n0', 'm0', 'admissible_starts')
J_WORDS = 10
J_PARADOX = 16
J_SUMS = 12


class OracleSelfCheck(unittest.TestCase):
    """Runs without the project: internal consistency of the oracle."""

    def test_per_word_equals_direct_scan(self):
        # Direct scan to N = 2^16 is complete for j <= 16 because
        # max over words of R/(2^j-3^q) is 3713600/6487 < 573 (see bound_check.py).
        self.assertEqual(O.paradoxical_pairs_per_word(12),
                         O.paradoxical_pairs_direct(2 ** 12, 12))

    def test_known_values(self):
        self.assertEqual(O.R_int('1'), 1)
        self.assertEqual(O.R_int('01'), 2)
        self.assertEqual(O.R_int('10'), 1)
        self.assertEqual(O.n0_bruteforce('0' * 5), 32)
        self.assertEqual(O.paradoxical_pairs_direct(100, 8)[0], (7, 8, 5, 8))


@unittest.skipUnless(PW is not None, "collatz_research.parity_words not importable: %r" % (_PW_ERR,))
class ParityWordsVsOracle(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.records = {j: O.word_records(j) for j in range(1, J_WORDS + 1)}
        cls.paradox = O.paradoxical_pairs_direct(2 ** 16, J_PARADOX)

    def test_word_remainder(self):
        for j, recs in self.records.items():
            for r in recs:
                self.assertEqual(PW.word_remainder(r['word']), r['R'], r['word'])

    def test_word_record_all_words(self):
        for j, recs in self.records.items():
            for r in recs:
                got = PW.word_record(r['word'])
                for k in KEYS:
                    want = r[k]
                    have = got[k]
                    if k == 'admissible_starts':
                        have = list(have)
                    self.assertEqual(have, want, "word=%s key=%s" % (r['word'], k))

    def test_word_record_empty_word_edge_case(self):
        # j = 0: n0 = 1 (unique n in [1, 1]), m0 = 1, R = 0, q = 0, 3^0 >= 2^0 -> [].
        got = PW.word_record('')
        self.assertEqual((got['j'], got['q'], got['R'], got['n0'], got['m0'],
                          list(got['admissible_starts'])), (0, 0, 0, 1, 1, []))

    def test_paradoxical_sequences(self):
        for method in ('exhaustive', 'pruned'):
            for J in range(1, J_PARADOX + 1):
                want = [p for p in self.paradox if p[1] <= J]
                got = [tuple(t) for t in PW.paradoxical_sequences_up_to_length(J, method)]
                self.assertEqual(got, want, "method=%s J=%d" % (method, J))


@unittest.skipUnless(RS is not None, "collatz_research.remainder_stats not importable: %r" % (_RS_ERR,))
class RemainderStatsVsOracle(unittest.TestCase):

    def test_conditional_sums(self):
        for j in range(0, J_SUMS + 1):
            cs = O.conditional_sums(j)
            for q in range(j + 1):
                _, s1, s2 = cs[q]
                self.assertEqual(RS.conditional_sum_R(j, q), s1, "sum_R j=%d q=%d" % (j, q))
                self.assertEqual(RS.conditional_sum_R2(j, q), s2, "sum_R2 j=%d q=%d" % (j, q))


if __name__ == '__main__':
    unittest.main()
