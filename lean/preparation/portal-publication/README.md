# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhang’s question on independence polynomials of T₂-threshold hypergraphs

## Original statement

    For every integer $k\ge 3$, if two finite $T_2$-threshold $k$-uniform hypergraphs have the same independence polynomial, must they be isomorphic? An isomorphism is a bijection of their vertex sets that carries the first edge set onto the second.

## Source or original work

    Erchuan Zhang, On the Independence Polynomial and Threshold of an Antiregular k-Hypergraph, arXiv:2303.01024v1 (2 March 2023). Journal DOI 10.1016/j.dam.2025.07.017.

## Definitions and assumptions

    A finite $k$-uniform hypergraph $H=(V,E)$ consists of a finite vertex set $V$ and a set $E$ of $k$-element subsets of $V$. It is $T_2$-threshold if there exist a labeling $c\colon V\to\mathbb{R}$ and a threshold $\tau\in\mathbb{R}$ such that, for every $k$-element subset $S\subseteq V$,
    $$
    S\in E \iff \sum_{v\in S}c(v)>\tau.
    $$
    A subset $S\subseteq V$ is independent if it contains no hyperedge. The independence polynomial is
    $$
    I(H;x)=\sum_{\substack{S\subseteq V\\ S\text{ independent in }H}}x^{|S|}.
    $$
