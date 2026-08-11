"""Solve Ax=b using Gaussian elimination with partial pivoting."""

import numpy as np


def solve_with_pivoting(a: np.ndarray, b: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    a = np.asarray(a, dtype=float).copy()
    b = np.asarray(b, dtype=float).copy()
    n = a.shape[0]
    permutation = np.arange(n)

    for k in range(n - 1):
        pivot = k + int(np.argmax(np.abs(a[k:, k])))
        if abs(a[pivot, k]) < 1e-12:
            raise np.linalg.LinAlgError("singular matrix")
        if pivot != k:
            a[[k, pivot]], b[[k, pivot]] = a[[pivot, k]], b[[pivot, k]]
            permutation[[k, pivot]] = permutation[[pivot, k]]
        for i in range(k + 1, n):
            multiplier = a[i, k] / a[k, k]
            a[i, k:] -= multiplier * a[k, k:]
            b[i] -= multiplier * b[k]

    x = np.zeros(n)
    for i in range(n - 1, -1, -1):
        x[i] = (b[i] - a[i, i + 1:] @ x[i + 1:]) / a[i, i]
    return x, permutation


A = np.array([[1e-16, 1.0], [1.0, 1.0]])
b = np.array([1.0, 2.0])
x, permutation = solve_with_pivoting(A, b)
assert np.allclose(A @ x, b)
assert np.allclose(x, np.linalg.solve(A, b))
print("row permutation =", permutation)
print("solution =", x)
