# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar's six-term recurrence conjecture for OEIS A025272

## Original statement

    Let $a(n)$ be the integer sequence OEIS A025272, indexed starting at $1$, with
    $$a(1)=a(2)=a(3)=1,\qquad a(4)=2,$$
    and, for every integer $n\ge 5$,
    $$a(n)=\sum_{i=1}^{n-1}a(i)a(n-i).$$
    Mathar conjectured the following six-term recurrence. Prove that for every integer $n\ge 6$,
    $$\begin{aligned}
    &na(n)+(n+1)a(n-1)+10(-2n+5)a(n-2)\\
    &\quad+2(2n-9)a(n-3)+2(12n-67)a(n-4)\\
    &\quad+20(n-7)a(n-5)=0.
    \end{aligned}$$

## Source or original work

    R. J. Mathar, OEIS A025272, FORMULA, conjecture dated November 21, 2014, recorded in revision 19 and quoted verbatim in the Trureturing problem archive. The supplied OEIS revision 21 (December 8, 2026) retains the sequence and the shorter recurrence but omits the conjecture line.

## Definitions and assumptions

    The recurrence defining the sequence holds for $n\ge5$. The initial values and the convolution uniquely determine every positive-index term. The source formula gives no explicit starting index. We use $n\ge6$, the full range where all six indices are positive. Arithmetic in the six-term identity is in $\mathbb{Z}$. The Lean sequence is extended by $a(0)=0$.
