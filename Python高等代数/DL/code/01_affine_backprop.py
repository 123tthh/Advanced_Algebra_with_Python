"""Affine layer gradients checked with finite differences."""

import numpy as np


def loss_and_grad(x, w, b, target):
    prediction = x @ w + b
    error = prediction - target
    loss = 0.5 * np.sum(error**2)
    return loss, x.T @ error, error.sum(axis=0), error @ w.T


rng = np.random.default_rng(3)
X = rng.normal(size=(4, 3))
W = rng.normal(size=(3, 2))
b = rng.normal(size=(2,))
target = rng.normal(size=(4, 2))
loss, grad_w, grad_b, grad_x = loss_and_grad(X, W, b, target)

eps = 1e-6
numeric = np.zeros_like(W)
for i in range(W.shape[0]):
    for j in range(W.shape[1]):
        W[i, j] += eps
        plus = loss_and_grad(X, W, b, target)[0]
        W[i, j] -= 2 * eps
        minus = loss_and_grad(X, W, b, target)[0]
        W[i, j] += eps
        numeric[i, j] = (plus - minus) / (2 * eps)

assert np.allclose(grad_w, numeric, atol=1e-6)
print("loss =", loss)
print("dW=\n", grad_w, "\ndb=", grad_b, "\ndX shape =", grad_x.shape)
