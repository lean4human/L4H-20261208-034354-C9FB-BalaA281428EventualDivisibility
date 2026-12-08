# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Peter Bala’s A281428 conjecture on eventual divisibility by moduli coprime to six

## Original statement

    Let $C(x)\in\mathbb Q[[x]]$ be the normalized formal solution of $C(x)=\cosh\!\left(\int_0^x C(t)^4\,dt\right)$ with $C(0)=1$. For $n=0,1,2,\ldots$, put $a(n)=(2n)![x^{2n}]C(x)\in\mathbb Z$. Bala’s first conjecture asserts that for every positive integer $N$ with $\gcd(N,6)=1$ there is an index $n_0\ge 0$ such that $a(n)\equiv 0\pmod N$ for every $n\ge n_0$. Su’s Theorem 4.1 gives an affirmative answer.

## Source or original work

    A281428, COMMENTS, Peter Bala, 3 March 2026, Conjectures item 1. Paul D. Hanna contributed the sequence entry in 2017. Lien-Hung Su proved the full assertion in Theorem 4.1 (2026).

## Definitions and assumptions

    The formal primitive has constant coefficient zero, and $\cosh F=(\exp F+\exp(-F))/2$. The factorial converts the ordinary coefficient $[x^{2n}]C(x)$ to the integer term of the exponential generating function. The normalized equation determines the series degree by degree. With $S=\sinh\!\left(\int_0^x C(t)^4\,dt\right)$, the equations $C'=SC^4$ and $S'=C^5$ give integer factorial-normalized coefficients by the product rule and induction from $C(0)=1$ and $S(0)=0$. The modulus range includes $1$, prime powers, and composite integers coprime to $6$.
