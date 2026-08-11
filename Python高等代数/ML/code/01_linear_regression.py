"""Linear regression from scratch using stable least squares."""

import numpy as np


rng = np.random.default_rng(7)
x = np.linspace(-2.0, 2.0, 60)
y = 1.5 - 2.0 * x + rng.normal(0.0, 0.2, size=x.size)
X = np.column_stack([np.ones_like(x), x])

weights, _, rank, singular_values = np.linalg.lstsq(X, y, rcond=None)
prediction = X @ weights
residual = y - prediction
r2 = 1.0 - residual @ residual / ((y - y.mean()) @ (y - y.mean()))

assert rank == 2
assert np.allclose(X.T @ residual, 0.0, atol=1e-10)
print("weights =", weights)
print("singular values =", singular_values)
print("R^2 =", round(float(r2), 4))
