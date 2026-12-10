import Mathlib

/-- Conjecture 5.2 of Bluhm, Evert, Klep, Magron and Nechita, arXiv:2512.17706v1. -/
def wishpool_target_prop : Prop :=
  let SquareMatrix (n : ℕ) : Type := Matrix (Fin n) (Fin n) ℝ

  /- The simplex coordinates use 'some j' and the interval coordinate uses 'none'. -/
  let MatrixTuple (k n : ℕ) : Type := Option (Fin k) → SquareMatrix n

  let SymmetricTuple {k n : ℕ} (X : MatrixTuple k n) : Prop :=
    ∀ i a b, X i a b = X i b a

  /- The diagonal blocks of the defining pencil in Eq. (31). -/
  let IsPrimal {k n : ℕ} (X : MatrixTuple k n) : Prop :=
    SymmetricTuple X ∧
      (∀ j : Fin k, (1 - X (some j)).PosSemidef) ∧
      (1 + (Finset.sum (Finset.univ : Finset (Fin k)) (fun j => X (some j)))).PosSemidef ∧
      (1 - X none).PosSemidef ∧
      (1 + X none).PosSemidef

  /- A simplex vertex has all coordinates one, except for the optional coordinate at -k. -/
  let vertexSum {k n : ℕ} (vertex : Option (Fin k))
      (Y : MatrixTuple k n) : SquareMatrix n :=
    Finset.sum (Finset.univ : Finset (Fin k)) fun j =>
      (if vertex = some j then -(k : ℝ) else 1) • Y (some j)

  /- The dual free polytope from Proposition 2.12 and Eqs. (33)–(34). -/
  let IsDual {k n : ℕ} (Y : MatrixTuple k n) : Prop :=
    SymmetricTuple Y ∧
      ∀ vertex : Option (Fin k),
        (1 - vertexSum vertex Y - Y none).PosSemidef ∧
        (1 - vertexSum vertex Y + Y none).PosSemidef

  let gamma (k : ℕ) : ℝ :=
    2 * (k : ℝ) / ((k : ℝ) - 1 + Real.sqrt (1 + (k : ℝ)))

  /- The sum of the coordinatewise Kronecker products. -/
  let tensorSum {k n m : ℕ} (X : MatrixTuple k n) (Y : MatrixTuple k m) :
      Matrix (Fin n × Fin m) (Fin n × Fin m) ℝ :=
    fun a b =>
      Finset.sum (Finset.univ : Finset (Option (Fin k))) fun i =>
        X i a.1 b.1 * Y i a.2 b.2

  let diagonal2 (a b : ℝ) : SquareMatrix 2 :=
    Matrix.diagonal (fun i : Fin 2 => if i = 0 then a else b)

  let offDiagonal2 (c : ℝ) : SquareMatrix 2 :=
    fun i j => if i = j then 0 else c

  let witnessX (k : ℕ) (index : Option (Fin k)) : SquareMatrix 2 :=
    match index with
    | none => offDiagonal2 1
    | some j =>
        if j.val = 0 then diagonal2 1 (-(k : ℝ))
        else if j.val = 1 then diagonal2 (-(k : ℝ)) 1
        else 1

  /- The printed optimizer for k ≥ 2 and the matrix-square optimizer for k = 1. -/
  let witnessY (k : ℕ) (index : Option (Fin k)) : SquareMatrix 2 :=
    match index with
    | none => offDiagonal2 (gamma k / 2)
    | some j =>
        let root := Real.sqrt (1 + (k : ℝ))
        let denominator := 1 + (k : ℝ) + 2 * root
        let a := (1 + root) / denominator
        let b := -(1 / denominator)
        if k = 1 then diagonal2 (1 / root) (-(1 / root))
        else if j.val = 0 then diagonal2 a b
        else if j.val = 1 then diagonal2 b a
        else 0

  ∀ k : ℕ, 1 ≤ k →
    (∀ (n m : ℕ), 0 < n → 0 < m →
      ∀ (X : MatrixTuple k n) (Y : MatrixTuple k m),
        IsPrimal X → IsDual Y →
          (gamma k • (1 : Matrix (Fin n × Fin m) (Fin n × Fin m) ℝ) -
            tensorSum X Y).PosSemidef) ∧
    IsPrimal (witnessX k) ∧ IsDual (witnessY k) ∧
    ∃ v : Fin 2 × Fin 2 → ℝ, v ≠ 0 ∧
      Matrix.mulVec (tensorSum (witnessX k) (witnessY k)) v = (fun a => gamma k * v a)
