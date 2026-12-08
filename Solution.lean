module
public import SolvedProblems.BallierSteinDomino

@[expose] public section
namespace BallierStein
open Recode

/-- A single two-generator group has a uniform domino decider, unbounded
finite subgroup orders, and a finite-quotient point in each nonempty subshift
of finite type. It has no free subgroup of finite index. -/
theorem counterexample :
    ∃ (Γ : Type) (_ : Group Γ) (a t : Γ),
      Subgroup.closure ({a, t} : Set Γ) = ⊤ ∧
      (∀ D : RuleCode, Domino.decideCode D = true ↔
        ∃ x, Legal (StageDecision.marks a t) D.2 x) ∧
      (¬ ∃ F : Subgroup Γ, F.FiniteIndex ∧ IsFreeGroup F) ∧
      (∀ n : ℕ, ∃ K : Subgroup Γ, Finite K ∧ n < Nat.card K) ∧
      (∀ (A : Type) [Finite A] (D : List (List (Γ × A))),
        (∃ x, GroupLegal D x) → GroupPeriodicWitness D) := by
  exact ⟨Domino.G, inferInstance, Domino.a, Domino.t, Domino.generated,
    Domino.decideCode_correct, Domino.not_virtually_free, Domino.trace.unbounded,
    fun _ _ => Domino.group_offsets_periodic⟩

end BallierStein
