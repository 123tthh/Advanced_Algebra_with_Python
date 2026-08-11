"""2-D valid convolution as a matrix multiplication (im2col)."""

import numpy as np


def im2col(image: np.ndarray, kernel_shape: tuple[int, int]) -> np.ndarray:
    kh, kw = kernel_shape
    oh, ow = image.shape[0] - kh + 1, image.shape[1] - kw + 1
    return np.array([image[i : i + kh, j : j + kw].ravel() for i in range(oh) for j in range(ow)])


image = np.arange(1.0, 17.0).reshape(4, 4)
kernel = np.array([[1.0, 0.0], [0.0, -1.0]])
columns = im2col(image, kernel.shape)
output = (columns @ kernel.ravel()).reshape(3, 3)
expected = np.array([[-5.0] * 3] * 3)

assert np.allclose(output, expected)
print("im2col shape =", columns.shape)
print("convolution output=\n", output)
