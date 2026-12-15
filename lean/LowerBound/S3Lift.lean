import Mathlib
import LowerBound.S3Statements
import LowerBound.S3Fan
import LowerBound.S3Caps

/-!
# S3 node N6: Lemma 4.1 in discrete form (framed stars, word lifting, case (A′) by edge paths)

Tree L3-lean, wave 2 (`tasks/E-in/S3-lean-blueprint.md` §2 N6, §3 S-A; notes
`tasks/E-in/W2-lift-lean.md`). Discharges `LiftDichotomyStatement (1/15) (1/8)`.

* **Frames.** A frame `F = (v, φ)` is a vertex `v` with an injective cyclic labelling `φ : Fin 6 → Fin N`
  of its neighbours such that the triangles of `T` at `v` are exactly the six sets `{v, φ k, φ (k+1)}`
  (`Valid`, the `LatStar` shape). A degree-6 vertex carries a frame (`exists_valid`, from N3's
  `LinkCycleStatement`). Two frames at one vertex agreeing at two consecutive labels are equal
  (`valid_unique`).
* **Transport.** `step F j` moves to the neighbour `φ j`, with the frame determined by `ψ (j+3) = v`,
  `ψ (j+2) = φ (j+1)`. Local flatness: backtracking (`step_back`), lattice triangles (`step_tri`,
  `step_tri'`), hence all steps commute (`step_comm`) as long as the frames met are valid (`Good`).
* **Lift.** `Lift F₀ (a, b) = ipw (ipw F₀ 0 a) 1 b` (two-leg lattice word); `lift_add_dir`:
  `Lift (ξ + d_k) = step (Lift ξ) k` on the budget where all frames are valid.
* **Case (A′) by edge paths.** `walk_bound` (loop erasure): a vertex walk of `n` steps has chord
  displacement `≤ ℓ·n + D·#(distinct long steps)`. Long edges (`ε_e > η₁`) lie in bad triangles of
  `𝒯(y, R)`; there are `≤ 3·#bad < 3R/(15 r_c)` of them, each of chord `≤ 2r_c`. Hence, if the cap
  strain is `< (1/15)η₁²R/r_c`, every lattice word of length `≤ R/(4ρ₀) + 3` lifts inside the cap
  (`good_of_small`), and `E ξ := (Lift ξ).1` has the star property on `|ξ| < R/(8ρ₀)`.

No developing map is needed here (injectivity is N7, not part of this statement). Standard axioms only.
-/

noncomputable section

open Finset Real
open scoped RealInnerProductSpace EuclideanGeometry

namespace SphericalLogEnergy.Strain.Lift

open SphericalLogEnergy.Strain
open Smale7.ErrorControl.RouteAGL (triAt MemT region)

variable {N : ℕ}

/-! ## 1. Small facts on triangles of `T` -/

