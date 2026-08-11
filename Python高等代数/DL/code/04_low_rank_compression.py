"""Compress a dense layer with a truncated SVD."""

import numpy as np


rng = np.random.default_rng(19)
W = rng.normal(size=(64, 32))
X = rng.normal(size=(10, 64))
U, s, Vt = np.linalg.svd(W, full_matrices=False)
k = 8
left = U[:, :k] * s[:k]
right = Vt[:k]
W_rank_k = left @ right

full_output = X @ W
compressed_output = (X @ left) @ right
relative_error = np.linalg.norm(full_output - compressed_output) / np.linalg.norm(full_output)
full_params = W.size
compressed_params = left.size + right.size

assert np.allclose(compressed_output, X @ W_rank_k)
assert compressed_params < full_params
print(f"parameters: {full_params} -> {compressed_params}")
print("output relative error =", round(float(relative_error), 4))
