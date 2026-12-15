import Mathlib
import LowerBound.S3Caps

/-!
# S3 node N5, sharp separation (K5)

Lemma Q with separation `σR` instead of `4R` (`tasks/E-in/K5-lean.md`). The interface statements of
`S3Statements` (`CapsExistStatement`, `FreeCapsStatement`, `CapTrisDisjointStatement`, all with `4R`) are kept;
these are additional theorems:

* `capsExist_sep` : for `0 < σR ≤ π/2` there is a `σR`-separated family of `≥ 4/(σR)²` unit vectors
  (same proof as `capsExist_holds`: maximal family, covering bound `4π ≤ #Y·πc²`, `c² ≤ (σR)²`).
* `freeCaps_sep` : Q(ii) needs only `2R`-separation (a defect lies in at most one cap).
* `capTrisDisjoint_sep` : Q(iii) needs only `2R + πr_c`-separation.

With `64r_c ≤ R` (`CapRange`), `σ = 41/20` suffices for both, so the cap count rises from `1/(4R²)` to
`4/((41/20)²R²) = 0.952/R²` (×3.8). Standard axioms only.
-/

noncomputable section

open Finset Real MeasureTheory Metric
open scoped RealInnerProductSpace

namespace SphericalLogEnergy.Strain

open Smale7.ErrorControl.RouteAGL (triAt MemT region)

