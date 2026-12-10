# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gibbs–Miceli’s amended recurrence for generalized Rascal numbers

## Original statement

    For integers $n,k,j$ with $0\le k\le n$ and $j\ge 0$, let $R^{(j)}_{n,k}$ count binary words of length $n$ with exactly $k$ ones and at most $j$ ascents. An ascent is an adjacent $01$. Use the binomial expression from Theorem 19,
    
    $$
    R^{(j)}_{n,k}=\sum_{r=0}^{j}\binom{k}{r}\binom{n-k}{r}.
    $$
    
    and set $R^{(j)}_{n,k}=0$ off this domain. Binomial coefficients with lower index larger than the nonnegative upper index are zero.
    
    Conjecture 25 asks for a natural-valued correction $E$ in a quotient with denominator $R^{(j)}_{n-2,k-1}$. The printed range includes $k=0$ and $k=n$, where the denominator vanishes. The amended conjecture asks for a single function $E\colon\mathbb{Z}^3\to\mathbb{N}$, where $\mathbb{N}$ includes zero, satisfying all of the following.
    
    For $n\ge 2$, $0\le k\le n$, and $j\ge 0$, the product identity holds.
    
    $$
    R^{(j)}_{n,k}R^{(j)}_{n-2,k-1}
    =R^{(j)}_{n-1,k}R^{(j)}_{n-1,k-1}+E(n,k,j).
    $$
    
    For $n\ge 2$ and $j\ge 0$, both endpoint denominators $R^{(j)}_{n-2,-1}$ and $R^{(j)}_{n-2,n-1}$ vanish, and $E(n,0,j)=E(n,n,j)=0$.
    
    For $1\le k<n$ and $j\ge 0$, the denominator is positive and the quotient holds over $\mathbb{Q}$.
    
    $$
    R^{(j)}_{n,k}
    =\frac{R^{(j)}_{n-1,k}R^{(j)}_{n-1,k-1}+E(n,k,j)}
           {R^{(j)}_{n-2,k-1}}.
    $$
    
    On that same interior domain, the correction is given by the following formula with the factor $k(n-k)$ cleared.
    
    $$
    k(n-k)E(n,k,j)
    =\sum_{0\le r<s\le j}(s-r)^2
      \binom{k}{r}\binom{k}{s}\binom{n-k}{r}\binom{n-k}{s}.
    $$
    
    For $1\le k<n$ and $j\ge 1$, one has $E(n,k,j)>0$. At cutoff $j=0$, one has $E(n,k,0)=0$ for all integers $n,k$.

## Source or original work

    Amelia Gibbs and Brian K. Miceli, Two Combinatorial Interpretations of Rascal Numbers, Journal of Integer Sequences 27 (2024), Article 24.8.2. §5, Conjecture 25 and the closing paragraph, printed p. 20 (PDF p. 20).

## Definitions and assumptions

    The indices $n,k,j$ are integers. The product identity is on $n\ge2$, $0\le k\le n$, $j\ge0$. The quotient and closed form use $1\le k<n$, $j\ge0$. The correction is positive there for $j\ge1$.
