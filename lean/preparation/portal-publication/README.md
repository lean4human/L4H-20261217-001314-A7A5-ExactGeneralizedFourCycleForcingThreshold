# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Erdős–Füredi conjecture on the exact generalized four-cycle forcing threshold

## Original statement

    Füredi conjectured that for every fixed integer $t\ge 4$ and all sufficiently large $n$, the maximum number of edges avoiding a generalized four-cycle is
    $$M_t(n)=\binom{n-1}{t-1}+\left\lfloor\frac{n-1}{t}\right\rfloor.$$
    In terms of the least forcing threshold, the same conjecture is
    $$F_t(n)=\binom{n-1}{t-1}+\left\lfloor\frac{n-1}{t}\right\rfloor+1.$$

## Source or original work

    Zoltán Füredi, Hypergraphs in which all disjoint pairs have distinct unions (1984), Conjecture 1.4, p. 162, second sentence.

## Definitions and assumptions

    Let $n$ and $t$ be positive integers and let the edges of a simple $t$-uniform hypergraph be distinct $t$-element subsets of an $n$-element vertex set. A generalized four-cycle consists of four pairwise distinct edges $A,B,C,D$ with
    $$A\cap B=C\cap D=\varnothing,\qquad A\cup B=C\cup D.$$
    Write $M_t(n)$ for the maximum number of edges in a hypergraph avoiding this configuration.
    
    Write $F_t(n)=M_t(n)+1$ for the least integer such that every such hypergraph with at least $F_t(n)$ edges contains a generalized four-cycle. The lower cutoff on $n$ may depend on $t$.
