[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$marker = '<!-- detailed-notes:start -->'

function Get-Detail([string]$title, [string]$pythonRoot) {
    switch -Regex ($title) {
        '排列|置换|逆序' { return @'
## 详细推导：排列符号

把排列 $\sigma=(j_1,\ldots,j_n)$ 的逆序数记为 $\tau(\sigma)$。交换任意两个位置，相当于做奇数次相邻对换，因此逆序数奇偶性改变：

$$\operatorname{sgn}(\sigma)=(-1)^{\tau(\sigma)}.$$

行列式定义中的每个乘积从每行、每列各取一个元素，故由一个排列唯一确定：

$$\det A=\sum_{\sigma\in S_n}\operatorname{sgn}(\sigma)\prod_{i=1}^n a_{i,\sigma(i)}.$$

## 例题

排列 $32541$ 的逆序为 $(3,2),(3,1),(2,1),(5,4),(5,1),(4,1)$，共 6 个，所以是偶排列，对应项在行列式展开中取正号。

检查方法：逐个元素数其右侧比它小的元素，计数相加；不要把数值差当作逆序数。
'@ }
        'Laplace|拉普拉斯|余子式|展开' { return @'
## 详细推导：代数余子式展开

删除元素 $a_{ij}$ 所在的第 $i$ 行、第 $j$ 列所得行列式为余子式 $M_{ij}$，代数余子式为 $C_{ij}=(-1)^{i+j}M_{ij}$。把行列式定义中含 $a_{ij}$ 的项分组，得到

$$\det A=\sum_{j=1}^n a_{ij}C_{ij}.$$

若用第 $k\ne i$ 行元素乘第 $i$ 行代数余子式，则相当于出现两行相同的行列式，因此

$$\sum_j a_{kj}C_{ij}=0.$$

## 例题

对 $A=\begin{bmatrix}1&2&0\\3&-1&2\\0&4&1\end{bmatrix}$ 沿第一行展开：

$$\det A=1(-1-8)-2(3-0)+0=-15.$$

优先选择零较多的行或列展开；符号按棋盘格 $+,-,+;\,-,+,-;\,+,-,+$。
'@ }
        '行列式|determinant|Cramer|克拉默|体积' { return @'
## 详细推导：行列式与可逆性

消元把 $A$ 化为上三角矩阵 $U$。行倍加不改变行列式，交换行变号，因此

$$\det A=(-1)^s\prod_i u_{ii}.$$

所以 $\det A\ne0$ 当且仅当每列都有主元，也即 $A$ 可逆。乘积公式 $\det(AB)=\det A\det B$ 表示复合线性变换的体积缩放因子相乘。

## 例题

$$A=\begin{bmatrix}2&1\\4&3\end{bmatrix},\quad \det A=2.$$

第二行减去第一行的 2 倍，得到对角元 $2,1$，乘积仍为 2。由 Cramer 法则，对 $Ax=(5,11)^T$，

$$x_1=\frac{\det\begin{bmatrix}5&1\\11&3\end{bmatrix}}2=2,\qquad
x_2=\frac{\det\begin{bmatrix}2&5\\4&11\end{bmatrix}}2=1.$$

Cramer 法则适合理论推导和低阶手算，大规模数值求解应使用分解算法。
'@ }
        '消元|LU|行最简|Ax = 0|Ax = b|方程组|基础解系' { return @'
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

见 [$pythonRoot/基础/code/01_elimination_lu.py]($pythonRoot/基础/code/01_elimination_lu.py) 与四个基本子空间示例。
'@ }
        '列空间|零空间|基本子空间|相关|无关|维数|矩阵的秩|rank' { return @'
## 详细推导：秩与基本子空间

将矩阵列写为 $A=[a_1\ \cdots\ a_n]$，则 $Ax=\sum_jx_ja_j$。因此 $Ax=b$ 有解当且仅当 $b\in C(A)$。消元后的主元列标识原矩阵列空间的一组基，自由变量则产生零空间基。

$$\operatorname{rank}(A)+\operatorname{nullity}(A)=n.$$

行空间和零空间都在 $\mathbb R^n$ 中，且彼此正交；列空间与左零空间在 $\mathbb R^m$ 中彼此正交。

## 例题

对 $A=\begin{bmatrix}1&2&3\\2&4&6\end{bmatrix}$，秩为 1，列空间基可取 $(1,2)^T$。方程 $x_1+2x_2+3x_3=0$ 给出零空间基

$$(-2,1,0)^T,\quad(-3,0,1)^T.$$

维数检查：$1+2=3$，与列数相等。

## Python 验证

见 [$pythonRoot/基础/code/02_subspaces.py]($pythonRoot/基础/code/02_subspaces.py)。
'@ }
        '投影|最小二乘|Gram|正交基|正交向量|orthogonal' { return @'
## 详细推导：投影与正交化

令 $p=A\hat x$ 是 $b$ 在 $C(A)$ 上的正交投影，误差 $e=b-p$ 与列空间正交：

$$A^T(b-A\hat x)=0.$$

若 $A$ 列满秩，则 $\hat x=(A^TA)^{-1}A^Tb$。用 Gram-Schmidt 将 $A=QR$ 后，正规方程简化为 $R\hat x=Q^Tb$，数值上更稳定。

## 例题

把 $b=(1,2,2)^T$ 投影到 $a=(1,1,1)^T$ 张成的直线上：

$$p=a\frac{a^Tb}{a^Ta}=\frac53(1,1,1)^T.$$

误差 $e=(-2/3,1/3,1/3)^T$ 满足 $a^Te=0$。

## Python 验证

见 [$pythonRoot/基础/code/03_projection_qr.py]($pythonRoot/基础/code/03_projection_qr.py) 和 [$pythonRoot/ML/code/01_linear_regression.py]($pythonRoot/ML/code/01_linear_regression.py)。
'@ }
        '特征|对角化|相似|Jordan|矩阵幂|exp\(At\)' { return @'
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
'@ }
        'SVD|奇异值|图像压缩|伪逆|左逆|右逆' { return @'
## 详细推导：SVD 与伪逆

任意矩阵有 $A=U\Sigma V^T$，且

$$A^TA=V\Sigma^2V^T.$$

所以奇异值是 $A^TA$ 特征值的平方根。把非零奇异值取倒数得到

$$A^+=V\Sigma^+U^T,$$

它给出最小二乘问题的最小范数解。截断 SVD 的 $A_k=U_k\Sigma_kV_k^T$ 是最佳秩 $k$ 近似。

## 例题

若 $A=\operatorname{diag}(3,1,0)$，则 $A^+=\operatorname{diag}(1/3,1,0)$。对不可解方向，伪逆不会放大零奇异值；对很小奇异值，实际应用常截断或正则化以控制噪声。

## Python 验证

见 [$pythonRoot/基础/code/04_eigen_svd.py]($pythonRoot/基础/code/04_eigen_svd.py) 与 [$pythonRoot/DL/code/04_low_rank_compression.py]($pythonRoot/DL/code/04_low_rank_compression.py)。
'@ }
        '正定|二次型|对称矩阵|惯性|合同|极小值' { return @'
## 详细推导：二次型与正定性

二次型写为 $f(x)=x^TAx$，其中只需考虑对称部分 $(A+A^T)/2$。作变量替换 $x=Cy$ 后

$$f(x)=y^T(C^TAC)y,$$

所以二次型化简对应矩阵合同。实对称矩阵 $A=Q\Lambda Q^T$，令 $y=Q^Tx$ 得

$$x^TAx=\sum_i\lambda_i y_i^2.$$

因此 $A$ 正定当且仅当全部特征值为正，也等价于所有顺序主子式为正。

## 例题

$$A=\begin{bmatrix}2&1\\1&2\end{bmatrix}.$$

特征值为 3、1，所以正定；也可检查 $\Delta_1=2>0,\Delta_2=3>0$。配方得到

$$2x^2+2xy+2y^2=\frac32(x+y)^2+\frac12(x-y)^2>0.$$

## Python 联系

岭回归利用 $X^TX+\lambda I$ 的正定性保证唯一解，见 [$pythonRoot/ML/code/02_ridge_regression.py]($pythonRoot/ML/code/02_ridge_regression.py)。
'@ }
        '集合|映射' { return @'
## 详细推导：集合与映射

映射 $f:X\to Y$ 要为每个 $x\in X$ 指定唯一的 $f(x)\in Y$。单射要求不同输入不映到同一输出，满射要求每个 $y\in Y$ 都有原像；双射同时满足二者，因此存在逆映射。

集合像与原像分别为

$$f(S)=\{f(x):x\in S\},\qquad f^{-1}(T)=\{x\in X:f(x)\in T\}.$$

注意原像 $f^{-1}(T)$ 总有定义，不要求 $f$ 可逆。

## 例题

令 $f:\mathbb R^2\to\mathbb R^2$，$f(x,y)=(x+y,x-y)$。若 $f(x,y)=(0,0)$，则 $x+y=0,x-y=0$，故 $x=y=0$，所以它是单射。任取 $(u,v)$，解得

$$x=\frac{u+v}{2},\qquad y=\frac{u-v}{2},$$

所以它也是满射，逆映射存在。其矩阵行列式为 $-2\ne0$，与可逆判别一致。
'@ }
        '线性空间|向量空间|子空间|直和|同构|基变换|坐标变换' { return @'
## 详细推导：基、坐标与子空间

一组向量 $B=(b_1,\ldots,b_n)$ 是基，意味着它既线性无关又张成整个空间。任意 $v$ 有唯一坐标 $[v]_B$：

$$v=B[v]_B.$$

若 $C$ 是另一组基，则 $B[v]_B=C[v]_C$，所以

$$[v]_B=B^{-1}C[v]_C.$$

子空间 $U,W$ 的维数满足

$$\dim(U+W)=\dim U+\dim W-\dim(U\cap W).$$

当 $U\cap W=\{0\}$ 时，和中的分解唯一，记为 $U\oplus W$。

## 例题

在 $\mathbb R^2$ 中令 $B=((1,1)^T,(1,-1)^T)$。对 $v=(4,2)^T$，解

$$c_1(1,1)^T+c_2(1,-1)^T=(4,2)^T$$

得 $[v]_B=(3,1)^T$。坐标依赖基，但向量本身没有改变。
'@ }
        '线性变换|矩阵的运算|矩阵乘法|可逆矩阵|初等矩阵|分块矩阵|矩阵的概念' { return @'
## 详细推导：线性变换的矩阵表示

线性变换满足 $T(\alpha u+\beta v)=\alpha T(u)+\beta T(v)$。选定基 $B=(b_1,\ldots,b_n)$ 后，矩阵的第 $j$ 列就是 $T(b_j)$ 的坐标：

$$[T(v)]_B=[T]_B[v]_B.$$

复合变换对应矩阵乘法，先做 $S$ 再做 $T$ 对应 $[T][S]$，顺序不能颠倒。初等矩阵左乘对应行变换，右乘对应列变换。

## 例题

平面逆时针旋转 $\theta$ 的标准基矩阵为

$$R_\theta=\begin{bmatrix}\cos\theta&-\sin\theta\\\sin\theta&\cos\theta\end{bmatrix}.$$

直接相乘可得 $R_\alpha R_\beta=R_{\alpha+\beta}$，并且 $R_\theta^{-1}=R_\theta^T=R_{-\theta}$。这同时体现复合、可逆和正交性。
'@ }
        '内积|欧氏|正交变换|正交补' { return @'
## 详细推导：内积与正交变换

实内积诱导长度 $\|x\|=\sqrt{\langle x,x\rangle}$。Cauchy-Schwarz 不等式

$$|\langle x,y\rangle|\le\|x\|\|y\|$$

保证夹角余弦有定义。若线性变换 $Q$ 保持内积，则

$$\langle Qx,Qy\rangle=x^TQ^TQy=x^Ty,$$

所以 $Q^TQ=I$。因此正交变换保持长度、角度和体积绝对值。

## 例题

$Q=\frac1{\sqrt2}\begin{bmatrix}1&-1\\1&1\end{bmatrix}$ 满足 $Q^TQ=I$，表示旋转 $45^\circ$。向量 $(1,0)^T$ 的像为 $(1/\sqrt2,1/\sqrt2)^T$，长度仍为 1。

若 $W=\operatorname{span}\{(1,1)^T\}$，则 $W^\perp=\operatorname{span}\{(1,-1)^T\}$，并有 $\mathbb R^2=W\oplus W^\perp$。
'@ }
        '图|网络|Markov|Fourier|复矩阵' { return @'
## 详细推导：结构矩阵与谱

许多应用矩阵的结构比单个元素更重要。图 Laplace 矩阵 $L=D-W$ 满足

$$x^TLx=\frac12\sum_{i,j}w_{ij}(x_i-x_j)^2\ge0,$$

故它半正定，低频特征向量描述图上缓慢变化的信号。Markov 矩阵的稳态满足 $Ap=p$，即特征值 1 的特征向量。Fourier 基则把循环平移矩阵对角化。

## 例题

两节点单边图有

$$L=\begin{bmatrix}1&-1\\-1&1\end{bmatrix}.$$

特征对为 $\lambda_1=0,v_1=(1,1)^T$ 和 $\lambda_2=2,v_2=(1,-1)^T$。常量信号没有边差异，对应能量 0；反相信号差异最大。

## Python 验证

见 [$pythonRoot/ML/code/04_spectral_clustering.py]($pythonRoot/ML/code/04_spectral_clustering.py)。
'@ }
        '复习|习题|教材与考核' { return @'
## 综合例题

设 $A=\begin{bmatrix}1&1\\1&-1\\1&0\end{bmatrix}$，$b=(2,0,1)^T$。

1. 两列线性无关，所以 $\operatorname{rank}(A)=2$。
2. 正规方程为 $A^TA\hat x=A^Tb$，其中 $A^TA=\operatorname{diag}(3,2)$。
3. 得 $\hat x=(1,1)^T$，投影 $p=A\hat x=(2,0,1)^T=b$，本题恰有精确解。
4. $A^TA$ 正定，特征值 3、2 也是奇异值平方，所以奇异值为 $\sqrt3,\sqrt2$。

这一个例子串联了秩、可解性、最小二乘、正定性和 SVD。复习时应练习从同一矩阵切换不同视角，而不是孤立记公式。
'@ }
        default { return @'
## 进一步推导

学习本节时应依次回答：研究对象是什么、允许哪些运算、哪些量在运算下不变、结论的充分必要条件是什么。证明题先写定义，再把目标改写成线性组合、矩阵乘积或维数等式。

## 例题

例：若 $A\in\mathbb R^{m\times n}$，则 $\operatorname{rank}(A)\le\min(m,n)$。原因是列空间是 $\mathbb R^m$ 的子空间，同时最多由 $n$ 个列向量张成。取 $m\times n$ 的前 $\min(m,n)$ 个单位坐标向量即可构造达到上界的矩阵。
'@ }
    }
}

function Enrich([IO.FileInfo]$file, [string]$pythonRoot, [bool]$fixBuuaSource = $false) {
    $content = Get-Content -LiteralPath $file.FullName -Raw
    $base = ($content -split [regex]::Escape($marker), 2)[0].TrimEnd()
    if ($fixBuuaSource) {
        $base = $base -replace '\]\(\.\./\.\./(?!课程文件/)([^)]+\.pdf)\)', '](../../课程文件/$1)'
    }
    $title = (($base -split "`r?`n")[0] -replace '^#\s*','')
    $detail = (Get-Detail $title $pythonRoot).Replace('$pythonRoot', $pythonRoot)
    Set-Content -LiteralPath $file.FullName -Value "$base`n`n$marker`n`n$detail`n" -Encoding utf8NoBOM
}

$buua = Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'buua') -Recurse -File -Filter '*.md' |
    Where-Object Name -ne 'README.md'
foreach ($file in $buua) { Enrich $file '../../Python高等代数' $true }

$mit = Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'mit') -File -Filter 'p*.md'
foreach ($file in $mit) { Enrich $file '../Python高等代数' }

Write-Host "Enriched $($buua.Count) BUAA notes and $($mit.Count) MIT notes."
