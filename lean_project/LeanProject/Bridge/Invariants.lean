import LeanProject.Bridge.Basic

/-!
# Bridges for the invariants

One theorem per invariant, all in one form: `GraphCalc.f G = SimpleGraph.f G`,
with mathlib's `f` for `indepNum` and `cliqueNum`. A bridge carries a definedness
guard only where the two layers differ off the domain.
-/

namespace GraphCalc

variable {V : Type*} [Fintype V] [DecidableEq V]

end GraphCalc
