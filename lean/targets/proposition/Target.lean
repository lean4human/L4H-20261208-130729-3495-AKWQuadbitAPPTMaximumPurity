import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.UnitaryGroup

open Matrix
open scoped ComplexOrder

/-- Transpose the second local factor in the computational product basis. -/
def quadbitPartialTranspose
    (rho : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ) :
    Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ :=
  fun i j => rho (i.1, j.2) (j.1, i.2)

/-- Positivity under partial transpose after every global unitary on the tensor product. -/
def quadbitAPPT (rho : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ) : Prop :=
  ∀ U : Matrix.unitaryGroup (Fin 4 × Fin 4) ℂ,
    (quadbitPartialTranspose (U.val * rho * U.valᴴ)).PosSemidef

/-- Conjecture 6.7 of arXiv:2608.03390v2 for local dimensions four and four. -/
def wishpool_target_prop : Prop :=
  (∀ rho : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ,
    (rho.PosSemidef ∧ rho.trace = 1) → quadbitAPPT rho →
      (rho * rho).trace.re ≤ (2 / 27 : ℝ)) ∧
  (sSup {p : ℝ | ∃ rho : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ,
    (rho.PosSemidef ∧ rho.trace = 1) ∧ quadbitAPPT rho ∧
      (rho * rho).trace.re = p} = (2 / 27 : ℝ)) ∧
  ∃ rho : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ,
    rho = diagonal (fun ij : Fin 4 × Fin 4 =>
      if ij = (0, 0) then (1 / 6 : ℂ) else (1 / 18 : ℂ)) ∧
    (rho.PosSemidef ∧ rho.trace = 1) ∧ quadbitAPPT rho ∧
    (rho * rho).trace.re = (2 / 27 : ℝ)
