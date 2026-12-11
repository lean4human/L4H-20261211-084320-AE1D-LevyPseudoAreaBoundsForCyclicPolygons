# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lévy’s pseudo-area bounds for cyclic polygons

## Original statement

    For each integer $n\ge 3$ and each simple planar cyclic $n$-gon $\Pi_n$, is the ratio of its area to its pseudo-area between $e/\pi$ and $1$, inclusive? In the notation below, does every such polygon satisfy
    $$
    \frac{e}{\pi}\le \phi_n\le 1?
    $$

## Source or original work

    Paul Lévy posed the problem in his work on isoperimetric problems and articulated polygons. Abd Raouf Chouikha reproduces it at the start of printed page three in Section One of On a conjecture about cyclic polygons. The definitions are on printed pages one and two.

## Definitions and assumptions

    The polygon has distinct vertices on a common circle of positive radius. The vertices are listed along its boundary, in either orientation. Write $a_i$ for the Euclidean length of the side from vertex $i$ to its successor, counting the closing side. Let $A_n$ be the Euclidean area enclosed by the polygon, and set
    $$
    L_n=\sum_{i=1}^{n}a_i,\qquad
    P_n=\frac{L_n^2}{4}\sqrt{\prod_{i=1}^{n}\left(1-\frac{2a_i}{L_n}\right)},\qquad
    \phi_n=\frac{A_n}{P_n}.
    $$
    All side lengths arising from such polygons are allowed.
