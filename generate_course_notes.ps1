[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$mitRoot = Join-Path $root 'mit'
$schoolRoot = Join-Path $root '课程文件'

function Get-TopicNotes([string]$title) {
    switch -Regex ($title) {
        '消元|Elimination|LU|阶梯' { return @('用初等行变换逐列确定主元，并消去主元下方元素。','消元不改变方程组的解集；换行用于避开零主元。','LU 分解把消元记录为 A=LU，适合重复求解不同右端项。'), @('$A=LU$','$Ax=b\Rightarrow LUx=b$') }
        '方程组|Ax = 0|Ax = b|Cramer|克拉默|逆矩阵' { return @('把方程组同时看作行图像和列向量线性组合。','有解当且仅当 b 属于 A 的列空间。','齐次解由自由变量对应的特殊解线性组合得到。'), @('$Ax=b$','$\operatorname{rank}(A)=\operatorname{rank}(A\mid b)$') }
        '排列' { return @('排列的逆序数决定奇偶性。','一次对换改变排列奇偶性。','行列式每一项的符号由列标排列的奇偶性确定。'), @('$\tau(j_1\cdots j_n)=\#\{(p,q):p<q,\ j_p>j_q\}$','$\operatorname{sgn}(\sigma)=(-1)^{\tau(\sigma)}$') }
        '行列式|determinant|cofactor|volume' { return @('行列式刻画方阵的可逆性和线性变换的有向体积缩放。','交换两行变号，一行乘 k 则行列式乘 k，倍加另一行不变。','可用消元化三角形，也可按代数余子式展开。'), @('$\det(AB)=\det(A)\det(B)$','$\det(A)=\sum_j a_{ij}C_{ij}$') }
        '列空间|Column space|nullspace|基础解系' { return @('列空间 C(A) 是所有 Ax 的集合，零空间 N(A) 是 Ax=0 的解集。','主元列给出列空间的一组基；自由变量给出零空间的一组基。','秩等于主元个数，零度等于自由变量个数。'), @('$\dim C(A)=r$','$\dim N(A)=n-r$') }
        '相关|independence|basis|dimension|秩|rank' { return @('线性无关表示零向量只有平凡线性组合。','基同时满足线性无关与张成空间。','矩阵的行秩、列秩与非零主元数相等。'), @('$c_1v_1+\cdots+c_kv_k=0\Rightarrow c_i=0$','$\operatorname{rank}(A)+\operatorname{nullity}(A)=n$') }
        '四个基本|four fundamental' { return @('四个基本子空间为 C(A)、N(A)、C(A^T)、N(A^T)。','C(A) 与 N(A^T) 正交，C(A^T) 与 N(A) 正交。','维数由秩 r 和矩阵尺寸 m×n 决定。'), @('$C(A)^\perp=N(A^T)$','$C(A^T)^\perp=N(A)$') }
        '图|graph|network|incidence' { return @('关联矩阵把节点和边之间的关系编码为线性方程。','零空间描述环流，左零空间描述连通分量约束。','图的结构问题可转化为秩与零空间问题。'), @('$A^Tx=0$','$\dim N(A^T)=m-r$') }
        '正交|orthogonal|Gram|投影|projection|least squares|内积|欧氏' { return @('正交使长度、夹角和分量彼此解耦。','投影误差与目标子空间正交。','最小二乘通过正规方程求使残差长度最小的近似解。'), @('$p=A(A^TA)^{-1}A^Tb$','$A^TA\hat{x}=A^Tb$') }
        '特征|eigen|diagonal|相似|Jordan|Markov|exp\(At\)' { return @('特征向量在变换后方向不变，只缩放 λ 倍。','有 n 个线性无关特征向量时 A 可对角化。','对角化把矩阵幂和矩阵指数化为标量运算。'), @('$Av=\lambda v$','$A=S\Lambda S^{-1}$') }
        '对称|symmetric|正定|positive definite|二次型' { return @('实对称矩阵具有实特征值，并可被正交对角化。','二次型写成 x^TAx；合同变换对应变量替换。','正定性可由特征值或顺序主子式判断。'), @('$A=Q\Lambda Q^T$','$x^TAx>0\quad(x\ne0)$') }
        '复|complex|Fourier|FFT' { return @('复向量内积使用共轭转置，保证自身内积为非负实数。','酉矩阵保持复内积与长度。','傅里叶矩阵把循环结构转换到频率坐标并可快速计算。'), @('$x^*y=\overline{x}^{,T}y$','$F^*F=I$') }
        'SVD|奇异值|image compression|图像压缩' { return @('SVD 对任意矩阵都成立，左右奇异向量分别来自 AA^T 与 A^TA。','非零奇异值的个数等于矩阵的秩。','截断 SVD 给出固定秩下的最佳近似。'), @('$A=U\Sigma V^T$','$A_k=U_k\Sigma_kV_k^T$') }
        '线性变换|Linear transformation|映射|同构|基变换|Change of basis' { return @('线性变换保持加法与数量乘法。','选定基后，线性变换由基向量的像所组成的矩阵表示。','改变基只改变矩阵表示，不改变线性变换本身。'), @('$T(cu+dv)=cT(u)+dT(v)$','$[T]_{B\leftarrow C}=P_B^{-1}[T]P_C$') }
        '矩阵|matrix|分块' { return @('矩阵乘法表示线性变换的复合，乘法通常不可交换。','分块运算必须满足块尺寸相容。','初等矩阵左乘对应行变换，右乘对应列变换。'), @('$(AB)_{ij}=\sum_k a_{ik}b_{kj}$','$EA$ 表示对 $A$ 作相应行变换') }
        '子空间|直和|空间的和|orthogonal complement' { return @('非空子集对线性组合封闭时构成子空间。','子空间和由各子空间向量之和组成；交仍是子空间。','直和要求分解唯一，等价于相关交空间仅含零向量。'), @('$\dim(U+W)=\dim U+\dim W-\dim(U\cap W)$','$V=U\oplus W$') }
        '线性空间|向量空间|坐标' { return @('线性空间抽象出向量加法与数量乘法的共同规则。','选定一组基后，每个向量有唯一坐标。','有限维空间的结构由维数刻画。'), @('$v=x_1e_1+\cdots+x_ne_n$','$[v]_E=P_{E\leftarrow F}[v]_F$') }
        'Laplace|拉普拉斯' { return @('Laplace 定理把按一行展开推广为按若干行选取子式展开。','子式与其代数余子式的符号由所选行列指标和决定。','行列式乘法规则可由 Laplace 展开推出。'), @('$\det A=\sum_M M\,C_M$','$\det(AB)=\det A\det B$') }
        '复习|review|习题' { return @('先由矩阵尺寸和主元位置判断可使用的结论。','计算题写清行变换、自由变量和最终验证。','证明题优先从子空间、线性无关、秩或正交的定义出发。'), @('$Ax=b$','$A=S\Lambda S^{-1}$') }
        default { return @('明确本课对象、运算和需要证明的性质。','把抽象定义与矩阵计算、几何解释相互对应。','计算后用定义或维数关系检查结果。'), @('$Ax=b$','$\operatorname{rank}(A)\leq\min(m,n)$') }
    }
}

function Write-Note([string]$path, [string]$title, [string]$source, [string]$relation) {
    $parts = Get-TopicNotes $title
    $points = ($parts[0] | ForEach-Object { "- $_" }) -join "`n"
    $formulae = ($parts[1] | ForEach-Object { "$$`n$_`n$$" }) -join "`n`n"
    $body = @"
# $title

> 来源：[$([IO.Path]::GetFileName($source))]($source)

## 核心内容

$points

## 关键公式

$formulae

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

$relation

## 自测

- 能否不用课件复述本课的定义和主要结论？
- 能否给出一个满足条件的例子和一个反例？
- 能否说明公式背后的几何意义？
"@
    $dir = Split-Path -Parent $path
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    Set-Content -LiteralPath $path -Value $body -Encoding utf8NoBOM
}

$mitTitles = @(
@('02','矩阵消元','Elimination with matrices'),@('03','矩阵乘法与逆矩阵','Multiplication and inverse matrices'),
@('04','LU 分解','Factorization into A = LU'),@('05','转置、置换与 R^n 空间','Transposes, permutations, spaces R^n'),
@('06','列空间与零空间','Column space and nullspace'),@('07','求解 Ax = 0：主元变量与特殊解','Solving Ax = 0'),
@('08','求解 Ax = b：行最简形','Solving Ax = b'),@('09','线性无关、基与维数','Independence, basis, and dimension'),
@('10','四个基本子空间','The four fundamental subspaces'),@('11','矩阵空间、秩一矩阵与小世界图','Matrix spaces; rank 1; small world graphs'),
@('12','图、网络与关联矩阵','Graphs, networks, incidence matrices'),@('13','第一次测验复习','Quiz 1 review'),
@('14','正交向量与正交子空间','Orthogonal vectors and subspaces'),@('15','子空间上的投影','Projections onto subspaces'),
@('16','投影矩阵与最小二乘','Projection matrices and least squares'),@('17','正交矩阵与 Gram-Schmidt','Orthogonal matrices and Gram-Schmidt'),
@('18','行列式的性质','Properties of determinants'),@('19','行列式公式与代数余子式','Determinant formulas and cofactors'),
@('20','克拉默法则、逆矩阵与体积','Cramer rule, inverse matrix, and volume'),@('21','特征值与特征向量','Eigenvalues and eigenvectors'),
@('22','对角化与矩阵幂','Diagonalization and powers of A'),@('23','微分方程与 exp(At)','Differential equations and exp(At)'),
@('24','Markov 矩阵与 Fourier 级数','Markov matrices; Fourier series'),@('24b','第二次测验复习','Quiz 2 review'),
@('25','对称矩阵与正定性','Symmetric matrices and positive definiteness'),@('26','复矩阵与快速 Fourier 变换','Complex matrices; fast Fourier transform'),
@('27','正定矩阵与极小值','Positive definite matrices and minima'),@('28','相似矩阵与 Jordan 标准形','Similar matrices and Jordan form'),
@('29','奇异值分解','Singular value decomposition'),@('30','线性变换及其矩阵','Linear transformations and their matrices'),
@('31','基变换与图像压缩','Change of basis; image compression'),@('32','第三次测验复习','Quiz 3 review'),
@('33','左逆、右逆与伪逆','Left and right inverses; pseudoinverse'),@('34','课程总复习','Final course review')
)

foreach ($item in $mitTitles) {
    $number, $cn, $en = $item
    $title = "MIT 18.06 第 $number 讲：$cn"
    $file = Join-Path $mitRoot ("p{0} {1}.md" -f $number, $cn)
    $source = "MIT18.06/course/video_galleries/video-lectures/index.html"
    Write-Note $file $title $source "MIT 原课标题：$en。与学校课件中同名概念互相参照。"
}

$mitIndex = @('# MIT 18.06 线性代数笔记','','- [第 1 讲：方程组的几何解释](./p1 方程组的几何解释.md)')
foreach ($item in $mitTitles) {
    $number, $cn, $en = $item
    $mitIndex += "- [第 $number 讲：$cn](./p$number $cn.md)"
}
Set-Content -LiteralPath (Join-Path $mitRoot '笔记目录.md') -Value ($mitIndex -join "`n") -Encoding utf8NoBOM

$school = @(
@('1','第1章','教材与考核说明'),
@('2-1','第2章 行列式','引言与二、三阶行列式'),@('2-2','第2章 行列式','排列与逆序数'),@('2-3','第2章 行列式','n 阶行列式的定义'),@('2-4','第2章 行列式','n 阶行列式的性质'),@('2-5','第2章 行列式','行列式的计算与初等变换'),@('2-6','第2章 行列式','按一行或一列展开'),@('2-7','第2章 行列式','克拉默法则'),@('2-8','第2章 行列式','Laplace 定理与行列式乘法'),@('2-9','第2章 行列式','n 阶行列式计算方法'),@('2习题课','第2章 行列式','行列式习题课'),
@('3-1','第3章 线性方程组','消元法'),@('3-2','第3章 线性方程组','n 维向量空间'),@('3-3','第3章 线性方程组','向量组的线性相关性'),@('3-4','第3章 线性方程组','矩阵的秩'),@('3-5','第3章 线性方程组','线性方程组有解判别'),@('3-6','第3章 线性方程组','齐次方程组的基础解系'),
@('4-1','第4章 矩阵','矩阵的概念与应用'),@('4-2','第4章 矩阵','矩阵的运算'),@('4-3','第4章 矩阵','矩阵乘积的行列式与秩'),@('4-4','第4章 矩阵','可逆矩阵'),@('4-5','第4章 矩阵','分块矩阵'),@('4-6','第4章 矩阵','初等矩阵'),@('4-7','第4章 矩阵','分块初等矩阵'),
@('5-1','第5章 二次型','二次型与矩阵表示'),@('5-2','第5章 二次型','二次型的标准形'),@('5-3','第5章 二次型','合同、秩与惯性定理'),@('5-4','第5章 二次型','正定二次型'),
@('6-1','第6章 线性空间','集合与映射'),@('6-2','第6章 线性空间','线性空间的定义'),@('6-3','第6章 线性空间','维数、基与坐标'),@('6-4','第6章 线性空间','基变换与坐标变换'),@('6-5','第6章 线性空间','线性子空间'),@('6-6','第6章 线性空间','子空间的交与和'),@('6-7','第6章 线性空间','子空间的直和'),@('6-8','第6章 线性空间','线性空间的同构'),
@('7-1','第7章 线性变换','线性变换的定义与例子'),@('7-2','第7章 线性变换','线性变换的运算'),@('7-3','第7章 线性变换','线性变换的矩阵'),@('7-4','第7章 线性变换','特征值与特征向量'),@('7-5','第7章 线性变换','可对角化条件'),@('7-6','第7章 线性变换','线性变换的值域与核'),
@('9-1','第9章 欧氏空间','内积与欧氏空间'),@('9-2','第9章 欧氏空间','正交基与 Gram-Schmidt'),@('9-3','第9章 欧氏空间','欧氏空间的同构'),@('9-4','第9章 欧氏空间','正交变换'),@('9-5','第9章 欧氏空间','正交补与正交直和'),@('9-6','第9章 欧氏空间','实对称矩阵的正交对角化')
)

foreach ($item in $school) {
    $id, $chapter, $topic = $item
    $sourcePdf = "../../$id.pdf"
    $path = Join-Path $schoolRoot ("笔记\{0}\{1} {2}.md" -f $chapter, $id, $topic)
    Write-Note $path "$id $topic" $sourcePdf "学校课件主题：$chapter。可在 `mit` 目录查找相同关键词的 MIT 18.06 笔记补充几何解释和计算方法。"
}

$indexLines = @('# 学校高等代数课件笔记','','共 48 份笔记，按原 PDF 的章节编号组织。','')
foreach ($item in $school) {
    $id, $chapter, $topic = $item
    $indexLines += "- [$id $topic](./$chapter/$id $topic.md)"
}
Set-Content -LiteralPath (Join-Path $schoolRoot '笔记\README.md') -Value ($indexLines -join "`n") -Encoding utf8NoBOM

Write-Host "Generated $($mitTitles.Count) MIT notes and $($school.Count) school-course notes."
