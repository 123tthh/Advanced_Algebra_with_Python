"""Bases for the four fundamental subspaces using SVD."""

import numpy as np


def four_subspaces(a: np.ndarray, tol: float = 1e-10):
    u, s, vt = np.linalg.svd(a, full_matrices=True)
    rank = int(np.sum(s > tol))
    return {
        "column_space": u[:, :rank],
        "left_nullspace": u[:, rank:],
        "row_space": vt[:rank].T,
        "nullspace": vt[rank:].T,
        "rank": rank,
    }


A = np.array([[1.0, 2.0, 3.0], [2.0, 4.0, 6.0]])
spaces = four_subspaces(A)
N = spaces["nullspace"]
LN = spaces["left_nullspace"]
assert spaces["rank"] == 1
assert np.allclose(A @ N, 0.0)
assert np.allclose(A.T @ LN, 0.0)
print("rank =", spaces["rank"])
for name, basis in spaces.items():
    if name != "rank":
        print(f"{name} basis=\n{basis}")
