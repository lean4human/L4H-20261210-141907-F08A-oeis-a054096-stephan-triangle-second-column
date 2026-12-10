# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ralf Stephan’s second-column conjecture for Kimberling’s triangle (OEIS A054096)

## Original statement

    In Kimberling’s triangular array $T$ (OEIS A054090), index rows and columns from zero and write $r(h)=\sum_{j=0}^h T(h,j)$ for the sum of row $h$. The entries are integers determined by
    $$
    \begin{aligned}
    T(n,0) &= 1 && (n\ge 0),\\
    T(n,1) &= r(n-1) && (n\ge 1),\\
    T(n,k) &= T(n,k-1)-(-1)^k r(n-k) && (2\le k\le n).
    \end{aligned}
    $$
    Write $B(j)$ for OEIS A006183 with its first term at index $1$. Thus $B(1)=1$, $B(2)=2$, and
    $$
    B(j)=jB(j-1)+(3-j)B(j-2)\qquad (j\ge 3).
    $$
    Is it true that $T(n,2)=B(n-1)$ for every integer $n\ge 2$?

## Source or original work

    Clark Kimberling, The On-Line Encyclopedia of Integer Sequences, A054096 (bibkey:kimberling2004a054096). Conjecture by Ralf Stephan, COMMENTS (%C), January 15, 2004. OEIS A054090 defines the array and A006183 specifies the comparison sequence.

## Definitions and assumptions

    The integer entries of $T$ are indexed by $0\le k\le n$. The integer sequence $B$ is indexed by $j\ge 1$. The displayed recursive equations and initial conditions specify the entries used in the conjecture.
