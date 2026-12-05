import runpy
import unittest
from pathlib import Path


subject = runpy.run_path(str(Path(__file__).resolve().parents[1]
                             / "results" / "phase5.14" / "verify.py"))


def direct_junction(mu):
    x = mu
    k = g = 0
    while x % 2:
        x = (3*x + 1) // 2
        k += 1
    while x % 2 == 0:
        x //= 2
        g += 1
    return k, g, x


class WaveJunctionTests(unittest.TestCase):
    def test_singleton_and_final_crossing(self):
        edges = subject["prefix_edges"]
        self.assertEqual(edges(62, 1), [])
        self.assertEqual(edges(62, 2), [(1, 31, 5, 1, 121)])
        self.assertEqual(edges(3, 2), [(0, 3, 2, 3, 1)])
        self.assertEqual(edges(1, 2), [])
        with self.assertRaises(ValueError):
            edges(1, 3)

    def test_independent_run_lengths_and_extra_three_depth(self):
        for mu in range(3, 8192, 4):
            self.assertEqual(subject["junction"](mu), direct_junction(mu))
        k, g, nu = subject["junction"](11)
        self.assertEqual((k, g, nu), (2, 1, 13))
        self.assertEqual((2**g*nu + 1) // 3**k, 3)

    def test_two_endpoint_lifts(self):
        # k=5, g=1; u=1 gives endpoints 31 and 121.
        for j in (0, 1, 100):
            u = 1 + 4*5*11**3*31**2*j
            mu = 32*u - 1
            k, g, nu = subject["junction"](mu)
            self.assertEqual((k, g), (5, 1))
            self.assertEqual(nu, (243*u - 1)//2)
            for x, part in ((mu, 31), (nu, 121)):
                self.assertEqual(x // subject["outside"](x, (5, 11, 31)), part)
