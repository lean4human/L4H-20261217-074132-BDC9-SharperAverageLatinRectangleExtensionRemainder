# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil and McKay’s suggested sharper remainder in the power formula for average Latin rectangle extensions

## Original statement

    Let $L(k,n)$ count labelled $k\times n$ Latin rectangles on $n$ symbols. Each row is a permutation of the symbols and each column has distinct entries. For a uniformly chosen such rectangle, the mean number of rows that can be appended is $\overline E(k,n)=L(k+1,n)/L(k,n)$. Each $(k+1)\times n$ rectangle is counted once by restricting it to its first $k$ rows and recording the last row.
    
    Let $P(k,n)$ be the displayed base of the second expansion in Theorem 6.4, before adding the remainder.
    
    $$
    \begin{aligned}
    P(k,n)={}&1-\frac{k}{n}
    +\frac{k}{2n^2}-\frac{k}{6n^3}
    +\frac{k(7k-6)}{24n^4}\\
    &+\frac{k(35k^2-10k-26)}{120n^5}
    +\frac{k(210k^3+75k^2-464k+180)}{720n^6}.
    \end{aligned}
    $$
    
    Godsil and McKay suggested that the remainder in this base might be $O(k^5/n^7)$. Does the following uniform bound hold? For every real $\delta>0$ and every real $A>0$, there exist a real $C>0$ and a natural number $N$ such that for every positive integer $n\ge N$ and every integer $k$ with $0\le k<n$ and $k\le A n^{1-\delta}$, there is a real $e$ satisfying
    
    $$
    |e|\le C\frac{k^5}{n^7},\qquad
    P(k,n)+e\ge0,\qquad
    \overline E(k,n)=n!\bigl(P(k,n)+e\bigr)^n.
    $$

## Source or original work

    C. D. Godsil and B. D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48 (1990), 19–44. DOI 10.1016/0095-8956(90)90128-M. Printed p. 40 (PDF p. 22), paragraph immediately after the proof of Theorem 6.4, on the second expansion. See Section 6, printed p. 36 (PDF p. 18), for uniformity.

## Definitions and assumptions

    Rows, columns, and symbols are labelled. The appended row goes last. For $0\le k<n$, the cyclic rectangle with entries $(i+j)\bmod n$ gives $L(k,n)>0$. At $k=0$, the empty rectangle has $n!$ possible first rows and the bound forces $e=0$. The constants $C$ and $N$ may depend on $\delta$ and $A$ and are uniform over the indicated $k$ and $n$.
