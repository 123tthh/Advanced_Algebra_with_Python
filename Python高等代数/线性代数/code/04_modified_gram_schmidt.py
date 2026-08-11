"""Modified Gram-Schmidt QR and least-squares solution."""

import numpy as np


def modified_gram_schmidt(a: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    v = np.asarray(a, dtype=float).copy()
    m, n = v.shape
    q = np.zeros((m, n))
    r = np.zeros((n, n))
    for i in range(n):
        r[i, i] = np.linalg.norm(v[:, i])
        if r[i, i] < 1e-12:
            raise np.linalg.LinAlgError("columns are linearly dependent")
        q[:, i] = v[:, i] / r[i, i]
        for j in range(i + 1, n):
            r[i, j] = q[:, i] @ v[:, j]
            v[:, j] -= r[i, j] * q[:, i]
    return q, r


t = np.linspace(0.0, 1.0, 8)
A = np.column_stack([np.ones_like(t), t, t**2])
b = np.sin(t)
Q, R = modified_gram_schmidt(A)
x = np.linalg.solve(R, Q.T @ b)
residual = b - A @ x
assert np.allclose(Q.T @ Q, np.eye(3))
assert np.allclose(Q @ R, A)
assert np.allclose(A.T @ residual, 0.0, atol=1e-12)
print("Q^T Q=\n", Q.T @ Q)
print("quadratic coefficients =", x)
