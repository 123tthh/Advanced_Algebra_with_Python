# MIT 18.06 第 26 讲：复矩阵与快速 Fourier 变换

> 来源：[index.html](MIT18.06/course/video_galleries/video-lectures/index.html)

## 核心内容

- 复向量内积使用共轭转置，保证自身内积为非负实数。
- 酉矩阵保持复内积与长度。
- 傅里叶矩阵把循环结构转换到频率坐标并可快速计算。

## 关键公式


$x^*y=\overline{x}^{,T}y$



$F^*F=I$


## 解题步骤

1. 写出研究对象的矩阵、向量或线性方程组表示。
2. 判断尺寸、主元、秩、可逆性或正交性等前提。
3. 选择消元、分解、基变换或正交投影完成计算。
4. 把结果代回原式，并用维数或定义复核。

## 易错点

- 行变换保持方程组解集，但一般不保持矩阵的特征值。
- 区分向量、坐标列和线性变换本身；换基后坐标会改变。
- 写矩阵乘积前先检查尺寸，写结论时注明成立条件。

## 课程对应

MIT 原课标题：Complex matrices; fast Fourier transform。与学校课件中同名概念互相参照。

## 自测

- 能否不用课件复述本课的定义和主要结论？
- 能否给出一个满足条件的例子和一个反例？
- 能否说明公式背后的几何意义？

<!-- detailed-notes:start -->

## 详细推导：结构矩阵与谱

许多应用矩阵的结构比单个元素更重要。图 Laplace 矩阵 $L=D-W$ 满足

$$x^TLx=\frac12\sum_{i,j}w_{ij}(x_i-x_j)^2\ge0,$$

故它半正定，低频特征向量描述图上缓慢变化的信号。Markov 矩阵的稳态满足 $Ap=p$，即特征值 1 的特征向量。Fourier 基则把循环平移矩阵对角化。

## 例题

两节点单边图有

$$L=\begin{bmatrix}1&-1\\-1&1\end{bmatrix}.$$

特征对为 $\lambda_1=0,v_1=(1,1)^T$ 和 $\lambda_2=2,v_2=(1,-1)^T$。常量信号没有边差异，对应能量 0；反相信号差异最大。

## Python 验证

见 [../Python高等代数/ML/code/04_spectral_clustering.py](../Python高等代数/ML/code/04_spectral_clustering.py)。
