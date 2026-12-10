import Mathlib

open scoped Matrix.Norms.L2Operator

/-- Hermitian adjacency for arcs given by differences in the connection set. -/
def SongLinZeroTransfer.hermAdj (n : ℕ) (C : Finset (ZMod n)) :
    Matrix (ZMod n) (ZMod n) ℂ :=
  Matrix.of fun a b =>
    if b - a ∈ C then Complex.I else if a - b ∈ C then -Complex.I else 0

/-- The transition matrix for the Hermitian adjacency Hamiltonian. -/
noncomputable def SongLinZeroTransfer.propagator {ι : Type*} [Fintype ι] [DecidableEq ι]
    (H : Matrix ι ι ℂ) (t : ℝ) : Matrix ι ι ℂ :=
  letI : NormedAddCommGroup (Matrix ι ι ℂ) := Matrix.instL2OpNormedAddCommGroup
  letI : NormedSpace ℂ (Matrix ι ι ℂ) := Matrix.instL2OpNormedSpace
  letI : NormedRing (Matrix ι ι ℂ) := Matrix.instL2OpNormedRing
  letI : NormedAlgebra ℂ (Matrix ι ι ℂ) := Matrix.instL2OpNormedAlgebra
  NormedSpace.exp (t • ((-Complex.I) • H))

/-- The transition entry vanishes at every nonnegative real time. -/
def SongLinZeroTransfer.ZeroTransfer (n : ℕ) [NeZero n]
    (C : Finset (ZMod n)) (u v : ZMod n) : Prop :=
  ∀ t : ℝ, 0 ≤ t → propagator (hermAdj n C) t u v = 0

def SongLinZeroTransfer.Oriented {n : ℕ} (C : Finset (ZMod n)) : Prop :=
  (0 : ZMod n) ∉ C ∧ ∀ c ∈ C, -c ∉ C

def SongLinZeroTransfer.Connected {n : ℕ} (C : Finset (ZMod n)) : Prop :=
  (SimpleGraph.fromRel fun a b : ZMod n => b - a ∈ C).Connected

/-- Song and Lin, arXiv:2608.10643v1, Conjecture 4.1. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) [NeZero n], n % 4 = 2 → ∀ C : Finset (ZMod n),
    SongLinZeroTransfer.Oriented C → SongLinZeroTransfer.Connected C →
    ∀ v : ZMod n,
      SongLinZeroTransfer.ZeroTransfer n C v 0 ∧
        SongLinZeroTransfer.ZeroTransfer n C 0 v → Odd v.val
