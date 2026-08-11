"""Principal component analysis from the SVD of centered data."""

import numpy as np


rng = np.random.default_rng(17)
t = rng.normal(size=200)
X = np.column_stack([t, 2.0 * t + 0.2 * rng.normal(size=t.size)])
X_centered = X - X.mean(axis=0)
U, s, Vt = np.linalg.svd(X_centered, full_matrices=False)
scores = X_centered @ Vt.T
X_rank1 = np.outer(scores[:, 0], Vt[0])
explained_ratio = s**2 / np.sum(s**2)

assert explained_ratio[0] > 0.99
assert np.allclose(np.linalg.norm(X_centered - X_rank1) ** 2, s[1] ** 2)
print("principal directions=\n", Vt)
print("explained variance ratio =", explained_ratio)
print("rank-1 reconstruction RMSE =", np.sqrt(np.mean((X_centered - X_rank1) ** 2)))
