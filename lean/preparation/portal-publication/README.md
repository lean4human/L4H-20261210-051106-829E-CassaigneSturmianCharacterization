# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does equality of the asymptotic index and recurrence quotient characterize Sturmian words?

## Original statement

    Let $u=u_0u_1\cdots$ be a one-sided infinite word over $\{a,b\}$. Write $L_n(u)$ for its contiguous factors of length $n$ and $L(u)$ for all its finite factors. The exponent $e(w)$ of a finite word $w$ is $|w|/p(w)$, where $p(w)$ is its least positive period. Here $p$ is a period when $w_i=w_{i+p}$ for all $i$ with $i+p<|w|$.
    
    Define the asymptotic index and the recurrence quotient by
    $$
    \operatorname{ind}^{*}(u)=\inf_{N\ge 1}\sup_{\substack{w\in L(u)\\ |w|\ge N}}e(w),
    \qquad
    \rho^{*}(u)=\limsup_{n\to\infty}\frac{R_u(n)}{n}.
    $$
    Here $R_u(n)$ is the least length $M$ such that every factor in $L_M(u)$ contains every factor in $L_n(u)$, with $R_u(n)=+\infty$ if there is no such length.
    
    Cassaigne's Theorem 3.3 gives $\operatorname{ind}^{*}(u)=\rho^{*}(u)$ for Sturmian words. Does the converse hold for every one-sided infinite binary word?
    $$
    \operatorname{ind}^{*}(u)=\rho^{*}(u)\quad\Longrightarrow\quad u\text{ is Sturmian.}
    $$

## Source or original work

    Julien Cassaigne, “On extremal properties of the Fibonacci word,” RAIRO – Theoretical Informatics and Applications 42(4) (2008), 701–715. DOI 10.1051/ita:2008003. §3.1, Open problem 2, second question, printed p. 707 (PDF p. 7), “Does it characterize Sturmian words?”

## Definitions and assumptions

    Both invariants take values in the extended nonnegative reals, including $+\infty$. A binary word is Sturmian if there are an irrational $\alpha\in[0,1]$ and a real intercept $\beta$ such that one of the following codings holds for all $n\ge 0$.
    $$
    \begin{aligned}
    u_n=a &\iff \lfloor\alpha n+\beta\rfloor=\lfloor\alpha(n+1)+\beta\rfloor,\\
    u_n=a &\iff \lceil\alpha n+\beta\rceil=\lceil\alpha(n+1)+\beta\rceil.
    \end{aligned}
    $$
    The Lean alphabet is $\mathrm{Bool}$, with $\mathrm{true}$ for $a$ and $\mathrm{false}$ for $b$.
