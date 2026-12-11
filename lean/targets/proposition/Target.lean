import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 3 ≤ n → ∀ v : Fin n → ℝ × ℝ,
    let next : Fin n → Fin n := fun i =>
      ⟨(i.val + 1) % n, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩
    let subtract : (ℝ × ℝ) → (ℝ × ℝ) → ℝ × ℝ := fun p q =>
      (p.1 - q.1, p.2 - q.2)
    let determinant : (ℝ × ℝ) → (ℝ × ℝ) → ℝ := fun p q =>
      p.1 * q.2 - p.2 * q.1
    let edgeDet : Fin n → Fin n → ℝ := fun i j =>
      determinant (subtract (v (next i)) (v i)) (subtract (v j) (v i))
    let ordered : Prop :=
      Function.Injective v ∧
        ((∀ i j : Fin n, j ≠ i → j ≠ next i → 0 < edgeDet i j) ∨
         (∀ i j : Fin n, j ≠ i → j ≠ next i → edgeDet i j < 0))
    let distanceSquared : (ℝ × ℝ) → (ℝ × ℝ) → ℝ := fun p q =>
      (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2
    let cyclic : Prop :=
      ∃ (center : ℝ × ℝ) (radius : ℝ),
        0 < radius ∧ ∀ i : Fin n, distanceSquared (v i) center = radius ^ 2
    let side : Fin n → ℝ := fun i =>
      Real.sqrt (distanceSquared (v (next i)) (v i))
    let perimeter : ℝ := Finset.sum Finset.univ side
    let area : ℝ :=
      abs (Finset.sum Finset.univ (fun i : Fin n => determinant (v i) (v (next i)))) / 2
    let pseudoArea : ℝ :=
      perimeter ^ 2 / 4 *
        Real.sqrt (Finset.prod Finset.univ (fun i : Fin n => 1 - 2 * side i / perimeter))
    let ratio : ℝ := area / pseudoArea
    ordered → cyclic → Real.exp 1 / Real.pi ≤ ratio ∧ ratio ≤ 1