theorem memT_iff {j : Fin N} {t : Fin N × Fin N × Fin N} : MemT j t ↔ j ∈ triVerts t := by
  unfold MemT triVerts
  simp only [Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro (h | h | h) <;> simp [h]
  · rintro (h | h | h) <;> simp [h]

theorem mem_triAt_iff {Z : Fin N → Space} {j : Fin N} {t : Fin N × Fin N × Fin N} :
    t ∈ triAt Z j ↔ t ∈ T Z ∧ j ∈ triVerts t := by
  classical
  unfold Smale7.ErrorControl.RouteAGL.triAt
  rw [Finset.mem_filter, memT_iff]

theorem card_three {a b c : Fin N} (h1 : a ≠ b) (h2 : a ≠ c) (h3 : b ≠ c) :
    ({a, b, c} : Finset (Fin N)).card = 3 :=
  Finset.card_eq_three.mpr ⟨a, b, c, h1, h2, h3, rfl⟩

theorem triVerts_card {Z : Fin N → Space} {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) :
    (triVerts t).card = 3 := by
  obtain ⟨h1, h2, -⟩ := Smale7.ErrorControl.RouteAGL.mem_surfTri.mp ht
  exact card_three h1.ne (h1.trans h2).ne h2.ne

theorem card_le_two_of_eq {a b c : Fin N} (h : a = b ∨ a = c ∨ b = c) :
    ({a, b, c} : Finset (Fin N)).card ≤ 2 := by
  rcases h with rfl | rfl | rfl <;> simp [Finset.card_le_two]

/-- Arithmetic in `Fin 6` (index bookkeeping of the six lattice directions). -/
macro "fin6" : tactic =>
  `(tactic| (simp only [Fin.ext_iff, Fin.val_add, Fin.val_sub] <;> (try simp) <;> omega))

/-! ## 2. Frames -/

/-- A (candidate) frame: a vertex and a labelling of six neighbours by the lattice directions. -/
abbrev Fr (N : ℕ) := Fin N × (Fin 6 → Fin N)

/-- `φ` is a frame at `v`: injective, avoids `v`, and the triangles of `T` at `v` are exactly the six
sets `{v, φ k, φ (k+1)}` (the `LatStar` shape). -/
def Valid (Z : Fin N → Space) (v : Fin N) (φ : Fin 6 → Fin N) : Prop :=
  Function.Injective φ ∧ (∀ k, φ k ≠ v) ∧
    (triAt Z v).image triVerts = univ.image fun k : Fin 6 => ({v, φ k, φ (k + 1)} : Finset (Fin N))

variable {Z : Fin N → Space}

theorem tri_of_valid {v : Fin N} {φ : Fin 6 → Fin N} (hF : Valid Z v φ) (k : Fin 6) :
    ∃ t ∈ T Z, triVerts t = {v, φ k, φ (k + 1)} := by
  have h : ({v, φ k, φ (k + 1)} : Finset (Fin N)) ∈
      univ.image fun k : Fin 6 => ({v, φ k, φ (k + 1)} : Finset (Fin N)) :=
    Finset.mem_image_of_mem _ (Finset.mem_univ k)
  rw [← hF.2.2] at h
  obtain ⟨t, ht, he⟩ := Finset.mem_image.mp h
  exact ⟨t, (mem_triAt_iff.mp ht).1, he⟩

theorem valid_of_tri {w : Fin N} {χ : Fin 6 → Fin N} (hχ : Valid Z w χ) {t : Fin N × Fin N × Fin N}
    (ht : t ∈ T Z) (hw : w ∈ triVerts t) : ∃ m, triVerts t = {w, χ m, χ (m + 1)} := by
  have h : triVerts t ∈ (triAt Z w).image triVerts :=
    Finset.mem_image_of_mem _ (mem_triAt_iff.mpr ⟨ht, hw⟩)
  rw [hχ.2.2] at h
  obtain ⟨m, -, hm⟩ := Finset.mem_image.mp h
  exact ⟨m, hm.symm⟩

theorem valid_card {w : Fin N} {χ : Fin 6 → Fin N} (hχ : Valid Z w χ) (m : Fin 6) :
    ({w, χ m, χ (m + 1)} : Finset (Fin N)).card = 3 :=
  card_three (hχ.2.1 m).symm (hχ.2.1 (m + 1)).symm fun e => by
    have := hχ.1 e; revert this; fin6

/-- In a frame, the two triangles at `w` containing the edge `w, χ i` have third vertices
`χ (i - 1)` and `χ (i + 1)`. -/
theorem two_nb {w : Fin N} {χ : Fin 6 → Fin N} (hχ : Valid Z w χ) {i m : Fin 6} {u : Fin N}
    (h : ({w, χ i, u} : Finset (Fin N)) = {w, χ m, χ (m + 1)}) :
    u = χ (i - 1) ∨ u = χ (i + 1) := by
  have hc := valid_card hχ m
  rw [← h] at hc
  have huw : u ≠ w := fun e => by
    have := card_le_two_of_eq (a := w) (b := χ i) (c := u) (Or.inr (Or.inl e.symm)); omega
  have hui : u ≠ χ i := fun e => by
    have := card_le_two_of_eq (a := w) (b := χ i) (c := u) (Or.inr (Or.inr e.symm)); omega
  have hi : χ i ∈ ({w, χ m, χ (m + 1)} : Finset (Fin N)) := by rw [← h]; simp
  have hu : u ∈ ({w, χ m, χ (m + 1)} : Finset (Fin N)) := by rw [← h]; simp
  simp only [Finset.mem_insert, Finset.mem_singleton] at hi hu
  rcases hi with hi | hi | hi
  · exact absurd hi (hχ.2.1 i)
  · have := hχ.1 hi; subst this
    rcases hu with hu | hu | hu
    · exact absurd hu huw
    · exact absurd hu hui
    · exact Or.inr hu
  · have := hχ.1 hi; subst this
    rcases hu with hu | hu | hu
    · exact absurd hu huw
    · left; rw [hu, add_sub_cancel_right]
    · exact absurd hu hui

theorem valid_next {w : Fin N} {ψ χ : Fin 6 → Fin N} (hψ : Valid Z w ψ) (hχ : Valid Z w χ)
    {a : Fin 6} (h0 : ψ a = χ a) (h1 : ψ (a + 1) = χ (a + 1)) : ψ (a + 2) = χ (a + 2) := by
  obtain ⟨t, ht, he⟩ := tri_of_valid hχ (a + 1)
  obtain ⟨m, hm⟩ := valid_of_tri hψ ht (by rw [he]; simp)
  have e2 : a + 1 + 1 = a + 2 := by fin6
  have hs : ({w, ψ (a + 1), χ (a + 2)} : Finset (Fin N)) = {w, ψ m, ψ (m + 1)} := by
    rw [← hm, he, h1, e2]
  rcases two_nb hψ hs with e | e
  · rw [add_sub_cancel_right, h0] at e
    have := hχ.1 e; revert this; fin6
  · rw [e2] at e; exact e.symm

/-- **Uniqueness of frames**: two frames at `w` agreeing at two consecutive labels are equal. -/
theorem valid_unique {w : Fin N} {ψ χ : Fin 6 → Fin N} (hψ : Valid Z w ψ) (hχ : Valid Z w χ)
    {a : Fin 6} (h0 : ψ a = χ a) (h1 : ψ (a + 1) = χ (a + 1)) : ψ = χ := by
  have h2 := valid_next hψ hχ h0 h1
  have h3 := valid_next hψ hχ (a := a + 1) h1 (by rwa [show a + 1 + 1 = a + 2 by fin6])
  rw [show a + 1 + 2 = a + 3 by fin6] at h3
  have h4 := valid_next hψ hχ (a := a + 2) h2 (by rwa [show a + 2 + 1 = a + 3 by fin6])
  rw [show a + 2 + 2 = a + 4 by fin6] at h4
  have h5 := valid_next hψ hχ (a := a + 3) h3 (by rwa [show a + 3 + 1 = a + 4 by fin6])
  rw [show a + 3 + 2 = a + 5 by fin6] at h5
  funext k
  obtain ⟨d, rfl⟩ : ∃ d, k = a + d := ⟨k - a, (add_sub_cancel a k).symm⟩
  have hd : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 := by fin_cases d <;> simp
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl
  · rw [add_zero]; exact h0
  · exact h1
  · exact h2
  · exact h3
  · exact h4
  · exact h5

theorem valid_rot {w : Fin N} {χ : Fin 6 → Fin N} (hχ : Valid Z w χ) (c : Fin 6) :
    Valid Z w fun k => χ (k + c) := by
  refine ⟨fun x y h => add_right_cancel (hχ.1 h), fun k => hχ.2.1 _, hχ.2.2.trans ?_⟩
  ext s
  simp only [Finset.mem_image, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨k - c, by rw [sub_add_cancel, show k - c + 1 + c = k + 1 by fin6]⟩
  · rintro ⟨k, rfl⟩
    exact ⟨k + c, by rw [show k + 1 + c = k + c + 1 by fin6]⟩

theorem valid_refl {w : Fin N} {χ : Fin 6 → Fin N} (hχ : Valid Z w χ) (c : Fin 6) :
    Valid Z w fun k => χ (c - k) := by
  refine ⟨fun x y h => sub_right_injective (hχ.1 h), fun k => hχ.2.1 _, hχ.2.2.trans ?_⟩
  ext s
  simp only [Finset.mem_image, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨m, rfl⟩
    refine ⟨c - m - 1, ?_⟩
    rw [show c - (c - m - 1) = m + 1 by fin6, show c - (c - m - 1 + 1) = m by fin6,
      Finset.pair_comm]
  · rintro ⟨k, rfl⟩
    refine ⟨c - k - 1, ?_⟩
    rw [show c - k - 1 + 1 = c - k by fin6, show c - k - 1 = c - (k + 1) by fin6,
      Finset.pair_comm]

/-- A degree-6 vertex carries a frame (N3's link cycle). -/
theorem exists_valid (hLC : LinkCycleStatement) (hZ : HullConfig Z) {v : Fin N}
    (hv : deg Z v = 6) : ∃ φ, Valid Z v φ := by
  obtain ⟨σ, nb, hinj, hσ⟩ := hLC N Z hZ v
  have aux : ∀ (d : ℕ) (hd : d = 6) (σ : Fin d ≃ triAt Z v) (nb : Fin d → Fin N),
      Function.Injective nb →
      (∀ k, triVerts (σ k : Fin N × Fin N × Fin N) = {v, nb k, nb (finRotate _ k)}) →
      ∃ φ, Valid Z v φ := by
    intro d hd σ nb hinj hσ
    subst hd
    have hσ' : ∀ k : Fin 6, triVerts (σ k : Fin N × Fin N × Fin N) = {v, nb k, nb (k + 1)} := by
      intro k; rw [hσ, finRotate_apply]
    refine ⟨nb, hinj, fun k e => ?_, ?_⟩
    · have hT := (mem_triAt_iff.mp (σ k).2).1
      have h3 := triVerts_card hT
      rw [hσ' k] at h3
      have := card_le_two_of_eq (a := v) (b := nb k) (c := nb (k + 1)) (Or.inl e.symm)
      omega
    · ext s
      simp only [Finset.mem_image, Finset.mem_univ, true_and]
      constructor
      · rintro ⟨t, ht, rfl⟩
        refine ⟨σ.symm ⟨t, ht⟩, ?_⟩
        rw [← hσ', Equiv.apply_symm_apply]
      · rintro ⟨k, rfl⟩
        exact ⟨σ k, (σ k).2, hσ' k⟩
  exact aux _ hv σ nb hinj hσ

/-! ## 3. Transport of frames -/

open Classical in
/-- Move the frame `F` one step in direction `j`: the new vertex is `F.2 j`, the new frame `ψ` is
characterised by `ψ (j+3) = F.1` and `ψ (j+2) = F.2 (j+1)` (junk if no such frame exists). -/
def step (Z : Fin N → Space) (F : Fr N) (j : Fin 6) : Fr N :=
  (F.2 j, if h : ∃ ψ : Fin 6 → Fin N, Valid Z (F.2 j) ψ ∧ ψ (j + 3) = F.1 ∧ ψ (j + 2) = F.2 (j + 1)
    then h.choose else F.2)

@[simp] theorem step_fst (F : Fr N) (j : Fin 6) : (step Z F j).1 = F.2 j := rfl

theorem step_exists {F : Fr N} (hF : Valid Z F.1 F.2) {j : Fin 6} {χ : Fin 6 → Fin N}
    (hχ : Valid Z (F.2 j) χ) :
    ∃ ψ : Fin 6 → Fin N, Valid Z (F.2 j) ψ ∧ ψ (j + 3) = F.1 ∧ ψ (j + 2) = F.2 (j + 1) := by
  obtain ⟨t, ht, he⟩ := tri_of_valid hF j
  obtain ⟨m, hm⟩ := valid_of_tri hχ ht (by rw [he]; simp)
  have hv : F.1 ∈ ({F.2 j, χ m, χ (m + 1)} : Finset (Fin N)) := by rw [← hm, he]; simp
  obtain ⟨i, hi⟩ : ∃ i, χ i = F.1 := by
    simp only [Finset.mem_insert, Finset.mem_singleton] at hv
    rcases hv with hv | hv | hv
    · exact absurd hv.symm (hF.2.1 j)
    · exact ⟨m, hv.symm⟩
    · exact ⟨m + 1, hv.symm⟩
  have hs : ({F.2 j, χ i, F.2 (j + 1)} : Finset (Fin N)) = {F.2 j, χ m, χ (m + 1)} := by
    rw [← hm, he, hi, Finset.insert_comm]
  rcases two_nb hχ hs with e | e
  · refine ⟨fun k => χ (k + (i - (j + 3))), valid_rot hχ _, ?_, ?_⟩
    · simp only [add_sub_cancel, hi]
    · show χ (j + 2 + (i - (j + 3))) = _
      rw [e, show j + 2 + (i - (j + 3)) = i - 1 by fin6]
  · refine ⟨fun k => χ (i + (j + 3) - k), valid_refl hχ _, ?_, ?_⟩
    · simp only [add_sub_cancel_right, hi]
    · show χ (i + (j + 3) - (j + 2)) = _
      rw [e, show i + (j + 3) - (j + 2) = i + 1 by fin6]

theorem step_spec {F : Fr N} (hF : Valid Z F.1 F.2) {j : Fin 6} {χ : Fin 6 → Fin N}
    (hχ : Valid Z (F.2 j) χ) :
    Valid Z (step Z F j).1 (step Z F j).2 ∧ (step Z F j).2 (j + 3) = F.1 ∧
      (step Z F j).2 (j + 2) = F.2 (j + 1) := by
  have h := step_exists hF hχ
  have e : (step Z F j).2 = h.choose := by
    unfold step; exact dif_pos h
  rw [e]
  exact h.choose_spec

/-- Third label of the transported frame: `ψ (j+4) = F.2 (j-1)`. -/
theorem step_spec4 {F : Fr N} (hF : Valid Z F.1 F.2) {j : Fin 6} {χ : Fin 6 → Fin N}
    (hχ : Valid Z (F.2 j) χ) : (step Z F j).2 (j + 4) = F.2 (j - 1) := by
  obtain ⟨hS, s3, s2⟩ := step_spec hF hχ
  obtain ⟨t, ht, he⟩ := tri_of_valid hF (j - 1)
  rw [sub_add_cancel] at he
  obtain ⟨m, hm⟩ := valid_of_tri hS ht (by rw [he]; simp)
  have hs : ({F.2 j, (step Z F j).2 (j + 3), F.2 (j - 1)} : Finset (Fin N)) =
      {F.2 j, (step Z F j).2 m, (step Z F j).2 (m + 1)} := by
    rw [step_fst] at hm
    rw [← hm, he, s3, Finset.insert_comm, Finset.pair_comm]
  rcases two_nb hS hs with e | e
  · rw [show j + 3 - 1 = j + 2 by fin6, s2] at e
    have := hF.1 e; revert this; fin6
  · rw [show j + 3 + 1 = j + 4 by fin6] at e; exact e.symm

theorem step_eq {F : Fr N} (hF : Valid Z F.1 F.2) {j : Fin 6} {ψ : Fin 6 → Fin N}
    (hψ : Valid Z (F.2 j) ψ) (h3 : ψ (j + 3) = F.1) (h2 : ψ (j + 2) = F.2 (j + 1)) :
    step Z F j = (F.2 j, ψ) := by
  obtain ⟨hS, s3, s2⟩ := step_spec hF hψ
  refine Prod.ext rfl (valid_unique (a := j + 2) hS hψ (by show _ = ψ _; rw [s2, h2]) ?_)
  show _ = ψ _
  rw [show j + 2 + 1 = j + 3 by fin6, s3, h3]

/-- **Backtracking**: `j` then `j + 3` returns to the original frame. -/
theorem step_back {F : Fr N} (hF : Valid Z F.1 F.2) {j b : Fin 6} (hb : b = j + 3)
    (h0 : Valid Z (step Z F j).1 (step Z F j).2) : step Z (step Z F j) b = F := by
  subst hb
  obtain ⟨-, s3, -⟩ := step_spec hF h0
  have s4 := step_spec4 hF h0
  have hv : Valid Z ((step Z F j).2 (j + 3)) F.2 := by rw [s3]; exact hF
  rw [step_eq h0 hv (by rw [show j + 3 + 3 = j by fin6]; rfl)
    (by rw [show j + 3 + 2 = j - 1 by fin6, show j + 3 + 1 = j + 4 by fin6, s4]), s3]

/-- **Lattice triangle**: `j` then `j + 2` equals `j + 1`. -/
theorem step_tri {F : Fr N} (hF : Valid Z F.1 F.2) {j a b : Fin 6} (ha : a = j + 1)
    (hb : b = j + 2) (h0 : Valid Z (step Z F j).1 (step Z F j).2)
    (h1 : Valid Z (step Z F a).1 (step Z F a).2) : step Z (step Z F j) b = step Z F a := by
  subst ha hb
  obtain ⟨-, s3, s2⟩ := step_spec hF h0
  obtain ⟨-, t3, -⟩ := step_spec hF h1
  have t4 := step_spec4 hF h1
  have hv : Valid Z ((step Z F j).2 (j + 2)) (step Z F (j + 1)).2 := by rw [s2]; exact h1
  rw [step_eq h0 hv (by rw [show j + 2 + 3 = j + 1 + 4 by fin6, t4,
      show j + 1 - 1 = j by fin6]; rfl)
    (by rw [show j + 2 + 2 = j + 1 + 3 by fin6, t3, show j + 2 + 1 = j + 3 by fin6, s3]), s2]
  rfl

/-- **Lattice triangle, other orientation**: `j` then `j - 2` equals `j - 1`. -/
theorem step_tri' {F : Fr N} (hF : Valid Z F.1 F.2) {j a b : Fin 6} (ha : a = j - 1)
    (hb : b = j - 2) (h0 : Valid Z (step Z F j).1 (step Z F j).2)
    (h1 : Valid Z (step Z F a).1 (step Z F a).2) : step Z (step Z F j) b = step Z F a := by
  have e1 : step Z (step Z F a) (j + 1) = step Z F j :=
    step_tri hF (by rw [ha]; fin6) (by rw [ha]; fin6) h1 h0
  rw [← e1]
  exact step_back h1 (by rw [hb]; fin6) (by rw [e1]; exact h0)

/-! ## 4. Commutation of steps on a region of valid frames -/

/-- All frames reached from `G` by at most `m` further steps are frames, at vertices satisfying `P`. -/
def Good (Z : Fin N → Space) (P : Fin N → Prop) (m : ℕ) (G : Fr N) : Prop :=
  ∀ u : List (Fin 6), u.length ≤ m →
    Valid Z (u.foldl (step Z) G).1 (u.foldl (step Z) G).2 ∧ P (u.foldl (step Z) G).1

variable {P : Fin N → Prop}

theorem Good.valid {m : ℕ} {G : Fr N} (h : Good Z P m G) : Valid Z G.1 G.2 :=
  (h [] (Nat.zero_le _)).1

theorem Good.prop {m : ℕ} {G : Fr N} (h : Good Z P m G) : P G.1 := (h [] (Nat.zero_le _)).2

theorem Good.mono {m m' : ℕ} {G : Fr N} (h : Good Z P m G) (hm : m' ≤ m) : Good Z P m' G :=
  fun u hu => h u (hu.trans hm)

theorem Good.step {m : ℕ} {G : Fr N} (h : Good Z P (m + 1) G) (a : Fin 6) :
    Good Z P m (step Z G a) :=
  fun u hu => h (a :: u) (by simp only [List.length_cons]; omega)

/-- **Rhombus**: steps in adjacent directions commute. -/
theorem step_rhomb {F : Fr N} (h : Good Z P 2 F) (j : Fin 6) :
    step Z (step Z F j) (j + 1) = step Z (step Z F (j + 1)) j := by
  have hF := h.valid
  have v1 := (h.step j).valid
  have v2 := (h.step (j + 1)).valid
  have v3 := ((h.step (j + 1)).step j).valid
  have e1 : step Z (step Z F (j + 1)) (j - 1) = step Z F j :=
    step_tri' hF (by fin6) (by fin6) v2 v1
  have e2 : step Z (step Z (step Z F (j + 1)) (j - 1)) (j + 1) = step Z (step Z F (j + 1)) j :=
    step_tri v2 (by fin6) (by fin6) (by rw [e1]; exact v1) v3
  rw [← e2, e1]

/-- **All steps commute** (the lift is flat): `j` then `k` equals `k` then `j`. -/
theorem step_comm {F : Fr N} (h : Good Z P 2 F) (j k : Fin 6) :
    step Z (step Z F j) k = step Z (step Z F k) j := by
  have hF := h.valid
  have v : ∀ a, Valid Z (step Z F a).1 (step Z F a).2 := fun a => (h.step a).valid
  obtain ⟨d, rfl⟩ : ∃ d, k = j + d := ⟨k - j, (add_sub_cancel j k).symm⟩
  have hd : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 := by fin_cases d <;> simp
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl
  · rw [add_zero]
  · exact step_rhomb h j
  · rw [step_tri hF rfl rfl (v j) (v (j + 1)),
      step_tri' hF (j := j + 2) (a := j + 1) (b := j) (by fin6) (by fin6) (v _) (v _)]
  · rw [step_back hF rfl (v j), step_back hF (j := j + 3) (b := j) (by fin6) (v _)]
  · rw [step_tri' hF (j := j) (a := j - 1) (b := j + 4) rfl (by fin6) (v _) (v _),
      step_tri hF (j := j + 4) (a := j - 1) (b := j) (by fin6) (by fin6) (v _) (v _)]
  · have := step_rhomb h (j + 5)
    rw [show j + 5 + 1 = j by fin6] at this
    exact this.symm

/-! ## 5. Lifting lattice points -/

/-- `n` steps in direction `k`. -/
def pw (Z : Fin N → Space) (G : Fr N) (k : Fin 6) (n : ℕ) : Fr N := (fun H => step Z H k)^[n] G

theorem pw_succ (G : Fr N) (k : Fin 6) (n : ℕ) : pw Z G k (n + 1) = step Z (pw Z G k n) k :=
  Function.iterate_succ_apply' _ _ _

theorem Good.pw {m n : ℕ} {G : Fr N} (h : Good Z P (m + n) G) (k : Fin 6) :
    Good Z P m (pw Z G k n) := by
  induction n generalizing m with
  | zero => exact h
  | succ n ih =>
    rw [pw_succ]
    exact (ih (m := m + 1) (by rwa [show m + 1 + n = m + (n + 1) by omega])).step k

theorem comm_pw {n : ℕ} {G : Fr N} (h : Good Z P (n + 2) G) (j k : Fin 6) :
    step Z (pw Z G j n) k = pw Z (step Z G k) j n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pw_succ, pw_succ, step_comm ((h.mono (by omega : 2 + n ≤ n + 1 + 2)).pw j) j k,
      ih (h.mono (by omega))]

/-- `z` steps in direction `k` (`|z|` steps in direction `k + 3` if `z < 0`). -/
def ipw (Z : Fin N → Space) (G : Fr N) (k : Fin 6) (z : ℤ) : Fr N :=
  if 0 ≤ z then pw Z G k z.natAbs else pw Z G (k + 3) z.natAbs

theorem Good.ipw {m : ℕ} {z : ℤ} {G : Fr N} (h : Good Z P (m + z.natAbs) G) (k : Fin 6) :
    Good Z P m (ipw Z G k z) := by
  unfold Lift.ipw; split_ifs <;> exact h.pw _

theorem comm_ipw {z : ℤ} {G : Fr N} (h : Good Z P (z.natAbs + 2) G) (j k : Fin 6) :
    step Z (ipw Z G j z) k = ipw Z (step Z G k) j z := by
  unfold ipw; split_ifs <;> exact comm_pw h _ _

theorem ipw_nonpos {z : ℤ} (hz : z ≤ 0) (G : Fr N) (k : Fin 6) :
    ipw Z G k z = pw Z G (k + 3) z.natAbs := by
  unfold ipw
  split_ifs with h
  · obtain rfl : z = 0 := le_antisymm hz h
    rfl
  · rfl

theorem ipw_succ {z : ℤ} {G : Fr N} (h : Good Z P (z.natAbs + 1) G) (k : Fin 6) :
    ipw Z G k (z + 1) = step Z (ipw Z G k z) k := by
  rcases le_or_gt 0 z with hz | hz
  · unfold ipw
    rw [if_pos (by omega), if_pos hz, show (z + 1).natAbs = z.natAbs + 1 by omega, pw_succ]
  · rw [ipw_nonpos (by omega), ipw_nonpos hz.le, show z.natAbs = (z + 1).natAbs + 1 by omega,
      pw_succ]
    have hG : Good Z P 2 (pw Z G (k + 3) (z + 1).natAbs) :=
      (h.mono (by omega : 2 + (z + 1).natAbs ≤ z.natAbs + 1)).pw _
    exact (step_back hG.valid (by fin6) (hG.step _).valid).symm

theorem ipw_pred {z : ℤ} {G : Fr N} (h : Good Z P (z.natAbs + 1) G) (k : Fin 6) :
    ipw Z G k (z - 1) = step Z (ipw Z G k z) (k + 3) := by
  rcases le_or_gt z 0 with hz | hz
  · rw [ipw_nonpos (by omega), ipw_nonpos hz, show (z - 1).natAbs = z.natAbs + 1 by omega,
      pw_succ]
  · unfold ipw
    rw [if_pos (by omega), if_pos hz.le, show z.natAbs = (z - 1).natAbs + 1 by omega, pw_succ]
    have hG : Good Z P 2 (pw Z G k (z - 1).natAbs) :=
      (h.mono (by omega : 2 + (z - 1).natAbs ≤ z.natAbs + 1)).pw _
    exact (step_back hG.valid rfl (hG.step _).valid).symm

/-- The lift of the lattice point `(a, b)`: `a` steps along `1`, then `b` steps along `ω`. -/
def liftAt (Z : Fin N → Space) (F₀ : Fr N) (ξ : ℤ × ℤ) : Fr N := ipw Z (ipw Z F₀ 0 ξ.1) 1 ξ.2


theorem Good.lift {m : ℕ} {F₀ : Fr N} {ξ : ℤ × ℤ}
    (h : Good Z P (m + ξ.1.natAbs + ξ.2.natAbs) F₀) : Good Z P m (liftAt Z F₀ ξ) :=
  ((h.mono (by omega : m + ξ.2.natAbs + ξ.1.natAbs ≤ _)).ipw 0).ipw 1

section LiftDir

variable {M : ℕ} {F₀ : Fr N} (hM : Good Z P M F₀) {a b : ℤ}
include hM

theorem lift_d1 (h : a.natAbs + b.natAbs + 1 ≤ M) :
    liftAt Z F₀ (a, b + 1) = step Z (liftAt Z F₀ (a, b)) 1 :=
  ipw_succ ((hM.mono (by omega : b.natAbs + 1 + a.natAbs ≤ M)).ipw 0) 1

theorem lift_d4 (h : a.natAbs + b.natAbs + 1 ≤ M) :
    liftAt Z F₀ (a, b - 1) = step Z (liftAt Z F₀ (a, b)) 4 :=
  ipw_pred ((hM.mono (by omega : b.natAbs + 1 + a.natAbs ≤ M)).ipw 0) 1

theorem lift_d0 (h : a.natAbs + b.natAbs + 2 ≤ M) :
    liftAt Z F₀ (a + 1, b) = step Z (liftAt Z F₀ (a, b)) 0 := by
  unfold liftAt
  dsimp only
  rw [ipw_succ (hM.mono (by omega : a.natAbs + 1 ≤ M)) 0]
  exact (comm_ipw ((hM.mono (by omega : b.natAbs + 2 + a.natAbs ≤ M)).ipw 0) 1 0).symm

theorem lift_d3 (h : a.natAbs + b.natAbs + 2 ≤ M) :
    liftAt Z F₀ (a - 1, b) = step Z (liftAt Z F₀ (a, b)) 3 := by
  unfold liftAt
  dsimp only
  rw [ipw_pred (hM.mono (by omega : a.natAbs + 1 ≤ M)) 0]
  exact (comm_ipw ((hM.mono (by omega : b.natAbs + 2 + a.natAbs ≤ M)).ipw 0) 1 3).symm

theorem lift_d2 (h : a.natAbs + b.natAbs + 2 ≤ M) :
    liftAt Z F₀ (a - 1, b + 1) = step Z (liftAt Z F₀ (a, b)) 2 := by
  rw [lift_d1 hM (by omega), lift_d3 hM h]
  have hL : Good Z P 1 (liftAt Z F₀ (a, b)) := (hM.mono (by simp only; omega)).lift
  exact step_tri' hL.valid (j := 3) (by decide) (by decide) (hL.step _).valid (hL.step _).valid

theorem lift_d5 (h : a.natAbs + b.natAbs + 2 ≤ M) :
    liftAt Z F₀ (a + 1, b - 1) = step Z (liftAt Z F₀ (a, b)) 5 := by
  rw [lift_d4 hM (by omega), lift_d0 hM h]
  have hL : Good Z P 1 (liftAt Z F₀ (a, b)) := (hM.mono (by simp only; omega)).lift
  exact step_tri' hL.valid (j := 0) (by decide) (by decide) (hL.step _).valid (hL.step _).valid

/-- **Lifting is compatible with the six lattice steps.** -/
theorem lift_add_dir (h : a.natAbs + b.natAbs + 2 ≤ M) (k : Fin 6) :
    liftAt Z F₀ ((a, b) + latDir k) = step Z (liftAt Z F₀ (a, b)) k := by
  have hk : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by fin_cases k <;> simp
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl
  · rw [show ((a, b) : ℤ × ℤ) + latDir 0 = (a + 1, b) by simp [latDir]]; exact lift_d0 hM h
  · rw [show ((a, b) : ℤ × ℤ) + latDir 1 = (a, b + 1) by simp [latDir]]; exact lift_d1 hM (by omega)
  · rw [show ((a, b) : ℤ × ℤ) + latDir 2 = (a - 1, b + 1) by simp [latDir]; ring]
    exact lift_d2 hM h
  · rw [show ((a, b) : ℤ × ℤ) + latDir 3 = (a - 1, b) by simp [latDir]; ring]; exact lift_d3 hM h
  · rw [show ((a, b) : ℤ × ℤ) + latDir 4 = (a, b - 1) by simp [latDir]; ring]
    exact lift_d4 hM (by omega)
  · rw [show ((a, b) : ℤ × ℤ) + latDir 5 = (a + 1, b - 1) by simp [latDir]; ring]
    exact lift_d5 hM h

end LiftDir

/-! ## 6. Case (A′): loop-erased edge paths -/

open Classical in
/-- The distinct long steps (chord `> ℓ`) of the vertex walk `x 0, …, x n`, as unordered pairs. -/
def longSteps (Z : Fin N → Space) (ℓ : ℝ) (x : ℕ → Fin N) (n : ℕ) : Finset (Finset (Fin N)) :=
  ((range n).filter fun j => ℓ < ‖Z (x j) - Z (x (j + 1))‖).image
    fun j => ({x j, x (j + 1)} : Finset (Fin N))

/-- **Loop erasure.** If every step of a vertex walk has chord `≤ D`, its displacement is at most
`ℓ·n + D·#(distinct steps of chord > ℓ)`. -/
theorem walk_bound {ℓ D : ℝ} (hℓ : 0 ≤ ℓ) (hD : 0 ≤ D) :
    ∀ (n : ℕ) (x : ℕ → Fin N), (∀ j < n, ‖Z (x j) - Z (x (j + 1))‖ ≤ D) →
      ‖Z (x 0) - Z (x n)‖ ≤ ℓ * n + D * (longSteps Z ℓ x n).card := by
  classical
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro x hx
  by_cases hrec : ∃ i, 0 < i ∧ i ≤ n ∧ x i = x 0
  · obtain ⟨i, hi0, hin, hxi⟩ := hrec
    have h := ih (n - i) (by omega) (fun j => x (j + i)) (fun j hj => by
      have := hx (j + i) (by omega); rwa [show j + i + 1 = j + 1 + i by omega] at this)
    have h0 : x (0 + i) = x 0 := by rw [zero_add, hxi]
    have hn : x (n - i + i) = x n := by rw [Nat.sub_add_cancel hin]

    rw [h0, hn] at h
    have hsub : longSteps Z ℓ (fun j => x (j + i)) (n - i) ⊆ longSteps Z ℓ x n := by
      intro e he
      simp only [longSteps, Finset.mem_image, Finset.mem_filter, Finset.mem_range] at he ⊢
      obtain ⟨j, ⟨hj, hl⟩, rfl⟩ := he
      refine ⟨j + i, ⟨by omega, ?_⟩, ?_⟩
      · rwa [show j + i + 1 = j + 1 + i by omega]
      · rw [show j + i + 1 = j + 1 + i by omega]
    have hc : ((longSteps Z ℓ (fun j => x (j + i)) (n - i)).card : ℝ) ≤
        (longSteps Z ℓ x n).card := by exact_mod_cast Finset.card_le_card hsub
    have hni : ((n - i : ℕ) : ℝ) ≤ n := by exact_mod_cast Nat.sub_le n i
    calc _ ≤ _ := h
      _ ≤ _ := by gcongr
  · push Not at hrec
    rcases n with _ | m
    · simp only [Nat.cast_zero, mul_zero, zero_add, sub_self, norm_zero]
      positivity
    have h := ih m (by omega) (fun j => x (j + 1)) (fun j hj => hx (j + 1) (by omega))

    rw [zero_add] at h
    have hsub : longSteps Z ℓ (fun j => x (j + 1)) m ⊆ longSteps Z ℓ x (m + 1) := by
      intro e he
      simp only [longSteps, Finset.mem_image, Finset.mem_filter, Finset.mem_range] at he ⊢
      obtain ⟨j, ⟨hj, hl⟩, rfl⟩ := he
      exact ⟨j + 1, ⟨by omega, hl⟩, rfl⟩
    have hnot : ({x 0, x 1} : Finset (Fin N)) ∉ longSteps Z ℓ (fun j => x (j + 1)) m := by
      intro he
      simp only [longSteps, Finset.mem_image, Finset.mem_filter, Finset.mem_range] at he
      obtain ⟨j, ⟨hj, -⟩, he⟩ := he
      have : x 0 ∈ ({x (j + 1), x (j + 1 + 1)} : Finset (Fin N)) := by rw [he]; simp
      simp only [Finset.mem_insert, Finset.mem_singleton] at this
      rcases this with e | e
      · exact hrec (j + 1) (by omega) (by omega) e.symm
      · exact hrec (j + 1 + 1) (by omega) (by omega) e.symm
    have tri : ‖Z (x 0) - Z (x (m + 1))‖ ≤ ‖Z (x 0) - Z (x 1)‖ + ‖Z (x 1) - Z (x (m + 1))‖ :=
      norm_sub_le_norm_sub_add_norm_sub _ _ _
    push_cast
    by_cases hl : ℓ < ‖Z (x 0) - Z (x 1)‖
    · have hmem : ({x 0, x 1} : Finset (Fin N)) ∈ longSteps Z ℓ x (m + 1) :=
        Finset.mem_image.mpr ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hl⟩, rfl⟩
      have hsub' : longSteps Z ℓ (fun j => x (j + 1)) m ⊆
          (longSteps Z ℓ x (m + 1)).erase {x 0, x 1} := fun e he =>
        Finset.mem_erase.mpr ⟨fun h => hnot (h ▸ he), hsub he⟩
      have hc := Finset.card_le_card hsub'
      rw [Finset.card_erase_of_mem hmem] at hc
      have hpos : 0 < (longSteps Z ℓ x (m + 1)).card := Finset.card_pos.mpr ⟨_, hmem⟩
      have hc' : ((longSteps Z ℓ (fun j => x (j + 1)) m).card : ℝ) + 1 ≤
          (longSteps Z ℓ x (m + 1)).card := by exact_mod_cast (by omega)
      have hD0 := hx 0 (by omega)
      nlinarith
    · push Not at hl
      have hc : ((longSteps Z ℓ (fun j => x (j + 1)) m).card : ℝ) ≤
          (longSteps Z ℓ x (m + 1)).card := by exact_mod_cast Finset.card_le_card hsub
      nlinarith

/-- The three vertices of a triangle of `T` lie in its closed spherical triangle. -/
theorem vert_mem_region (hZ1 : ∀ i, ‖Z i‖ = 1) {t : Fin N × Fin N × Fin N} {a : Fin N}
    (ha : a ∈ triVerts t) : Z a ∈ region Z t := by
  unfold triVerts at ha
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha
  rcases ha with rfl | rfl | rfl
  · exact Smale7.ErrorControl.RouteAGL.vertex_mem_region hZ1 t
  · refine ⟨1, 0, by norm_num, le_refl _, by norm_num, ?_⟩
    simp [Smale7.ErrorControl.RouteAGL.Bary, Smale7.ErrorControl.RouteAGL.bary, hZ1]
  · refine ⟨0, 1, le_refl _, by norm_num, by norm_num, ?_⟩
    simp [Smale7.ErrorControl.RouteAGL.Bary, Smale7.ErrorControl.RouteAGL.bary, hZ1]

/-- Every edge of `T` has chord `≤ 2r_c` (empty circumcap of chord radius `r_c`). -/
theorem edge_le (hZ : HullConfig Z) {rc : ℝ} (hcov : Covers Z rc) {t : Fin N × Fin N × Fin N}
    (ht : t ∈ T Z) {a b : Fin N} (ha : a ∈ triVerts t) (hb : b ∈ triVerts t) :
    ‖Z a - Z b‖ ≤ 2 * rc := by
  obtain ⟨w, -, hw⟩ := region_near_normal hZ hcov ht
  have h1 := (hw _ (vert_mem_region hZ.2.1 ha)).2
  have h2 := (hw _ (vert_mem_region hZ.2.1 hb)).2
  calc ‖Z a - Z b‖ = ‖(Z a - w) - (Z b - w)‖ := by congr 1; abel
    _ ≤ ‖Z a - w‖ + ‖Z b - w‖ := norm_sub_le _ _
    _ ≤ 2 * rc := by linarith

/-- The strain of an edge of a triangle is bounded by the triangle strain. -/
theorem eps_sq_le_triSq {t : Fin N × Fin N × Fin N} {a b : Fin N} (ha : a ∈ triVerts t)
    (hb : b ∈ triVerts t) (hab : a ≠ b) : eps Z a b ^ 2 ≤ triSq Z t := by
  unfold triVerts at ha hb
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb
  have s1 := sq_nonneg (eps Z t.1 t.2.1)
  have s2 := sq_nonneg (eps Z t.2.1 t.2.2)
  have s3 := sq_nonneg (eps Z t.1 t.2.2)
  unfold triSq
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
    first
    | exact absurd rfl hab
    | linarith
    | (rw [eps_comm]; linarith)

/-- A point within chord `0.7R` of the centre lies in the open cap of radius `R ≤ π/8`. -/
theorem angle_lt_of_chord {p y : Space} (hp : ‖p‖ = 1) (hy : ‖y‖ = 1) {R : ℝ} (hR0 : 0 < R)
    (hR : R ≤ π / 8) (h : ‖p - y‖ ≤ 7 / 10 * R) : InnerProductGeometry.angle p y < R := by
  by_contra hge
  push Not at hge
  have hπ := Real.pi_lt_d2
  have hcos := Real.cos_le_cos_of_nonneg_of_le_pi hR0.le (InnerProductGeometry.angle_le_pi p y) hge
  have hsq := norm_sub_sq_unit hp hy
  have hR1 : |R| ≤ 1 := by rw [abs_of_pos hR0]; linarith
  have hb := Real.cos_bound hR1
  rw [abs_of_pos hR0] at hb
  have hb' := (abs_le.mp hb).2
  have h2 : ‖p - y‖ ^ 2 ≤ (7 / 10 * R) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) h 2
  have hR2 : R ^ 2 ≤ 1 / 4 := by nlinarith
  nlinarith [sq_nonneg R, pow_pos hR0 4]

