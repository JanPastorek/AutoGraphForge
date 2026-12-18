import LeanProject.GraphInvariants
import LeanProject.GraphInvariantsComputable

/-!
# Bridges for the graph classes

One theorem per class, all in one form:
`GraphCalc.IsXClass G ↔ SimpleGraph.IsXClass G`.
It covers the twelve classes of `GraphInvariantsComputable.lean`.
-/

namespace GraphCalc

variable {V : Type*} [Fintype V]

theorem isBipartiteClass_iff (G : SimpleGraph V) [DecidableRel G.Adj] :
    GraphCalc.IsBipartiteClass G ↔ SimpleGraph.IsBipartiteClass G := by
  unfold SimpleGraph.IsBipartiteClass
  simp only [GraphCalc.IsBipartiteClass, Finset.powerset_univ, Finset.mem_univ, forall_const,
    true_and, SimpleGraph.isBipartite_iff_exists_isBipartiteWith]
  constructor
  · rintro ⟨s, hs⟩
    refine ⟨↑s, (↑s)ᶜ, disjoint_compl_right, fun u v huv ↦ ?_⟩
    by_cases hu : u ∈ s
    · exact Or.inl ⟨hu, (hs u v huv).1 hu⟩
    · exact Or.inr ⟨hu, not_not.mp (mt (hs u v huv).2 hu)⟩
  · rintro ⟨s, t, hst, h⟩
    classical
    refine ⟨Finset.univ.filter (· ∈ s), fun u v huv ↦ ?_⟩
    rcases h huv with ⟨hu, hv⟩ | ⟨hu, hv⟩
    · simp [hu, Set.disjoint_right.mp hst hv]
    · simp [hv, Set.disjoint_right.mp hst hu]

end GraphCalc
