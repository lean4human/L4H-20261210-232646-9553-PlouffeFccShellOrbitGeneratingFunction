import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.RingTheory.PowerSeries.Expand
import Mathlib.RingTheory.PowerSeries.WellKnown

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let L := {x : Fin 3 → ℤ // (∑ i, x i) % 2 = 0}
  let contactGraph : SimpleGraph L :=
    { Adj := fun x y =>
        (|(y.1 0 - x.1 0)| = 1 ∧ |(y.1 1 - x.1 1)| = 1 ∧ y.1 2 = x.1 2) ∨
        (|(y.1 0 - x.1 0)| = 1 ∧ y.1 1 = x.1 1 ∧ |(y.1 2 - x.1 2)| = 1) ∨
        (y.1 0 = x.1 0 ∧ |(y.1 1 - x.1 1)| = 1 ∧ |(y.1 2 - x.1 2)| = 1)
      symm := ⟨by
        intro x y h
        simpa only [abs_sub_comm, eq_comm] using h⟩
      loopless := ⟨by intro x h; simp at h⟩ }
  let origin : L := ⟨(0 : Fin 3 → ℤ), by simp⟩
  let d (x : L) : ℕ := contactGraph.dist origin x
  let W : Subgroup (Equiv.Perm (Fin 3 → ℤ)) :=
    { carrier := {w | ∃ (p : Equiv.Perm (Fin 3)) (s : Fin 3 → ℤ),
        (∀ i, s i = 1 ∨ s i = -1) ∧ ∀ x i, w x i = s i * x (p i)}
      one_mem' := ⟨1, fun _ => 1, fun _ => Or.inl rfl, by intros; simp⟩
      mul_mem' := by
        rintro w v ⟨p, s, hs, hw⟩ ⟨q, t, ht, hv⟩
        refine ⟨p.trans q, fun i => s i * t (p i), ?_, ?_⟩
        · intro i
          rcases hs i with h | h <;> rcases ht (p i) with h' | h' <;> simp [h, h']
        · intro x i
          change w (v x) i = _
          rw [hw, hv]
          simp [mul_assoc]
      inv_mem' := by
        rintro w ⟨p, s, hs, hw⟩
        refine ⟨p.symm, fun i => s (p.symm i), fun i => hs _, ?_⟩
        intro x i
        have h := hw (w.symm x) (p.symm i)
        simp only [Equiv.apply_symm_apply] at h
        change w.symm x i = _
        rcases hs (p.symm i) with he | he <;> simp_all }
  let norm (x : Fin 3 → ℤ) (i : Fin 3) : ℕ := (x i).natAbs
  have parityNorm (x : Fin 3 → ℤ) :
      (∑ i, x i) % 2 = ((∑ i, norm x i : ℕ) : ℤ) % 2 := by
    simp only [Fin.sum_univ_three, Nat.cast_add, norm, Int.natCast_natAbs]
    rcases le_total 0 (x 0) with h0 | h0 <;>
      rcases le_total 0 (x 1) with h1 | h1 <;>
        rcases le_total 0 (x 2) with h2 | h2 <;>
          simp only [abs_of_nonneg, abs_of_nonpos, h0, h1, h2] <;> omega
  let latticeAction : MulAction W L :=
    { smul := fun w x => ⟨w.1 x.1, by
        obtain ⟨p, s, hs, hw⟩ := w.2
        have hp : norm (w.1 x.1) = norm x.1 ∘ p := by
          funext i
          dsimp only [norm, Function.comp_apply]
          rw [hw]
          rcases hs i with h | h <;> simp [h]
        rw [parityNorm, hp]
        simp only [Function.comp_apply]
        rw [Equiv.sum_comp, ← parityNorm]
        exact x.2⟩
      one_smul := fun x => Subtype.ext (by rfl)
      mul_smul := fun w v x => Subtype.ext (by rfl) }
  let Shell (n : ℕ) := {x : L // d x = n}
  let A (n : ℕ) : ℕ :=
    Nat.card (Quotient ((@MulAction.orbitRel (↥W) L inferInstance latticeAction).comap
      (Subtype.val : Shell n → L)))
  (1 - PowerSeries.X) * (1 - PowerSeries.X ^ 2)^2 * (1 - PowerSeries.X ^ 3) *
    (PowerSeries.mk fun n => (A n : ℤ)) = 1 - PowerSeries.X ^ 5
