import Mathlib

variable {α β : Type*} {R : α → α → Prop} {S : β → β → Prop}

def leeStaecker74OneStep (f g : R →r S) : Prop :=
  ∀ x, S (f x) (g x)

def leeStaecker74HomotopyIn (n : ℕ) (f g : R →r S) : Prop :=
  ∃ h : Fin (n + 1) → (R →r S),
    h 0 = f ∧ h (Fin.last n) = g ∧
      ∀ i : Fin n, leeStaecker74OneStep (h i.castSucc) (h i.succ)

def leeStaecker74Homotopic (f g : R →r S) : Prop :=
  ∃ n, leeStaecker74HomotopyIn n f g

def leeStaecker74HomotopyEquiv (R : α → α → Prop) (S : β → β → Prop) : Prop :=
  ∃ (u : R →r S) (v : S →r R),
    leeStaecker74Homotopic (RelHom.id R) (v.comp u) ∧
      leeStaecker74Homotopic (RelHom.id S) (u.comp v)

abbrev LeeStaecker74Lattice (d : ℕ) := Fin d → ℤ

def leeStaecker74CoordinateAdjacent {d : ℕ} (u : ℕ)
    (x y : LeeStaecker74Lattice d) : Prop :=
  (∀ j, Int.natAbs (x j - y j) ≤ 1) ∧
    (Finset.univ.filter fun j => x j ≠ y j).card ≤ u

abbrev leeStaecker74Adjacent {d : ℕ} (u : ℕ) (X : Set (LeeStaecker74Lattice d)) :
    X → X → Prop :=
  fun x y => leeStaecker74CoordinateAdjacent u x.val y.val

def leeStaecker74OneReducible {d : ℕ} (u : ℕ) (X : Set (LeeStaecker74Lattice d)) : Prop :=
  ∃ (e v : ℕ) (Z : Set (LeeStaecker74Lattice e)) (_ : Finite Z),
    Nat.card Z < Nat.card X ∧
      leeStaecker74HomotopyEquiv (leeStaecker74Adjacent u X) (leeStaecker74Adjacent v Z)

def wishpool_target_prop : Prop :=
  ∀ (u : ℕ) (X : Set (LeeStaecker74Lattice 2)) [Finite X],
    (u = 1 ∨ u = 2) → leeStaecker74OneReducible u X →
      ∃ p : X, leeStaecker74HomotopyEquiv
        (leeStaecker74Adjacent u X) (leeStaecker74Adjacent u (X \ {p.val}))
