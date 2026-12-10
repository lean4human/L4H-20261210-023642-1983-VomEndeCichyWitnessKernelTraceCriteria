# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equivalence of the kernel and trace criteria for entanglement witness optimality

## Original statement

    For every bipartite entanglement witness $W$ on $\mathbb{C}^m\otimes\mathbb{C}^n$, are the kernel criterion of Theorem 2 and the trace criterion of Corollary 2 equivalent?
    
    The **kernel criterion** holds when at least one of the following conditions is satisfied.
    
    - $m\le n$ and the kernel of $W+\operatorname{tr}_2(W)\otimes I_n$ contains a vector of Schmidt rank $m$.
    - $n\le m$ and the kernel of $W+I_m\otimes\operatorname{tr}_1(W)$ contains a vector of Schmidt rank $n$.
    
    Here $\operatorname{tr}_i$ traces out the $i$th factor, and $I_m$ and $I_n$ are identity operators on the first and second factors. The Schmidt rank of a vector is the rank of its coefficient matrix in product bases.
    
    The **trace criterion** holds if there is a maximally entangled unit vector $\Omega$ such that
    $$
    \langle\Omega,W\Omega\rangle=-\frac{\operatorname{tr}(W)}{\min(m,n)}.
    $$
    Writing $d=\min(m,n)$, maximal entanglement means that $\Omega=d^{-1/2}\sum_{j=1}^d u_j\otimes v_j$ for orthonormal families $(u_j)_{j=1}^d$ and $(v_j)_{j=1}^d$ in the two factors. The proof of Corollary 2 gives the implication from the trace criterion to the kernel criterion. The question asks whether the converse holds for all witnesses.

## Source or original work

    Frederik vom Ende and Simon Cichy, Simple Sufficient Criteria for Optimality of Entanglement Witnesses, arXiv:2505.15615v2 (2025). § IV, second follow-up question, p. 12. See Fig. 2 (a), p. 5, Theorem 2 (i)–(ii), p. 8, and Corollary 2, p. 9, Eq. (11).

## Definitions and assumptions

    The dimensions $m,n$ are finite and positive. A witness $W$ is block-positive, so $\langle x\otimes y,W(x\otimes y)\rangle$ is real and nonnegative for all vectors $x\in\mathbb{C}^m$ and $y\in\mathbb{C}^n$. There exists a positive semidefinite operator $\sigma$ on the bipartite space with $\operatorname{tr}(W\sigma)<0$.
