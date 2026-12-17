import Mathlib

/-! Godsil and McKay, *Asymptotic Enumeration of Latin Rectangles* (1990),
printed p. 40, the paragraph after the proof of Theorem 6.4.
https://users.cecs.anu.edu.au/~bdm/papers/LatinRectangles.pdf -/

private def LabelledLatinRectangle (k n : ℕ) :=
  { entries : Fin k → Fin n → Fin n //
    (∀ row, Function.Injective (entries row)) ∧
      (∀ col, Function.Injective (fun row => entries row col)) }

private noncomputable def latinRectangleCount (k n : ℕ) : ℕ :=
  Nat.card (LabelledLatinRectangle k n)

private noncomputable def meanOneRowExtensions (k n : ℕ) : ℝ :=
  (latinRectangleCount (k + 1) n : ℝ) / (latinRectangleCount k n : ℝ)

private noncomputable def extensionPowerBase (k n : ℝ) : ℝ :=
  1 - k / n + k / (2 * n ^ 2) - k / (6 * n ^ 3) +
    k * (7 * k - 6) / (24 * n ^ 4) +
    k * (35 * k ^ 2 - 10 * k - 26) / (120 * n ^ 5) +
    k * (210 * k ^ 3 + 75 * k ^ 2 - 464 * k + 180) / (720 * n ^ 6)

/-- The suggested sharper bound for the base of the second expansion. -/
def wishpool_target_prop : Prop :=
  ∀ δ A : ℝ, 0 < δ → 0 < A →
    ∃ C : ℝ, 0 < C ∧ ∃ N : ℕ,
      ∀ n k : ℕ, 0 < n → N ≤ n → k < n →
        (k : ℝ) ≤ A * Real.rpow (n : ℝ) (1 - δ) →
        let P := extensionPowerBase (k : ℝ) (n : ℝ)
        ∃ e : ℝ,
          |e| ≤ C * (k : ℝ) ^ 5 / (n : ℝ) ^ 7 ∧
          0 ≤ P + e ∧
          meanOneRowExtensions k n = (n.factorial : ℝ) * (P + e) ^ n
