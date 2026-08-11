# Python 高等代数与线性代数

[English README](./README.md)

这是一个以代码驱动的高等代数、线性代数学习仓库，并延伸到机器学习和深度学习应用。

每章统一采用以下学习顺序：

> 数学定义 -> 公式推导 -> 手算例题 -> Python 实现 -> 数值验证

## 学习路径

| 路径 | 内容 |
|---|---|
| [Python 线性代数](./Python高等代数/线性代数/README.md) | 向量范数、带主元消元、RREF、零空间、QR、幂迭代、PCA |
| [Python 高等代数](./Python高等代数/高等代数/README.md) | 多项式最大公因式、排列、行列式、基变换、最小多项式、Jordan 链、二次型 |
| [核心数值专题](./Python高等代数/基础/README.md) | LU、四个基本子空间、投影、最小二乘、特征分解、SVD |
| [机器学习应用](./Python高等代数/ML/README.md) | 线性回归、岭回归、PCA、图 Laplace 矩阵、谱聚类 |
| [深度学习应用](./Python高等代数/DL/README.md) | 仿射层、反向传播、卷积、注意力、低秩压缩 |

仓库还包括详细的 [MIT 18.06 笔记](./mit/笔记目录.md) 和 [BUAA 高等代数笔记](./buua/README.md)。

## 项目特点

- 每章都包含数学推导、例题和可运行代码。
- 从定义实现高斯消元、RREF、修正 Gram-Schmidt、多项式 Euclid 算法、Leibniz 行列式、Jordan 矩阵幂和 LDLT 分解。
- ML/DL 示例使用 NumPy，明确展示矩阵形状和中间结果。
- 使用断言将手写实现与 NumPy 稳定算法交叉验证。
- 共 22 个可以独立运行的章节示例。

## 快速开始

环境要求：Python 3.10+、NumPy 2.0+。

```powershell
git clone https://github.com/123tthh/Advanced_Algebra_with_Python.git
cd Advanced_Algebra_with_Python\Python高等代数
python -m pip install -r requirements.txt
python run_all.py
```

运行单章示例：

```powershell
python .\线性代数\code\03_rref_nullspace.py
python .\高等代数\code\04_jordan_chain.py
python .\ML\code\03_pca.py
python .\DL\code\03_attention.py
```

## 目录结构

```text
.
|-- Python高等代数/
|   |-- 线性代数/       # 数值算法与几何解释
|   |-- 高等代数/       # 抽象结构与标准形
|   |-- 基础/           # 核心矩阵计算
|   |-- ML/             # 机器学习应用
|   |-- DL/             # 深度学习应用
|   `-- run_all.py
|-- mit/                 # MIT 18.06 详细笔记
|-- buua/                # BUAA 高等代数详细笔记
|-- enrich_course_notes.ps1
`-- generate_course_notes.ps1
```

## 验证

```powershell
python .\Python高等代数\run_all.py
```

测试程序遇到第一个断言失败时立即停止。发布前已确认全部 22 个章节示例通过。

## 资料来源与仓库范围

课程结构参考公开的 [MIT 18.06 课程仓库](https://github.com/mitmath/1806)、[MIT OpenCourseWare 18.06](https://ocw.mit.edu/courses/18-06-linear-algebra-spring-2010/) 以及[参考资料列表](./Python高等代数/参考资料.md)。

学校原始课件、MIT 离线镜像和课程视频不上传到本仓库。请通过官方来源或个人获授权的本地副本配合笔记学习。

项目中的算法以教学为目标；生产环境中的数值计算应优先使用 NumPy、SciPy、scikit-learn 或 PyTorch 的成熟实现。
