# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Adamson et al., Conjecture 31 on the Strict Uniform Hierarchy of 2-Word-π-Representable Graphs

## Original statement

    For every integer $k\ge 1$, prove that $\mathcal G_k$ is a proper subclass of $\mathcal G_{k+1}$. Thus every finite simple graph in $\mathcal G_k$ must also belong to $\mathcal G_{k+1}$, and for each $k$ there must be a finite simple graph in $\mathcal G_{k+1}\setminus\mathcal G_k$.

## Source or original work

    Duncan Adamson, Amanita Dietz, Pamela Fleischmann, Annika Huch, and Silas Cato Sacher, 2-word-π-representable Graphs, arXiv:2605.27183v1 (26 May 2026). §3, Conjecture 31, PDF p. 15. The model is defined in Definition 1 (p. 5) and Definition 14 (p. 10), with positive natural numbers specified in §2 (p. 4).

## Definitions and assumptions

    Let $G$ be a finite simple undirected graph with vertex set $V$. A word on $V$ is a finite sequence of vertices. The projection $\pi_{a,b}$ deletes every letter except $a$ and $b$ and preserves the order of the retained letters. For $k\ge 1$, the class $\mathcal G_k$ consists of the graphs $G$ for which there are two words $w,v$ on $V$ such that each vertex occurs exactly $k$ times in each word and, for every distinct $a,b\in V$, $\{a,b\}$ is an edge of $G$ if and only if $\pi_{a,b}(w)=\pi_{a,b}(v)$. The empty vertex set is allowed.
