import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.Prime.Basic

/-- Glaisher (1900): author-side unelaborated fixed-statement draft. -/
def wishpool_target_prop : Prop :=
  ∀ n p : ℕ, 1 ≤ n → Nat.Prime p → 5 ≤ p →
    Nat.ModEq (p ^ 3) (Nat.choose (n * p) p) n
