import Mathlib.Data.Bool.Count
import Mathlib.Order.Lattice.Nat

/-- Rotate the three-letter window at position i one place to the left. -/
def cayleyPy4RotateLeft (i : ℕ) (x : List Bool) : List Bool :=
  x.take i ++ ((x.drop i).take 3).rotate 1 ++ x.drop (i + 3)

/-- Rotate the same window one place to the right. -/
def cayleyPy4RotateRight (i : ℕ) (x : List Bool) : List Bool :=
  x.take i ++ ((x.drop i).take 3).rotate 2 ++ x.drop (i + 3)

/-- A move rotates a window contained in the word, in either direction. -/
def cayleyPy4Step (x y : List Bool) : Prop :=
  ∃ i, i + 3 ≤ x.length ∧ (y = cayleyPy4RotateLeft i x ∨ y = cayleyPy4RotateRight i x)

/-- Reachability from x to y in at most m moves. -/
def cayleyPy4Reach : ℕ → List Bool → List Bool → Prop
  | 0, x, y => y = x
  | m + 1, x, y => cayleyPy4Reach m x y ∨ ∃ z, cayleyPy4Reach m x z ∧ cayleyPy4Step z y

/-- The vertices are words of length N with L zeros, represented by false. -/
def cayleyPy4Vertex (L N : ℕ) (x : List Bool) : Prop :=
  x.length = N ∧ x.count false = L

/-- The central state consists of L zeros followed by N − L ones. -/
def cayleyPy4Center (L N : ℕ) : List Bool :=
  List.replicate L false ++ List.replicate (N - L) true

/-- The least uniform move bound from the central state. -/
noncomputable def cayleyPy4Eccentricity (L N : ℕ) : ℕ :=
  sInf {m | ∀ y, cayleyPy4Vertex L N y → cayleyPy4Reach m (cayleyPy4Center L N) y}

/-- The least uniform move bound for all ordered pairs of vertices. -/
noncomputable def cayleyPy4Diameter (L N : ℕ) : ℕ :=
  sInf {m | ∀ x y, cayleyPy4Vertex L N x → cayleyPy4Vertex L N y → cayleyPy4Reach m x y}

/-- CayleyPy-4, Conjecture 16, inverse-closed k = 3 clause, for both distances
used to measure the graph. Natural number division encodes the ceiling. -/
def wishpool_target_prop : Prop :=
  ∀ L N : ℕ, 2 ≤ L → L ≤ N → 3 < N →
    cayleyPy4Eccentricity L N = (L * (N - L) + 1) / 2 ∧
    cayleyPy4Diameter L N = (L * (N - L) + 1) / 2
