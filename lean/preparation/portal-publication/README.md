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
