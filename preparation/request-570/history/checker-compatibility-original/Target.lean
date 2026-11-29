import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.NumberTheory.PrimeCounting

namespace Prepared

def integral (F : PowerSeries ℚ) : Prop :=
  ∃ G : PowerSeries ℤ, PowerSeries.map (Int.castRingHom ℚ) G = F

noncomputable def logarithmic (F : PowerSeries ℚ) : PowerSeries ℚ :=
  PowerSeries.derivative F * F⁻¹

def admissible (m : ℕ → ℕ) : Prop :=
  ∀ n : ℕ, 2 ≤ n → 0 < m n ∧ Nat.Coprime (m n) (Nat.factorial n)

def shifted (c : ℤ) (t : ℕ → ℤ) (m : ℕ → ℕ) (F : PowerSeries ℚ) : Prop :=
  PowerSeries.coeff 0 F = 1 ∧ PowerSeries.coeff 1 F = (c : ℚ) ∧
    ∀ n : ℕ, 2 ≤ n → PowerSeries.coeff n (F ^ m n) =
      (m n : ℚ) * (t n : ℚ) * PowerSeries.coeff (n - 1) (F ^ m n)

noncomputable def prime (n : ℕ) : ℕ := Nat.nth Nat.Prime (n - 1)

def hannaShifted (F : PowerSeries ℚ) : Prop :=
  PowerSeries.coeff 0 F = 1 ∧ ∀ n : ℕ, 1 ≤ n →
    PowerSeries.coeff n (F ^ prime n) =
      (prime n : ℚ) * PowerSeries.coeff (n - 1) (F ^ prime n)

end Prepared

/-- Author-side draft only; not elaborated or independently audited. -/
def wishpool_target_prop : Prop :=
  (∀ (c : ℤ) (t : ℕ → ℤ) (m : ℕ → ℕ), Prepared.admissible m →
    (∃! F : PowerSeries ℚ, Prepared.shifted c t m F) ∧
    ∀ F : PowerSeries ℚ, Prepared.shifted c t m F →
      Prepared.integral F ∧ ∀ n : ℕ, 2 ≤ n → ∃ z : ℤ,
        PowerSeries.coeff (n - 1) (Prepared.logarithmic F) = (m n : ℚ) * (z : ℚ)) ∧
  (∃! F : PowerSeries ℚ, Prepared.hannaShifted F) ∧
  ∀ F : PowerSeries ℚ, Prepared.hannaShifted F →
    Prepared.integral F ∧ ∀ n : ℕ, 1 < n → ∃ z : ℤ,
      PowerSeries.coeff (n - 1) (Prepared.logarithmic F) = (Prepared.prime n : ℚ) * (z : ℚ)
