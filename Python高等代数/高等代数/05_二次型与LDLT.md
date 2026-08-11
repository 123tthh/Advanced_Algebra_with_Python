# 第 5 章：二次型、合同与 LDLᵀ 分解

代码：[05_ldlt_quadratic_form.py](./code/05_ldlt_quadratic_form.py)

二次型写为 $f(x)=x^TAx$，其中总可把 $A$ 取为对称矩阵，因为反对称部分对二次型贡献为零。变量替换 $x=Cy$ 给出

$$f(x)=y^T(C^TAC)y,$$

所以二次型分类对应矩阵合同而不是相似。

## LDLᵀ 分解

对适当的实对称矩阵，可分解

$$A=LDL^T,$$

其中 $L$ 是单位下三角矩阵，$D$ 是对角矩阵。令 $y=L^Tx$，则

$$x^TAx=y^TDy=\sum_i d_i y_i^2,$$

这就是矩阵形式的逐步配方法。

## 正定性

若无主元交换的 LDLᵀ 分解中所有 $d_i>0$，则 $A$ 正定。它与 Sylvester 判据一致：全部顺序主子式为正。更一般的对称不定矩阵需要带主元的分块 LDLᵀ。

## 例题

代码分解

$$A=\begin{bmatrix}4&2&0\\2&5&2\\0&2&3\end{bmatrix},$$

验证 $LDL^T=A$、对角元全为正，并对具体 $x$ 检查 $x^TAx=(L^Tx)^TD(L^Tx)$。

## 应用

二次型描述二阶 Taylor 展开的曲率；Hessian 正定对应严格局部极小。岭回归、Gaussian 模型和二阶优化都频繁使用正定矩阵。
