# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Plouffe’s generating function for face-centered cubic shell orbits

## Original statement

    For each $n\geq 0$, let $A(n)$ be the number of orbits of the full point group on the vertices at contact-graph distance $n$ from the origin of the face-centered cubic lattice. Prove Plouffe’s identity of formal power series
    
    $$
    \sum_{n=0}^{\infty} A(n)X^n=\frac{1-X^5}{(1-X)(1-X^2)^2(1-X^3)}.
    $$

## Source or original work

    OEIS A008368, sequence description, OFFSET and FORMULA. The FORMULA entry credits Simon Plouffe. N. J. A. Sloane and J. H. Conway are credited as authors of the sequence entry.

## Definitions and assumptions

    Use the realization $L=\{(x_1,x_2,x_3)\in\mathbb{Z}^3:x_1+x_2+x_3\equiv 0\pmod{2}\}$. The contacts are the displacements $\pm e_i\pm e_j$ with $1\leq i<j\leq 3$, where the $e_i$ are coordinate unit vectors and the signs are independent. Distance is the minimum number of contact edges in a walk from the origin. The full point group consists of the 48 signed coordinate permutations, including reflections. Its action has the form $x\mapsto (\varepsilon_i x_{\pi(i)})_{i=1}^3$ with $\pi\in S_3$ and $\varepsilon_i\in\{-1,1\}$. The radius-zero shell contains the origin, so $A(0)=1$. The identity is in $\mathbb{Z}[[X]]$. The denominator is invertible because its coefficient of $X^0$ is $1$.

## Source attribution

Authors: Simon Plouffe

Location: OEIS A008368, FORMULA, with the sequence description and OFFSET specifying the counts and indexing

The FORMULA entry attributes the generating function conjecture to Simon Plouffe. The A008368 entry lists N. J. A. Sloane and J. H. Conway as its authors and links their 1997 paper on coordination sequences.

Previous manuscript commit: `caac1f3b2231e2469a4a71da172bab8faa3fbbfe`

## 中文题面

对每个 $n\geq 0$，令 $A(n)$ 为面心立方晶格中与原点的接触图距离恰为 $n$ 的顶点在完整点群作用下的轨道数。证明 Plouffe 的形式幂级数恒等式

$$
\sum_{n=0}^{\infty} A(n)X^n=\frac{1-X^5}{(1-X)(1-X^2)^2(1-X^3)}.
$$