/-! ## 7. Small cap strain ⇒ every short word lifts inside the cap -/

open Classical in
/-- Bad triangles of `𝒯(y, R)` (`|ε_t| > η₁`). -/
def badCap (Z : Fin N → Space) (y : Space) (R : ℝ) : Finset (Fin N × Fin N × Fin N) :=
  (capTris Z y R).filter fun t => etaS ^ 2 < triSq Z t

theorem badCap_card_le (y : Space) (R : ℝ) :
    etaS ^ 2 * (badCap Z y R).card ≤ Str Z (capTris Z y R) := by
  classical
  have hval : ∀ t ∈ badCap Z y R, min (triSq Z t) (etaS ^ 2) = etaS ^ 2 := fun t ht =>
    min_eq_right (Finset.mem_filter.mp ht).2.le
  calc etaS ^ 2 * ((badCap Z y R).card : ℝ) = Str Z (badCap Z y R) := by
        unfold Str; rw [Finset.sum_congr rfl hval, Finset.sum_const, nsmul_eq_mul, mul_comm]
    _ ≤ Str Z (capTris Z y R) := Str_mono Z (Finset.filter_subset _ _)

/-- A triangle of `T` with a vertex in the open cap belongs to `𝒯(y, R)`. -/
theorem mem_capTris (hZ1 : ∀ i, ‖Z i‖ = 1) {y : Space} {R : ℝ} {t : Fin N × Fin N × Fin N}
    (ht : t ∈ T Z) {a : Fin N} (ha : a ∈ triVerts t)
    (hcap : InnerProductGeometry.angle (Z a) y < R) : t ∈ capTris Z y R := by
  classical
  unfold capTris
  exact Finset.mem_filter.mpr ⟨ht, Z a, vert_mem_region hZ1 ha, hcap⟩

