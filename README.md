# NP membership for simple polygon visibility with a prescribed boundary cycle

## Original statement

Does recognition of vertex visibility graphs of simple polygons with a given Hamiltonian boundary cycle belong to $\mathrm{NP}$? Does a fixed deterministic polynomial time verifier accept some polynomial length binary certificate exactly when the given graph and cycle admit such a straight-sided realization?

## Source or original work

Joseph S. B. Mitchell and Joseph O’Rourke record this question in Problem 17 of Computational Geometry Column 42 and cite O’Rourke’s Column 18 for its status. The earliest proposer remains unverified.

## Definitions and assumptions

Take at least three vertices in their cyclic order. The input adjacency matrix is symmetric with zero diagonal and includes the cycle edges. The polygon has distinct vertices, no holes and no boundary intersections except consecutive edges meeting at their shared endpoint. Boundary contact counts as visible.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Visibility Graph Recognition

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000017

File SHA-256: 33f1970836d4de5fea765dd48936eccc2ef877e592a5561be38e93a78de7f9f0

Problem 17, Partial and Related Results, first sentence, simple polygons

The problem is not even known to be in NP~\cite{o-cgc18-93},
although it is
for ``pseudo-polygon'' visibility
graphs~\cite{os-vepvgcr-97}.
