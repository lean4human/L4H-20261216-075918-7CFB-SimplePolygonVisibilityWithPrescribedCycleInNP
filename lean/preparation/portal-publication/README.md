# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    NP membership for simple polygon visibility with a prescribed boundary cycle

## Original statement

    Does recognition of vertex visibility graphs of simple polygons with a given Hamiltonian boundary cycle belong to $\mathrm{NP}$? Does a fixed deterministic polynomial time verifier accept some polynomial length binary certificate exactly when the given graph and cycle admit such a straight-sided realization?

## Source or original work

    Joseph S. B. Mitchell and Joseph O’Rourke record this question in Problem 17 of Computational Geometry Column 42 and cite O’Rourke’s Column 18 for its status. The earliest proposer remains unverified.

## Definitions and assumptions

    Take at least three vertices in their cyclic order. The input adjacency matrix is symmetric with zero diagonal and includes the cycle edges. The polygon has distinct vertices, no holes and no boundary intersections except consecutive edges meeting at their shared endpoint. Boundary contact counts as visible.