section Cap

variable (hZ : HullConfig Z) {rc : ℝ} (hcov : Covers Z rc) (hrc : 0 < rc) {y : Space} {R : ℝ}
  (hy : ‖y‖ = 1) (hR : CapRange N rc R)
  (hS : Str Z (capTris Z y R) < 1 / 15 * etaS ^ 2 * R / rc) {v₀ : Fin N} (hv₀ : ‖Z v₀ - y‖ ≤ rc)
include hZ hcov hrc hy hR hS hv₀

/-- Case (A′) contrapositive: a vertex walk from `v₀` of at most `R/(4ρ₀) + 3` edges of `T`, each
starting in the cap, ends in the cap. -/
theorem walk_in_cap (x : ℕ → Fin N) (n : ℕ) (hx0 : x 0 = v₀)
    (hn : n ≤ ⌊R / (4 * rho0 N)⌋₊ + 3)
    (hx : ∀ j < n, InnerProductGeometry.angle (Z (x j)) y < R ∧
      ∃ t ∈ T Z, x j ∈ triVerts t ∧ x (j + 1) ∈ triVerts t) :
    InnerProductGeometry.angle (Z (x n)) y < R := by
  classical
  obtain ⟨hR1, hR2, hR3⟩ := hR
  have hρ : 0 < rho0 N := rho0_pos (by have := hZ.1; omega)
  have hR0 : 0 < R := by nlinarith
  set ℓ : ℝ := 21 / 20 * rho0 N with hℓ
  have hstep : ∀ j < n, ‖Z (x j) - Z (x (j + 1))‖ ≤ 2 * rc := fun j hj => by
    obtain ⟨-, t, ht, ha, hb⟩ := hx j hj
    exact edge_le hZ hcov ht ha hb
  have wb := walk_bound (Z := Z) (ℓ := ℓ) (by positivity) (by positivity) n x hstep
  -- long steps lie in bad triangles of the cap
  have hsub : longSteps Z ℓ x n ⊆
      (badCap Z y R).biUnion fun t => (triVerts t).powersetCard 2 := by
    intro e he
    simp only [longSteps, Finset.mem_image, Finset.mem_filter, Finset.mem_range] at he
    obtain ⟨j, ⟨hj, hl⟩, rfl⟩ := he
    obtain ⟨hcap, t, ht, ha, hb⟩ := hx j hj
    have hne : x j ≠ x (j + 1) := fun e => by
      rw [e, sub_self, norm_zero] at hl; linarith
    have heps : etaS < eps Z (x j) (x (j + 1)) := by
      unfold eps etaS
      rw [lt_sub_iff_add_lt, lt_div_iff₀ hρ]
      linarith
    have hbad : etaS ^ 2 < triSq Z t :=
      lt_of_lt_of_le (pow_lt_pow_left₀ heps etaS_pos.le two_ne_zero) (eps_sq_le_triSq ha hb hne)
    refine Finset.mem_biUnion.mpr ⟨t, Finset.mem_filter.mpr
      ⟨mem_capTris hZ.2.1 ht ha hcap, hbad⟩, Finset.mem_powersetCard.mpr ⟨?_, ?_⟩⟩
    · intro z hz
      simp only [Finset.mem_insert, Finset.mem_singleton] at hz
      rcases hz with rfl | rfl <;> assumption
    · exact Finset.card_pair hne
  have hcard : (longSteps Z ℓ x n).card ≤ 3 * (badCap Z y R).card := by
    refine (Finset.card_le_card hsub).trans ((Finset.card_biUnion_le).trans ?_)
    rw [mul_comm, ← smul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun t ht => ?_
    have htT : t ∈ T Z := capTris_subset Z y R (Finset.filter_subset _ _ ht)
    rw [Finset.card_powersetCard, triVerts_card htT]
    decide
  have hcard' : ((longSteps Z ℓ x n).card : ℝ) ≤ 3 * (badCap Z y R).card := by
    exact_mod_cast hcard
  -- number of bad cap triangles
  have hB := badCap_card_le (Z := Z) y R
  have hη : (0 : ℝ) < etaS ^ 2 := by unfold etaS; norm_num
  have hB' : ((badCap Z y R).card : ℝ) * rc < R / 15 := by
    have h1 : etaS ^ 2 * (badCap Z y R).card < 1 / 15 * etaS ^ 2 * R / rc := lt_of_le_of_lt hB hS
    rw [lt_div_iff₀ hrc] at h1
    nlinarith
  -- number of short steps
  have hfl : (⌊R / (4 * rho0 N)⌋₊ : ℝ) ≤ R / (4 * rho0 N) := Nat.floor_le (by positivity)
  have hn' : (n : ℝ) ≤ R / (4 * rho0 N) + 3 := by
    have : (n : ℝ) ≤ (⌊R / (4 * rho0 N)⌋₊ : ℝ) + 3 := by exact_mod_cast hn
    linarith
  have hℓn : ℓ * n ≤ 21 / 20 * (R / 4 + 3 * rho0 N) := by
    have e : rho0 N * (R / (4 * rho0 N)) = R / 4 := by field_simp
    rw [hℓ]
    nlinarith
  have hdist : ‖Z (x n) - y‖ ≤ ‖Z (x 0) - Z (x n)‖ + ‖Z v₀ - y‖ := by
    rw [← hx0]
    calc ‖Z (x n) - y‖ = ‖(Z (x 0) - y) - (Z (x 0) - Z (x n))‖ := by congr 1; abel
      _ ≤ ‖Z (x 0) - y‖ + ‖Z (x 0) - Z (x n)‖ := norm_sub_le _ _
      _ = _ := add_comm _ _
  apply angle_lt_of_chord (hZ.2.1 _) hy hR0 hR2
  nlinarith

end Cap

/-- **Every word of length `≤ R/(4ρ₀) + 3` lifts through frames inside the cap**, if the cap strain
is `< (1/15)η₁²R/r_c`. -/
theorem good_of_small (hLC : LinkCycleStatement) (hZ : HullConfig Z) {rc : ℝ}
    (hcov : Covers Z rc) (hrc : 0 < rc) {y : Space} {R : ℝ} (hy : ‖y‖ = 1)
    (hR : CapRange N rc R) (hfree : CapDefectFree Z y R)
    (hS : Str Z (capTris Z y R) < 1 / 15 * etaS ^ 2 * R / rc) {v₀ : Fin N}
    (hv₀ : ‖Z v₀ - y‖ ≤ rc) {φ₀ : Fin 6 → Fin N} (hφ₀ : Valid Z v₀ φ₀) :
    Good Z (fun v => InnerProductGeometry.angle (Z v) y < R) (⌊R / (4 * rho0 N)⌋₊ + 3)
      (v₀, φ₀) := by
  intro u hu
  set F : ℕ → Fr N := fun i => (u.take i).foldl (step Z) (v₀, φ₀) with hFdef
  have hFs : ∀ i (hi : i < u.length), F (i + 1) = step Z (F i) u[i] := by
    intro i hi
    simp only [hFdef]
    rw [List.take_add_one, List.getElem?_eq_getElem hi, List.foldl_append]; rfl
  have key : ∀ i, i ≤ u.length → ∀ i' ≤ i,
      Valid Z (F i').1 (F i').2 ∧ InnerProductGeometry.angle (Z (F i').1) y < R := by
    intro i
    induction i with
    | zero =>
      intro _ i' hi'
      obtain rfl : i' = 0 := by omega
      refine ⟨hφ₀, ?_⟩
      have hR1 := hR
      obtain ⟨h1, h2, h3⟩ := hR1
      have hρ : 0 < rho0 N := rho0_pos (by have := hZ.1; omega)
      exact angle_lt_of_chord (hZ.2.1 _) hy (by nlinarith) h2
        (by show ‖Z v₀ - y‖ ≤ _; nlinarith)
    | succ i ih =>
      intro hi i' hi'
      rcases Nat.lt_or_ge i' (i + 1) with h | h
      · exact ih (by omega) i' (by omega)
      obtain rfl : i' = i + 1 := by omega
      have hcap : InnerProductGeometry.angle (Z (F (i + 1)).1) y < R := by
        refine walk_in_cap hZ hcov hrc hy hR hS hv₀ (fun j => (F j).1) (i + 1) rfl
          (by omega) fun j hj => ?_
        obtain ⟨hv, hc⟩ := ih (by omega) j (by omega)
        refine ⟨hc, ?_⟩
        obtain ⟨t, ht, he⟩ := tri_of_valid hv u[j]
        refine ⟨t, ht, by rw [he]; simp, ?_⟩
        show (F (j + 1)).1 ∈ triVerts t
        rw [hFs j (by omega), step_fst, he]; simp
      refine ⟨?_, hcap⟩
      have hdeg := hfree _ hcap
      obtain ⟨χ, hχ⟩ := exists_valid hLC hZ hdeg
      rw [hFs i (by omega)] at hχ ⊢
      exact (step_spec (ih (by omega) i le_rfl).1 hχ).1
  have := key u.length le_rfl u.length le_rfl
  simp only [hFdef, List.take_length] at this
  exact this

/-! ## 8. The dichotomy -/

/-- `|a| + |b| ≤ 2·|a + bω|`. -/
theorem natAbs_add_le (a b : ℤ) : ((a.natAbs + b.natAbs : ℕ) : ℝ) ≤ 2 * latNorm (a, b) := by
  have h := latNorm_sq (a, b)
  simp only at h
  push_cast
  rw [Nat.cast_natAbs, Nat.cast_natAbs, Int.cast_abs, Int.cast_abs]
  have hL := latNorm_nonneg (a, b)
  have ha := sq_abs (a : ℝ)
  have hb := sq_abs (b : ℝ)
  have hab := abs_mul (a : ℝ) b
  have hn := neg_abs_le ((a : ℝ) * b)
  have h4 : (|(a : ℝ)| + |(b : ℝ)|) ^ 2 ≤ (2 * latNorm (a, b)) ^ 2 := by
    nlinarith [sq_nonneg (|(a : ℝ)| - |(b : ℝ)|)]
  exact (pow_le_pow_iff_left₀ (by positivity) (by positivity) two_ne_zero).mp h4

/-- **N6 (Lemma 4.1, case (A′) by edge paths), from N3's link cycle.** -/
theorem liftDichotomy_of_linkCycle (hLC : LinkCycleStatement) :
    LiftDichotomyStatement (1 / 15) (1 / 8) := by
  intro N Z hZ rc hcov y R hy hR hfree v₀ hv₀
  by_cases hS : 1 / 15 * etaS ^ 2 * R / rc ≤ Str Z (capTris Z y R)
  · exact Or.inl hS
  right
  push Not at hS
  have hrc : 0 < rc := by
    by_contra hrc
    push Not at hrc
    have hR0 : 0 ≤ R := by
      obtain ⟨h1, -, -⟩ := hR
      have := rho0_pos (N := N) (by have := hZ.1; omega)
      nlinarith
    have : 1 / 15 * etaS ^ 2 * R / rc ≤ 0 :=
      div_nonpos_of_nonneg_of_nonpos (by unfold etaS; positivity) hrc
    linarith [Str_nonneg Z (capTris Z y R)]
  obtain ⟨h1, h2, h3⟩ := hR
  have hρ : 0 < rho0 N := rho0_pos (by have := hZ.1; omega)
  have hcap0 : InnerProductGeometry.angle (Z v₀) y < R :=
    angle_lt_of_chord (hZ.2.1 _) hy (by nlinarith) h2 (by nlinarith)
  obtain ⟨φ₀, hφ₀⟩ := exists_valid hLC hZ (hfree _ hcap0)
  have hG := good_of_small hLC hZ hcov hrc hy ⟨h1, h2, h3⟩ hfree hS hv₀ hφ₀
  refine ⟨fun ξ => (liftAt Z (v₀, φ₀) ξ).1, rfl, ?_⟩
  rintro ⟨a, b⟩ hξ
  have hab : a.natAbs + b.natAbs + 2 ≤ ⌊R / (4 * rho0 N)⌋₊ + 3 := by
    have h := natAbs_add_le a b
    have h' : ((a.natAbs + b.natAbs : ℕ) : ℝ) ≤ R / (4 * rho0 N) := by
      have e : 2 * (1 / 8 * R / rho0 N) = R / (4 * rho0 N) := by field_simp; ring
      linarith
    have := Nat.le_floor h'
    omega
  have hL : Good Z (fun v => InnerProductGeometry.angle (Z v) y < R) 1 (liftAt Z (v₀, φ₀) (a, b)) :=
    (hG.mono (by simp only; omega)).lift
  refine ⟨hL.prop, ?_⟩
  unfold LatStar
  have e : ∀ k, (liftAt Z (v₀, φ₀) ((a, b) + latDir k)).1 = (liftAt Z (v₀, φ₀) (a, b)).2 k :=
    fun k => by rw [lift_add_dir hG hab k, step_fst]
  simp only [e]
  exact hL.valid.2.2

/-- **N6 discharged** with the literal constants `cA1 = 1/15`, `κ = 1/8` (N3 from `Paper2.S3Fan`). -/
theorem liftDichotomy_holds : LiftDichotomyStatement (1 / 15) (1 / 8) :=
  liftDichotomy_of_linkCycle Fan.linkCycle_holds

end SphericalLogEnergy.Strain.Lift
