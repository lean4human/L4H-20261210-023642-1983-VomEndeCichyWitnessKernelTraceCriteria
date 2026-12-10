import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Kronecker

/-- Block positivity tests the expectation on every product vector. -/
def WitnessOptimalityCriteria.blockPositive {m n : ℕ}
    (W : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Prop :=
  ∀ (x : Fin m → ℂ) (y : Fin n → ℂ),
    0 ≤ star (fun p : Fin m × Fin n => x p.1 * y p.2) ⬝ᵥ
      (W *ᵥ (fun p : Fin m × Fin n => x p.1 * y p.2))

/-- A witness is block-positive and detects a positive semidefinite operator. -/
def WitnessOptimalityCriteria.IsWitness {m n : ℕ}
    (W : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Prop :=
  WitnessOptimalityCriteria.blockPositive W ∧
    ∃ σ : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ,
      σ.PosSemidef ∧ (W * σ).trace < 0

/-- Partial trace over the second factor. -/
noncomputable def WitnessOptimalityCriteria.trTwo {m n : ℕ}
    (W : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Matrix (Fin m) (Fin m) ℂ :=
  fun a c => ∑ b, W (a, b) (c, b)

/-- Partial trace over the first factor. -/
noncomputable def WitnessOptimalityCriteria.trOne {m n : ℕ}
    (W : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  fun b d => ∑ a, W (a, b) (a, d)

/-- The Schmidt rank is the rank of the coefficient matrix. -/
noncomputable def WitnessOptimalityCriteria.schmidtRank {m n : ℕ}
    (v : Fin m × Fin n → ℂ) : ℕ :=
  (Matrix.of fun i j => v (i, j)).rank

/-- The dimension-ordered alternatives of Theorem 2. -/
def WitnessOptimalityCriteria.kernelCriterion {m n : ℕ}
    (W : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Prop :=
  (m ≤ n ∧ ∃ v,
    (W + WitnessOptimalityCriteria.trTwo W ⊗ₖ (1 : Matrix (Fin n) (Fin n) ℂ)) *ᵥ v = 0 ∧
    WitnessOptimalityCriteria.schmidtRank v = m) ∨
  (n ≤ m ∧ ∃ v,
    (W + (1 : Matrix (Fin m) (Fin m) ℂ) ⊗ₖ WitnessOptimalityCriteria.trOne W) *ᵥ v = 0 ∧
    WitnessOptimalityCriteria.schmidtRank v = n)

/-- A normalized Schmidt expansion with equal coefficients and maximal rank. -/
def WitnessOptimalityCriteria.maximallyEntangled {m n : ℕ}
    (Ω : Fin m × Fin n → ℂ) : Prop :=
  ∃ (u : Fin (min m n) → (Fin m → ℂ)) (w : Fin (min m n) → (Fin n → ℂ)),
    Orthonormal ℂ (fun j => (WithLp.toLp 2 (u j) : EuclideanSpace ℂ (Fin m))) ∧
    Orthonormal ℂ (fun j => (WithLp.toLp 2 (w j) : EuclideanSpace ℂ (Fin n))) ∧
    Ω = ∑ j, (Real.rpow ((min m n : ℕ) : ℝ) (-(1 / 2 : ℝ)) : ℂ) •
      (fun p : Fin m × Fin n => u j p.1 * w j p.2)

/-- Equality in the trace bound of Corollary 2. -/
def WitnessOptimalityCriteria.traceCriterion {m n : ℕ}
    (W : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Prop :=
  ∃ Ω, WitnessOptimalityCriteria.maximallyEntangled Ω ∧
    star Ω ⬝ᵥ (W *ᵥ Ω) = -(W.trace / ((min m n : ℕ) : ℂ))

/-- The equivalence asked about by vom Ende and Cichy. -/
def wishpool_target_prop : Prop :=
  ∀ (m n : ℕ) (W : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ),
    WitnessOptimalityCriteria.IsWitness W →
      (WitnessOptimalityCriteria.kernelCriterion W ↔ WitnessOptimalityCriteria.traceCriterion W)
