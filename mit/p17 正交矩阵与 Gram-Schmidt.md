# MIT 18.06 第 17 讲：正交矩阵与 Gram-Schmidt

> 来源：[index.html](MIT18.06/course/video_galleries/video-lectures/index.html)

## 核心内容

- 正交使长度、夹角和分量彼此解耦。
- 投影误差与目标子空间正交。
- 最小二乘通过正规方程求使残差长度最小的近似解。

## 关键公式


$p=A(A^TA)^{-1}A^Tb$



$A^TA\hat{x}=A^Tb$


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

MIT 原课标题：Orthogonal matrices and Gram-Schmidt。与学校课件中同名概念互相参照。

## 自测

- 能否不用课件复述本课的定义和主要结论？
- 能否给出一个满足条件的例子和一个反例？
- 能否说明公式背后的几何意义？

<!-- detailed-notes:start -->

## 详细推导：投影与正交化

令 $p=A\hat x$ 是 $b$ 在 $C(A)$ 上的正交投影，误差 $e=b-p$ 与列空间正交：

$$A^T(b-A\hat x)=0.$$

若 $A$ 列满秩，则 $\hat x=(A^TA)^{-1}A^Tb$。用 Gram-Schmidt 将 $A=QR$ 后，正规方程简化为 $R\hat x=Q^Tb$，数值上更稳定。

## 例题

把 $b=(1,2,2)^T$ 投影到 $a=(1,1,1)^T$ 张成的直线上：

$$p=a\frac{a^Tb}{a^Ta}=\frac53(1,1,1)^T.$$

误差 $e=(-2/3,1/3,1/3)^T$ 满足 $a^Te=0$。

## Python 验证

见 [../Python高等代数/基础/code/03_projection_qr.py](../Python高等代数/基础/code/03_projection_qr.py) 和 [../Python高等代数/ML/code/01_linear_regression.py](../Python高等代数/ML/code/01_linear_regression.py)。
