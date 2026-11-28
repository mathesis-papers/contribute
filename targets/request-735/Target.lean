import Mathlib.NumberTheory.ArithmeticFunction.Misc

/-- Euler's form from Zelinsky (2021), section 7, page 47. -/
def eulerForm (n : ℕ) : Prop :=
  ∃ p a m : ℕ, Nat.Prime p ∧ p % 4 = 1 ∧ a % 4 = 1 ∧
    0 < m ∧ Nat.Coprime p m ∧ n = p ^ a * m ^ 2

/-- The complete finite counterexample to the universal inclusion clause. -/
def wishpool_target_prop : Prop :=
  eulerForm 5 ∧
  4 * (ArithmeticFunction.cardDistinctFactors 5 : ℤ) - 3 ≤
    (ArithmeticFunction.cardFactors 5 : ℤ) ∧
  ¬ (3 * (ArithmeticFunction.cardDistinctFactors 5 : ℤ) ≤
    (ArithmeticFunction.cardFactors 5 : ℤ))
