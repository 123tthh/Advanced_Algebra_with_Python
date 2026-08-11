"""LDL^T factorization and completing squares for a positive matrix."""

import numpy as np


def ldlt(a: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    a = np.asarray(a, dtype=float)
    n = a.shape[0]
    l = np.eye(n)
    d = np.zeros(n)
    for j in range(n):
        d[j] = a[j, j] - np.sum((l[j, :j] ** 2) * d[:j])
        if abs(d[j]) < 1e-12:
            raise np.linalg.LinAlgError("zero pivot; pivoted LDLT is required")
        for i in range(j + 1, n):
            l[i, j] = (a[i, j] - np.sum(l[i, :j] * l[j, :j] * d[:j])) / d[j]
    return l, d


A = np.array([[4.0, 2.0, 0.0], [2.0, 5.0, 2.0], [0.0, 2.0, 3.0]])
L, d = ldlt(A)
D = np.diag(d)
x = np.array([1.0, -2.0, 3.0])
y = L.T @ x
assert np.allclose(L @ D @ L.T, A)
assert np.isclose(x @ A @ x, y @ D @ y)
assert np.all(d > 0.0)
print("L=\n", L)
print("diag(D) =", d)
print("quadratic form =", x @ A @ x)
