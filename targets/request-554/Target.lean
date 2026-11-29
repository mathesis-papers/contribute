import Mathlib

/- Author-side closed statement draft; NOT elaborated, audited, admitted, or ready. -/
open scoped BigOperators
open Matrix

noncomputable def Request554.gram {d n : ℕ} (v : Fin n → Fin d → ℂ) (i j : Fin n) : ℂ :=
  ∑ r, star (v i r) * v j r

noncomputable def Request554.psd {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  Aᴴ = A ∧ ∀ z : Fin d → ℂ,
    0 ≤ (∑ r, ∑ s, star (z r) * A r s * z s).re

noncomputable def Request554.povm {d k : ℕ} (M : Fin k → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ a, Request554.psd (M a)) ∧ ∑ a, M a = 1

noncomputable def Request554.probability {d : ℕ} (v : Fin d → ℂ)
    (A : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (∑ r, ∑ s, star (v r) * A r s * v s).re

noncomputable def Request554.statistics {d n k : ℕ} (v : Fin n → Fin d → ℂ) :
    Set (Fin n → Fin k → ℝ) :=
  {p | ∃ M : Fin k → Matrix (Fin d) (Fin d) ℂ,
    Request554.povm M ∧ ∀ i a, p i a = Request554.probability (v i) (M a)}

noncomputable def Request554.successValues {d n : ℕ} (v : Fin n → Fin d → ℂ) (π : Fin n → ℝ) : Set ℝ :=
  {s | ∃ M : Fin n → Matrix (Fin d) (Fin d) ℂ,
    Request554.povm M ∧ s = ∑ i, π i * Request554.probability (v i) (M i)}



noncomputable def Request554.F (n : ℕ) (c : ℝ) : ℝ :=
  (Real.sqrt (1 + ((n : ℝ) - 1) * c) +
    ((n : ℝ) - 1) * Real.sqrt (1 - c)) ^ 2 / (n : ℝ) ^ 2

noncomputable def Request554.uniformSuccess {d n : ℕ} (v : Fin n → Fin d → ℂ)
    (M : Fin n → Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (1 / (n : ℝ)) * ∑ i, Request554.probability (v i) (M i)


def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    (∀ (d : ℕ) (v : Fin n → Fin d → ℂ) (c : ℝ),
      -(1 / ((n : ℝ) - 1)) ≤ c → c ≤ 1 →
      (∀ i, Request554.gram v i i = 1) →
      (∀ i j, Request554.gram v i j = if i = j then 1 else (c : ℂ)) →
      sSup (Request554.successValues v (fun _ => 1 / (n : ℝ))) = Request554.F n c ∧
      ∃ M : Fin n → Matrix (Fin d) (Fin d) ℂ,
        Request554.povm M ∧ Request554.uniformSuccess v M = Request554.F n c) ∧
    (∀ a b : ℝ, 0 ≤ a → a ≤ b → b ≤ 1 → Request554.F n b ≤ Request554.F n a)
