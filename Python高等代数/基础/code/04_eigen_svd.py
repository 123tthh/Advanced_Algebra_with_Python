"""Compare eigendecomposition of A^T A with the SVD of A."""

import numpy as np


A = np.array([[3.0, 1.0], [0.0, 2.0], [0.0, 0.0]])
U, singular_values, Vt = np.linalg.svd(A, full_matrices=False)
eigenvalues, V = np.linalg.eigh(A.T @ A)
order = np.argsort(eigenvalues)[::-1]
eigenvalues, V = eigenvalues[order], V[:, order]

assert np.allclose(singular_values**2, eigenvalues)
assert np.allclose(U @ np.diag(singular_values) @ Vt, A)
print("singular values =", singular_values)
print("eigenvalues of A^T A =", eigenvalues)
print("rank-1 approximation=\n", singular_values[0] * np.outer(U[:, 0], Vt[0]))
