import Mathlib



def Prepared.lower {P : Type} [PartialOrder P] (I : Set P) : Prop := ∀ x ∈ I, ∀ y, y ≤ x → y ∈ I

def Prepared.upper {P : Type} [PartialOrder P] (U : Set P) : Prop := ∀ x ∈ U, ∀ y, x ≤ y → y ∈ U

def Prepared.idealFamily {P : Type} [PartialOrder P] (C : Set (Set P)) : Prop := ∀ I ∈ C, Prepared.lower I

def Prepared.booleanFamily {P : Type} (C : Set (Set P)) : Prop :=
  Set.univ ∉ C ∧
  (∀ I ∈ C, ∀ J ∈ C, I ≠ J → ¬ I ⊆ J) ∧
  ∀ S T : Set (Set P), S ⊆ C → T ⊆ C →
    (⋂₀ S) ∪ (⋂₀ T) = ⋂₀ (S ∩ T)

def Prepared.maximal {P : Type} [PartialOrder P] (m : P) : Prop := ∀ a : P, m ≤ a → a ≤ m

def Prepared.region {P : Type} [PartialOrder P] (m : P) : Set P :=
  {x | ∀ a : P, Prepared.maximal a → (x ≤ a ↔ a = m)}

def Prepared.maximumFamily {P : Type} [PartialOrder P] (C : Set (Set P)) : Prop :=
  Prepared.idealFamily C ∧ Prepared.booleanFamily C ∧ C.ncard = Nat.card {m : P // Prepared.maximal m}

def Prepared.generatedIdeal {P : Type} [PartialOrder P] (C : Set (Set P)) : Set (Set P) :=
  {I | Prepared.lower I ∧ ∃ J ∈ C, I ⊆ J}

def Prepared.validTuple {P : Type} [PartialOrder P] (a : P → Set P) : Prop :=
  (∀ m : P, ¬ Prepared.maximal m → a m = ∅) ∧
  ∀ m : P, Prepared.maximal m →
    (∀ x ∈ a m, x ∈ Prepared.region m ∧ x ≠ m) ∧
    ∀ x ∈ a m, ∀ y : P, y ∈ Prepared.region m → y ≠ m → y ≤ x → y ∈ a m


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
