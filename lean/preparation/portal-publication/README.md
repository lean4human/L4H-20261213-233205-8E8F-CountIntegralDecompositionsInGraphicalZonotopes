# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counting integral decompositions in graphical zonotopes

## Original statement

    For a graph $G$, positive integer $k$, and lattice point $x$ as specified below, compute the number of decompositions $x=x_1+\cdots+x_k$ with every $x_i\in Z_G\cap\mathbb Z^V$. Let $C_{\mathrm{ord}}(G,k,x)$ count ordered $k$-tuples and $C_{\mathrm{multi}}(G,k,x)$ count size-$k$ multisets with that sum. Repetition of a lattice point is permitted in both counts.
    
    Over the natural numbers, set $Q_G(z)=\prod_{\{u,v\}\in E}(z_u+z_v)$, let $A=\operatorname{supp}(Q_G)$ be its set of exponent vectors with nonzero coefficient, and set $P_A(z)=\sum_{a\in A}z^a$. Here $z^a=\prod_{v\in V} z_v^{a_v}$ and $t$ is a separate variable. Verify the two coefficient formulas below, where the brackets extract the coefficient of the indicated monomial.
    
    $$
    C_{\mathrm{ord}}(G,k,x)=[z^x]P_A(z)^k,
    \qquad
    C_{\mathrm{multi}}(G,k,x)=[t^k z^x]\prod_{a\in A}\left(\sum_{j=0}^k t^j z^{ja}\right).
    $$

## Source or original work

    Xinru Jiang and Yangbiao Zhou, The h-star polynomial of graphical zonotope, arXiv preprint, version 1, 2026. Section 4, Problem 2, The enumeration of integral decomposition, printed pages 21–22.

## Definitions and assumptions

    Let $G=(V,E)$ be a finite simple graph. Its graphical zonotope $Z_G\subseteq\mathbb R^V$ is the Minkowski sum $\sum_{\{u,v\}\in E}[e_u,e_v]$, where $e_v$ is the standard unit vector at $v$. The empty sum is the singleton containing the zero vector. Let $k\ge 1$ be an integer and $x\in k Z_G\cap\mathbb Z^V$, with $k Z_G=\{ky:y\in Z_G\}$. The coordinates of $x$ are nonnegative because every endpoint segment has nonnegative coordinates.
