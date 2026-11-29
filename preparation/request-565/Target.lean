import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.NumberTheory.PrimeCounting


def Prepared.integral (F : PowerSeries ℚ) : Prop :=
  ∃ G : PowerSeries ℤ, PowerSeries.map (Int.castRingHom ℚ) G = F

noncomputable def Prepared.logarithmic (F : PowerSeries ℚ) : PowerSeries ℚ :=
  PowerSeries.derivative F * F⁻¹

def Prepared.admissible (m : ℕ → ℕ) : Prop :=
  ∀ n : ℕ, 2 ≤ n → 0 < m n ∧ Nat.Coprime (m n) (Nat.factorial n)

def Prepared.source (c : ℤ) (m : ℕ → ℕ) (F : PowerSeries ℚ) : Prop :=
  PowerSeries.coeff 0 F = 1 ∧ PowerSeries.coeff 1 F = (c : ℚ) ∧
    ∀ n : ℕ, 2 ≤ n → PowerSeries.coeff n (F ^ m n) = 0


/-- Author-side draft only; not elaborated or independently audited. -/
def wishpool_target_prop : Prop :=
  ∀ (c : ℤ) (m : ℕ → ℕ), Prepared.admissible m →
    (∃! F : PowerSeries ℚ, Prepared.source c m F) ∧
    ∀ F : PowerSeries ℚ, Prepared.source c m F →
      Prepared.integral F ∧
      (∀ j : ℕ, ∃ z : ℤ, PowerSeries.coeff j (Prepared.logarithmic F) = (z : ℚ)) ∧
      ∀ n : ℕ, 2 ≤ n → ∃ z : ℤ,
        PowerSeries.coeff (n - 1) (Prepared.logarithmic F) = (m n : ℚ) * (z : ℚ)
