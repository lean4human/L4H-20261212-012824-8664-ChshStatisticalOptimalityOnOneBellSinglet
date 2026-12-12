import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    let Effect := Matrix (Fin 2) (Fin 2) ℂ
    let Measurement (m : ℕ) (r : Fin m → ℕ) := (a : Fin m) → Fin (r a) → Effect
    let positiveEffect (E : Effect) : Prop :=
      (∀ i j, E j i = star (E i j)) ∧
      ∀ v : Fin 2 → ℂ,
        0 ≤ (Finset.univ.sum (fun i => Finset.univ.sum (fun j =>
          star (v i) * E i j * v j))).re
    let isMeasurement (m : ℕ) (r : Fin m → ℕ) (E : Measurement m r) : Prop :=
      ∀ a, (∀ x, positiveEffect (E a x)) ∧ (Finset.univ.sum (E a)) = (1 : Effect)
    let born (E F : Effect) : ℝ :=
      ((E 0 0 * F 1 1 + E 1 1 * F 0 0 - E 0 1 * F 1 0 - E 1 0 * F 0 1) / 2).re
    let divergence (ι : Type) [Fintype ι] (q p : ι → ℝ) : EReal :=
      if ∀ z, p z = 0 → q z = 0 then
        ((Finset.univ.sum (fun z => q z * Real.log (q z / p z)) / Real.log 2 : ℝ) : EReal)
      else ⊤
    let strength (m n : ℕ) (r : Fin m → ℕ) (s : Fin n → ℕ)
        (q : (a : Fin m) → (b : Fin n) → Fin (r a) → Fin (s b) → ℝ) : EReal :=
      ⨆ α : stdSimplex ℝ (Fin m), ⨆ β : stdSimplex ℝ (Fin n),
        ⨅ μ : stdSimplex ℝ (((a : Fin m) → Fin (r a)) × ((b : Fin n) → Fin (s b))),
          let Trial := (Sigma fun a : Fin m => Fin (r a)) × (Sigma fun b : Fin n => Fin (s b))
          let localProb (z : Trial) : ℝ :=
            Finset.univ.sum (fun t : ((a : Fin m) → Fin (r a)) × ((b : Fin n) → Fin (s b)) =>
              if t.1 z.1.1 = z.1.2 ∧ t.2 z.2.1 = z.2.2 then μ.val t else 0)
          let settingProb (z : Trial) : ℝ := α.val z.1.1 * β.val z.2.1
          divergence Trial
            (fun z => settingProb z * q z.1.1 z.2.1 z.1.2 z.2.2)
            (fun z => settingProb z * localProb z)
    let twoOutcomes : Fin 2 → ℕ := fun _ => 2
    let chsh (a b x y : Fin 2) : ℝ :=
      if (x = y ↔ ¬ (a = 1 ∧ b = 1)) then 1 / 4 + Real.sqrt 2 / 8
      else 1 / 4 - Real.sqrt 2 / 8
    (∃ E F : Measurement 2 twoOutcomes,
      isMeasurement 2 twoOutcomes E ∧ isMeasurement 2 twoOutcomes F ∧
      ∀ a b x y, born (E a x) (F b y) = chsh a b x y) ∧
    ∀ (m n : ℕ), 0 < m → 0 < n →
      ∀ (r : Fin m → ℕ) (s : Fin n → ℕ), (∀ a, 0 < r a) → (∀ b, 0 < s b) →
      ∀ (E : Measurement m r) (F : Measurement n s),
        isMeasurement m r E → isMeasurement n s F →
        strength m n r s (fun a b x y => born (E a x) (F b y)) ≤
          strength 2 2 twoOutcomes twoOutcomes chsh
