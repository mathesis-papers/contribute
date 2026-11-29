import Mathlib.RingTheory.PowerSeries.Log
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Data.Int.ModEq
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Choose.Basic

open scoped BigOperators


/-- Coefficient of (1-X)^(-n), for signed integer n. -/
def Prepared.rowCoefficient (n : ℤ) (t : ℕ) : ℤ :=
  if 0 ≤ n then (Nat.choose (n.toNat + t - 1) t : ℤ)
  else (-1 : ℤ)^t * (Nat.choose (-n).toNat t : ℤ)

/-- An integer model; the zeroth summand is zero, including k=0. -/
def Prepared.C (b n : ℤ) (k : ℕ) : ℤ :=
  ∑ j ∈ Finset.range (k + 1),
    ((Nat.factorial k / j : ℕ) : ℤ) * (b^j - 1) * Prepared.rowCoefficient n (k - j)

noncomputable def Prepared.row (n : ℤ) : PowerSeries ℚ :=
  if 0 ≤ n then ((1 - PowerSeries.X : PowerSeries ℚ)^n.toNat)⁻¹
  else (1 - PowerSeries.X : PowerSeries ℚ)^(-n).toNat

noncomputable def Prepared.writtenCoefficient (b n : ℤ) (k : ℕ) : ℚ :=
  (Nat.factorial k : ℚ) * PowerSeries.coeff k
    (Prepared.row n * PowerSeries.logOf
      ((1 - PowerSeries.X : PowerSeries ℚ) *
        (1 - PowerSeries.C (b : ℚ) * PowerSeries.X)⁻¹))


/-- Author-side draft only; all signed parameters and sharp quotient clauses. -/
def wishpool_target_prop : Prop :=
  (∀ (b n : ℤ) (k : ℕ), Prepared.writtenCoefficient b n k = (Prepared.C b n k : ℚ)) ∧
  (∀ b n : ℤ, Prepared.C b n 0 = 0) ∧
  (∀ (b n : ℤ) (k : ℕ), 1 ≤ k →
    Int.ModEq (k : ℤ) (Prepared.C b n k)
      ((Nat.factorial (k - 1) : ℤ) * (b^k - 1))) ∧
  (∀ (b n : ℤ) (k : ℕ), 1 < k → ¬ Nat.Prime k → k ≠ 4 →
    (k : ℤ) ∣ Prepared.C b n k) ∧
  (∀ b n : ℤ, (4 : ℤ) ∣ Prepared.C b n 4 ↔ Odd b) ∧
  (∀ (b n : ℤ) (p : ℕ), Nat.Prime p →
    Int.ModEq (p : ℤ) (Prepared.C b n p) (1 - b) ∧
    ((p : ℤ) ∣ Prepared.C b n p ↔ (p : ℤ) ∣ b - 1) ∧
    (((p : ℤ) - 1) ∣ Prepared.C b n p ↔ p = 2 ∨ 7 ≤ p ∨ Odd b ∨ Even n) ∧
    ∀ q : ℤ, Prepared.C b n p = ((p : ℤ) - 1) * q →
      Int.ModEq (p : ℤ) q (b - 1)) ∧
  (∀ a : ℕ, Int.ModEq 4 (Prepared.C 2 (a : ℤ) 4) 2) ∧
  (∀ a p : ℕ, Odd a → Nat.Prime p →
    (((p : ℤ) - 1) ∣ Prepared.C 2 (a : ℤ) p ↔ p = 2 ∨ 7 ≤ p))
