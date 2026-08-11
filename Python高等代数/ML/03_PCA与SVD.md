# 第 3 章：PCA 与 SVD

代码：[03_pca.py](./code/03_pca.py)

## 最大方差推导

先中心化 $X_c=X-\mathbf1\mu^T$。寻找单位方向 $v$ 使投影方差最大：

$$
\max_{\|v\|=1}\frac1n\|X_cv\|^2
=\max_{\|v\|=1}v^T\left(\frac1nX_c^TX_c\right)v.
$$

使用 Lagrange 乘子得到

$$X_c^TX_cv=\lambda v,$$

所以第一主成分是协方差矩阵最大特征值对应的特征向量。

## SVD 形式

若 $X_c=U\Sigma V^T$，主方向就是 $V$ 的列，样本得分为

$$Z=X_cV=U\Sigma.$$

前 $k$ 个方向的解释方差比为

$$\frac{\sum_{i=1}^k\sigma_i^2}{\sum_i\sigma_i^2}.$$

截断重构 $X_k=U_k\Sigma_kV_k^T$ 同时是最佳秩 $k$ 近似。

## 例题

代码生成几乎位于一条直线上的二维样本。第一主成分解释超过 99% 方差，秩一重构误差平方等于被舍弃奇异值的平方。

## 易错点

PCA 前通常需要中心化；不同量纲时还需标准化。PCA 的方向符号可整体翻转，这不改变子空间和结果。
