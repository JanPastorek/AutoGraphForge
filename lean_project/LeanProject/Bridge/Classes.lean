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

theorem isClawFreeClass_iff (G : SimpleGraph V) [DecidableRel G.Adj] :
    GraphCalc.IsClawFreeClass G ↔ SimpleGraph.IsClawFreeClass G := by
  classical
  constructor
  · intro h v a b c ha hb hc hab hac hbc
    by_contra hn
    simp only [not_or] at hn
    obtain ⟨nab, nac, nbc⟩ := hn
    refine h v (Finset.mem_univ v) {a, b, c} ?_ ?_ ?_
    · exact Finset.mem_powersetCard.mpr
        ⟨Finset.subset_univ _, Finset.card_eq_three.mpr ⟨a, b, c, hab, hac, hbc, rfl⟩⟩
    · simp [ha, hb, hc]
    · simp [GraphCalc.IsIndependentFinset, nab, nac, nbc, G.adj_comm b a, G.adj_comm c a,
        G.adj_comm c b]
  · intro h v _ s hs hadj hind
    obtain ⟨a, b, c, hab, hac, hbc, rfl⟩ :=
      Finset.card_eq_three.mp (Finset.mem_powersetCard.mp hs).2
    rcases h v a b c (hadj a (by simp)) (hadj b (by simp)) (hadj c (by simp)) hab hac hbc with
      h | h | h
    · exact hind a (by simp) b (by simp) h
    · exact hind a (by simp) c (by simp) h
    · exact hind b (by simp) c (by simp) h

theorem isNontrivialClass_iff (G : SimpleGraph V) :
    GraphCalc.IsNontrivialClass G ↔ SimpleGraph.IsNontrivialClass G := by
  rw [SimpleGraph.IsNontrivialClass, GraphCalc.IsNontrivialClass, order, SimpleGraph.order]

omit [Fintype V] in
theorem isCographClass_iff (G : SimpleGraph V) [DecidableRel G.Adj] :
    GraphCalc.IsCographClass G ↔ SimpleGraph.IsCographClass G := by
  rw [SimpleGraph.IsCographClass, GraphCalc.IsCographClass]

theorem isCubicClass_iff (G : SimpleGraph V) [DecidableRel G.Adj] :
    GraphCalc.IsCubicClass G ↔ SimpleGraph.IsCubicClass G := by
  rw [SimpleGraph.IsCubicClass, SimpleGraph.IsRegularOfDegree, GraphCalc.IsCubicClass]

theorem isSubcubicClass_iff (G : SimpleGraph V) [DecidableRel G.Adj] :
    GraphCalc.IsSubcubicClass G ↔ SimpleGraph.IsSubcubicClass G := by
  rw [SimpleGraph.IsSubcubicClass, GraphCalc.IsSubcubicClass]
  constructor
  · intro h
    exact SimpleGraph.maxDegree_le_of_forall_degree_le G 3 h
  · intro h v
    have h1 : G.degree v ≤ G.maxDegree := SimpleGraph.degree_le_maxDegree G v
    have h2 : G.maxDegree ≤ 3 := h
    exact le_trans h1 h2

theorem isRegularClass_iff (G : SimpleGraph V) [DecidableRel G.Adj] :
    GraphCalc.IsRegularClass G ↔ SimpleGraph.IsRegularClass G := by
  unfold GraphCalc.IsRegularClass SimpleGraph.IsRegularClass
  constructor
  · intro h
    cases isEmpty_or_nonempty V with
    | inl hV =>
      refine ⟨0, ?_⟩
      intro v
      exact False.elim (hV.false v)
    | inr hV =>
      obtain ⟨w⟩ := hV
      refine ⟨G.degree w, ?_⟩
      intro v
      exact h v w
  · intro h
    obtain ⟨d, hd⟩ := h
    intro u v
    have h1 : G.degree u = d := hd u
    have h2 : G.degree v = d := hd v
    exact h1.trans h2.symm

theorem isTriangleFreeClass_iff (G : SimpleGraph V) [DecidableRel G.Adj] :
    GraphCalc.IsTriangleFreeClass G ↔ SimpleGraph.IsTriangleFreeClass G := by
  constructor
  · intro h s hs
    exact h s (by simp) (fun u hu w hw huw ↦ hs.isClique hu hw huw) hs.card_eq
  · intro h s _ hs hc
    exact h s ⟨fun u hu w hw huw ↦ hs u hu w hw huw, hc⟩

theorem isK4FreeClass_iff (G : SimpleGraph V) [DecidableRel G.Adj] :
    GraphCalc.IsK4FreeClass G ↔ SimpleGraph.IsK4FreeClass G := by
  constructor
  · intro h s hs
    exact h s (by simp) (fun u hu w hw huw ↦ hs.isClique hu hw huw) hs.card_eq
  · intro h s _ hs hc
    exact h s ⟨fun u hu w hw huw ↦ hs u hu w hw huw, hc⟩

end GraphCalc
