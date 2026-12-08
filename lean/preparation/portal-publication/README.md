# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ahiable, Kothakonda and Winter’s Eq. (31) for absolute separability

## Original statement

    Let $2\le m\le n$ and let $\rho$ be a bipartite density matrix with eigenvalues $\lambda_1\ge\cdots\ge\lambda_{mn}\ge0$. Does the linear spectral inequality
    
    $$2\lambda_{mn}+\sum_{k=1}^{m-1}\lambda_{mn-k}\ \ge\ \sum_{k=1}^{m-1}\lambda_k.$$
    
    imply that for every global unitary $U\in\mathrm U(mn)$, the state $U\rho U^\dagger$ is separable?

## Source or original work

    Jennifer Ahiable, Naga Bhavya Teja Kothakonda and Andreas Winter, The geometry of absolute separability and other convex matrix properties from spectrum. arXiv:2608.03390v2, §7, p. 39, the paragraph asking for sufficiency of Eq. (31). The inequality is in Theorem 6.2, p. 23. The earlier arXiv:2608.03390v1, §7, p. 40, asks for the equivalent containment of the inscribed polytope in the absolutely separable spectra.

## Definitions and assumptions

    The local Hilbert spaces are $\mathbb C^m$ and $\mathbb C^n$. A density matrix is positive semidefinite with trace one. A separable density matrix is a convex combination of product density matrices, equivalently a trace-one finite sum of Kronecker products of positive semidefinite local matrices. The unitary acts on $\mathbb C^m\otimes\mathbb C^n$ as a whole. Eigenvalues are counted with multiplicity and ordered nonincreasingly.
