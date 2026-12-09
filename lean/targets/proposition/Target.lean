import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.Ring.Equiv
import Mathlib.Algebra.Ring.Submonoid.Pointwise

open scoped Pointwise

universe u v

/-- The first sentence of Mesyan's Question 33 for two rings of the same odd prime characteristic. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ), p.Prime → p ≠ 2 →
    ∀ (R : Type u) (S : Type v) [Ring R] [Ring S] [CharP R p] [CharP S p],
      (∃ f : AddSubmonoid R ≃o AddSubmonoid S,
        ∀ A B : AddSubmonoid R, f (A * B) = f A * f B) →
      Nonempty (R ≃+* S)
