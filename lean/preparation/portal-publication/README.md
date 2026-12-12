# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gupta's Conjecture on the Sub-Top Pure Coefficient of the Miura-ori Remainder

## Original statement

    For every integer $d\ge 5$ and all integers $1\le a\le b$ with $a+b=d$, let $R_{a,b}(m,n)$ be the unique bivariate polynomial over $\mathbb{Q}$ that agrees with the residual count defined below for all integers $m,n\ge 2d-1$. Gupta's conjecture is that
    $$
    [m^{d-3}n^0]R_{a,b}(m,n)=
    \begin{cases}
    \dfrac{8(1+\delta_{ab})}{(d-3)!}, & |a-b|\le 1,\\
    0, & |a-b|>1,
    \end{cases}
    $$
    where $\delta_{ab}=1$ if $a=b$ and $\delta_{ab}=0$ otherwise. Interchanging the grid axes gives the same coefficient for $n^{d-3}$.

## Source or original work

    Chakshu Gupta, One construction for the Miura-ori flip-graph degree sequence, arXiv:2607.05567v3, 26 August 2026. DOI 10.48550/arXiv.2607.05567. Section Eleven, subsection Two, Conjecture Eleven dot Two, page twenty-six.

## Definitions and assumptions

    The cells of the $m\times n$ grid are indexed by $(i,j)$ with $1\le i\le m$ and $1\le j\le n$. Two cells are adjacent when they differ by one in exactly one coordinate and agree in the other. A height function $h$ assigns an integer to each cell, satisfies $h(1,1)=0$, and has $|h(u)-h(v)|=1$ at every adjacent pair. A cell is a strict local minimum when every adjacent cell has height one greater, and a strict local maximum when every adjacent cell has height one less.
    
    The residual count counts each such height function with exactly $a$ strict local minima and exactly $b$ strict local maxima for which no single side contains all the strict local minima. The sides are the first and last rows and the first and last columns. A corner belongs to both incident sides.

## Source attribution

Authors: Chakshu Gupta

Location: Section Eleven, subsection Two, Conjecture Eleven dot Two, page twenty-six.

Chakshu Gupta posed the per-split coefficient law, proved the single-side decomposition and per-split polynomiality, and reported finite transfer-matrix checks.

Previous manuscript commit: `3c142b0c3ad09daad9ca33907bb5ba7b420426a0`

## 中文题面

对每个整数 $d\ge 5$ 和每组满足 $1\le a\le b$、$a+b=d$ 的整数 $a,b$，令 $R_{a,b}(m,n)$ 为唯一的有理系数二元多项式，其在所有整数 $m,n\ge 2d-1$ 上的取值都等于下述余项计数。Gupta 猜想
$$
[m^{d-3}n^0]R_{a,b}(m,n)=
\begin{cases}
\dfrac{8(1+\delta_{ab})}{(d-3)!}, & |a-b|\le 1,\\
0, & |a-b|>1,
\end{cases}
$$
其中 $a=b$ 时 $\delta_{ab}=1$，其余情形 $\delta_{ab}=0$。交换网格的两条坐标轴可得 $n^{d-3}$ 的系数也取同一值。
