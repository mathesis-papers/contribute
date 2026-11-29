import Mathlib

namespace Prepared

variable {P : Type} [PartialOrder P]

def lower (I : Set P) : Prop := ∀ x ∈ I, ∀ y, y ≤ x → y ∈ I

def upper (U : Set P) : Prop := ∀ x ∈ U, ∀ y, x ≤ y → y ∈ U

def idealFamily (C : Set (Set P)) : Prop := ∀ I ∈ C, lower I

def booleanFamily (C : Set (Set P)) : Prop :=
  Set.univ ∉ C ∧
  (∀ I ∈ C, ∀ J ∈ C, I ≠ J → ¬ I ⊆ J) ∧
  ∀ S T : Set (Set P), S ⊆ C → T ⊆ C →
    (⋂₀ S) ∪ (⋂₀ T) = ⋂₀ (S ∩ T)

def maximal (m : P) : Prop := ∀ a : P, m ≤ a → a ≤ m

def region (m : P) : Set P :=
  {x | ∀ a : P, maximal a → (x ≤ a ↔ a = m)}

def maximumFamily (C : Set (Set P)) : Prop :=
  idealFamily C ∧ booleanFamily C ∧ C.ncard = Nat.card {m : P // maximal m}

def generatedIdeal (C : Set (Set P)) : Set (Set P) :=
  {I | lower I ∧ ∃ J ∈ C, I ⊆ J}

def validTuple (a : P → Set P) : Prop :=
  (∀ m : P, ¬ maximal m → a m = ∅) ∧
  ∀ m : P, maximal m →
    (∀ x ∈ a m, x ∈ region m ∧ x ≠ m) ∧
    ∀ x ∈ a m, ∀ y : P, y ∈ region m → y ≠ m → y ≤ x → y ∈ a m

end Prepared

/-- Author-side draft only; the inverse maps encode an order isomorphism. -/
def wishpool_target_prop : Prop :=
  ∀ (P : Type) [Finite P] [PartialOrder P],
    (∀ C : Set (Set P), Prepared.idealFamily C →
      (Prepared.booleanFamily C ↔
        (∀ I ∈ C, (Iᶜ).Nonempty ∧ Prepared.upper Iᶜ) ∧
        ∀ I ∈ C, ∀ J ∈ C, I ≠ J → Disjoint Iᶜ Jᶜ)) ∧
    IsGreatest {k : ℕ | ∃ C : Set (Set P), Prepared.idealFamily C ∧
      Prepared.booleanFamily C ∧ C.ncard = k}
      (Nat.card {m : P // Prepared.maximal m}) ∧
    (∃ f : Set (Set P) → (P → Set P), ∃ g : (P → Set P) → Set (Set P),
      (∀ C, Prepared.maximumFamily C → Prepared.validTuple (f C) ∧ g (f C) = C) ∧
      (∀ a, Prepared.validTuple a → Prepared.maximumFamily (g a) ∧ f (g a) = a) ∧
      ∀ C D, Prepared.maximumFamily C → Prepared.maximumFamily D →
        (Prepared.generatedIdeal C ⊆ Prepared.generatedIdeal D ↔
          ∀ m : P, Prepared.maximal m → f C m ⊆ f D m)) ∧
    (IsEmpty P → ∃! C : Set (Set P), Prepared.maximumFamily C)
