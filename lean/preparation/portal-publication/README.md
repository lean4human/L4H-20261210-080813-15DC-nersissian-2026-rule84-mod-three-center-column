# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the center column of Rule 84 modulo three repeat (1, 2, 2) from time one?

## Original statement

    Let $A(t,x)$ be the orbit of the canonical polynomial lift of Wolfram’s Rule 84 modulo $3$ from a single seed at the origin. Is its center column $A(t,0)$ equal to $1$ at time zero, followed by the repeating block $(1,2,2)$? Specifically, does $A(0,0)=1$ hold, with the following equalities for every $s\in\mathbb{N}$?
    $$
    A(3s+1,0)=1,\qquad A(3s+2,0)=2,\qquad A(3s+3,0)=2
    $$

## Source or original work

    Tigran Nersissian, Diagonal Bases and Diagonal Periods of Elementary Cellular Automata, arXiv:2609.25078v1 (18 September 2026), DOI 10.48550/arXiv.2609.25078. Remark 6, “The outstanding Rule 84 case,” p. 12, and §19, first paragraph, p. 42. Definition 1, p. 4, specifies the canonical lift.

## Definitions and assumptions

    Time is $t\in\mathbb{N}=\{0,1,2,\ldots\}$, sites are $x\in\mathbb{Z}$, and cell values lie in $\mathbb{Z}/3\mathbb{Z}$. The initial row is $A(0,0)=1$ and $A(0,x)=0$ for $x\ne 0$. At each step all sites update synchronously by
    $$
    A(t+1,x)=(a+b+ab)(1+c),\qquad
    a=A(t,x-1),\quad b=A(t,x),\quad c=A(t,x+1).
    $$
    All arithmetic in the local rule is modulo $3$.
