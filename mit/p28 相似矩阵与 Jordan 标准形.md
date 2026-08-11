# MIT 18.06 第 28 讲：相似矩阵与 Jordan 标准形

> 来源：[index.html](MIT18.06/course/video_galleries/video-lectures/index.html)

## 核心内容

- 特征向量在变换后方向不变，只缩放 λ 倍。
- 有 n 个线性无关特征向量时 A 可对角化。
- 对角化把矩阵幂和矩阵指数化为标量运算。

## 关键公式


$Av=\lambda v$



$A=S\Lambda S^{-1}$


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

MIT 原课标题：Similar matrices and Jordan form。与学校课件中同名概念互相参照。

## 自测

- 能否不用课件复述本课的定义和主要结论？
- 能否给出一个满足条件的例子和一个反例？
- 能否说明公式背后的几何意义？

<!-- detailed-notes:start -->

## 详细推导：特征值与对角化

$Av=\lambda v$ 等价于 $(A-\lambda I)v=0$ 有非零解，因此

$$\det(A-\lambda I)=0.$$

若存在 $n$ 个线性无关特征向量组成 $S=[v_1\cdots v_n]$，则 $AS=S\Lambda$，从而

$$A=S\Lambda S^{-1},\qquad A^k=S\Lambda^kS^{-1}.$$

## 例题

$$A=\begin{bmatrix}2&1\\0&3\end{bmatrix}$$

特征值为 2、3。对应特征向量可取 $v_1=(1,0)^T,v_2=(1,1)^T$，故

$$S=\begin{bmatrix}1&1\\0&1\end{bmatrix},\quad
\Lambda=\begin{bmatrix}2&0\\0&3\end{bmatrix}.$$

由此无需重复相乘即可计算 $A^k$。若几何重数不足，则不能对角化，需要广义特征向量和 Jordan 链。