/-- **Lemma Q(i), separation `s`**: for `0 < s ≤ π/2` there is an `s`-separated (in angle) family of
`≥ 4/s²` unit vectors. -/
theorem capsExist_sep {s : ℝ} (hs0 : 0 < s) (hsπ : s ≤ π / 2) :
    ∃ Y : Finset Space, (∀ y ∈ Y, ‖y‖ = 1) ∧
      (∀ y ∈ Y, ∀ y' ∈ Y, y ≠ y' → s ≤ InnerProductGeometry.angle y y') ∧
      4 / s ^ 2 ≤ (Y.card : ℝ) := by
  have hcos0 : 0 ≤ Real.cos s := Real.cos_nonneg_of_mem_Icc ⟨by linarith, hsπ⟩
  have hcos1 : Real.cos s < 1 := by
    have := Real.cos_lt_cos_of_nonneg_of_le_pi le_rfl (by linarith [Real.pi_pos]) hs0
    rwa [Real.cos_zero] at this
  set c := √(2 - 2 * Real.cos s) with hc
  have hc2' : c ^ 2 = 2 - 2 * Real.cos s := Real.sq_sqrt (by linarith)
  have hc0 : 0 < c := Real.sqrt_pos.mpr (by linarith)
  have hc2 : c ≤ 2 := by nlinarith
  obtain ⟨Y, hY, hcov⟩ := exists_chordSep_cover hc0 hc2
  have p₀ : Point := ⟨EuclideanSpace.single 0 1, by simp⟩
  have hK := cover_card_ge p₀ hc0 hc2 hcov
  refine ⟨Y.map (Function.Embedding.subtype _), ?_, ?_, ?_⟩
  · intro y hy
    obtain ⟨y, -, rfl⟩ := Finset.mem_map.mp hy
    simp
  · intro y hy y' hy' hne
    obtain ⟨y, hyY, rfl⟩ := Finset.mem_map.mp hy
    obtain ⟨y', hyY', rfl⟩ := Finset.mem_map.mp hy'
    have hne' : y ≠ y' := fun h => hne (by rw [h])
    have hd := hY y hyY y' hyY' hne'
    have hun : ∀ z : Point, ‖(z : Space)‖ = 1 := fun z => by simp
    apply le_angle_of_chord (hun y) (hun y') (by linarith [Real.pi_pos])
    rw [← hc2']
    have : dist y y' = ‖(y : Space) - y'‖ := by rw [Subtype.dist_eq, dist_eq_norm]
    rw [this] at hd
    exact pow_le_pow_left₀ hc0.le hd 2
  · rw [Finset.card_map]
    have hcs : c ^ 2 ≤ s ^ 2 := by
      have := Real.one_sub_sq_div_two_le_cos (x := s); rw [hc2']; linarith
    have hπ := Real.pi_pos
    have hK' : 4 ≤ (Y.card : ℝ) * c ^ 2 := by nlinarith
    rw [div_le_iff₀ (by positivity)]
    have : (Y.card : ℝ) * c ^ 2 ≤ (Y.card : ℝ) * s ^ 2 :=
      mul_le_mul_of_nonneg_left hcs (Nat.cast_nonneg _)
    linarith

open Classical in
/-- **Lemma Q(ii) with `2R`-separation.** If `2M ≤ #Y`, at least half of the caps `B(y, R)` are free. -/
theorem freeCaps_sep {N : ℕ} (Z : Fin N → Space) (Y : Finset Space) (R : ℝ)
    (hsep : ∀ y ∈ Y, ∀ y' ∈ Y, y ≠ y' → 2 * R ≤ InnerProductGeometry.angle y y')
    (hM : 2 * Mdef Z ≤ Y.card) :
    Y.card ≤ 2 * (Y.filter fun y => ∀ v ∈ defects Z, R ≤ InnerProductGeometry.angle (Z v) y).card := by
  apply card_le_two_filter Y (Mdef Z) _ hM
  have hbad : ∀ y ∈ Y.filter (fun y => ¬ ∀ v ∈ defects Z, R ≤ InnerProductGeometry.angle (Z v) y),
      ∃ v ∈ defects Z, InnerProductGeometry.angle (Z v) y < R := by
    intro y hy
    have h := (Finset.mem_filter.mp hy).2
    simp only [not_forall, not_le, exists_prop] at h
    exact h
  rcases Finset.eq_empty_or_nonempty
      (Y.filter (fun y => ¬ ∀ v ∈ defects Z, R ≤ InnerProductGeometry.angle (Z v) y)) with he | hne
  · rw [he]; simp
  obtain ⟨y₀, hy₀⟩ := hne
  haveI : Nonempty (Fin N) := ⟨(hbad y₀ hy₀).choose⟩
  choose! f hf using hbad
  have hinj : Set.InjOn f
      (Y.filter (fun y => ¬ ∀ v ∈ defects Z, R ≤ InnerProductGeometry.angle (Z v) y)) := by
    intro y hy y' hy' he
    by_contra hne
    have h1 := (hf y hy).2
    have h2 := (hf y' hy').2
    rw [he] at h1
    have hs := hsep y (Finset.mem_filter.mp hy).1 y' (Finset.mem_filter.mp hy').1 hne
    have tri := InnerProductGeometry.angle_le_angle_add_angle y (Z (f y')) y'
    have e := InnerProductGeometry.angle_comm y (Z (f y'))
    linarith
  exact Finset.card_le_card_of_injOn f (fun y hy => (hf y hy).1) hinj

/-- **Lemma Q(iii) with `2R + πr_c`-separation.** -/
theorem capTrisDisjoint_sep {N : ℕ} {Z : Fin N → Space} (hZ : HullConfig Z) {rc : ℝ}
    (hcov : Covers Z rc) {R : ℝ} {y y' : Space}
    (hyy : 2 * R + π * rc ≤ InnerProductGeometry.angle y y') :
    Disjoint (capTris Z y R) (capTris Z y' R) := by
  classical
  rw [Finset.disjoint_left]
  intro t ht ht'
  unfold capTris at ht ht'
  obtain ⟨hT, p, hp, hpy⟩ := Finset.mem_filter.mp ht
  obtain ⟨-, q, hq, hqy⟩ := Finset.mem_filter.mp ht'
  obtain ⟨w, hw, hnear⟩ := region_near_normal hZ hcov hT
  obtain ⟨hp1, hpw⟩ := hnear p hp
  obtain ⟨hq1, hqw⟩ := hnear q hq
  have hrc0 : 0 ≤ rc := (norm_nonneg _).trans hpw
  have ap := angle_le_chord hp1 hw
  have aq := angle_le_chord hq1 hw
  have hπ0 := Real.pi_pos
  have ap' : InnerProductGeometry.angle p w ≤ π / 2 * rc :=
    ap.trans (mul_le_mul_of_nonneg_left hpw (by positivity))
  have aq' : InnerProductGeometry.angle q w ≤ π / 2 * rc :=
    aq.trans (mul_le_mul_of_nonneg_left hqw (by positivity))
  have t1 := InnerProductGeometry.angle_le_angle_add_angle y p y'
  have t2 := InnerProductGeometry.angle_le_angle_add_angle p w y'
  have t3 := InnerProductGeometry.angle_le_angle_add_angle w q y'
  rw [InnerProductGeometry.angle_comm y p] at t1
  rw [InnerProductGeometry.angle_comm w q] at t3
  linarith

end SphericalLogEnergy.Strain
