# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The CHSH statistical optimality conjecture for a single Bell singlet

## Original statement

    Fix one copy of the Bell singlet $|\psi^-\rangle=(|01\rangle-|10\rangle)/\sqrt{2}$. Alice and Bob each hold one qubit. Each party can choose any positive finite number of settings and any positive finite number of outcomes for each setting. At each setting the party performs a local positive operator-valued measurement on that qubit.
    
    The conjecture is that the standard Clauser–Horne–Shimony–Holt experiment, with the conditional probability table $Q^{\mathrm{CHSH}}$ given below, attains the largest statistical strength. In the sense of Definition Two, every experiment $Q$ on this singlet satisfies
    $$
    S^{\mathrm{UC}}(Q)\le S^{\mathrm{UC}}(Q^{\mathrm{CHSH}}).
    $$
    The reference table is realized by a measurement pair on the same singlet and has statistical strength approximately $0.0462738469$ bits per trial.

## Source or original work

    Wim van Dam, Richard D. Gill and Peter D. Grünwald, The Statistical Strength of Nonlocality Proofs, arXiv version two, Section Six, subsection D, Conjecture Three, page 11.

## Definitions and assumptions

    For each setting $a$ of Alice and $b$ of Bob, the effects $E_x^a$ and $F_y^b$ are positive semidefinite operators on $\mathbb{C}^2$. For each setting, the effects sum to the identity on that party’s qubit. The conditional outcome law is
    $$ Q_{ab}(x,y)=\langle\psi^-|E_x^a\otimes F_y^b|\psi^-\rangle. $$
    
    The setting law is the product $\sigma_{ab}=\alpha(a)\beta(b)$ of arbitrary setting distributions, including distributions with zero weights. A local model is a probability distribution $\pi$ on all pairs $(f,g)$ of deterministic response functions, where each response selects an outcome of its own setting. Its conditional law is
    $$ P_{ab;\pi}(x,y)=\sum_{f,g:\, f(a)=x,\, g(b)=y}\pi(f,g). $$
    Both joint laws use the same $\sigma$, so $Q_\sigma(a,b,x,y)=\sigma_{ab}Q_{ab}(x,y)$ and $P_{\sigma;\pi}(a,b,x,y)=\sigma_{ab}P_{ab;\pi}(x,y)$. Define
    $$
    S^{\mathrm{UC}}(Q)=\sup_{\alpha,\beta}\inf_{\pi}
    D_2\!\left(Q_{\alpha\otimes\beta}\middle\|P_{\alpha\otimes\beta;\pi}\right),
    \qquad D_2(R\|T)=\sum_z R(z)\log_2\frac{R(z)}{T(z)}.
    $$
    A term with $R(z)=0$ contributes zero. If $R(z)>0$ and $T(z)=0$ at any event, the divergence is $+\infty$.
    
    For the reference experiment, $a,b,x,y\in\{0,1\}$, with zero-based settings and with false and true encoded as zero and one. Let $\oplus$ denote addition modulo two. Table Fourteen gives
    $$
    Q^{\mathrm{CHSH}}_{ab}(x,y)=
    \begin{cases}
    \frac14+\frac{\sqrt{2}}8 & \text{if } x\oplus y=ab,\\
    \frac14-\frac{\sqrt{2}}8 & \text{otherwise}.
    \end{cases}
    $$
