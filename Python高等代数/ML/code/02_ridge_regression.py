"""Ridge regression and shrinkage in singular-vector coordinates."""

import numpy as np


rng = np.random.default_rng(11)
n = 80
x1 = rng.normal(size=n)
x2 = x1 + 0.02 * rng.normal(size=n)
X = np.column_stack([x1, x2])
y = 3.0 * x1 - 1.0 * x2 + 0.1 * rng.normal(size=n)

alpha = 1.0
ols = np.linalg.lstsq(X, y, rcond=None)[0]
ridge = np.linalg.solve(X.T @ X + alpha * np.eye(X.shape[1]), X.T @ y)
eigenvalues = np.linalg.eigvalsh(X.T @ X + alpha * np.eye(X.shape[1]))

assert np.all(eigenvalues > 0.0)
assert np.linalg.norm(ridge) < np.linalg.norm(ols)
print("OLS weights =", ols)
print("ridge weights =", ridge)
print("positive eigenvalues =", eigenvalues)
