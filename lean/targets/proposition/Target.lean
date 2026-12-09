import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series

open scoped BigOperators

/-- The C*-algebraic cosine from Definition 4.1. -/
noncomputable def cstarNovakCos {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
    (x : A) : A :=
  (2 : ℂ)⁻¹ • (NormedSpace.exp (Complex.I • x) +
    NormedSpace.exp (-(Complex.I • x)))

/-- The coordinate factors are multiplied in increasing order. -/
noncomputable def cstarNovakEntry {A : Type*} [CStarAlgebra A] (n d : ℕ)
    (x : Fin n → Fin d → A) (j k : Fin n) : A :=
  (List.ofFn fun l => (2 : ℂ)⁻¹ • (1 + cstarNovakCos (x j l - x k l))).prod -
    ((n : ℂ)⁻¹) • 1

/-- Matrix positivity for the paper's left-linear A-valued inner product. -/
def cstarNovakPositiveMatrix {A : Type*} [CStarAlgebra A] [PartialOrder A]
    {n : ℕ} (M : Fin n → Fin n → A) : Prop :=
  (∀ j k, star (M j k) = M k j) ∧
    ∀ v : Fin n → A, 0 ≤ ∑ j, ∑ k, M j k * v k * star (v j)

/-- Krishna's C*-algebraic Novak conjecture in Type 0. -/
def wishpool_target_prop : Prop :=
  ∀ (A : Type) [CStarAlgebra A] [PartialOrder A] [StarOrderedRing A]
    (n d : ℕ), 2 ≤ n → 2 ≤ d → ∀ x : Fin n → Fin d → A,
    (∀ j l, IsSelfAdjoint (x j l)) → cstarNovakPositiveMatrix (cstarNovakEntry n d x)
