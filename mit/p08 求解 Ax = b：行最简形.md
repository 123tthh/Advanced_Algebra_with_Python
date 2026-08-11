# MIT 18.06 第 08 讲：求解 Ax = b：行最简形

> 来源：[index.html](MIT18.06/course/video_galleries/video-lectures/index.html)

## 核心内容

- 把方程组同时看作行图像和列向量线性组合。
- 有解当且仅当 b 属于 A 的列空间。
- 齐次解由自由变量对应的特殊解线性组合得到。

## 关键公式


$Ax=b$



$\operatorname{rank}(A)=\operatorname{rank}(A\mid b)$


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

MIT 原课标题：Solving Ax = b。与学校课件中同名概念互相参照。

## 自测

- 能否不用课件复述本课的定义和主要结论？
- 能否给出一个满足条件的例子和一个反例？
- 能否说明公式背后的几何意义？

<!-- detailed-notes:start -->

## 详细推导：从消元到完整解

行变换将增广矩阵化成 $[R\mid c]$。每个主元变量由自由变量决定；若出现 $[0\ \cdots\ 0\mid d]$ 且 $d\ne0$，方程组无解。齐次方程 $Ax=0$ 总有零解，并且

$$\dim N(A)=n-r.$$

非齐次系统有解时，全部解为

$$x=x_p+x_n,\qquad x_n\in N(A).$$

## 例题

$$A=\begin{bmatrix}1&2&1\\2&4&2\end{bmatrix},\quad b=\begin{bmatrix}3\\6\end{bmatrix}.$$

第二行是第一行两倍，令 $x_2=s,x_3=t$，则 $x_1=3-2s-t$：

$$x=\begin{bmatrix}3\\0\\0\end{bmatrix}
+s\begin{bmatrix}-2\\1\\0\end{bmatrix}
+t\begin{bmatrix}-1\\0\\1\end{bmatrix}.$$

代回原式验证特解满足 $Ax_p=b$，两个方向向量满足 $Ax_n=0$。

## Python 验证

见 [../Python高等代数/基础/code/01_elimination_lu.py](../Python高等代数/基础/code/01_elimination_lu.py) 与四个基本子空间示例。
