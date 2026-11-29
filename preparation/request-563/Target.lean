import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.GCD.Basic

/-- Lemma 1 of the cited paper: all coprime positive exponents, not only primes. -/
def wishpool_target_prop : Prop :=
  ∀ (N m : ℕ), 1 ≤ N → 0 < m → Nat.Coprime m (Nat.factorial N) →
    ∀ (B : PowerSeries ℤ), PowerSeries.constantCoeff B = 1 →
      ∀ (j : ℕ), 1 ≤ j → j ≤ N →
        (m : ℤ) ∣ PowerSeries.coeff j (B ^ m)
