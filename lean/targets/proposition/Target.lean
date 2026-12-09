import Mathlib

open scoped BigOperators ComplexOrder TensorProduct
open Matrix

/-- The complex projective tensor norm in the standard Euclidean bases. -/
noncomputable def DensityTensorNuclearNormEquality.nuclearNorm {κ : Type*} [Fintype κ] (m : κ → ℕ)
    (t : ((j : κ) → Fin (m j)) → ℂ) : ℝ := by
  classical
  exact ‖(Basis.piTensorProduct (fun j => PiLp.basisFun 2 ℂ (Fin (m j)))).equivFun.symm t‖

/-- The supremum of the nuclear norm over Euclidean unit tensors. -/
noncomputable def DensityTensorNuclearNormEquality.alpha {κ : Type*} [Fintype κ] (m : κ → ℕ) : ℝ := by
  classical
  exact sSup {s : ℝ | ∃ t : ((j : κ) → Fin (m j)) → ℂ,
    ‖WithLp.toLp 2 t‖ = 1 ∧ s = DensityTensorNuclearNormEquality.nuclearNorm m t}

/-- The coefficient tensor with separate row-side and column-side modes. -/
def DensityTensorNuclearNormEquality.densityTensor {d : ℕ} {n : Fin d → ℕ}
    (a : Matrix ((j : Fin d) → Fin (n j)) ((j : Fin d) → Fin (n j)) ℂ) :
    ((j : Fin d ⊕ Fin d) → Fin (Sum.elim n n j)) → ℂ :=
  fun i => a (fun j => i (Sum.inl j)) (fun j => i (Sum.inr j))

open DensityTensorNuclearNormEquality

/-- arXiv:1705.07160v1, the conjectured converse to the equality case of Lemma 6.2. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (n : Fin d → ℕ)
    (a : Matrix ((j : Fin d) → Fin (n j)) ((j : Fin d) → Fin (n j)) ℂ),
    a.PosSemidef → a.trace = 1 →
    nuclearNorm (Sum.elim n n) (densityTensor a) = alpha n ^ 2 →
    ∃ t : ((j : Fin d) → Fin (n j)) → ℂ,
      ‖WithLp.toLp 2 t‖ = 1 ∧ nuclearNorm n t = alpha n ∧ a = vecMulVec t (star t)
