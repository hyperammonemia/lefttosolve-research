import Mathlib

/-!
Bi-Lipschitz mappings, MathOverflow question 440895, posed by Piotr Hajłasz.
https://mathoverflow.net/questions/440895

In positive dimension both maps are bi-Lipschitz onto their images.
On a nonempty open subset of the open ball the replacement agrees with a
smooth diffeomorphism onto an open subset of Euclidean space.
-/

namespace OMA.S_mo_440895

open scoped ContDiff

abbrev Space (n : ℕ) := EuclideanSpace ℝ (Fin n)

abbrev ClosedUnitBall (n : ℕ) := ↥(Metric.closedBall (0 : Space n) 1)

def BiLipschitz {n : ℕ} (f : ClosedUnitBall n → Space n) : Prop :=
  ∃ K L : NNReal, LipschitzWith K f ∧ AntilipschitzWith L f

theorem main :
    ∀ (n : ℕ), 0 < n → ∀ f : ClosedUnitBall n → Space n, BiLipschitz f →
      ∃ g : ClosedUnitBall n → Space n, BiLipschitz g ∧
        (∀ x : ClosedUnitBall n, x.val ∈ Metric.sphere (0 : Space n) 1 → g x = f x) ∧
        ∃ e : OpenPartialHomeomorph (Space n) (Space n),
          e.source.Nonempty ∧ e.source ⊆ Metric.ball (0 : Space n) 1 ∧
          ContDiffOn ℝ ∞ e e.source ∧ ContDiffOn ℝ ∞ e.symm e.target ∧
          ∀ x : ClosedUnitBall n, x.val ∈ e.source → g x = e x.val := by
  sorry

end OMA.S_mo_440895
