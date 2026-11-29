import Mathlib


abbrev Prepared.Binary (m n : ℕ) := Fin m → Fin n → Bool

def Prepared.rectangleFree {m n : ℕ} (A : Prepared.Binary m n) : Prop :=
  ∀ i i' : Fin m, ∀ j j' : Fin n, i ≠ i' → j ≠ j' →
    ¬ (A i j = true ∧ A i j' = true ∧ A i' j = true ∧ A i' j' = true)

def Prepared.zeroTransversal {m n : ℕ} (A : Prepared.Binary m n) : Prop :=
  ∃ f : Fin m → Fin n, Function.Injective f ∧ ∀ i, A i (f i) = false

def Prepared.weight {m n : ℕ} (A : Prepared.Binary m n) : ℕ :=
  (Finset.univ.filter (fun ij : Fin m × Fin n => A ij.1 ij.2 = true)).card

def Prepared.zeroDiagonal {m n : ℕ} (A : Prepared.Binary m n) : Prop :=
  ∀ i : Fin m, ∀ j : Fin n, i.val = j.val → A i j = false

def Prepared.freeWeights (m n : ℕ) : Set ℕ :=
  {w | ∃ A : Prepared.Binary m n, Prepared.rectangleFree A ∧ Prepared.weight A = w}

def Prepared.diagonalWeights (m n : ℕ) : Set ℕ :=
  {w | ∃ A : Prepared.Binary m n, Prepared.rectangleFree A ∧ Prepared.zeroDiagonal A ∧ Prepared.weight A = w}


/-- Author-side draft only; not elaborated or independently audited. -/
def wishpool_target_prop : Prop :=
  (∀ m n : ℕ, m < n → ∀ A : Prepared.Binary m n, Prepared.rectangleFree A →
    (Prepared.zeroTransversal A ↔ ∀ i : Fin m, ∃ j : Fin n, A i j = false)) ∧
  (∀ m n : ℕ, 3 ≤ m → m ≤ n →
    IsLeast {t : ℕ | ∀ A : Prepared.Binary m n, Prepared.rectangleFree A →
      t ≤ Prepared.weight A → Prepared.zeroTransversal A} (m + n) ∧
    ∃ z : ℕ, IsGreatest (Prepared.freeWeights m n) z ∧
      IsGreatest (Prepared.diagonalWeights m n) z ∧
      ∀ A : Prepared.Binary m n, Prepared.rectangleFree A → Prepared.weight A = z →
        ∃ e : Equiv.Perm (Fin n), Prepared.zeroDiagonal (fun i j => A i (e j))) ∧
  (∀ n : ℕ, 2 < n →
    IsGreatest (Prepared.freeWeights 2 n) (n + 1) ∧
    IsGreatest (Prepared.diagonalWeights 2 n) (n + 1) ∧
    ∃ A : Prepared.Binary 2 n, Prepared.rectangleFree A ∧
      Prepared.weight A = n + 1 ∧ ¬ Prepared.zeroTransversal A)
