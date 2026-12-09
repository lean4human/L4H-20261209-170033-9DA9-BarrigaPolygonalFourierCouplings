# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barriga et al.’s polygonal coupling question for the discrete Fourier transform

## Original statement

    For every positive integer $N$, can a single all-to-all circulant evolution with diagonal input and output phase shifters realize the $N$-dimensional discrete Fourier transform?
    
    Specifically, for each $N$, ask whether there exist a coupling profile $c\colon\mathbb{Z}/N\mathbb{Z}\to\mathbb{R}$ and two complex diagonal matrices $\Phi^{\mathrm{out}},\Phi^{\mathrm{in}}$ of size $N$, each with diagonal entries of modulus one, such that the real matrix $C_{jk}=c(k-j)$ satisfies
    $$
    c(0)=0,\qquad c(-r)=c(r)\ \text{for all }r,\qquad C_{jk}\ne 0\ \text{for }j\ne k,
    $$
    and
    $$
    \Phi^{\mathrm{out}}\exp(-\mathrm{i}C)\Phi^{\mathrm{in}}=F_N,
    \qquad (F_N)_{jk}=\frac{\exp(-2\pi\mathrm{i}jk/N)}{\sqrt{N}}.
    $$

## Source or original work

    Barriga et al., N-dimensional discrete Fourier transform via bosonic Hamiltonian, arXiv:2609.05644v1. §II.B, p. 6, the sentence beginning “Whether the polygonal model can always yield solutions”. See the coupling matrix in Eq. (23), p. 4, its symmetry and the phase shifters in Eq. (29), p. 5, and the DFT convention in Eq. (4), p. 2.

## Definitions and assumptions

    The mode indices are $j,k=0,\ldots,N-1$. Differences in $c(k-j)$ are taken modulo $N$. The propagation length is absorbed into the couplings. The exponential is the complex matrix exponential after viewing $C$ as a complex matrix. The equality uses the displayed mode order. The one-mode case is understood algebraically.
