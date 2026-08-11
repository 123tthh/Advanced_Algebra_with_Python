"""Two-cluster spectral embedding from a graph Laplacian."""

import numpy as np


W = np.array(
    [
        [0, 1, 1, 0, 0, 0],
        [1, 0, 1, 0, 0, 0],
        [1, 1, 0, 0.1, 0, 0],
        [0, 0, 0.1, 0, 1, 1],
        [0, 0, 0, 1, 0, 1],
        [0, 0, 0, 1, 1, 0],
    ],
    dtype=float,
)
D = np.diag(W.sum(axis=1))
L = D - W
eigenvalues, eigenvectors = np.linalg.eigh(L)
fiedler = eigenvectors[:, 1]
labels = (fiedler > 0).astype(int)

assert np.allclose(L @ np.ones(6), 0.0)
assert np.all(eigenvalues >= -1e-12)
assert len(np.unique(labels)) == 2
print("Laplacian eigenvalues =", eigenvalues)
print("Fiedler vector =", fiedler)
print("cluster labels =", labels)
