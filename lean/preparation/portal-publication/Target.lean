import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [Finite G],
    ∀ π : Set ℕ, (∀ p : ℕ, p ∈ π → p.Prime) → π.Nonempty →
      let piElements : Set G :=
        {y | ∀ p : ℕ, p.Prime → p ∣ orderOf y → p ∈ π}
      let piCore : Subgroup G :=
        sSup {N : Subgroup G | N.Normal ∧ (∀ p : ℕ, p.Prime → p ∣ Nat.card N → p ∈ π)}
      ∀ x : G, x ∈ piElements → x ∉ piCore →
        ∃ q : ℕ, q.Prime ∧ q ∣ orderOf x ∧
          (∀ p : ℕ, p.Prime → p ∣ orderOf x → q ≤ p) ∧
          (Nat.card {y : G // y ∈ piElements ∧ y ∈ Subgroup.centralizer ({x} : Set G)} : ℚ) /
            (Nat.card {y : G // y ∈ piElements} : ℚ) ≤ 1 / (q : ℚ)
