import Mathlib

open scoped BigOperators ComplexOrder Kronecker

/-- Finite sums of Kronecker products of positive semidefinite local matrices. -/
def AKWEq31.separable {m n : ℕ}
    (W : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Prop :=
  ∃ k : ℕ,
    ∃ A : Fin k → Matrix (Fin m) (Fin m) ℂ,
      ∃ B : Fin k → Matrix (Fin n) (Fin n) ℂ,
        (∀ i, (A i).PosSemidef ∧ (B i).PosSemidef) ∧
          W = ∑ i : Fin k, A i ⊗ₖ B i

/-- Eq. (31) suffices for absolute separability in every dimension pair
with 2 ≤ m ≤ n. The zero-based eigenvalue at i is the paper's λ_(i+1). -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, ∀ (_hm : 2 ≤ m) (_hmn : m ≤ n),
    ∀ ρ : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ,
      ∀ hρ : ρ.PosSemidef, ρ.trace = 1 →
      (let D := m * n
       let hD : m ≤ D := Nat.le_mul_of_pos_right m (by omega)
       let lamb : Fin D → ℝ := fun i =>
         hρ.isHermitian.eigenvalues₀ (Fin.cast (by simp [D]) i)
       2 * lamb ⟨D - 1, by omega⟩ +
           ∑ k : Fin (m - 1), lamb ⟨D - k.val - 2, by omega⟩ ≥
         ∑ k : Fin (m - 1), lamb ⟨k.val, by omega⟩) →
      ∀ U : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ,
        U ∈ Matrix.unitaryGroup (Fin m × Fin n) ℂ →
          AKWEq31.separable (U * ρ * star U)
