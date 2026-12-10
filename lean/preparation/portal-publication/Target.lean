import Mathlib

def wishpool_target_prop : Prop :=
  let pellPair : ℕ → ℕ × ℕ :=
    Nat.rec (motive := fun _ => ℕ × ℕ) (0, 1)
      (fun _ pair => (pair.2, 2 * pair.2 + pair.1))
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 2 ≤ N ∧
    ∀ n : ℕ, N ≤ n →
      let C : Matrix (Fin n) (Fin n) ℝ :=
        Matrix.circulant (fun k : Fin n => ((pellPair (n - 1 - k.val)).1 : ℝ))
      |Matrix.permanent C / Matrix.det C - 1| < ε
