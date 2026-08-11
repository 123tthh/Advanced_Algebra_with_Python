"""Least squares via QR and the projection matrix."""

import numpy as np


x = np.array([0.0, 1.0, 2.0, 3.0])
y = np.array([1.0, 2.0, 2.0, 4.0])
A = np.column_stack([np.ones_like(x), x])

Q, R = np.linalg.qr(A, mode="reduced")
beta = np.linalg.solve(R, Q.T @ y)
projection = Q @ Q.T
p = projection @ y
residual = y - p

assert np.allclose(A.T @ residual, 0.0)
assert np.allclose(projection @ projection, projection)
assert np.allclose(beta, np.linalg.lstsq(A, y, rcond=None)[0])
print("intercept, slope =", beta)
print("projection =", p)
print("residual =", residual)
