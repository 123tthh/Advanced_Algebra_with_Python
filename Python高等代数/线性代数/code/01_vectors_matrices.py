"""Vector/matrix operations and norm inequalities."""

import numpy as np


x = np.array([1.0, -2.0, 2.0])
y = np.array([2.0, 1.0, 3.0])
A = np.array([[2.0, -1.0, 0.0], [1.0, 2.0, 1.0]])

dot = x @ y
cosine = dot / (np.linalg.norm(x) * np.linalg.norm(y))
matrix_vector = A @ x
spectral_norm = np.linalg.svd(A, compute_uv=False)[0]

assert -1.0 <= cosine <= 1.0
assert np.linalg.norm(matrix_vector) <= spectral_norm * np.linalg.norm(x) + 1e-12
assert np.isclose(np.linalg.norm(x) ** 2, x @ x)
print("x dot y =", dot)
print("cosine =", round(float(cosine), 6))
print("A @ x =", matrix_vector)
print("||A||_2 =", spectral_norm)
