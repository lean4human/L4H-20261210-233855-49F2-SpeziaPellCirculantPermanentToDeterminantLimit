-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Permanental.SpeziaA392131PellCirculantRatio

open D5.S1.Recurrence.PellCompanionGcd (P)

theorem wishpool_solution : wishpool_target_prop := by
  let pellPair : ℕ → ℕ × ℕ :=
    Nat.rec (motive := fun _ => ℕ × ℕ) (0, 1)
      (fun _ pair => (pair.2, 2 * pair.2 + pair.1))
  have hPair (n : ℕ) : pellPair n = (P n, P (n + 1)) := by
    induction n with
    | zero => rfl
    | succ n ih =>
        change ((pellPair n).2, 2 * (pellPair n).2 + (pellPair n).1) =
          (P (n + 1), P (n + 2))
        rw [ih] <;> rfl
  have hPell : (fun n => (pellPair n).1) = P :=
    funext (fun n => congrArg Prod.fst (hPair n))
  let ratioLimit (pell : ℕ → ℕ) : Prop :=
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 2 ≤ N ∧
      ∀ n : ℕ, N ≤ n →
        let C : Matrix (Fin n) (Fin n) ℝ :=
          Matrix.circulant (fun k : Fin n => (pell (n - 1 - k.val) : ℝ))
        |Matrix.permanent C / Matrix.det C - 1| < ε
  have hLimit : ratioLimit P :=
    D5.S3.Combinatorics.Permanental.SpeziaA392131PellCirculantRatio.result
  exact (congrArg ratioLimit hPell).mpr hLimit
