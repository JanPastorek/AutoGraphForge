module

public import Mathlib.Combinatorics.SimpleGraph.Finite
public import Mathlib.Data.Multiset.Sort
public import Mathlib.Basic.Real.Basic
public import Mathlib.Order.Lattice.Nat

@[expose] public section

namespace Forge8612960d

variable {Vertex : Type*} [Fintype Vertex] [DecidableEq Vertex]

def ClawFree (graph : SimpleGraph Vertex) : Prop :=
  ∀ center first second third, graph.Adj center first → graph.Adj center second →
    graph.Adj center third → first ≠ second → first ≠ third → second ≠ third →
    graph.Adj first second ∨ graph.Adj first third ∨ graph.Adj second third

def NoIsolates (graph : SimpleGraph Vertex) : Prop :=
  ∀ vertex, ∃ other, graph.Adj vertex other

def EdgeCover (graph : SimpleGraph Vertex) (cover : Finset (Sym2 Vertex)) : Prop :=
  ↑cover ⊆ graph.edgeSet ∧ ∀ vertex : Vertex, ∃ edge ∈ cover, vertex ∈ edge

noncomputable def edgeCoverNumber (graph : SimpleGraph Vertex) : ℕ :=
  sInf {size | ∃ cover : Finset (Sym2 Vertex), cover.card = size ∧ EdgeCover graph cover}

noncomputable def degreesDesc (graph : SimpleGraph Vertex) [DecidableRel graph.Adj] : List ℕ :=
  (Finset.univ.val.map (fun vertex => graph.degree vertex)).sort (· ≥ ·)

noncomputable def subTotalDominationNumber (graph : SimpleGraph Vertex)
    [DecidableRel graph.Adj] : ℕ :=
  sInf {size | Fintype.card Vertex ≤ ((degreesDesc graph).take size).sum}

def Bound (graph : SimpleGraph Vertex) [DecidableRel graph.Adj] : Prop :=
  (edgeCoverNumber graph : ℝ) ≤ (25 / 17 : ℝ) * subTotalDominationNumber graph + 10 / 17

def Conjecture : Prop :=
  ∀ (Vertex : Type) [Fintype Vertex] [DecidableEq Vertex] (graph : SimpleGraph Vertex)
    [DecidableRel graph.Adj], 2 ≤ Fintype.card Vertex → ClawFree graph →
    graph.maxDegree ≤ 3 → NoIsolates graph → Bound graph

def RawConjecture : Prop :=
  ∀ (Vertex : Type) [Fintype Vertex] [DecidableEq Vertex] (graph : SimpleGraph Vertex)
    [DecidableRel graph.Adj], 2 ≤ Fintype.card Vertex → ClawFree graph →
    graph.maxDegree ≤ 3 → Bound graph

end Forge8612960d
