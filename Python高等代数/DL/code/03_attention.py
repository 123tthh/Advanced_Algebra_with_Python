"""Scaled dot-product self-attention using NumPy."""

import numpy as np


def softmax(x: np.ndarray, axis: int = -1) -> np.ndarray:
    shifted = x - np.max(x, axis=axis, keepdims=True)
    exp = np.exp(shifted)
    return exp / exp.sum(axis=axis, keepdims=True)


rng = np.random.default_rng(5)
X = rng.normal(size=(4, 6))
Wq, Wk, Wv = (rng.normal(size=(6, 3)) for _ in range(3))
Q, K, V = X @ Wq, X @ Wk, X @ Wv
scores = Q @ K.T / np.sqrt(Q.shape[1])
weights = softmax(scores)
output = weights @ V

assert np.allclose(weights.sum(axis=1), 1.0)
assert output.shape == (4, 3)
print("attention weights=\n", weights)
print("output shape =", output.shape)
