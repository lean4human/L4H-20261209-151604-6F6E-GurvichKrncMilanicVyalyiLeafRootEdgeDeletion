import Mathlib

/-- The two distinct new endpoints of an extension of the given copy. -/
private def Extension {V : Type} {G : SimpleGraph V} {n : ℕ} {H : SimpleGraph (Fin n)}
    (f : SimpleGraph.Copy H G) (s t : Fin n) (x y : V) : Prop :=
  x ∉ Set.range f ∧ y ∉ Set.range f ∧ x ≠ y ∧ G.Adj (f s) x ∧ G.Adj (f t) y

private def Avoidable {V : Type} {G : SimpleGraph V} {n : ℕ} {H : SimpleGraph (Fin n)}
    (f : SimpleGraph.Copy H G) (s t : Fin n) : Prop :=
  ∀ x y, (h : Extension f s t x y) →
    (G.induce (Set.range f)ᶜ).Reachable ⟨x, h.1⟩ ⟨y, h.2.1⟩

private def Inherent {n : ℕ} (H : SimpleGraph (Fin n)) (s t : Fin n) : Prop :=
  ∀ (m : ℕ) (G : SimpleGraph (Fin m)),
    Nonempty (SimpleGraph.Copy H G) → ∃ f : SimpleGraph.Copy H G, Avoidable f s t

/-- Gurvich–Krnc–Milanič–Vyalyi Conjecture 6.4 in the finite graph setting. -/
noncomputable def wishpool_target_prop : Prop := by
  classical
  exact ∀ (n : ℕ) (H : SimpleGraph (Fin n)) (s t u : Fin n),
    H.degree s ≤ H.degree t → s ≠ t → (∀ v, H.Adj s v ↔ v = u) → Inherent H s t →
      Inherent (H.deleteEdges {Sym2.mk (s, u)}) s t
