import Mathlib

namespace Prepared

variable {G : Type} [Group G]

/-- Oriented edges in the connection-set neighborhood of the identity. -/
def localDarts (S : Set G) :=
  {p : G × G // p.1 ∈ S ∧ p.2 ∈ S ∧ p.1 ≠ p.2 ∧ p.1⁻¹ * p.2 ∈ S}

end Prepared

/-- Author-side draft only; doubled counts keep the odd r*x case exact. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Finite G] [Group G] (S : Set G),
    1 ∉ S → (∀ a ∈ S, a⁻¹ ∈ S) →
    ∀ r c : ℕ, Nat.card S = r → Nat.card (Prepared.localDarts S) = 2 * c →
      1 ≤ r → ∃ x : ℕ,
        ((x : ℚ) + 1 ≤ 256 * ((r : ℚ)^2 - 2 * (c : ℚ)) / (r : ℚ)) ∧
        0 ≤ 2 * (c : ℤ) - (r : ℤ) * ((r : ℤ) - 1) + (r : ℤ) * (x : ℤ) ∧
        2 * (c : ℤ) - (r : ℤ) * ((r : ℤ) - 1) + (r : ℤ) * (x : ℤ) ≤ 4 * (x : ℤ)^2
