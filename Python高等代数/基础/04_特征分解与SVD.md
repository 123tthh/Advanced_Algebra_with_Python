# 第 4 章：特征分解与 SVD

代码：[04_eigen_svd.py](./code/04_eigen_svd.py)

## 1. 特征分解

若 $Av_i=\lambda_i v_i$ 且有 $n$ 个线性无关特征向量，将它们作为 $S$ 的列：

$$AS=S\Lambda\Longrightarrow A=S\Lambda S^{-1}.$$

于是 $A^k=S\Lambda^kS^{-1}$。实对称矩阵更强：不同特征值的特征向量正交，可写成 $A=Q\Lambda Q^T$。

## 2. SVD 推导

任意 $A\in\mathbb R^{m\times n}$ 都有

$$A=U\Sigma V^T.$$

由

$$A^TA=V\Sigma^2V^T$$

可知右奇异向量是 $A^TA$ 的特征向量，奇异值满足 $\sigma_i=\sqrt{\lambda_i(A^TA)}$；对 $\sigma_i>0$，左奇异向量 $u_i=Av_i/\sigma_i$。

## 3. 最佳低秩近似

截断前 $k$ 项：

$$A_k=\sum_{i=1}^k\sigma_i u_iv_i^T.$$

Eckart-Young 定理说明 $A_k$ 是 Frobenius 范数和谱范数下最佳秩 $k$ 近似，误差满足

$$\|A-A_k\|_F^2=\sum_{i>k}\sigma_i^2.$$

## 4. 例题与应用

代码比较 `svd(A)` 的 $\sigma_i^2$ 与 `eigh(A.T @ A)` 的特征值，并构造秩一近似。PCA、推荐系统、图像压缩、伪逆和神经网络低秩压缩都直接使用这套结构。
