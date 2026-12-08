module
public import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
public import Mathlib.GroupTheory.Index
public import Mathlib.Data.Fin.VecNotation

/-!
# The Ballier–Stein domino conjecture

The input gives an alphabet size and a finite list of forbidden patterns. Each
offset is a word in the two generators and their inverses. A coloring is legal
if no translate realizes a forbidden pattern. A periodic witness is a legal
coloring pulled back from a surjective homomorphism to a finite group.
-/

@[expose] public section
namespace BallierStein.Recode

abbrev Rules (L A : Type*) := List (List (List L × A))

variable {L A G : Type*}

def evalWord [Monoid G] (mark : L → G) : List L → G
  | [] => 1
  | l :: w => mark l * evalWord mark w

/-- A rule is a forbidden conjunction. Consequently an empty rule forbids every
configuration and contradictory labels at one group element forbid none. -/
def Legal [Monoid G] (mark : L → G) (D : Rules L A) (x : G → A) : Prop :=
  ∀ g, ∀ r ∈ D, ¬ ∀ e ∈ r, x (g * evalWord mark e.1) = e.2

end BallierStein.Recode

namespace BallierStein
open Recode

abbrev RuleCode := (n : ℕ) × Rules (Fin 4) (Fin n)

def StageDecision.marks {G : Type*} [Group G] (a t : G) : Fin 4 → G := ![a,a⁻¹,t,t⁻¹]

def GroupLegal {G A : Type*} [Group G] (D : List (List (G × A))) (x : G → A) : Prop :=
  ∀ g, ∀ r ∈ D, ¬ ∀ e ∈ r, x (g*e.1) = e.2

def GroupPeriodicWitness {G A : Type*} [Group G] (D : List (List (G × A))) : Prop :=
  ∃ (P : Type) (_ : Group P) (_ : Finite P) (π : G →* P), Function.Surjective π ∧
    ∃ c : P → A, GroupLegal D (c ∘ π)

/-- The solution must supply executable code for this function. Correctness is
required for every input for the very same marked group in the theorem. -/
def Domino.decideCode (_ : RuleCode) : Bool := sorry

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
  sorry

end BallierStein
