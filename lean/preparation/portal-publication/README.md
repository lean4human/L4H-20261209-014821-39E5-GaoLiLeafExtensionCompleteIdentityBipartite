# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gao–Li Conjecture 5.3 on complete identity after attaching a leaf

## Original statement

    Let $G$ be a finite connected simple graph with at least two vertices. For each vertex $v$, let $G_v$ be the graph obtained from $G$ by adding a new vertex and joining it by a single edge to $v$.
    
    Suppose every $G_v$ has the **complete identity property**. For each $v$, this means there is a single chip configuration on all vertices of $G_v$ whose restriction to the nonsink vertices is the recurrent identity for every choice of sink $s$, including the new leaf. Then $G$ is bipartite.

## Source or original work

    Yibo Gao and Rupert Li, Compatible recurrent identities of the sandpile group and maximal stable configurations, arXiv:2008.10079v1 (23 August 2020). Section 5, Conjecture 5.3, p. 21.

## Definitions and assumptions

    A chip configuration assigns a nonnegative integer to each nonsink vertex. A legal firing at a nonsink vertex with at least its degree in chips sends one chip along each incident edge, and chips arriving at the sink are discarded. A configuration is stable if no nonsink vertex can fire. It is recurrent if it is stable and can be reached from every stable configuration by adding chips and then stabilizing by legal firings. The recurrent identity is the recurrent configuration $c$ in the zero class, equivalently $c=\Delta_s f$ for some integer vector $f$. The reduced Laplacian $\Delta_s$ is obtained from the full graph Laplacian by deleting the row and column of the sink. Its diagonal entries are degrees in the full graph.
