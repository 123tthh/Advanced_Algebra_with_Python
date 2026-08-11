# 利用 Python 学习高等代数及其 ML/DL 应用

本目录采用“数学定义 -> 推导 -> 手算例题 -> NumPy 实现 -> 数值验证”的学习顺序。

## 学习路径

1. [线性代数](./线性代数/README.md)：向量与范数、带主元消元、RREF、QR、幂迭代与 PCA。
2. [高等代数](./高等代数/README.md)：多项式、Leibniz 行列式、基变换、Jordan 链与二次型。
3. [基础](./基础/README.md)：消元与 LU、四个基本子空间、正交投影与 QR、特征分解与 SVD。
4. [ML](./ML/README.md)：线性回归、岭回归、PCA、图拉普拉斯与谱聚类。
5. [DL](./DL/README.md)：仿射层与反向传播、二维卷积、缩放点积注意力、低秩网络压缩。
6. [参考资料与借鉴方式](./参考资料.md)：MIT 18.06 与优秀 GitHub 项目的使用说明。

## 运行

```powershell
cd E:\Learning\高等代数\Python高等代数
python -m pip install -r requirements.txt
python run_all.py
```

单章示例可直接运行，例如：

```powershell
python .\ML\code\03_pca.py
python .\DL\code\03_attention.py
```

## 编写原则与参考

- 章节主线参考 MIT 18.06：把消元、子空间、投影、特征值和 SVD 同应用连接起来。
- 代码结构参考开源的 `mitmath/1806`、`jonkrohn/ML-foundations` 和 NumPy from-scratch 深度学习项目。
- 教学代码显式展示矩阵形状和中间量；生产任务应优先使用 NumPy/SciPy/scikit-learn/PyTorch 的稳定实现。

## 约定

- 向量默认写成列向量，样本矩阵 `X` 的形状为 `(样本数, 特征数)`。
- `@` 表示矩阵乘法，`*` 表示逐元素乘法。
- 数值计算避免显式求逆，优先使用 `numpy.linalg.solve`、`lstsq`、`qr`、`svd`。
