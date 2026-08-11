"""Gaussian elimination and Doolittle LU factorization."""

import numpy as np


def lu_factor(a: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    a = np.asarray(a, dtype=float)
    if a.ndim != 2 or a.shape[0] != a.shape[1]:
        raise ValueError("A must be square")
    n = a.shape[0]
    l = np.eye(n)
    u = a.copy()
    for k in range(n - 1):
        if abs(u[k, k]) < 1e-12:
            raise ValueError("zero pivot; this educational version needs pivoting")
        for i in range(k + 1, n):
            l[i, k] = u[i, k] / u[k, k]
            u[i, k:] -= l[i, k] * u[k, k:]
    return l, u


def forward_substitution(l: np.ndarray, b: np.ndarray) -> np.ndarray:
    y = np.zeros_like(b, dtype=float)
    for i in range(len(b)):
        y[i] = b[i] - l[i, :i] @ y[:i]
    return y


def back_substitution(u: np.ndarray, y: np.ndarray) -> np.ndarray:
    x = np.zeros_like(y, dtype=float)
    for i in range(len(y) - 1, -1, -1):
        x[i] = (y[i] - u[i, i + 1:] @ x[i + 1:]) / u[i, i]
    return x


A = np.array([[2.0, 1.0, 1.0], [4.0, -6.0, 0.0], [-2.0, 7.0, 2.0]])
b = np.array([5.0, -2.0, 9.0])
L, U = lu_factor(A)
x = back_substitution(U, forward_substitution(L, b))
assert np.allclose(L @ U, A)
assert np.allclose(A @ x, b)
print("L=\n", L, "\nU=\n", U, "\nx=", x)
