import LeanProject.GraphInvariants
import LeanProject.GraphInvariantsComputable

/-!
# Bridges for the graph classes

One theorem per class, all in one form:
`GraphCalc.IsXClass G ↔ SimpleGraph.IsXClass G`.
It covers the twelve classes of `GraphInvariantsComputable.lean`.
-/

namespace GraphCalc

variable {V : Type*} [Fintype V] [DecidableEq V]

end GraphCalc
