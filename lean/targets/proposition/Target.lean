import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Finite.Defs
import Mathlib.Data.List.Basic

universe u

/-- Keep the occurrences of the two specified letters in their original order. -/
def AdamsonUniformHierarchy.twoProjection {V : Type*} [DecidableEq V]
    (a b : V) (w : List V) : List V :=
  w.filter fun z => z == a || z == b

/-- Definition 14 of Adamson et al., using the adjacency test of Definition 1. -/
def AdamsonUniformHierarchy.inClass {V : Type*} [DecidableEq V]
    (k : ℕ) (G : SimpleGraph V) : Prop :=
  0 < k ∧ ∃ w v : List V, (∀ a, w.count a = k) ∧ (∀ a, v.count a = k) ∧
    ∀ a b, a ≠ b →
      (G.Adj a b ↔
        AdamsonUniformHierarchy.twoProjection a b w =
          AdamsonUniformHierarchy.twoProjection a b v)

/-- Conjecture 31 of arXiv:2605.27183v1. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 0 < k →
    (∀ (V : Type u) [Finite V] [DecidableEq V] (G : SimpleGraph V),
      AdamsonUniformHierarchy.inClass k G → AdamsonUniformHierarchy.inClass (k + 1) G) ∧
    (∃ (V : Type) (_ : Finite V) (decEq : DecidableEq V) (G : SimpleGraph V),
      @AdamsonUniformHierarchy.inClass V decEq (k + 1) G ∧
        ¬ @AdamsonUniformHierarchy.inClass V decEq k G)
