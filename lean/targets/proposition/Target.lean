import Mathlib

open MeasureTheory ProbabilityTheory
open scoped BigOperators

/-- All absolute moments exist; integrability makes each source expectation genuine. -/
def MPSCumulantNonvanishing.AllMoments (μ : Measure ℝ) : Prop :=
  ∀ n : ℕ, Integrable (fun x : ℝ => x ^ n) μ

/-- Definition 2.1, expressed for the law of the random variable on the real line. -/
def MPSCumulantNonvanishing.SMD (μ : Measure ℝ) : Prop :=
  Measure.map (fun x : ℝ => -x) μ = μ ∧
  MPSCumulantNonvanishing.AllMoments μ ∧
  ∀ (ν : Measure ℝ), IsProbabilityMeasure ν → MPSCumulantNonvanishing.AllMoments ν →
    (∀ n : ℕ, 1 ≤ n → moment id n μ = moment id n ν) → μ = ν

/-- Definition 2.3: K_n = (-i)^n (log φ)^(n)(0).
For a probability law φ(0)=1; the principal complex logarithm agrees with the
local logarithm at 1. The real part selects the real cumulant. -/
noncomputable def MPSCumulantNonvanishing.cumulant (μ : Measure ℝ) (n : ℕ) : ℝ :=
  (((-Complex.I) ^ n) *
    iteratedDeriv n (fun t : ℝ => Complex.log (charFun μ t)) 0).re

/-- D_j shifts one factor T_i to T_(i+j), extended linearly. -/
noncomputable def MPSCumulantNonvanishing.shiftDerivative (j : ℕ) (P : MvPolynomial ℕ ℝ) :
    MvPolynomial ℕ ℝ :=
  ∑ i ∈ P.vars, MvPolynomial.X (i + j) * MvPolynomial.pderiv i P

/-- Definition 3.8: L = (D_1^2 - D_2)/2. -/
noncomputable def MPSCumulantNonvanishing.sourceL (P : MvPolynomial ℕ ℝ) : MvPolynomial ℕ ℝ :=
  MvPolynomial.C (1 / 2 : ℝ) *
    (MPSCumulantNonvanishing.shiftDerivative 1 (MPSCumulantNonvanishing.shiftDerivative 1 P) -
      MPSCumulantNonvanishing.shiftDerivative 2 P)

/-- Definition 3.8, expanded formula for H on monomials, extended linearly. -/
noncomputable def MPSCumulantNonvanishing.sourceH (P : MvPolynomial ℕ ℝ) : MvPolynomial ℕ ℝ :=
  ∑ i ∈ P.vars,
    (MvPolynomial.C (-1 / 2 : ℝ) *
      ∑ l ∈ Finset.Ico 1 i,
        MvPolynomial.C (Nat.choose i l : ℝ) *
          MvPolynomial.X (1 + l) * MvPolynomial.X (1 + i - l)) *
      MvPolynomial.pderiv i P

/-- Lemma 3.4: A_n = -sum_(k=1)^(n-1) binom(n,k) T_(1+k) T_(1+n-k) T_n. -/
noncomputable def MPSCumulantNonvanishing.sourceA (n : ℕ) : MvPolynomial ℕ ℝ :=
  -(∑ k ∈ Finset.Ico 1 n,
    MvPolynomial.C (Nat.choose n k : ℝ) *
      MvPolynomial.X (1 + k) * MvPolynomial.X (1 + n - k) * MvPolynomial.X n)

/-- R_2 and R_3 are displayed in §1.2. Subsequent R_n obey Lemma 3.4. -/
def MPSCumulantNonvanishing.IsSourceSequence (R : ℕ → MvPolynomial ℕ ℝ) : Prop :=
  R 2 = 0 ∧
  R 3 = -MvPolynomial.C (2 : ℝ) * MvPolynomial.X 2 ^ 3 ∧
  ∀ n : ℕ, 3 ≤ n →
    R (n + 1) = MPSCumulantNonvanishing.sourceA n + MPSCumulantNonvanishing.sourceL (R n) +
      MPSCumulantNonvanishing.sourceH (R n)

/-- The coefficient of T_n^1, leaving the other indeterminates unchanged. -/
noncomputable def MPSCumulantNonvanishing.linearCoefficient (n : ℕ) (P : MvPolynomial ℕ ℝ) :
    MvPolynomial ℕ ℝ :=
  ∑ d ∈ P.support,
    let c := P.coeff d
    if d n = 1 then MvPolynomial.monomial (d.erase n) c else 0

/-- The source's a_n: the coefficient of T_n in R_(n+1). -/
noncomputable def MPSCumulantNonvanishing.coefficientForm (R : ℕ → MvPolynomial ℕ ℝ) (n : ℕ) :
    MvPolynomial ℕ ℝ :=
  MPSCumulantNonvanishing.linearCoefficient n (R (n + 1))

/-- Remark 3.31 with condition (star) of Theorem 2.12.
The existential conjunct prevents vacuous quantification over source sequences.
The law formulation includes every real random variable in the stated domain. -/
def wishpool_target_prop : Prop :=
  (∃ R : ℕ → MvPolynomial ℕ ℝ, MPSCumulantNonvanishing.IsSourceSequence R) ∧
  ∀ (R : ℕ → MvPolynomial ℕ ℝ), MPSCumulantNonvanishing.IsSourceSequence R →
    ∀ (μ : Measure ℝ), IsProbabilityMeasure μ → MPSCumulantNonvanishing.SMD μ →
      ∀ m : ℕ, 3 ≤ m →
        MvPolynomial.eval (MPSCumulantNonvanishing.cumulant μ)
          (MPSCumulantNonvanishing.coefficientForm R (2 * m)) ≠ 0
