import Mathlib

namespace Prepared

def embed (P : Polynomial ℚ) : PowerSeries ℚ :=
  PowerSeries.mk (fun n => P.coeff n)

/-- The normalized recurrence may have order strictly less than the bound r. -/
def eventuallyRecurs (F : PowerSeries ℚ) (R : Polynomial ℚ) (r : ℕ) : Prop :=
  R.coeff 0 = 1 ∧ R.natDegree ≤ r ∧ ∃ K : ℕ, ∀ n : ℕ, K ≤ n → r ≤ n →
    PowerSeries.coeff n F +
      ∑ j ∈ Finset.range r, R.coeff (j + 1) * PowerSeries.coeff (n - (j + 1)) F = 0

end Prepared

/-- Author-side draft only; includes polynomial and order-zero cases. -/
def wishpool_target_prop : Prop :=
  ∀ (N D : Polynomial ℚ) (F : PowerSeries ℚ), IsCoprime N D → D.coeff 0 = 1 →
    Prepared.embed D * F = Prepared.embed N →
      (∀ (r : ℕ) (R : Polynomial ℚ), Prepared.eventuallyRecurs F R r →
        D ∣ R ∧ D.natDegree ≤ r) ∧
      Prepared.eventuallyRecurs F D D.natDegree ∧
      IsLeast {r : ℕ | ∃ R : Polynomial ℚ, Prepared.eventuallyRecurs F R r} D.natDegree
