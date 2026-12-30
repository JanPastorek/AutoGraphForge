import LeanProject.Bridge.Basic

/-!
# Bridges for the invariants

One theorem per invariant, all in one form: `GraphCalc.f G = SimpleGraph.f G`,
with mathlib's `f` for `indepNum` and `cliqueNum`. A bridge carries a definedness
guard only where the two layers differ off the domain.
-/

namespace GraphCalc

variable {V : Type*} [Fintype V]

/-- The two closures iterate the same step; only the `Decidable` instances inside differ. -/
theorem forcingClosure_eq [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (S : Finset V) :
    GraphCalc.forcingClosure G S = SimpleGraph.forcingClosure G S := by
  have hstep : GraphCalc.forcingStep G = SimpleGraph.forcingStep G := by
    funext T
    ext w
    simp only [GraphCalc.forcingStep, SimpleGraph.forcingStep, Finset.mem_union,
      Finset.mem_filter]
  rw [GraphCalc.forcingClosure, SimpleGraph.forcingClosure, hstep]

end GraphCalc
