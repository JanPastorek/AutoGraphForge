# A 15-vertex counterexample to survivor `8612960d`

The [published survivor](https://github.com/JanPastorek/AutoGraphForge/blob/4d1a8afc99447cacd2328cca20e47b6493e8dbc5/results/survivors_by_touch_normalised.txt#L1801) predicts
`17 ρ ≤ 25 sₜ + 10` for nontrivial claw-free subcubic graphs, where `ρ` is the
minimum edge cover size and `sₜ` is the sub-total domination number. The graph
below gives **`136 > 135`**. It is connected and has no isolated vertices.

## Graph and proof

Start with the cycle `0–1–…–14–0` and add the chords `0–2`, `3–5`, `6–8`,
`9–11`, and `12–14`. Equivalently, this is a ring of five vertex-disjoint
triangles joined by five edges. Its graph6 string in this labeling is
`NxCWGCB?G?_B?@??o?W`.

- The ten chord endpoints have degree three and the other five vertices have
  degree two. At each degree-three vertex, two neighbors belong to the same
  triangle and are adjacent. Thus there is no induced claw.
- Each edge covers at most two vertices, so at least eight edges are needed
  to cover fifteen vertices. The cycle edges `0–1`, `2–3`, `4–5`, `6–7`,
  `8–9`, `10–11`, `12–13`, `14–0` attain this bound. Hence `ρ = 8`.
- By definition, `sₜ` is the least number of highest degrees whose sum is at
  least the vertex count. Four sum to `12 < 15`, and five sum to `15`.
  Hence `sₜ = 5`.

Substitution gives `17 · 8 = 136` but `25 · 5 + 10 = 135`. The difference
is exact (`1/17` in the original normalization); no rounding or convention
for isolated vertices is involved. This witness is sufficient for refutation;
no claim of minimality is needed.

## Optional Lean verification

This directory is a standalone Lake project, independent of the pipeline.
`Target.lean` defines the invariants and the two formulations (with and without
an explicit no-isolates assumption). `Certificate.lean` constructs the graph,
proves the exact invariant values, and proves the negations
`Forge8612960d.disproved` and `Forge8612960d.raw_disproved`.

From this directory, with `elan` installed:

```sh
lake exe cache get
lake build
lake env leanchecker --verbose Target Certificate
```
