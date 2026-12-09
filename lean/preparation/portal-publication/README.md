# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Liu–DeBrota Conjecture 2 on minimal orthogonality of POVMs with fewer effects than the dimension

## Original statement

    Liu and DeBrota conjecture that for every pair of positive integers $n<d$ and every POVM $F$ with exactly $n$ nonzero effects on $\mathbb{C}^d$, the constructed POVM $E^{(n,d)}$ satisfies
    $$
    O(E^{(n,d)})\le O(F).
    $$

## Source or original work

    Yizhou Liu and John B. DeBrota, Relating measurement disturbance, information and orthogonality, arXiv:2105.02074v2 (18 November 2021). Physical Review A 104, 052216 (2021), DOI 10.1103/PhysRevA.104.052216. Appendix C.1, “Fewer effects”, Conjecture 2, PDF and printed p. 8, with the construction in (C1)–(C2). Section IV, p. 4, equations (19)–(20), defines the objective.

## Definitions and assumptions

    Let $n,d$ be positive integers with $n<d$. An $n$-effect positive operator-valued measure (POVM) on $\mathbb{C}^d$ is an indexed family $F=(F_i)_{i=1}^n$ of nonzero positive semidefinite complex $d\times d$ matrices with $\sum_{i=1}^n F_i=I_d$. Write $S(F)$ for the Gram matrix of the positive semidefinite square roots of the effects, and define the orthogonality measure
    $$
    S(F)_{ij}=\operatorname{tr}(\sqrt{F_i}\sqrt{F_j}),\qquad
    O(F)=\|S(F)-I_n\|_F^2=\sum_{i,j=1}^n |S(F)_{ij}-\delta_{ij}|^2.
    $$
    
    Write $d=an+b$, where $a=\lfloor d/n\rfloor$ and $0\le b<n$. Fix an orthonormal basis of $\mathbb{C}^d$, and let $E^{(n,d)}$ consist of the coordinate projectors onto consecutive disjoint blocks in that basis. The first $n-1$ blocks have size $a$, and the last block has size $a+b$. This is the construction specified by the Gram matrix $\operatorname{diag}(a,\ldots,a,a+b)$ in equation (C2).
