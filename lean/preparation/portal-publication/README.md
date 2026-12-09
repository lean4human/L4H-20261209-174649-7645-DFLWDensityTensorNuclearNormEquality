# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Derksen–Friedland–Lim–Wang conjecture on equality in the density tensor nuclear norm bound

## Original statement

    Let $d,n_1,\ldots,n_d$ be positive integers, write $\mathbf n=(n_1,\ldots,n_d)$, and put $H_{\mathbf n}=\bigotimes_{j=1}^d\mathbb C^{n_j}$. Let $A$ be a positive semidefinite matrix of trace $1$ on $H_{\mathbf n}$ and let $\mathcal A$ be its associated $2d$-mode density tensor. Write $\|\cdot\|_1$ for the complex tensor nuclear norm and set
    $$
    \alpha(\mathbf n,\mathbb C)=\max_{\substack{t\in H_{\mathbf n}\\\|t\|_2=1}}\|t\|_1.
    $$
    
    Is it true that, for every such choice of $d$, $\mathbf n$ and $A$, equality $\|\mathcal A\|_1=\alpha(\mathbf n,\mathbb C)^2$ implies that there is a tensor $t\in H_{\mathbf n}$ with
    $$
    \|t\|_2=1,\qquad \|t\|_1=\alpha(\mathbf n,\mathbb C),\qquad A=tt^*?
    $$

## Source or original work

    Harm Derksen, Shmuel Friedland, Lek-Heng Lim and Li Wang, Theoretical and computational aspects of entanglement, arXiv:1705.07160v1, 19 May 2017. DOI 10.48550/arXiv.1705.07160. §6, printed and PDF p. 13, the unnumbered conjecture immediately after the proof of Lemma 6.2, beginning “We conjecture that equality in (6.4) implies”. The bound (6.4) is on p. 12.

## Definitions and assumptions

    The matrix row and column indices are both multi-indices in $\prod_{j=1}^d\{1,\ldots,n_j\}$. In $\mathcal A$ each of these indices contributes $d$ separate modes, so
    $$
    \mathcal A_{i_1,\ldots,i_d,j_1,\ldots,j_d}=A_{(i_1,\ldots,i_d),(j_1,\ldots,j_d)}.
    $$
    For a coefficient tensor $X$ of shape $(m_1,\ldots,m_k)$, the complex tensor nuclear norm is
    $$
    \|X\|_1=\min\left\{\sum_{a=1}^r\prod_{j=1}^k\|x_{a,j}\|_2\;\middle|\;
    X=\sum_{a=1}^r\bigotimes_{j=1}^k x_{a,j},\quad x_{a,j}\in\mathbb C^{m_j},\quad r\ge 1\right\}.
    $$
    Here $\|\cdot\|_2$ is the Euclidean norm of the coefficients in the standard product basis, and $t^*$ is the conjugate transpose of the coefficient vector $t$.
