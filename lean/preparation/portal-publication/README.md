# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    C*-algebraic Novak Conjecture (Krishna, Conjecture 4.3)

## Original statement

    Let $A$ be a unital complex $C^*$-algebra with unit $1_A$. For integers $n,d\ge 2$, choose $x_{j,\ell}\in A$ with $x_{j,\ell}^*=x_{j,\ell}$ for every $1\le j\le n$ and $1\le\ell\le d$. Define $M\in M_n(A)$ by
    
    $$
    M_{jk}=\left(\prod_{\ell=1}^{d}
      \frac{1_A+\cos(x_{j,\ell}-x_{k,\ell})}{2}\right)-\frac{1}{n}1_A,
    \qquad 1\le j,k\le n.
    $$
    
    Is $M$ positive for every such choice? In the paper's convention, this means
    
    $$
    M_{kj}=M_{jk}^* \quad (1\le j,k\le n),\qquad
    0\le \sum_{j=1}^{n}\sum_{k=1}^{n} M_{jk}v_k v_j^*
    \quad\text{for every }v\in A^n.
    $$

## Source or original work

    K. Mahesh Krishna, arXiv:2108.06662v1, §4, p. 10, Conjecture 4.3. Cosine is defined in Definition 4.1 on p. 9. The left-linear inner product and matrix positivity are specified on pp. 3 and 4, respectively.

## Definitions and assumptions

    The product is taken in increasing order of $\ell$. The quadratic form uses the left-linear inner product $\langle u,v\rangle=\sum_j u_jv_j^*$, and the inequality is in the canonical order of $A$. The cosine uses the norm-convergent exponential series.
    
    $$
    \cos X=\frac{\exp(iX)+\exp(-iX)}{2},
    \qquad
    \exp Y=\sum_{m=0}^{\infty}\frac{Y^m}{m!}.
    $$
    
    The Lean target represents the canonical order by a compatible star order and quantifies over carriers in $\mathrm{Type}\,0$.
