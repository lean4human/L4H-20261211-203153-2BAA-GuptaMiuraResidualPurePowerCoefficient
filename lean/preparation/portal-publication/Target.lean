import Mathlib

def wishpool_target_prop : Prop :=
  let residualCount (a b m n : ℕ) : ℕ :=
    let Cell := Fin m × Fin n
    let adjacent (v w : Cell) : Prop :=
      ((v.1.val : ℤ) - w.1.val).natAbs + ((v.2.val : ℤ) - w.2.val).natAbs = 1
    let isMinimum (h : Cell → ℤ) (v : Cell) : Prop :=
      ∀ w, adjacent v w → h w = h v + 1
    let isMaximum (h : Cell → ℤ) (v : Cell) : Prop :=
      ∀ w, adjacent v w → h w = h v - 1
    let minimaShareSide (h : Cell → ℤ) : Prop :=
      (∀ v, isMinimum h v → v.1.val = 0) ∨
      (∀ v, isMinimum h v → v.1.val + 1 = m) ∨
      (∀ v, isMinimum h v → v.2.val = 0) ∨
      (∀ v, isMinimum h v → v.2.val + 1 = n)
    Nat.card {h : Cell → ℤ //
      (∀ v : Cell, v.1.val = 0 → v.2.val = 0 → h v = 0) ∧
      (∀ v w, adjacent v w → (h v - h w).natAbs = 1) ∧
      Nat.card {v : Cell // isMinimum h v} = a ∧
      Nat.card {v : Cell // isMaximum h v} = b ∧
      ¬ minimaShareSide h}
  ∀ d a b : ℕ, 5 ≤ d → 1 ≤ a → 1 ≤ b → a + b = d → a ≤ b →
    ∃ p : MvPolynomial (Fin 2) ℚ,
      (∀ m n : ℕ, 2 * d - 1 ≤ m → 2 * d - 1 ≤ n →
        MvPolynomial.eval (fun i : Fin 2 => if i = 0 then (m : ℚ) else (n : ℚ)) p =
          (residualCount a b m n : ℚ)) ∧
      (show ℚ from by
        let exponent := Finsupp.single (0 : Fin 2) (d - 3)
        let polynomial : AddMonoidAlgebra ℚ (Fin 2 →₀ ℕ) := p
        first
        | exact polynomial.coeff exponent
        | exact polynomial.toFinsupp exponent
        | exact (show (Fin 2 →₀ ℕ) →₀ ℚ from polynomial) exponent) =
        if b - a ≤ 1 then
          8 * (1 + (if a = b then 1 else 0)) / (Nat.factorial (d - 3) : ℚ)
        else 0
