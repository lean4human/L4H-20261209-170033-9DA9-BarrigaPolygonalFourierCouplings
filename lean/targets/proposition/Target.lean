import Mathlib

open scoped Matrix.Norms.Operator

/-- The unitary-normalized DFT with the negative sign convention of Eq. (4). -/
noncomputable def BarrigaPolygonalFourier.fourier (N : ℕ) :
    Matrix (Fin N) (Fin N) ℂ := fun j k =>
  Complex.exp (-((2 : ℕ) * Real.pi * Complex.I * (j : ℕ) * (k : ℕ)) / N) / Real.sqrt N

/-- The real, symmetric, zero-diagonal circulant of Eq. (23). -/
def BarrigaPolygonalFourier.IsPolygonalCoupling {N : ℕ} [NeZero N]
    (C : Matrix (Fin N) (Fin N) ℝ) : Prop :=
  ∃ c : Fin N → ℝ, c 0 = 0 ∧ (∀ l, c (-l) = c l) ∧ ∀ i j, C i j = c (j - i)

/-- A phase shifter is diagonal with entries of modulus one. -/
def BarrigaPolygonalFourier.IsUnimodularDiagonal {N : ℕ}
    (Φ : Matrix (Fin N) (Fin N) ℂ) : Prop :=
  ∃ z : Fin N → ℂ, (∀ j, ‖z j‖ = 1) ∧ Φ = Matrix.diagonal z

/-- Barriga et al., §II.B. One all-to-all circulant evolution with input and
output phase shifters realizes the DFT in every positive dimension. -/
def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) [NeZero N], ∃ C : Matrix (Fin N) (Fin N) ℝ,
    BarrigaPolygonalFourier.IsPolygonalCoupling C ∧ (∀ i j, i ≠ j → C i j ≠ 0) ∧
    ∃ Φout Φin : Matrix (Fin N) (Fin N) ℂ,
      BarrigaPolygonalFourier.IsUnimodularDiagonal Φout ∧
      BarrigaPolygonalFourier.IsUnimodularDiagonal Φin ∧
      Φout * NormedSpace.exp ((-Complex.I) • C.map (fun x : ℝ => (x : ℂ))) * Φin =
        BarrigaPolygonalFourier.fourier N
