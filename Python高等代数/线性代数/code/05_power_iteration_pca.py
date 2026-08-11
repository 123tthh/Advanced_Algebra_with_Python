"""Power iteration and its connection to the first PCA direction."""

import numpy as np


def power_iteration(a: np.ndarray, steps: int = 100) -> tuple[float, np.ndarray]:
    v = np.ones(a.shape[0], dtype=float)
    v /= np.linalg.norm(v)
    for _ in range(steps):
        v = a @ v
        v /= np.linalg.norm(v)
    return float(v @ a @ v), v


rng = np.random.default_rng(23)
t = rng.normal(size=300)
X = np.column_stack([t, 3.0 * t + 0.1 * rng.normal(size=t.size)])
X -= X.mean(axis=0)
covariance = X.T @ X / X.shape[0]
eigenvalue, direction = power_iteration(covariance)
exact_values, exact_vectors = np.linalg.eigh(covariance)
exact_direction = exact_vectors[:, -1]

assert np.isclose(eigenvalue, exact_values[-1], rtol=1e-8)
assert np.isclose(abs(direction @ exact_direction), 1.0, atol=1e-8)
print("dominant eigenvalue =", eigenvalue)
print("first PCA direction =", direction)
