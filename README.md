# Advanced Algebra with Python

[中文说明](./README_CN.md)

A bilingual, code-first learning repository for advanced algebra and linear algebra, with applications to machine learning and deep learning.

The material follows a consistent sequence:

> definition -> derivation -> worked example -> Python implementation -> numerical verification

## Learning Paths

| Path | Topics |
|---|---|
| [Linear Algebra with Python](./Python高等代数/线性代数/README.md) | Vector norms, pivoted elimination, RREF, nullspaces, QR, power iteration, PCA |
| [Advanced Algebra with Python](./Python高等代数/高等代数/README.md) | Polynomial GCD, permutations, determinants, basis changes, minimal polynomials, Jordan chains, quadratic forms |
| [Core Numerical Topics](./Python高等代数/基础/README.md) | LU, four fundamental subspaces, projections, least squares, eigenvalue decomposition, SVD |
| [Machine Learning](./Python高等代数/ML/README.md) | Linear and ridge regression, PCA, graph Laplacians, spectral clustering |
| [Deep Learning](./Python高等代数/DL/README.md) | Affine layers, backpropagation, convolution, attention, low-rank compression |

The repository also contains detailed Chinese notes based on [MIT 18.06](./mit/笔记目录.md) and [BUAA advanced algebra course materials](./buua/README.md).

## Highlights

- Mathematical derivations and worked examples in every chapter.
- Educational implementations written from definitions, including Gaussian elimination, RREF, modified Gram-Schmidt, polynomial Euclid, the Leibniz determinant, Jordan powers, and LDLT factorization.
- NumPy-based ML/DL examples with explicit matrix shapes and intermediate values.
- Assertions that compare handwritten algorithms with stable NumPy results.
- 22 independently runnable chapter examples.

## Quick Start

Requirements:

- Python 3.10+
- NumPy 2.0+

```powershell
git clone https://github.com/123tthh/Advanced_Algebra_with_Python.git
cd Advanced_Algebra_with_Python\Python高等代数
python -m pip install -r requirements.txt
python run_all.py
```

Run a single chapter:

```powershell
python .\线性代数\code\03_rref_nullspace.py
python .\高等代数\code\04_jordan_chain.py
python .\ML\code\03_pca.py
python .\DL\code\03_attention.py
```

## Repository Structure

```text
.
|-- Python高等代数/
|   |-- 线性代数/       # Numerical linear algebra
|   |-- 高等代数/       # Abstract and advanced algebra
|   |-- 基础/           # Core matrix computations
|   |-- ML/             # Machine-learning applications
|   |-- DL/             # Deep-learning applications
|   `-- run_all.py
|-- mit/                 # Detailed MIT 18.06 notes
|-- buua/                # Detailed BUAA course notes
|-- enrich_course_notes.ps1
`-- generate_course_notes.ps1
```

## Validation

Run all executable examples:

```powershell
python .\Python高等代数\run_all.py
```

The runner stops on the first failed assertion. At publication time, all 22 chapter examples pass.

## Sources and Scope

The curriculum organization is informed by the public [MIT 18.06 course repository](https://github.com/mitmath/1806), [MIT OpenCourseWare 18.06](https://ocw.mit.edu/courses/18-06-linear-algebra-spring-2010/), and the projects listed in [References](./Python高等代数/参考资料.md).

Raw university slides, downloaded MIT course mirrors, and lecture videos are intentionally excluded from this repository. Use the cited official sources or your locally authorized copies alongside these notes.

The implementations are designed for learning. For production numerical work, prefer the tested routines in NumPy, SciPy, scikit-learn, or PyTorch.
