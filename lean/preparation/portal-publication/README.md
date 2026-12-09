# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mansanarez–Poly–Swan universal cumulant-coefficient nonvanishing question

## Original statement

    Let $X$ be a symmetric real random variable whose law is determined by its moments. For the recursively defined polynomials $R$ and the coefficient polynomial $a_{2m}$ of $T_{2m}$ in $R_{2m+1}$ from Lemma 3.4, must every integer $m \ge 3$ satisfy $a_{2m}(K_2(X), \ldots, K_{2m-1}(X)) \ne 0$?
    
    Equivalently, does every symmetric moment-determinate random variable satisfy condition $(\star)$ in Theorem 2.12?

## Source or original work

    Paul Mansanarez, Guillaume Poly, and Yvik Swan, “Derivatives of entropy and the MMSE conjecture,” arXiv:2311.04831v2 (15 June 2024), Remark 3.31.

## Definitions and assumptions

    $X$ is real, symmetric in law, and moment-determinate. It has moments of every order. $K_n(X)$ is the characteristic-function cumulant of order $n$. The polynomials $a_{2m}$ are those induced by the paper’s recurrence $R_{n+1}=A_n+L(R_n)+H(R_n)$, with $R_2=0$ and $R_3=-2T_2^3$.

## Source attribution

Authors: Paul Mansanarez, Guillaume Poly, Yvik Swan

Location: Remark 3.31, PDF p. 24, with condition $(\star)$ defined in Theorem 2.12, PDF p. 8.

The paper poses the assertion as an open algebraic sufficient condition. The fixed TrureTuring declaration at b253d330cf4d798996da941c53ba792e34f46e40 proves its literal negation using a symmetric three-point moment-determinate law and cancellation at $m=5$.

Previous manuscript commit: `128436e58826ec682ac94b0b8a19b04003d9e87a`

## 中文题面

设 $X$ 为一个关于原点对称、且由其各阶矩确定分布的实随机变量。令 $R$ 按论文引理 3.4 的递推定义，并令 $a_{2m}$ 为 $R_{2m+1}$ 中 $T_{2m}$ 的系数多项式。是否对每个整数 $m \ge 3$ 都有 $a_{2m}(K_2(X), \ldots, K_{2m-1}(X)) \ne 0$？

等价地，每个对称且矩确定的随机变量是否都满足定理 2.12 中的条件 $(\star)$？

## 中文假设

$X$ 是实值随机变量，分布关于原点对称，并由各阶矩确定，且存在所有阶矩。$K_n(X)$ 是论文定义的第 $n$ 阶特征函数累积量。$a_{2m}$ 由论文递推 $R_{n+1}=A_n+L(R_n)+H(R_n)$ 及初值 $R_2=0$、$R_3=-2T_2^3$ 确定。
