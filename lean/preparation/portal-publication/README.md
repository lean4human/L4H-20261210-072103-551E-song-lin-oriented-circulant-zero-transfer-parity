# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Song and Lin’s Conjecture 4.1 on zero transfer parity in oriented circulant graphs

## Original statement

    Let $n$ be a positive integer with $n\equiv 2\pmod 4$, and let $G(\mathbb Z_n,C)$ be a connected oriented circulant graph. For every $v\in\mathbb Z_n$, if zero transfer occurs between $v$ and $0$, then the representative of $v$ in $\{0,\ldots,n-1\}$ is odd.

## Source or original work

    Xingkun Song and Huiqiu Lin, Zero transfer on mixed graphs, arXiv:2608.10643v1 (11 August 2026), DOI 10.48550/arXiv.2608.10643. §4, p. 16, Conjecture 4.1. The connectedness assumption and the graph definition are on pp. 7–8. The transition matrix and zero transfer are defined in §2, p. 3.

## Definitions and assumptions

    The connection set satisfies $C\subseteq\mathbb Z_n\setminus\{0\}$ and $C\cap(-C)=\varnothing$, where $-C=\{-c:c\in C\}$. There is an arc $a\to b$ exactly when $b-a\in C$. Connectedness refers to the underlying undirected graph. The Hermitian adjacency matrix $H$ has entry $H_{a,b}=i$ if $b-a\in C$, $H_{a,b}=-i$ if $a-b\in C$, and $H_{a,b}=0$ otherwise. The continuous-time transition matrix is $U(t)=\exp(-itH)$. Zero transfer between $v$ and $0$ means $U(t)_{v,0}=U(t)_{0,v}=0$ for every real $t\ge 0$.
