"""Reduced row-echelon form, rank, and a nullspace basis."""

import numpy as np


def rref(a: np.ndarray, tol: float = 1e-10) -> tuple[np.ndarray, list[int]]:
    r = np.asarray(a, dtype=float).copy()
    row = 0
    pivots: list[int] = []
    for col in range(r.shape[1]):
        pivot = row + int(np.argmax(np.abs(r[row:, col])))
        if abs(r[pivot, col]) <= tol:
            continue
        r[[row, pivot]] = r[[pivot, row]]
        r[row] /= r[row, col]
        for i in range(r.shape[0]):
            if i != row:
                r[i] -= r[i, col] * r[row]
        pivots.append(col)
        row += 1
        if row == r.shape[0]:
            break
    r[np.abs(r) < tol] = 0.0
    return r, pivots


def nullspace_from_rref(a: np.ndarray) -> np.ndarray:
    r, pivots = rref(a)
    free = [j for j in range(a.shape[1]) if j not in pivots]
    basis = []
    for free_col in free:
        vector = np.zeros(a.shape[1])
        vector[free_col] = 1.0
        for pivot_row, pivot_col in enumerate(pivots):
            vector[pivot_col] = -r[pivot_row, free_col]
        basis.append(vector)
    return np.column_stack(basis) if basis else np.empty((a.shape[1], 0))


A = np.array([[1.0, 2.0, 3.0, 1.0], [2.0, 4.0, 6.0, 2.0], [0.0, 1.0, 1.0, 0.0]])
R, pivots = rref(A)
N = nullspace_from_rref(A)
assert len(pivots) == np.linalg.matrix_rank(A)
assert np.allclose(A @ N, 0.0)
assert len(pivots) + N.shape[1] == A.shape[1]
print("RREF=\n", R)
print("pivot columns =", pivots)
print("nullspace basis=\n", N)
