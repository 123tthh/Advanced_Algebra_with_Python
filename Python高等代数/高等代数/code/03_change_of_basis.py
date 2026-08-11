"""Coordinates and a linear map under two different bases."""

import numpy as np


B = np.array([[1.0, 1.0], [1.0, -1.0]])
C = np.array([[1.0, 0.0], [1.0, 1.0]])
v_standard = np.array([4.0, 2.0])
T_standard = np.array([[2.0, 1.0], [0.0, 3.0]])

v_B = np.linalg.solve(B, v_standard)
transition_B_from_C = np.linalg.solve(B, C)
T_B = np.linalg.solve(B, T_standard @ B)

assert np.allclose(B @ v_B, v_standard)
assert np.allclose(T_B @ v_B, np.linalg.solve(B, T_standard @ v_standard))
assert np.allclose(transition_B_from_C, np.linalg.inv(B) @ C)
print("[v]_B =", v_B)
print("P_(B<-C)=\n", transition_B_from_C)
print("[T]_B=\n", T_B)
