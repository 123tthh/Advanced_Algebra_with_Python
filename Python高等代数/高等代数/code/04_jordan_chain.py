"""A Jordan chain, minimal polynomial, and powers of a Jordan block."""

from math import comb

import numpy as np


lam = 2.0
A = np.array([[lam, 1.0, 0.0], [0.0, lam, 1.0], [0.0, 0.0, lam]])
N = A - lam * np.eye(3)

assert np.allclose(N @ N @ N, 0.0)
assert not np.allclose(N @ N, 0.0)


def jordan_power(k: int) -> np.ndarray:
    return (
        lam**k * np.eye(3)
        + comb(k, 1) * lam ** (k - 1) * N
        + comb(k, 2) * lam ** (k - 2) * (N @ N)
    )


k = 8
assert np.allclose(jordan_power(k), np.linalg.matrix_power(A, k))
e1, e2, e3 = np.eye(3)
assert np.allclose(N @ e1, 0.0)
assert np.allclose(N @ e2, e1)
assert np.allclose(N @ e3, e2)
print("minimal polynomial: (t - 2)^3")
print(f"A^{k}=\n", jordan_power(k))
