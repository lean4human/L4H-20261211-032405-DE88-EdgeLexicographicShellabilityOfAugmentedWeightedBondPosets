# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    EL-shellability of augmented weighted bond posets

## Original statement

    For every finite graph $G$ and every $r\in\mathbb{Z}_{>0}\cup\{\infty\}$, is the augmented weighted bond poset $\widehat{\Pi_G^r}=\Pi_G^r\cup\{\hat{1}\}$ EL-shellable?
    
    Equivalently, does there always exist one edge labeling $\lambda:E(\widehat{\Pi_G^r})\to\Lambda$ into a partially ordered set $\Lambda$, where $E(\widehat{\Pi_G^r})$ consists of the cover relations, such that in every closed interval $[x,y]$ of $\widehat{\Pi_G^r}$ the following two conditions hold?
    
    1. There is a unique maximal chain $c=(x=x_0\lessdot x_1\lessdot\cdots\lessdot x_\ell=y)$ whose label word is strictly increasing, namely $\lambda(x_0\lessdot x_1)<\cdots<\lambda(x_{\ell-1}\lessdot x_\ell)$.
    2. The label word of $c$ precedes the label word of every other maximal chain of $[x,y]$ in lexicographic order.

## Source or original work

    Rafael S. González D’León and Michelle L. Wachs, Weighted Bond Posets and a New Chromatic Symmetric Function, arXiv:2608.08692v1 (2026). Question 6.14 on page 46. The weighted partitions and weighted bond posets are defined in Section 5.1, pages 28–31. The EL-labeling convention and the augmentation are given in Section 6.1, pages 38–39.

## Definitions and assumptions

    Let $G=(V,E)$ be any finite graph, with no connectedness or chordality hypothesis. For a positive integer $r$, a weak $r$-composition of $m$ is a tuple of nonnegative integers with $r$ coordinates and sum $m$. When $r=\infty$, it is a sequence of nonnegative integers indexed by the positive integers with finite support and sum $m$. Write $\mathrm{WComp}_{m,r}$ for the set of such compositions.
    
    An element of $\Pi_G^r$ is a weighted partition $\{B_1^{\nu_1},\ldots,B_k^{\nu_k}\}$ of $V$. The blocks form a partition into nonempty subsets, each induced subgraph $G[B_i]$ is connected, and $\nu_i\in\mathrm{WComp}_{|B_i|-1,r}$. For two such elements $p=\{A_j^{\mu_j}\}_j$ and $q=\{B_i^{\nu_i}\}_i$, put $p\le q$ if the underlying partition of $p$ refines that of $q$ and, for every upper block $B_i$ and every color coordinate $s$,
    $$
    \nu_i(s)\ge \sum_{j:A_j\subseteq B_i}\mu_j(s).
    $$
    Adjoin a fresh greatest element $\hat{1}$ above every weighted partition. The singleton partition with all weights zero is the bottom element. All maximal chains of the augmented poset are finite even for infinitely many colors. The EL condition uses the strict order on the label poset and applies to intervals with upper endpoint $\hat{1}$ as well.
