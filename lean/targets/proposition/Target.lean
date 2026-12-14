import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (G : Type*) [AddCommGroup G] [Fintype G],
    let Character := Multiplicative G →* ℂˣ
    ∀ (superclasses : Finset (Finset G)) (characterBlocks : Finset (Finset Character)),
      (∀ K ∈ superclasses, K.Nonempty) →
      (∀ g : G, ∃! K : Finset G, K ∈ superclasses ∧ g ∈ K) →
      (∀ X ∈ characterBlocks, X.Nonempty) →
      (∀ χ : Character, ∃! X : Finset Character, X ∈ characterBlocks ∧ χ ∈ X) →
      ((Finset.singleton (0 : G)) ∈ superclasses) →
      (superclasses.card = characterBlocks.card) →
      (∀ K ∈ superclasses, ∀ X ∈ characterBlocks, ∀ g ∈ K, ∀ h ∈ K,
        X.sum (fun χ => (χ (Multiplicative.ofAdd g) : ℂ)) =
          X.sum (fun χ => (χ (Multiplicative.ofAdd h) : ℂ))) →
      ∀ K ∈ superclasses, ∀ X ∈ characterBlocks, ∀ χ ∈ X, ∀ ψ ∈ X,
        K.sum (fun k => (χ (Multiplicative.ofAdd k) : ℂ)) =
          K.sum (fun k => (ψ (Multiplicative.ofAdd k) : ℂ))
