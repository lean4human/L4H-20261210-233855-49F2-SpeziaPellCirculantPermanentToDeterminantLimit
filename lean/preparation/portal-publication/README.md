# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spezia’s Pell circulant permanent-to-determinant conjecture

## Original statement

    Let $(P_k)_{k\ge 0}$ be the Pell numbers, defined by $P_0=0$, $P_1=1$, and $P_{k+2}=2P_{k+1}+P_k$ for $k\ge 0$. For each integer $n\ge 2$, let $r_n(x)$ be the least nonnegative residue of $x$ modulo $n$. Define the $n\times n$ matrix $C_n$ by $C_n(i,j)=P_{n-1-r_n(i-j)}$ for $0\le i,j<n$.
    
    Prove that $$\lim_{n\to\infty}\frac{\operatorname{per}(C_n)}{\det(C_n)}=1.$$

## Source or original work

    Stefano Spezia, OEIS A392131, revision 16, first FORMULA entry. The COMMENT and EXAMPLE specify the matrix convention. The sequence entry was submitted on 31 December 2025 and published in 2026. OEIS A392132, revision 10, records the same conjecture.

## Definitions and assumptions

    The first row of $C_n$ is $(P_{n-1},P_0,\ldots,P_{n-2})$, and each successive row is obtained from the preceding row by one cyclic right shift. Here $\operatorname{per}$ denotes the permanent and $\det$ denotes the signed determinant. The limit is over natural numbers.
