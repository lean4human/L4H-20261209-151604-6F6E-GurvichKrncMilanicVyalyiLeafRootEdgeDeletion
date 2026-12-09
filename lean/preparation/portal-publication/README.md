# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gurvich–Krnc–Milanič–Vyalyi Conjecture 6.4 on deleting the edge at a leaf root

## Original statement

    Let \(H\) be a finite simple graph with distinct roots \(s,t\) ordered so that \(d_H(s)\le d_H(t)\). Suppose \((H,s,t)\) is inherent and \(d_H(s)=1\). Let \(H'\) be obtained by deleting the unique edge incident with \(s\), keeping the vertex set and both roots. Then \((H',s,t)\) is inherent.

## Source or original work

    Vladimir Gurvich, Matjaž Krnc, Martin Milanič, and Mikhail Vyalyi, Non-induced inherent graphs, arXiv:2611.06636v1 (2026). Section 6, Conjecture 6.4 (p. 21). Section 1.2 gives the definitions and root order (pp. 4–5).

## Definitions and assumptions

    The graph \(H\) and the finite simple host \(G\) may be disconnected. A copy of \((H,s,t)\) in \(G\) is given by an injective adjacency-preserving map \(f:V(H)\to V(G)\) with roots \(f(s),f(t)\). A pair of distinct vertices \(x,y\) outside \(f(V(H))\) gives an extension if \(x\) is adjacent to \(f(s)\) and \(y\) to \(f(t)\). The extension is closable if \(x\) and \(y\) are joined by a path in the subgraph of \(G\) induced on \(V(G)\setminus f(V(H))\). A copy is avoidable if every extension is closable. The triple \((H,s,t)\) is inherent if every finite simple host containing a copy also contains an avoidable copy.
