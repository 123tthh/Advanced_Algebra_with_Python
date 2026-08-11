# 第 5 章：幂迭代、特征值与 PCA

代码：[05_power_iteration_pca.py](./code/05_power_iteration_pca.py)

## 幂迭代

设可对角化矩阵的特征值满足 $|\lambda_1|>|\lambda_2|\ge\cdots$，初始向量

$$v^{(0)}=c_1q_1+\cdots+c_nq_n,\quad c_1\ne0.$$

反复乘 $A$：

$$A^kv^{(0)}=c_1\lambda_1^k\left(q_1+\sum_{i>1}\frac{c_i}{c_1}\left(\frac{\lambda_i}{\lambda_1}\right)^kq_i\right).$$

归一化后趋近主特征向量 $q_1$，收敛速度主要由 $|\lambda_2/\lambda_1|$ 决定。特征值用 Rayleigh 商估计：

$$\rho(v)=\frac{v^TAv}{v^Tv}.$$

## PCA 联系

中心化数据的协方差矩阵 $C=X^TX/n$ 对称半正定。第一主方向正是 $C$ 的主特征向量，也等于 $X$ 的第一右奇异向量。

## 例题

代码生成近似满足 $x_2=3x_1$ 的二维数据。幂迭代得到的主方向与 `numpy.linalg.eigh` 的结果可能相差一个负号，但二者张成同一一维子空间，因此用内积绝对值检查。

## 局限

主特征值模相同或初值与主特征向量正交时，简单幂迭代可能不收敛到期望方向。多个特征对通常使用 QR 算法、Lanczos 或 Arnoldi 方法。
