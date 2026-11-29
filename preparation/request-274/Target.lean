import Mathlib

/- Author-side closed statement draft; NOT elaborated, audited, admitted, or ready.
   Complete note.tex at 27ffa42e81db48a2904e1560f6b1c6dd4a105566.
   Index r represents the positive measurement length n=r+1. -/
open scoped BigOperators
open Matrix

noncomputable def PointerDraft.psd {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  Aᴴ = A ∧ ∀ z : Fin d → ℂ,
    0 ≤ (∑ i, ∑ j, star (z i) * A i j * z j).re

noncomputable def PointerDraft.density {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  PointerDraft.psd ρ ∧ Matrix.trace ρ = 1

noncomputable def PointerDraft.projection {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  Aᴴ = A ∧ A * A = A

noncomputable def PointerDraft.effect {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  PointerDraft.psd A ∧ PointerDraft.psd (1 - A)

noncomputable def PointerDraft.c : ℕ → ℝ
  | 0 => 0
  | r + 1 => (1 + PointerDraft.c r) ^ 2 / (8 * (1 - PointerDraft.c r))

noncomputable def PointerDraft.nested {d : ℕ} :
    (r : ℕ) → (Fin (r + 1) → Matrix (Fin d) (Fin d) ℂ) →
      Matrix (Fin d) (Fin d) ℂ
  | 0, A => A 0
  | r + 1, A => (1 / 2 : ℂ) •
      (A 0 * PointerDraft.nested r (fun i => A i.succ) + PointerDraft.nested r (fun i => A i.succ) * A 0)

noncomputable def PointerDraft.mean {d r : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ)
    (A : Fin (r + 1) → Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (Matrix.trace (ρ * PointerDraft.nested r A)).re

noncomputable def PointerDraft.realOuter {d : ℕ} (v : Fin d → ℝ) : Matrix (Fin d) (Fin d) ℂ :=
  fun i j => (v i : ℂ) * (v j : ℂ)

noncomputable def PointerDraft.projectionValues : Set ℝ :=
  {x | ∃ (r d : ℕ), 0 < d ∧
    ∃ (ρ : Matrix (Fin d) (Fin d) ℂ)
      (A : Fin (r + 1) → Matrix (Fin d) (Fin d) ℂ),
      PointerDraft.density ρ ∧ (∀ i, PointerDraft.projection (A i)) ∧ PointerDraft.mean ρ A = x}


/-- All bounds, exact finite-length attainment, scalar facts, asymptotic and uniform infimum. -/
def wishpool_target_prop : Prop :=
  (∀ (r d : ℕ), 0 < d →
    ∀ (ρ : Matrix (Fin d) (Fin d) ℂ)
      (A : Fin (r + 1) → Matrix (Fin d) (Fin d) ℂ),
      PointerDraft.density ρ → (∀ i, PointerDraft.projection (A i)) →
        (Matrix.trace (ρ * PointerDraft.nested r A)).im = 0 ∧
        -PointerDraft.c r ≤ PointerDraft.mean ρ A ∧ PointerDraft.mean ρ A ≤ 1) ∧
  (∀ r : ℕ,
    ∃ (q : Fin (r + 1) → Fin (r + 1) → ℝ) (v : Fin (r + 1) → ℝ),
      (∀ i, ∑ j, (q i j) ^ 2 = 1) ∧ (∑ j, (v j) ^ 2) = 1 ∧
      PointerDraft.mean (PointerDraft.realOuter v) (fun i => 1 - PointerDraft.realOuter (q i)) = -PointerDraft.c r) ∧
  (∀ r : ℕ, ∃ ρ : Matrix (Fin 1) (Fin 1) ℂ,
    PointerDraft.density ρ ∧ PointerDraft.mean ρ (fun _ : Fin (r + 1) => 1) = 1) ∧
  (StrictMono PointerDraft.c ∧ (∀ r, 0 ≤ PointerDraft.c r ∧ PointerDraft.c r < 1 / 3) ∧
    Filter.Tendsto PointerDraft.c Filter.atTop (nhds (1 / 3 : ℝ))) ∧
  (PointerDraft.c 1 = 1 / 8 ∧ PointerDraft.c 2 = 81 / 448 ∧ PointerDraft.c 3 = 279841 / 1315328) ∧
  Filter.Tendsto (fun r : ℕ => ((r : ℝ) + 1) * (1 / 3 - PointerDraft.c r))
    Filter.atTop (nhds (16 / 27 : ℝ)) ∧
  (sInf PointerDraft.projectionValues = -(1 / 3 : ℝ) ∧ -(1 / 3 : ℝ) ∉ PointerDraft.projectionValues)
