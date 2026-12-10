# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bluhm et al.’s Conjecture 5.2 on the Free Simplex and Matrix Interval

## Original statement

    Does the following equality hold for every integer $k\ge1$,
    $$
    \max_{\substack{n,m\ge1,\ X\in D_{A(k)}(n)\\Y\in D_{A(k)}^\square(m)}}
    \lambda_{\max}\!\left(\sum_{i=1}^{k+1}X_i\otimes Y_i\right)
    =\gamma(k):=\frac{2k}{k-1+\sqrt{k+1}},
    $$
    with the maximum attained at $n=m=2$ by the matrix pair below? Here $\lambda_{\max}$ is the largest eigenvalue and $\otimes$ is the Kronecker product. The two levels $n$ and $m$ range independently over positive integers.
    
    For $k\ge2$, the pair specified in Conjecture 5.2 has
    $$
    X_1=\begin{pmatrix}1&0\\0&-k\end{pmatrix},\qquad
    X_2=\begin{pmatrix}-k&0\\0&1\end{pmatrix},\qquad
    X_{k+1}=\begin{pmatrix}0&1\\1&0\end{pmatrix}.
    $$
    Set $t=\sqrt{k+1}$, $a=(1+t)/(k+1+2t)$, $b=-1/(k+1+2t)$, and $c=k/(k-1+t)$. The dual tuple is given by
    $$
    Y_1=\begin{pmatrix}a&0\\0&b\end{pmatrix},\qquad
    Y_2=\begin{pmatrix}b&0\\0&a\end{pmatrix},\qquad
    Y_{k+1}=\begin{pmatrix}0&c\\c&0\end{pmatrix}.
    $$
    For all other indices $j$, set $X_j=I_2$ and $Y_j=0$.
    
    For $k=1$ the scalar base is a square. Its two-coordinate case has value $\sqrt2$, attained by
    $$
    X_1=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad
    X_2=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
    Y_i=X_i/\sqrt2\quad(i=1,2).
    $$

## Source or original work

    Andreas Bluhm, Eric Evert, Igor Klep, Victor Magron, and Ion Nechita. Inclusion constants for free spectrahedra with applications to quantum incompatibility. arXiv:2512.17706v1 (2025). DOI 10.48550/arXiv.2512.17706. §5.1, p. 31, Conjecture 5.2 and Eq. (35). The defining pencil is Eq. (31) on p. 30. Definition 2.4, Proposition 2.12, and Theorem 3.10 give the definitions and the optimization over all levels. Theorem 5.1 gives the real level-two result.

## Definitions and assumptions

    For an integer $k\ge1$, let $D_{A(k)}(n)$ consist of the $(k+1)$-tuples $X$ of real symmetric $n\times n$ matrices satisfying
    $$
    X_j\preceq I_n\ (1\le j\le k),\qquad
    -\sum_{j=1}^k X_j\preceq I_n,\qquad
    -I_n\preceq X_{k+1}\preceq I_n.
    $$
    These are the blocks of the pencil in Eq. (31). The order $\preceq$ is the positive semidefinite order, and $I_n$ is the identity matrix.
    
    Let $V_k$ consist of $(1,\ldots,1)$ and the $k$ vectors obtained by replacing one entry of $(1,\ldots,1)$ with $-k$. The dual free polytope $D_{A(k)}^\square(m)$ consists of the $(k+1)$-tuples $Y$ of real symmetric $m\times m$ matrices such that, for every $v\in V_k$ and $\varepsilon\in\{-1,1\}$,
    $$
    \sum_{j=1}^k v_jY_j+\varepsilon Y_{k+1}\preceq I_m.
    $$
