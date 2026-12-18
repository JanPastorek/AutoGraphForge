import LeanProject.GraphInvariants
import LeanProject.GraphInvariantsComputable

/-!
# Bridge lemmas: general

Lemmas every bridge in `Bridge/Classes.lean` and `Bridge/Invariants.lean` uses:
`minCard` and `minUpTo` against `sInf`, `maxUpTo` against `sSup`, and the
decidability helpers they need.
-/

namespace GraphCalc

variable {V : Type*} [Fintype V] [DecidableEq V]

end GraphCalc
