module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.Analysis.Normed.Module.Completion
public import Mathlib.Analysis.Normed.Unbundled.SpectralNorm
public import Mathlib.FieldTheory.IsSepClosed
public import Mathlib.RingTheory.HahnSeries.Summable
public import Mathlib.RingTheory.Localization.FractionRing
public import Mathlib.RingTheory.Valuation.Basic
public import Mathlib.Topology.MetricSpace.Polish

@[expose] public section

namespace Mathoverflow389220

theorem exists_polish_normed_counterexample.{u} (p : ℕ) [Fact p.Prime] :
    ∃ (F : Type u) (_ : Field F) (_ : CharP F p) (_ : MetricSpace F)
      (_ : CompleteSpace F) (_ : PolishSpace F) (_ : IsTopologicalDivisionRing F)
      (F₁ : Subfield F) (z : ℕ → F) (s : F),
      (∀ x y w : F, dist (x + w) (y + w) = dist x y) ∧
      (∀ x y : F, dist (x + y) 0 ≤ max (dist x 0) (dist y 0)) ∧
      (∀ x y : F, dist (x * y) 0 ≤ dist x 0 * dist y 0) ∧
      dist (1 : F) 0 = 1 ∧
      s ≠ 0 ∧ Filter.Tendsto (fun n : ℕ => s ^ n) Filter.atTop (nhds 0) ∧
      Countable F₁ ∧ IsAlgClosed F₁ ∧ Dense (F₁ : Set F) ∧
      IsSepClosed F ∧
      ¬ PerfectField F ∧
      ¬ IsAlgClosed F ∧
      Dense (((frobenius F p).range : Subring F) : Set F) ∧
      (frobenius F p).range ≠ ⊤ ∧
      (∀ m : ℕ, Irreducible (Polynomial.X ^ p - Polynomial.C (z m))) ∧
      (∀ m : ℕ, ∀ y : F, y ^ p ≠ z m) ∧
      (∀ (T : Finset ℕ) (c : ℕ → F) (c₀ : F),
        (∑ m ∈ T, c m ^ p * z m) = c₀ ^ p → ∀ m ∈ T, c m = 0) := sorry

def mathoverflow_389220.{u} : Prop :=
  ∀ (F : Type u) [Field F] [MetricSpace F] [CompleteSpace F] [IsTopologicalDivisionRing F],
    (∀ x y z : F, dist (x + z) (y + z) = dist x y) →
    ∀ F₁ : Subfield F, IsAlgClosed F₁ → Dense (F₁ : Set F) → IsAlgClosed F


theorem not_mathoverflow_389220.{u} : ¬ mathoverflow_389220.{u} := sorry

theorem isAlgClosed_of_dense_krullValuation.{u, v}
    {F : Type u} [Field F] [UniformSpace F] [IsUniformAddGroup F] [CompleteSpace F]
    [(nhds (0 : F)).IsCountablyGenerated]
    {Γ₀ : Type v} [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation F Γ₀)
    (hnhds : ∀ U : Set F, U ∈ nhds (0 : F) ↔ ∃ γ : Γ₀, γ ≠ 0 ∧ ∀ x : F, v x < γ → x ∈ U)
    (F₁ : Subfield F) (hF₁ : IsAlgClosed F₁) (hdense : Dense (F₁ : Set F)) :
    IsAlgClosed F := sorry

theorem perfectField_of_dense_powMulNorm.{u}
    {F : Type u} [Field F] (p : ℕ) [Fact p.Prime] [CharP F p]
    [MetricSpace F] [CompleteSpace F] [IsTopologicalRing F]
    (htrans : ∀ x y z : F, dist (x + z) (y + z) = dist x y)
    (hpow : ∀ x : F, dist (x ^ p) 0 = dist x 0 ^ p)
    (F₁ : Subfield F) (hF₁ : PerfectField F₁) (hdense : Dense (F₁ : Set F)) :
    PerfectField F := sorry

theorem weightedSubfield_isAlgClosed_of_charZero.{u}
    {C : Type u} [NormedField C] [CompleteSpace C] [IsAlgClosed C] [CharZero C]
    (hultra : ∀ u v : C, ‖u + v‖ ≤ max ‖u‖ ‖v‖)
    (A : ℕ → Subfield C) (hA_mono : Monotone A) (hA_alg : ∀ n, IsAlgClosed (A n))
    (W : ℕ → ℝ) (hW_one : ∀ n, 1 ≤ W n) (hW_mono : Monotone W) :
    ∃ (F : Type u) (_ : Field F) (_ : MetricSpace F) (_ : CompleteSpace F)
      (_ : IsTopologicalDivisionRing F) (ι : F →+* C) (F₁ : Subfield F),
      Function.Injective ι ∧
      (∀ x : C, x ∈ ι.fieldRange ↔
        Filter.Tendsto (fun n => W n * sInf (Set.range (fun a : A n => ‖x - (a : C)‖)))
          Filter.atTop (nhds 0)) ∧
      (∀ x y z : F, dist (x + z) (y + z) = dist x y) ∧
      (∀ x y : F, dist (x + y) 0 ≤ max (dist x 0) (dist y 0)) ∧
      (∀ x y : F, dist (x * y) 0 ≤ dist x 0 * dist y 0) ∧
      dist (1 : F) 0 = 1 ∧
      IsAlgClosed F₁ ∧ Dense (F₁ : Set F) ∧ IsAlgClosed F := sorry

end Mathoverflow389220
