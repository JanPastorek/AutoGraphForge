module

public import Target
public import Mathlib.Combinatorics.SimpleGraph.CycleGraph
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

@[expose] public section

namespace Forge8612960d

open SimpleGraph
open scoped BigOperators

def chords (left right : Fin 15) : Prop :=
  left.val % 3 = 0 ∧ right.val = left.val + 2

instance : DecidableRel chords := fun _ _ => inferInstanceAs (Decidable (_ ∧ _))

def witness : SimpleGraph (Fin 15) := cycleGraph 15 ⊔ fromRel chords

instance : DecidableRel witness.Adj := by unfold witness; infer_instance

theorem witness_connected : witness.Connected :=
  (connected_cycleGraph_add_one (n := 14)).mono (show cycleGraph 15 ≤ witness from le_sup_left)

theorem witness_noIsolates : NoIsolates witness := by
  unfold NoIsolates
  decide

theorem witness_subcubic : witness.maxDegree ≤ 3 := by
  apply witness.maxDegree_le_of_forall_degree_le
  decide

set_option maxRecDepth 8192 in
set_option synthInstance.maxSize 1024 in
theorem witness_clawFree : ClawFree witness := by
  have localCheck : ∀ center first : Fin 15, witness.Adj center first →
      ∀ second : Fin 15, witness.Adj center second → first ≠ second →
      ∀ third : Fin 15, witness.Adj center third → first ≠ third → second ≠ third →
      witness.Adj first second ∨ witness.Adj first third ∨ witness.Adj second third := by decide
  intro center first second third adjFirst adjSecond adjThird diff₁ diff₂ diff₃
  exact localCheck center first adjFirst second adjSecond diff₁ third adjThird diff₂ diff₃

theorem cover_capacity {Vertex : Type*} [Fintype Vertex] [DecidableEq Vertex]
    {graph : SimpleGraph Vertex} {cover : Finset (Sym2 Vertex)} (covers : EdgeCover graph cover) :
    Fintype.card Vertex ≤ 2 * cover.card := by
  classical
  have union_eq : cover.biUnion Sym2.toFinset = Finset.univ := by
    apply Finset.eq_univ_of_forall
    intro vertex
    obtain ⟨edge, member, incident⟩ := covers.2 vertex
    exact Finset.mem_biUnion.mpr ⟨edge, member, Sym2.mem_toFinset.mpr incident⟩
  calc
    Fintype.card Vertex = (cover.biUnion Sym2.toFinset).card := by rw [union_eq, Finset.card_univ]
    _ ≤ ∑ edge ∈ cover, edge.toFinset.card := Finset.card_biUnion_le
    _ ≤ ∑ _edge ∈ cover, 2 := Finset.sum_le_sum fun edge _ => by rw [Sym2.card_toFinset]; split <;> decide
    _ = 2 * cover.card := by simp [Nat.mul_comm]

def eightEdges : Finset (Sym2 (Fin 15)) :=
  {s(0,1), s(2,3), s(4,5), s(6,7), s(8,9), s(10,11), s(12,13), s(14,0)}

set_option maxRecDepth 8192 in
theorem eightEdges_cover : EdgeCover witness eightEdges := by
  change (∀ edge : Sym2 (Fin 15), edge ∈ eightEdges → edge ∈ witness.edgeSet) ∧
    ∀ vertex : Fin 15, ∃ edge ∈ eightEdges, vertex ∈ edge
  decide

theorem witness_edgeCover : edgeCoverNumber witness = 8 := by
  let sizes := {size | ∃ cover : Finset (Sym2 (Fin 15)), cover.card = size ∧ EdgeCover witness cover}
  have eight : 8 ∈ sizes := ⟨eightEdges, by decide, eightEdges_cover⟩
  change sInf sizes = 8
  apply Nat.le_antisymm (Nat.sInf_le eight)
  obtain ⟨optimal, card_eq, covers⟩ := Nat.sInf_mem (Set.nonempty_of_mem eight)
  have capacity := cover_capacity covers
  rw [Fintype.card_fin, card_eq] at capacity
  omega

theorem witness_subTotal : subTotalDominationNumber witness = 5 := by
  let sizes := {size | Fintype.card (Fin 15) ≤ ((degreesDesc witness).take size).sum}
  have sequence_eq : degreesDesc witness = [3,3,3,3,3,3,3,3,3,3,2,2,2,2,2] := by
    rw [degreesDesc, Fin.univ_val_map, Multiset.coe_sort]
    have byVertex : List.ofFn (fun vertex : Fin 15 => witness.degree vertex) =
        [3,2,3,3,2,3,3,2,3,3,2,3,3,2,3] := by decide
    rw [byVertex]
    apply List.Perm.eq_of_pairwise' (r := (· ≥ ·)) (List.pairwise_mergeSort' _ _) (by decide)
    exact (List.mergeSort_perm _ _).trans (by decide)
  have five : 5 ∈ sizes := by
    change Fintype.card (Fin 15) ≤ ((degreesDesc witness).take 5).sum
    rw [sequence_eq]; decide
  change sInf sizes = 5
  apply Nat.le_antisymm (Nat.sInf_le five)
  have minimal := Nat.sInf_mem (Set.nonempty_of_mem five)
  change Fintype.card (Fin 15) ≤ ((degreesDesc witness).take (sInf sizes)).sum at minimal
  rw [sequence_eq, Fintype.card_fin] at minimal
  by_contra! smaller
  have cases_lt : sInf sizes = 0 ∨ sInf sizes = 1 ∨ sInf sizes = 2 ∨
      sInf sizes = 3 ∨ sInf sizes = 4 := by omega
  rcases cases_lt with eqn | eqn | eqn | eqn | eqn <;> rw [eqn] at minimal <;> contradiction

theorem witness_violates : ¬ Bound witness := by
  unfold Bound
  rw [witness_edgeCover, witness_subTotal]
  norm_num

theorem disproved : ¬ Conjecture := by
  intro claim
  exact witness_violates (claim (Fin 15) witness (by decide) witness_clawFree witness_subcubic
    witness_noIsolates)

theorem raw_disproved : ¬ RawConjecture := by
  intro claim
  exact witness_violates (claim (Fin 15) witness (by decide) witness_clawFree witness_subcubic)

end Forge8612960d
