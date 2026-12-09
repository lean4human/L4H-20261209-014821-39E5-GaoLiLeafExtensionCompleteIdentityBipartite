import Mathlib.Combinatorics.SimpleGraph.Bipartite
import Mathlib.Combinatorics.SimpleGraph.LapMatrix

/-- The new vertex is `none`, and its only neighbor is `some v`. -/
def gaoLiAttachLeaf {V : Type} (G : SimpleGraph V) (v : V) : SimpleGraph (Option V) where
  Adj a b := match a, b with
    | some x, some y => G.Adj x y
    | none, some y => y = v
    | some x, none => x = v
    | none, none => False
  symm.symm := by
    intro a b h
    cases a <;> cases b
    · exact h
    · exact h
    · exact h
    · exact G.adj_symm h
  loopless.irrefl := by
    intro a
    cases a with
    | none => exact id
    | some x => exact G.loopless.irrefl x

/-- A configuration assigns a natural number of chips to each nonsink vertex. -/
abbrev gaoLiChipConfig {V : Type} (s : V) := {v : V // v ≠ s} → ℕ

def gaoLiStable {V : Type} [Fintype V] (G : SimpleGraph V) (s : V)
    (c : gaoLiChipConfig s) : Prop := by
  classical
  exact ∀ v, c v < G.degree v.val

/-- One active nonsink vertex fires. An edge to the sink contributes to the cost
of firing, and the chip sent along that edge leaves the configuration. -/
def gaoLiLegalFire {V : Type} [Fintype V] (G : SimpleGraph V) (s : V)
    (c d : gaoLiChipConfig s) : Prop := by
  classical
  exact ∃ v, G.degree v.val ≤ c v ∧ ∀ w,
    d w = if w = v then c w - G.degree v.val
          else if G.Adj v.val w.val then c w + 1 else c w

/-- A stable configuration is recurrent if every stable configuration can reach it
after adding chips and performing a finite sequence of legal firings. The identity
is the recurrent configuration in the image of the reduced integer Laplacian. -/
def gaoLiRecurrentIdentity {V : Type} [Fintype V] (G : SimpleGraph V) (s : V)
    (c : gaoLiChipConfig s) : Prop := by
  classical
  exact gaoLiStable G s c ∧
    (∀ d : gaoLiChipConfig s, gaoLiStable G s d → ∃ e : gaoLiChipConfig s,
      Relation.ReflTransGen (gaoLiLegalFire G s) (fun v => d v + e v) c) ∧
    (∃ f : {v : V // v ≠ s} → ℤ, ∀ v : {v : V // v ≠ s},
      (c v : ℤ) = Finset.univ.sum fun w : {w : V // w ≠ s} =>
        G.lapMatrix ℤ v.val w.val * f w)

/-- One full configuration restricts to the recurrent identity for every sink. -/
def gaoLiCompleteIdentity {V : Type} [Fintype V] (G : SimpleGraph V) : Prop :=
  ∃ c : V → ℕ, ∀ s : V, gaoLiRecurrentIdentity G s (fun v => c v.val)

/-- Gao–Li, arXiv:2008.10079v1, Conjecture 5.3, p. 21. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [Nontrivial V] (G : SimpleGraph V),
    G.Connected → (∀ v : V, gaoLiCompleteIdentity (gaoLiAttachLeaf G v)) → G.IsBipartite
