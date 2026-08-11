"""Compute a determinant directly from permutations."""

from itertools import permutations

import numpy as np


def permutation_sign(p: tuple[int, ...]) -> int:
    inversions = sum(p[i] > p[j] for i in range(len(p)) for j in range(i + 1, len(p)))
    return -1 if inversions % 2 else 1


def determinant_leibniz(a: np.ndarray) -> float:
    n = a.shape[0]
    return sum(
        permutation_sign(p) * np.prod([a[i, p[i]] for i in range(n)])
        for p in permutations(range(n))
    )


A = np.array([[1.0, 2.0, 0.0], [3.0, -1.0, 2.0], [0.0, 4.0, 1.0]])
value = determinant_leibniz(A)
assert np.isclose(value, np.linalg.det(A))
assert value == -15.0
print("det(A) =", value)
print("number of Leibniz terms =", np.math.factorial(3) if hasattr(np, "math") else 6)
