# 第 4 章：最小多项式与 Jordan 链

代码：[04_jordan_chain.py](./code/04_jordan_chain.py)

最小多项式 $m_A(t)$ 是满足 $m_A(A)=0$ 的最低次数首一多项式，并且整除特征多项式。若

$$A=\lambda I+N,\qquad N^s=0,\ N^{s-1}\ne0,$$

则对应 Jordan 块的最小多项式含因子 $(t-\lambda)^s$。

## Jordan 链

广义特征向量链满足

$$Nv_1=0,\qquad Nv_2=v_1,\qquad Nv_3=v_2.$$

在这组基下，$A$ 表示为对角线是 $\lambda$、超对角线是 1 的 Jordan 块。链长决定最小多项式中该因子的最高次数。

## 矩阵幂

由于 $\lambda I$ 与 $N$ 可交换，可使用二项式：

$$A^k=(\lambda I+N)^k=\sum_{j=0}^{s-1}\binom{k}{j}\lambda^{k-j}N^j.$$

## 例题

代码采用三阶 Jordan 块 $J_3(2)$。此时 $N^3=0$ 而 $N^2\ne0$，故最小多项式是 $(t-2)^3$，并验证二项式公式算出的 $A^8$ 与 `matrix_power` 完全相同。

## 对角化判别

矩阵可对角化当且仅当最小多项式在当前数域上分裂成互不相同的一次因子；Jordan 块尺寸全部为 1 时正是这种情况。
