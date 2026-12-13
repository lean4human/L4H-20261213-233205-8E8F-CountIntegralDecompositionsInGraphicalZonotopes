import Mathlib

open scoped BigOperators Pointwise

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

private noncomputable def jiangZhouUnit (v : V) : V → ℝ :=
  fun w => if v = w then 1 else 0

private noncomputable def jiangZhouEdgeSegment : Sym2 V → Set (V → ℝ) :=
  Sym2.lift ⟨fun v w => segment ℝ (jiangZhouUnit v) (jiangZhouUnit w),
    fun v w => segment_symm ℝ (jiangZhouUnit v) (jiangZhouUnit w)⟩

private noncomputable def jiangZhouZonotope (G : SimpleGraph V) : Set (V → ℝ) :=
  letI : Fintype G.edgeSet := Fintype.ofFinite _
  ∑ e : G.edgeSet, jiangZhouEdgeSegment e.val

private def jiangZhouLatticeEmbed (x : V → ℤ) : V → ℝ :=
  fun v => x v

private noncomputable def jiangZhouLatticeExponent (x : V → ℤ) : V →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm fun v => (x v).toNat

private def jiangZhouOrderedDecompositions (G : SimpleGraph V) (k : ℕ) (x : V → ℤ) :=
  {a : Fin k → V → ℤ //
    (∀ i, jiangZhouLatticeEmbed (a i) ∈ jiangZhouZonotope G) ∧ (∑ i, a i) = x}

private abbrev jiangZhouLatticePoint (G : SimpleGraph V) :=
  {a : V → ℤ // jiangZhouLatticeEmbed a ∈ jiangZhouZonotope G}

private def jiangZhouUnorderedDecompositions (G : SimpleGraph V) (k : ℕ) (x : V → ℤ) :=
  {a : Sym (jiangZhouLatticePoint G) k //
    ((a : Multiset (jiangZhouLatticePoint G)).map Subtype.val).sum = x}

private noncomputable def jiangZhouGraphPolynomial (G : SimpleGraph V) : MvPolynomial V ℕ :=
  letI : Fintype G.edgeSet := Fintype.ofFinite _
  ∏ e : G.edgeSet, ∑ v ∈ e.val.toFinset, MvPolynomial.X v

private noncomputable def jiangZhouIndicatorPolynomial {W : Type u}
    (A : Finset (W →₀ ℕ)) : MvPolynomial W ℕ :=
  ∑ a ∈ A, MvPolynomial.monomial a 1

private noncomputable def jiangZhouUnorderedPolynomial {W : Type u}
    (A : Finset (W →₀ ℕ)) (k : ℕ) : MvPolynomial (Option W) ℕ :=
  ∏ a ∈ A, ∑ j : Fin (k + 1), MvPolynomial.monomial (a.optionElim 1) (1 : ℕ) ^ j.val

def wishpool_target_prop : Prop :=
  ∀ (V : Type u) [Fintype V] [DecidableEq V] (G : SimpleGraph V) (k : ℕ) (x : V → ℤ),
    0 < k → jiangZhouLatticeEmbed x ∈ (k : ℝ) • jiangZhouZonotope G →
    let A := (jiangZhouGraphPolynomial G).support
    Nat.card (jiangZhouOrderedDecompositions G k x) =
        (jiangZhouIndicatorPolynomial A ^ k).coeff (jiangZhouLatticeExponent x) ∧
      Nat.card (jiangZhouUnorderedDecompositions G k x) =
        (jiangZhouUnorderedPolynomial A k).coeff ((jiangZhouLatticeExponent x).optionElim k)
