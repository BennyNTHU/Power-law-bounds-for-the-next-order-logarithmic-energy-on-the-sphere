import Mathlib
import LowerBound.S3Statements
import LowerBound.S3Fan

/-!
# N7 `S3Dev`: the developing map and injectivity of the lattice labelling (§2 N7, §4)

Main result:

* `devInjective_holds : DevInjectiveStatement` — on a defect-free cap, a lattice labelling `E`
  with the star property on the disk of radius `s + 1` is injective on the disk of radius `s`.
  **No covering hypothesis is needed** (the statement in `S3Statements` is discharged as is).

Route (étalé space, decided in the spike, `tasks/E-in/W1-dev-lean.md`):

1. *Abstract part.* A `FlatAtlas` (open preconnected chart domains, affine transitions, rigid
   charts) gives a sheaf of locally affine-in-a-chart ("flat") functions; its étalé space is a
   covering over the union of the domains (`covering`), so on a simply connected, locally path
   connected open `Ω` a developing map exists (`dev_exists`), via
   `IsCoveringMapOn.existsUnique_continuousMap_lifts`.
2. *Atlas of the hull triangulation.* Barycentric charts on open stars (cones) of vertex sets with
   admissible integer positions (`atlas`): vertex charts at degree-6 vertices (hexagonal frames
   from the link cycle, N3) and edge charts (every edge lies in exactly two triangles). Hence the
   cone over the cap is covered (`cap_cover`): the only possible cone points are defect vertices,
   all outside the cap. `Ω = capCone y R` is convex, hence simply connected.
3. *Lattice step.* Along `E`, the developing map satisfies the hexagon recurrence
   (`neighbour_eval`, `pos_rec`), so it is affine in `ξ` with nondegenerate linear part
   (`lattice_affine`, `linV_injective`); hence `E` is injective.

The geometric input (`ConeGeom`: independence, face property, cover, two triangles per edge) is
proved for every `HullConfig` (`hull_coneGeom`) from Route A's triangulation and S3Fan's link cycle.
-/

noncomputable section

open Set Filter Topology TopologicalSpace CategoryTheory Opposite

namespace SphericalLogEnergy.Strain.Dev

/-- Chart target: lattice coordinates `(m, n)` (real). -/
abbrev P := ℝ × ℝ

/-- Transition group: real affine maps of the plane. -/
abbrev Aff := P →ᵃ[ℝ] P

/-- A flat atlas on `X`: open preconnected chart domains, affine transitions, rigid charts. -/
structure FlatAtlas (X : Type) [TopologicalSpace X] (ι : Type) where
  dom : ι → Set X
  isOpen_dom : ∀ i, IsOpen (dom i)
  isPreconnected_dom : ∀ i, IsPreconnected (dom i)
  chart : ι → X → P
  trans : ∀ i j x, x ∈ dom i → x ∈ dom j → ∃ k : Aff, ∀ᶠ y in 𝓝 x, chart j y = k (chart i y)
  rigid : ∀ i (W : Set X), IsOpen W → W.Nonempty → W ⊆ dom i → ∀ g g' : Aff,
    (∀ y ∈ W, g (chart i y) = g' (chart i y)) → g = g'

variable {X : Type} [TopologicalSpace X] {ι : Type} (A : FlatAtlas X ι)

/-- `f` is flat at `x`: near `x` it is an affine image of some chart. -/
def FlatAt (f : X → P) (x : X) : Prop :=
  ∃ i, x ∈ A.dom i ∧ ∃ g : Aff, ∀ᶠ y in 𝓝 x, f y = g (A.chart i y)

variable {A}

theorem FlatAt.congr {f f' : X → P} {x : X} (h : FlatAt A f x) (e : f =ᶠ[𝓝 x] f') :
    FlatAt A f' x := by
  obtain ⟨i, hi, g, hg⟩ := h
  exact ⟨i, hi, g, (hg.and e).mono fun y hy => hy.2 ▸ hy.1⟩

/-- A flat function is flat with respect to every chart around the point. -/
theorem FlatAt.any {f : X → P} {x : X} (h : FlatAt A f x) {j : ι} (hj : x ∈ A.dom j) :
    ∃ g : Aff, ∀ᶠ y in 𝓝 x, f y = g (A.chart j y) := by
  obtain ⟨i, hi, g, hg⟩ := h
  obtain ⟨k, hk⟩ := A.trans j i x hj hi
  refine ⟨g.comp k, (hg.and hk).mono fun y hy => ?_⟩
  rw [hy.1, hy.2]; rfl

/-- **Identity theorem.** Two functions flat on a chart domain that agree near one point of it
agree on the whole domain. -/
theorem flat_identity {f₁ f₂ : X → P} {i : ι} (h₁ : ∀ x ∈ A.dom i, FlatAt A f₁ x)
    (h₂ : ∀ x ∈ A.dom i, FlatAt A f₂ x) {x₀ : X} (hx₀ : x₀ ∈ A.dom i) (e : f₁ =ᶠ[𝓝 x₀] f₂) :
    ∀ x ∈ A.dom i, f₁ =ᶠ[𝓝 x] f₂ := by
  set S := {x | f₁ =ᶠ[𝓝 x] f₂}
  have hSo : IsOpen S := isOpen_iff_mem_nhds.mpr fun x hx => hx.eventually_nhds
  -- closed in `dom i`
  have hcl : closure S ∩ A.dom i ⊆ S := by
    rintro x ⟨hxc, hxd⟩
    obtain ⟨g₁, hg₁⟩ := (h₁ x hxd).any hxd
    obtain ⟨g₂, hg₂⟩ := (h₂ x hxd).any hxd
    obtain ⟨V, hV, hVo, hxV⟩ := eventually_nhds_iff.mp
      (hg₁.and (hg₂.and ((A.isOpen_dom i).mem_nhds hxd)))
    have hne : (V ∩ S).Nonempty := mem_closure_iff.mp hxc V hVo hxV
    obtain ⟨z, hzV, hzS⟩ := hne
    obtain ⟨W, hW, hWo, hzW⟩ := eventually_nhds_iff.mp (hzS.and ((hVo.mem_nhds hzV)))
    have hg : g₁ = g₂ := A.rigid i W hWo ⟨z, hzW⟩ (fun y hy => (hV y (hW y hy).2).2.2)
      g₁ g₂ fun y hy => by
        have h1 := (hV y (hW y hy).2)
        rw [← h1.1, ← h1.2.1]; exact (hW y hy).1
    filter_upwards [hVo.mem_nhds hxV] with y hy
    rw [(hV y hy).1, (hV y hy).2.1, hg]
  have := (A.isPreconnected_dom i).subset_of_closure_inter_subset hSo ⟨x₀, hx₀, e⟩ hcl
  exact fun x hx => this hx


/-- Identity theorem on a preconnected open subset of a chart domain. -/
theorem flat_identity_on {f₁ f₂ : X → P} {i : ι} {S : Set X} (hSo : IsOpen S)
    (hSc : IsPreconnected S) (hSi : S ⊆ A.dom i) (h₁ : ∀ x ∈ S, FlatAt A f₁ x)
    (h₂ : ∀ x ∈ S, FlatAt A f₂ x) {x₀ : X} (hx₀ : x₀ ∈ S) (e : f₁ =ᶠ[𝓝 x₀] f₂) :
    ∀ x ∈ S, f₁ =ᶠ[𝓝 x] f₂ := by
  set U := {x | f₁ =ᶠ[𝓝 x] f₂}
  have hUo : IsOpen U := isOpen_iff_mem_nhds.mpr fun x hx => hx.eventually_nhds
  have hcl : closure U ∩ S ⊆ U := by
    rintro x ⟨hxc, hxS⟩
    obtain ⟨g₁, hg₁⟩ := (h₁ x hxS).any (hSi hxS)
    obtain ⟨g₂, hg₂⟩ := (h₂ x hxS).any (hSi hxS)
    obtain ⟨V, hV, hVo, hxV⟩ := eventually_nhds_iff.mp (hg₁.and (hg₂.and (hSo.mem_nhds hxS)))
    obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.mp hxc V hVo hxV
    obtain ⟨W', hW, hWo, hzW⟩ := eventually_nhds_iff.mp (hzU.and (hVo.mem_nhds hzV))
    have hg : g₁ = g₂ := A.rigid i W' hWo ⟨z, hzW⟩ (fun y hy => hSi (hV y (hW y hy).2).2.2)
      g₁ g₂ fun y hy => by
        have h1 := (hV y (hW y hy).2)
        rw [← h1.1, ← h1.2.1]; exact (hW y hy).1
    filter_upwards [hVo.mem_nhds hxV] with y hy
    rw [(hV y hy).1, (hV y hy).2.1, hg]
  have := hSc.subset_of_closure_inter_subset hUo ⟨x₀, hx₀, e⟩ hcl
  exact fun x hx => this hx

/-! ## The sheaf of flat functions and its étalé space -/

open Classical in
/-- Extension by `0` of a function on a subset. -/
def extU {U : Set X} (f : U → P) : X → P := fun x => if h : x ∈ U then f ⟨x, h⟩ else 0

omit [TopologicalSpace X] in
theorem extU_of_mem {U : Set X} (f : U → P) {x : X} (h : x ∈ U) : extU f x = f ⟨x, h⟩ := by
  simp [extU, h]


end SphericalLogEnergy.Strain.Dev

namespace SphericalLogEnergy.Strain.Dev

variable {X : TopCat.{0}} {ι : Type} {A : FlatAtlas X ι}

variable (A) in
/-- Flatness as a local predicate on `X`. -/
def flatPred : TopCat.LocalPredicate (fun _ : X => P) where
  pred {U} f := ∀ x : U, FlatAt A (extU (U := (U : Set X)) f) x.1
  res {U V} i f h := fun x => by
    refine (h ⟨x.1, i.le x.2⟩).congr ?_
    filter_upwards [U.isOpen.mem_nhds x.2] with y hy
    rw [extU_of_mem (U := (U : Set X)) _ hy, extU_of_mem (U := (V : Set X)) _ (i.le hy)]; rfl
  locality {U} f w := fun x => by
    obtain ⟨V, hxV, i, hV⟩ := w x
    refine (hV ⟨x.1, hxV⟩).congr ?_
    filter_upwards [V.isOpen.mem_nhds hxV] with y hy
    rw [extU_of_mem (U := (V : Set X)) _ hy, extU_of_mem (U := (U : Set X)) _ (i.le hy)]; rfl

variable (A) in
/-- The presheaf (a sheaf) of flat functions. -/
abbrev Fl := (TopCat.subsheafToTypes (flatPred A)).presheaf

/-- Underlying function of a section. -/
def val {U : Opens X} (s : (Fl A).obj (op U)) : U → P := (s : {f // (flatPred A).pred f}).1

theorem val_flat {U : Opens X} (s : (Fl A).obj (op U)) (x : X) (hx : x ∈ U) :
    FlatAt A (extU (val s)) x :=
  (s : {f // (flatPred A).pred f}).2 ⟨x, hx⟩

theorem val_map {U V : Opens X} (i : U ⟶ V) (s : (Fl A).obj (op V)) (x : U) :
    val ((Fl A).map i.op s) x = val s ⟨x.1, i.le x.2⟩ := rfl

/-- Building a section. -/
def mkSec {U : Opens X} (f : U → P) (hf : ∀ x : U, FlatAt A (extU f) x.1) : (Fl A).obj (op U) :=
  (⟨f, hf⟩ : {f // (flatPred A).pred f})


theorem sec_ext {U : Opens X} {s t : (Fl A).obj (op U)} (h : val s = val t) : s = t :=
  Subtype.ext h

variable (A) in
/-- A chart domain as an open set. -/
def domO (i : ι) : Opens X := ⟨A.dom i, A.isOpen_dom i⟩

theorem germ_bijective (i : ι) (y : X) (hy : y ∈ A.dom i) :
    Function.Bijective ((Fl A).germ (domO A i) y hy) := by
  constructor
  · intro s₁ s₂ h
    obtain ⟨W, hyW, iU, iV, e⟩ := (Fl A).germ_eq y hy hy s₁ s₂ h
    have hval : ∀ x (hx : x ∈ W), val s₁ ⟨x, iU.le hx⟩ = val s₂ ⟨x, iV.le hx⟩ := fun x hx => by
      have := congrArg (fun s => val s ⟨x, hx⟩) e
      simpa only [val_map] using this
    have hev : extU (val s₁) =ᶠ[𝓝 y] extU (val s₂) := by
      filter_upwards [W.isOpen.mem_nhds hyW] with x hx
      rw [extU_of_mem _ (iU.le hx), extU_of_mem _ (iV.le hx)]; exact hval x hx
    have key := flat_identity (A := A) (i := i) (fun x hx => val_flat s₁ x hx)
      (fun x hx => val_flat s₂ x hx) hy hev
    apply sec_ext; funext x
    have := (key x.1 x.2).self_of_nhds
    rwa [extU_of_mem _ x.2, extU_of_mem _ x.2] at this
  · intro t
    obtain ⟨V, hyV, s, hs⟩ := (Fl A).exists_germ_eq t
    obtain ⟨g, hg⟩ := (val_flat s y hyV).any hy
    let S : (Fl A).obj (op (domO A i)) := mkSec (fun x => g (A.chart i x.1)) fun x =>
      ⟨i, x.2, g, by
        filter_upwards [(A.isOpen_dom i).mem_nhds x.2] with z hz
        rw [extU_of_mem (U := ((domO A i : Opens X) : Set X)) _ hz]⟩
    refine ⟨S, ?_⟩
    rw [← hs]
    obtain ⟨W', hW', hW'o, hyW'⟩ := eventually_nhds_iff.mp hg
    let W : Opens X := ⟨W' ∩ (A.dom i ∩ V), hW'o.inter ((A.isOpen_dom i).inter V.isOpen)⟩
    refine (Fl A).germ_ext W ⟨hyW', hy, hyV⟩ (homOfLE fun x hx => hx.2.1)
      (homOfLE fun x hx => hx.2.2) ?_
    apply sec_ext; funext x
    have h1 := hW' x.1 x.2.1
    rw [extU_of_mem _ x.2.2.2] at h1
    rw [val_map, val_map, h1]; rfl


open TopCat.Presheaf in
/-- The étalé space of flat germs is a covering over the union of the chart domains. -/
theorem covering :
    IsCoveringMapOn (EtaleSpace.base (F := Fl A)) (⋃ i, A.dom i) := by
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  refine IsEvenlyCovered.to_isEvenlyCovered_preimage
    (I := WithDiscreteTopology (ToType ((Fl A).stalk x))) ?_
  refine ⟨inferInstance, domO A i, hi, (domO A i).isOpen,
    (domO A i).isOpen.preimage (EtaleSpace.continuous_base _),
    EtaleSpace.homeomorph (domO A i) (fun y hy => germ_bijective i y hy) x hi, ?_⟩
  simp

open TopCat.Presheaf in
/-- **Developing map.** On an open, simply connected, locally path-connected set covered by the
chart domains, there is a function that is flat at every point and equals a prescribed chart
near a base point. -/
theorem dev_exists (Ω : Set X) (hΩ : IsOpen Ω) [SimplyConnectedSpace Ω]
    [LocallyPathConnectedSpace Ω] (hcov : Ω ⊆ ⋃ i, A.dom i) {x₀ : X} (hx₀ : x₀ ∈ Ω) {i₀ : ι}
    (hi₀ : x₀ ∈ A.dom i₀) :
    ∃ dev : X → P, (∀ x ∈ Ω, FlatAt A dev x) ∧ dev =ᶠ[𝓝 x₀] A.chart i₀ := by
  classical
  let f : C(Ω, X) := ⟨Subtype.val, continuous_subtype_val⟩
  let s₀ : (Fl A).obj (op (domO A i₀)) := mkSec (fun x => A.chart i₀ x.1) fun x =>
    ⟨i₀, x.2, AffineMap.id ℝ P, by
      filter_upwards [(A.isOpen_dom i₀).mem_nhds x.2] with z hz
      rw [extU_of_mem (U := ((domO A i₀ : Opens X) : Set X)) _ hz]; rfl⟩
  let e₀ : (Fl A).EtaleSpace := ⟨x₀, (Fl A).germ (domO A i₀) x₀ hi₀ s₀⟩
  obtain ⟨F, ⟨hF0, hFp⟩, -⟩ := (covering (A := A)).existsUnique_continuousMap_lifts f
    (a₀ := ⟨x₀, hx₀⟩) (e₀ := e₀) rfl (fun a => hcov a.2)
  have hbase : ∀ a : Ω, (F a).base = a.1 := fun a => congrFun hFp a
  let devΩ : Ω → P := fun a => TopCat.stalkToFiber (flatPred A) (F a).base (F a).germ
  let dev : X → P := fun x => if h : x ∈ Ω then devΩ ⟨x, h⟩ else 0
  have hdev : ∀ a : Ω, dev a.1 = devΩ a := fun a => by simp [dev, a.2]
  -- near each point, `dev` is the representing section
  have key : ∀ a : Ω, ∀ (U : Opens X) (hU : (F a).base ∈ U) (s : (Fl A).obj (op U)),
      (Fl A).germ U (F a).base hU s = (F a).germ → dev =ᶠ[𝓝 a.1] extU (val s) := by
    intro a U hU s hs
    have h1 := (F a).eventually_nhds hU s hs
    have h2 := F.continuous.continuousAt.eventually h1
    have h3 : ∀ᶠ b : Ω in 𝓝 a, dev b.1 = extU (val s) b.1 := by
      filter_upwards [h2] with b ⟨hbU, hb⟩
      rw [hdev]
      show TopCat.stalkToFiber (flatPred A) (F b).base (F b).germ = _
      rw [hb, TopCat.stalkToFiber_germ]
      have : ∀ (z : X) (hz : z ∈ U), z = b.1 → val s ⟨z, hz⟩ = extU (val s) b.1 := by
        rintro z hz rfl; rw [extU_of_mem _ hz]
      exact this _ hbU (hbase b)
    rw [← hΩ.isOpenEmbedding_subtypeVal.map_nhds_eq a] at *
    exact Filter.eventually_map.mpr h3
  refine ⟨dev, fun x hx => ?_, ?_⟩
  · obtain ⟨U, hU, s, hs⟩ := (Fl A).exists_germ_eq (F ⟨x, hx⟩).germ
    have hxU : x ∈ U := by rw [← show (F ⟨x, hx⟩).base = x from hbase _]; exact hU
    exact (val_flat s x hxU).congr (key ⟨x, hx⟩ U hU s hs).symm
  · have k₀ := key ⟨x₀, hx₀⟩
    rw [hF0] at k₀
    refine (k₀ (domO A i₀) hi₀ s₀ rfl).trans ?_
    filter_upwards [(A.isOpen_dom i₀).mem_nhds hi₀] with z hz
    rw [extU_of_mem (U := ((domO A i₀ : Opens X) : Set X)) _ hz]; rfl

end SphericalLogEnergy.Strain.Dev

/-! ## The lattice layer -/

namespace SphericalLogEnergy.Strain.Dev


/-- Integer pairs as points of the coordinate plane. -/
def toP (ξ : ℤ × ℤ) : P := ((ξ.1 : ℝ), (ξ.2 : ℝ))

theorem latDir_rec (k : Fin 6) : latDir (k + 2) = latDir (k + 1) - latDir k := by
  fin_cases k <;> decide

theorem latDir_add3 (k : Fin 6) : latDir (k + 3) = -latDir k := by
  fin_cases k <;> decide


/-- The norm square `m² + mn + n²` as an integer. -/
def nsq (ξ : ℤ × ℤ) : ℤ := ξ.1 ^ 2 + ξ.1 * ξ.2 + ξ.2 ^ 2

theorem latNorm_sq' (ξ : ℤ × ℤ) : latNorm ξ ^ 2 = (nsq ξ : ℝ) := by
  rw [latNorm_sq]; unfold nsq; push_cast; ring

/-- Every nonzero lattice point has a unit step that decreases the norm. -/
theorem exists_step_down (ξ : ℤ × ℤ) (h : ξ ≠ 0) : ∃ k, nsq (ξ - latDir k) < nsq ξ := by
  obtain ⟨m, n⟩ := ξ
  have h' : m ≠ 0 ∨ n ≠ 0 := by
    by_contra hc; push Not at hc; exact h (by simp [hc.1, hc.2])
  by_cases h0 : 2 * m + n ≥ 2
  · exact ⟨0, by simp [nsq, latDir]; nlinarith⟩
  by_cases h1 : m + 2 * n ≥ 2
  · exact ⟨1, by simp [nsq, latDir]; nlinarith⟩
  by_cases h2 : n - m ≥ 2
  · exact ⟨2, by simp [nsq, latDir]; nlinarith⟩
  by_cases h3 : -2 * m - n ≥ 2
  · exact ⟨3, by simp [nsq, latDir]; nlinarith⟩
  by_cases h4 : -m - 2 * n ≥ 2
  · exact ⟨4, by simp [nsq, latDir]; nlinarith⟩
  by_cases h5 : m - n ≥ 2
  · exact ⟨5, by simp [nsq, latDir]; nlinarith⟩
  exfalso; omega

theorem nsq_nonneg (ξ : ℤ × ℤ) : 0 ≤ nsq ξ := by
  unfold nsq; nlinarith [sq_nonneg (ξ.1 + ξ.2), sq_nonneg ξ.1, sq_nonneg ξ.2]

theorem latNorm_lt_of_nsq_lt {ξ η : ℤ × ℤ} (h : nsq η < nsq ξ) : latNorm η < latNorm ξ := by
  have h1 := latNorm_sq' ξ
  have h2 := latNorm_sq' η
  have : (nsq η : ℝ) < nsq ξ := by exact_mod_cast h
  nlinarith [latNorm_nonneg ξ, latNorm_nonneg η]

/-- The affine function with prescribed values at `0`, `d₀`, `d₁`. -/
def linV (V : ℤ × ℤ → P) (ξ : ℤ × ℤ) : P :=
  V 0 + (ξ.1 : ℝ) • (V (latDir 0) - V 0) + (ξ.2 : ℝ) • (V (latDir 1) - V 0)

theorem linV_add_sub (V : ℤ × ℤ → P) (a b c : ℤ × ℤ) :
    linV V (a + b - c) = linV V a + linV V b - linV V c := by
  unfold linV
  simp only [Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub, Int.cast_add, Int.cast_sub]
  ext <;> simp <;> ring

theorem linV_rec (V : ℤ × ℤ → P) (ξ : ℤ × ℤ) (j : Fin 6) :
    linV V (ξ + latDir (j + 2)) = linV V (ξ + latDir (j + 1)) - linV V (ξ + latDir j) + linV V ξ := by
  have : ξ + latDir (j + 2) = (ξ + latDir (j + 1)) + ξ - (ξ + latDir j) := by
    rw [latDir_rec]; abel
  rw [this, linV_add_sub]; abel

/-- Propagation around a hexagon: two consecutive neighbour values determine all six. -/
theorem hex_propagate (V W : ℤ × ℤ → P) (ξ : ℤ × ℤ)
    (hV : ∀ j : Fin 6, V (ξ + latDir (j + 2)) = V (ξ + latDir (j + 1)) - V (ξ + latDir j) + V ξ)
    (hW : ∀ j : Fin 6, W (ξ + latDir (j + 2)) = W (ξ + latDir (j + 1)) - W (ξ + latDir j) + W ξ)
    (h0 : V ξ = W ξ) (k : Fin 6) (hk : V (ξ + latDir k) = W (ξ + latDir k))
    (hk1 : V (ξ + latDir (k + 1)) = W (ξ + latDir (k + 1))) :
    ∀ j, V (ξ + latDir j) = W (ξ + latDir j) := by
  have nx : ∀ i : Fin 6, V (ξ + latDir i) = W (ξ + latDir i) →
      V (ξ + latDir (i + 1)) = W (ξ + latDir (i + 1)) →
      V (ξ + latDir (i + 2)) = W (ξ + latDir (i + 2)) := fun i a b => by
    rw [hV, hW, a, b, h0]
  have f1 : ∀ k : Fin 6, k + 1 + 1 = k + 2 := by decide
  have f2 : ∀ k : Fin 6, k + 1 + 2 = k + 3 := by decide
  have f3 : ∀ k : Fin 6, k + 2 + 1 = k + 3 := by decide
  have f4 : ∀ k : Fin 6, k + 2 + 2 = k + 4 := by decide
  have f5 : ∀ k : Fin 6, k + 3 + 1 = k + 4 := by decide
  have f6 : ∀ k : Fin 6, k + 3 + 2 = k + 5 := by decide
  have h2 := nx k hk hk1
  have h3 := nx (k + 1) hk1 (by rw [f1]; exact h2)
  rw [f2] at h3
  have h4 := nx (k + 2) h2 (by rw [f3]; exact h3)
  rw [f4] at h4
  have h5 := nx (k + 3) h3 (by rw [f5]; exact h4)
  rw [f6] at h5
  intro j
  obtain ⟨d, rfl⟩ : ∃ d, j = k + d := ⟨j - k, by abel⟩
  fin_cases d
  · simpa using hk
  · exact hk1
  · exact h2
  · exact h3
  · exact h4
  · exact h5

/-- **Lattice lemma.** A function on the lattice satisfying the hexagon recurrence at every point
of the open disk of radius `s` (with `0 < s`) is affine there, with its values at `0, d₀, d₁`. -/
theorem lattice_affine (V : ℤ × ℤ → P) {s : ℝ}
    (hrec : ∀ ξ : ℤ × ℤ, latNorm ξ < s →
      ∀ j : Fin 6, V (ξ + latDir (j + 2)) = V (ξ + latDir (j + 1)) - V (ξ + latDir j) + V ξ) :
    ∀ ξ : ℤ × ℤ, latNorm ξ < s → V ξ = linV V ξ ∧ ∀ j, V (ξ + latDir j) = linV V (ξ + latDir j) := by
  have hW := fun ξ (j : Fin 6) => linV_rec V ξ j
  -- strong induction on `nsq`
  suffices H : ∀ n : ℕ, ∀ ξ : ℤ × ℤ, nsq ξ = n → latNorm ξ < s →
      V ξ = linV V ξ ∧ ∀ j, V (ξ + latDir j) = linV V (ξ + latDir j) by
    intro ξ hξ; exact H _ ξ (Int.toNat_of_nonneg (nsq_nonneg ξ)).symm hξ
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro ξ hn hξ
    by_cases h0 : ξ = 0
    · subst h0
      have hV0 : V 0 = linV V 0 := by simp [linV]
      refine ⟨hV0, hex_propagate V (linV V) 0 (hrec 0 hξ) (hW 0) hV0 0 ?_ ?_⟩
      · simp [linV, latDir]
      · simp [linV, latDir]
    obtain ⟨k, hk⟩ := exists_step_down ξ h0
    set η := ξ - latDir k
    have hηn : (nsq η).toNat < n := by
      have := nsq_nonneg η; omega
    have hη := ih _ hηn η (Int.toNat_of_nonneg (nsq_nonneg η)).symm
      ((latNorm_lt_of_nsq_lt hk).trans hξ)
    have e1 : ξ = η + latDir k := by simp [η]
    have hVξ : V ξ = linV V ξ := by rw [e1]; exact hη.2 k
    refine ⟨hVξ, hex_propagate V (linV V) ξ (hrec ξ hξ) (hW ξ) hVξ (k + 2) ?_ ?_⟩
    · have e2 : ξ + latDir (k + 2) = η + latDir (k + 1) := by
        rw [e1, latDir_rec]; abel
      rw [e2]; exact hη.2 _
    · have e3 : ξ + latDir (k + 2 + 1) = η := by
        rw [show ∀ k : Fin 6, k + 2 + 1 = k + 3 by decide, latDir_add3, e1]; abel
      rw [e3]; exact hη.1

end SphericalLogEnergy.Strain.Dev

/-! ## Cones over the triangles, barycentric weights -/

namespace SphericalLogEnergy.Strain.Dev

open Smale7.ErrorControl.RouteAGL (triAt MemT region)
open Finset

variable {N : ℕ} (Z : Fin N → Space)

/-- The vertices of a triple, as a `Fin 3`-family. -/
def triIdx (t : Fin N × Fin N × Fin N) : Fin 3 → Fin N := ![t.1, t.2.1, t.2.2]

/-- The vertex vectors of a triple. -/
def triVec (t : Fin N × Fin N × Fin N) : Fin 3 → Space := fun k => Z (triIdx t k)

open Classical in
/-- Coordinates with respect to the vertex vectors of `t` (junk `0` if they are dependent). -/
def coordL (t : Fin N × Fin N × Fin N) (k : Fin 3) : Space →ₗ[ℝ] ℝ :=
  if h : LinearIndependent ℝ (triVec Z t) then
    (basisOfLinearIndependentOfCardEqFinrank h (by simp)).coord k
  else 0

/-- The closed cone over the triangle `t`. -/
def cone (t : Fin N × Fin N × Fin N) : Set Space := {x | ∀ k, 0 ≤ coordL Z t k x}

open Classical in
/-- Barycentric weights (unnormalised) of `x` with respect to `t`, indexed by vertices. -/
def wt (t : Fin N × Fin N × Fin N) (x : Space) (u : Fin N) : ℝ :=
  ∑ k, if triIdx t k = u then coordL Z t k x else 0

/-- **Geometric input** (hull triangulation, in cone form): vertex vectors of a triangle are
independent; the barycentric weights of a point do not depend on the triangle containing it (face
property); the cones cover `ℝ³ \ {0}`; every edge lies in exactly two triangles. -/
structure ConeGeom : Prop where
  indep : ∀ t ∈ T Z, LinearIndependent ℝ (triVec Z t)
  face : ∀ t ∈ T Z, ∀ t' ∈ T Z, ∀ x, x ∈ cone Z t → x ∈ cone Z t' → wt Z t x = wt Z t' x
  cover : ∀ x : Space, x ≠ 0 → ∃ t ∈ T Z, x ∈ cone Z t
  edge2 : ∀ t ∈ T Z, ∀ a ∈ triVerts t, ∀ b ∈ triVerts t, a ≠ b → ∃ t' ∈ T Z, t' ≠ t ∧
    a ∈ triVerts t' ∧ b ∈ triVerts t' ∧
    ∀ t'' ∈ T Z, a ∈ triVerts t'' → b ∈ triVerts t'' → t'' = t ∨ t'' = t'

open Classical in
/-- Global barycentric weights. -/
def W (x : Space) : Fin N → ℝ :=
  if h : ∃ t ∈ T Z, x ∈ cone Z t then wt Z h.choose x else 0

variable {Z}

theorem coordL_eq {t : Fin N × Fin N × Fin N} (h : LinearIndependent ℝ (triVec Z t)) (k : Fin 3) :
    coordL Z t k = (basisOfLinearIndependentOfCardEqFinrank h (by simp)).coord k := by
  simp [coordL, h]

theorem coordL_continuous (t : Fin N × Fin N × Fin N) (k : Fin 3) :
    Continuous (coordL Z t k) := (coordL Z t k).continuous_of_finiteDimensional

theorem sum_coordL {t : Fin N × Fin N × Fin N} (h : LinearIndependent ℝ (triVec Z t)) (x : Space) :
    ∑ k, coordL Z t k x • triVec Z t k = x := by
  simp only [coordL_eq h, Module.Basis.coord_apply]
  conv_rhs => rw [← (basisOfLinearIndependentOfCardEqFinrank h (by simp)).sum_repr x]
  simp

theorem coordL_comb {t : Fin N × Fin N × Fin N} (h : LinearIndependent ℝ (triVec Z t))
    (c : Fin 3 → ℝ) (k : Fin 3) : coordL Z t k (∑ j, c j • triVec Z t j) = c k := by
  set b := basisOfLinearIndependentOfCardEqFinrank h (by simp)
  have : ∑ j, c j • triVec Z t j = ∑ j, c j • b j := by simp [b]
  have e : ∑ j, c j • b j = b.equivFun.symm c := by simp [Module.Basis.equivFun_symm_apply]
  rw [this, e, coordL_eq h, Module.Basis.coord_apply, ← Module.Basis.equivFun_apply,
    LinearEquiv.apply_symm_apply]

theorem isClosed_cone (t : Fin N × Fin N × Fin N) : IsClosed (cone Z t) := by
  have : cone Z t = ⋂ k, (coordL Z t k) ⁻¹' Set.Ici 0 := by ext x; simp [cone]
  rw [this]
  exact isClosed_iInter fun k => isClosed_Ici.preimage (coordL_continuous t k)

theorem triIdx_injective {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) : Function.Injective (triIdx t) := by
  obtain ⟨h1, h2, -⟩ := Smale7.ErrorControl.RouteAGL.mem_surfTri.mp ht
  rw [Fin.lt_def] at h1 h2
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp [triIdx, Fin.ext_iff] at hij ⊢ <;> omega

theorem mem_triVerts_iff {t : Fin N × Fin N × Fin N} {u : Fin N} :
    u ∈ triVerts t ↔ ∃ k, triIdx t k = u := by
  simp only [triVerts, Finset.mem_insert, Finset.mem_singleton, triIdx]
  constructor
  · rintro (h | h | h)
    · exact ⟨0, by simp [h]⟩
    · exact ⟨1, by simp [h]⟩
    · exact ⟨2, by simp [h]⟩
  · rintro ⟨k, rfl⟩; fin_cases k <;> simp

theorem wt_idx {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) (x : Space) (k : Fin 3) :
    wt Z t x (triIdx t k) = coordL Z t k x := by
  unfold wt
  rw [Finset.sum_eq_single k]
  · simp
  · intro j _ hj; simp [(triIdx_injective ht).ne hj]
  · simp

theorem wt_of_not_mem {t : Fin N × Fin N × Fin N} (x : Space) {u : Fin N} (hu : u ∉ triVerts t) :
    wt Z t x u = 0 := by
  unfold wt
  refine Finset.sum_eq_zero fun k _ => ?_
  rw [if_neg]; exact fun h => hu (mem_triVerts_iff.mpr ⟨k, h⟩)

/-- Reindexing a sum over vertices of `t`. -/
theorem sum_wt {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) {M : Type*} [AddCommMonoid M]
    (x : Space) (f : Fin N → ℝ → M) (hf : ∀ u, f u 0 = 0) :
    ∑ u, f u (wt Z t x u) = ∑ k, f (triIdx t k) (coordL Z t k x) := by
  classical
  rw [← Finset.sum_subset (Finset.subset_univ (Finset.univ.image (triIdx t)))]
  · rw [Finset.sum_image fun i _ j _ h => triIdx_injective ht h]
    simp [wt_idx ht]
  · intro u _ hu
    rw [wt_of_not_mem x, hf]
    intro hm; obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hm; exact hu (by simp)

variable (G : ConeGeom Z)
include G

theorem W_eq {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) {x : Space} (hx : x ∈ cone Z t) :
    W Z x = wt Z t x := by
  have h : ∃ t ∈ T Z, x ∈ cone Z t := ⟨t, ht, hx⟩
  simp only [W, dif_pos h]
  exact G.face _ h.choose_spec.1 _ ht _ h.choose_spec.2 hx

theorem sum_W_smul {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) {x : Space} (hx : x ∈ cone Z t) :
    ∑ u, W Z x u • Z u = x := by
  rw [W_eq G ht hx, sum_wt ht x (fun u c => c • Z u) (fun _ => zero_smul _ _)]
  exact sum_coordL (G.indep t ht) x

theorem W_nonneg {x : Space} (u : Fin N) : 0 ≤ W Z x u := by
  by_cases h : ∃ t ∈ T Z, x ∈ cone Z t
  · obtain ⟨t, ht, hx⟩ := h
    rw [W_eq G ht hx]
    by_cases hu : u ∈ triVerts t
    · obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hu; rw [wt_idx ht]; exact hx k
    · rw [wt_of_not_mem x hu]
  · simp [W, h]

/-- Points of a triangle carry weight only on its vertices. -/
theorem mem_of_W_ne {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) {x : Space} (hx : x ∈ cone Z t)
    {u : Fin N} (hu : W Z x u ≠ 0) : u ∈ triVerts t := by
  by_contra h; rw [W_eq G ht hx, wt_of_not_mem x h] at hu; exact hu rfl

theorem sum_W_pos {x : Space} (hx : x ≠ 0) : 0 < ∑ u, W Z x u := by
  obtain ⟨t, ht, hxt⟩ := G.cover x hx
  refine lt_of_le_of_ne (Finset.sum_nonneg fun u _ => W_nonneg G u) fun h0 => hx ?_
  have hz : ∀ u, W Z x u = 0 := fun u =>
    (Finset.sum_eq_zero_iff_of_nonneg fun u _ => W_nonneg G u).mp h0.symm u (Finset.mem_univ _)
  rw [← sum_W_smul G ht hxt]; simp [hz]


omit G in
theorem coordL_vert {t : Fin N × Fin N × Fin N} (h : LinearIndependent ℝ (triVec Z t)) (j k : Fin 3) :
    coordL Z t k (triVec Z t j) = if k = j then 1 else 0 := by
  have := coordL_comb h (Pi.single j 1) k
  simpa [Pi.single_apply, Finset.sum_ite_eq'] using this

/-! ### Open stars and charts -/

variable (Z) in
/-- Open star (as a cone) of a vertex set `σ`: nonzero points all of whose triangles contain `σ`. -/
def ostar (σ : Finset (Fin N)) : Set Space :=
  {x | x ≠ 0 ∧ ∀ t ∈ T Z, x ∈ cone Z t → σ ⊆ triVerts t}

variable (Z) in
/-- The chart with integer vertex positions `q`: barycentric interpolation. -/
def chartF (q : Fin N → ℤ × ℤ) (x : Space) : P :=
  (∑ u, W Z x u)⁻¹ • ∑ u, W Z x u • toP (q u)

variable (Z) in
/-- Admissible positions on the star of `σ`: adjacent vertices differ by a lattice step, and the
positions are injective on the star. -/
structure GoodPos (σ : Finset (Fin N)) (q : Fin N → ℤ × ℤ) : Prop where
  adj : ∀ t ∈ T Z, σ ⊆ triVerts t → ∀ a ∈ triVerts t, ∀ b ∈ triVerts t, a ≠ b →
    ∃ i, q b - q a = latDir i
  inj : ∀ t ∈ T Z, ∀ t' ∈ T Z, σ ⊆ triVerts t → σ ⊆ triVerts t' → ∀ a ∈ triVerts t,
    ∀ b ∈ triVerts t', q a = q b → a = b

omit G in
theorem isOpen_ostar (σ : Finset (Fin N)) : IsOpen (ostar Z σ) := by
  classical
  have : ostar Z σ = {x | x ≠ 0} ∩ ⋂ t ∈ (T Z).filter (fun t => ¬ σ ⊆ triVerts t), (cone Z t)ᶜ := by
    ext x
    simp only [ostar, Set.mem_setOf_eq, Set.mem_inter_iff, Set.mem_iInter, Finset.mem_filter,
      Set.mem_compl_iff]
    constructor
    · rintro ⟨h0, h⟩; exact ⟨h0, fun t ⟨ht, hσ⟩ hx => hσ (h t ht hx)⟩
    · rintro ⟨h0, h⟩; exact ⟨h0, fun t ht hx => by_contra fun hσ => h t ⟨ht, hσ⟩ hx⟩
  rw [this]
  exact isOpen_ne.inter (isOpen_biInter_finset fun t _ => (isClosed_cone t).isOpen_compl)

omit G in
/-- Sums of functions supported on the vertices of `t ∈ T` reindex over `Fin 3`. -/
theorem sum_verts {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) {M : Type*} [AddCommMonoid M]
    (f : Fin N → M) (hf : ∀ u ∉ triVerts t, f u = 0) : ∑ u, f u = ∑ k, f (triIdx t k) := by
  classical
  rw [← Finset.sum_subset (Finset.subset_univ (Finset.univ.image (triIdx t)))]
  · rw [Finset.sum_image fun i _ j _ h => triIdx_injective ht h]
  · intro u _ hu
    exact hf u fun hm => by obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hm; exact hu (by simp)

/-- Mixing a point of a triangle with the barycentre of `σ ⊆ t` (positive weight) lands in the
open star of `σ`. -/
theorem mix_mem_ostar {σ : Finset (Fin N)} (hσ : σ.Nonempty) {t : Fin N × Fin N × Fin N}
    (ht : t ∈ T Z) (hσt : σ ⊆ triVerts t) {y : Space} (hy : y ∈ cone Z t) {a b : ℝ} (ha : 0 < a)
    (hb : 0 ≤ b) : a • ∑ u ∈ σ, Z u + b • y ∈ ostar Z σ := by
  classical
  have hli := G.indep t ht
  set c : Fin 3 → ℝ := fun k => a * (if triIdx t k ∈ σ then 1 else 0) + b * coordL Z t k y
  have hp : a • ∑ u ∈ σ, Z u + b • y = ∑ k, c k • triVec Z t k := by
    have h1 : ∑ u ∈ σ, Z u = ∑ k, (if triIdx t k ∈ σ then (1 : ℝ) else 0) • triVec Z t k := by
      rw [show ∑ u ∈ σ, Z u = ∑ u, if u ∈ σ then Z u else 0 by
        rw [Finset.sum_ite_mem, Finset.univ_inter], sum_verts ht]
      · simp [triVec]
      · intro u hu; simp only [ite_eq_right_iff]; exact fun h => absurd (hσt h) hu
    rw [h1, ← sum_coordL hli y, Finset.smul_sum, Finset.smul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp only [c, smul_smul, ← add_smul]
  have hcoord : ∀ k, coordL Z t k (a • ∑ u ∈ σ, Z u + b • y) = c k := fun k => by
    rw [hp, coordL_comb hli]
  have hcone : a • ∑ u ∈ σ, Z u + b • y ∈ cone Z t := fun k => by
    rw [hcoord]; have := hy k; positivity
  have hpos : ∀ u ∈ σ, ∃ k, triIdx t k = u ∧ 0 < coordL Z t k (a • ∑ u ∈ σ, Z u + b • y) :=
    fun u hu => by
      obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp (hσt hu)
      refine ⟨k, rfl, ?_⟩
      rw [hcoord]; have := hy k; simp only [c, if_pos hu]; positivity
  refine ⟨fun h0 => ?_, fun t' ht' hx' u hu => ?_⟩
  · obtain ⟨u, hu⟩ := hσ
    obtain ⟨k, -, hk⟩ := hpos u hu
    rw [h0, map_zero] at hk; exact lt_irrefl _ hk
  · obtain ⟨k, rfl, hk⟩ := hpos u hu
    by_contra hn
    have := G.face t ht t' ht' _ hcone hx'
    have h2 := congrFun this (triIdx t k)
    rw [wt_idx ht, wt_of_not_mem _ hn] at h2
    exact (ne_of_gt hk) h2


/-- The open star of a nonempty `σ` is preconnected (star-shaped about the barycentre of `σ`). -/
theorem isPreconnected_ostar {σ : Finset (Fin N)} (hσ : σ.Nonempty) :
    IsPreconnected (ostar Z σ) := by
  rcases (ostar Z σ).eq_empty_or_nonempty with he | ⟨x₀, hx₀⟩
  · rw [he]; exact isPreconnected_empty
  obtain ⟨t₀, ht₀, hx₀t⟩ := G.cover x₀ hx₀.1
  have hc : ∑ u ∈ σ, Z u ∈ ostar Z σ := by
    simpa using mix_mem_ostar G hσ ht₀ (hx₀.2 t₀ ht₀ hx₀t) hx₀t one_pos le_rfl
  refine (StarConvex.isPathConnected (a := ∑ u ∈ σ, Z u) ?_ hc).isConnected.isPreconnected
  intro y hy a b ha hb hab
  rcases ha.lt_or_eq with ha | rfl
  · obtain ⟨t, ht, hyt⟩ := G.cover y hy.1
    exact mix_mem_ostar G hσ ht (hy.2 t ht hyt) hyt ha hb
  · simp only [zero_add] at hab; subst hab; simpa using hy

theorem W_vert {v : Fin N} {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) (hv : v ∈ triVerts t)
    (u : Fin N) : W Z (Z v) u = if u = v then 1 else 0 := by
  have hli := G.indep t ht
  obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hv
  have hcone : Z (triIdx t k) ∈ cone Z t := fun j => by
    have := coordL_vert hli k j; simp only [triVec] at this; rw [this]; split_ifs <;> norm_num
  rw [W_eq G ht hcone]
  by_cases hu : u ∈ triVerts t
  · obtain ⟨j, rfl⟩ := mem_triVerts_iff.mp hu
    rw [wt_idx ht]
    have := coordL_vert hli k j; simp only [triVec] at this; rw [this]
    simp [(triIdx_injective ht).eq_iff]
  · rw [wt_of_not_mem _ hu, if_neg]; rintro rfl; exact hu (mem_triVerts_iff.mpr ⟨k, rfl⟩)

theorem vert_mem_ostar {v : Fin N} {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z)
    (hv : v ∈ triVerts t) : Z v ∈ ostar Z {v} := by
  refine ⟨fun h0 => ?_, fun t' ht' hx' => ?_⟩
  · have h := sum_W_pos G (x := Z v)
    have := W_vert G ht hv v
    have hz : ∀ u, W Z (Z v) u • Z u = if u = v then Z v else 0 := fun u => by
      rw [W_vert G ht hv u]; split_ifs with h <;> simp [h]
    obtain ⟨t'', ht'', hc⟩ := G.cover (Z v) (by
      intro h'; obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hv
      exact (G.indep t ht).ne_zero k (by simpa [triVec] using h'))
    exact absurd h0 (by
      intro h'; obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hv
      exact (G.indep t ht).ne_zero k (by simpa [triVec] using h'))
  · rw [Finset.singleton_subset_iff]
    exact mem_of_W_ne G ht' hx' (by rw [W_vert G ht hv]; simp)

theorem chartF_vert (q : Fin N → ℤ × ℤ) {v : Fin N} {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z)
    (hv : v ∈ triVerts t) : chartF Z q (Z v) = toP (q v) := by
  unfold chartF
  simp only [W_vert G ht hv, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ,
    if_true]
  simp


end SphericalLogEnergy.Strain.Dev

/-! ## Finite lattice facts and plane linear algebra -/

namespace SphericalLogEnergy.Strain.Dev

theorem latDir_injective : Function.Injective latDir := by decide

theorem dir_adj : ∀ i j l : Fin 6, latDir j - latDir i = latDir l → j = i + 1 ∨ j = i - 1 := by
  decide

theorem dir_rhombus : ∀ i j j' : Fin 6, (j = i + 1 ∨ j = i - 1) → (j' = i + 1 ∨ j' = i - 1) →
    j ≠ j' → latDir j + latDir j' = latDir i := by decide

theorem dir_rec : ∀ a b c : Fin 6, (b = a + 1 ∨ b = a - 1) → (c = b + 1 ∨ c = b - 1) → c ≠ a →
    latDir c = latDir b - latDir a := by decide

theorem toP_sub (a b : ℤ × ℤ) : toP (a - b) = toP a - toP b := by
  ext <;> simp [toP]

theorem toP_add (a b : ℤ × ℤ) : toP (a + b) = toP a + toP b := by
  ext <;> simp [toP]


/-- Determinant of two plane vectors. -/
def det2 (a b : P) : ℝ := a.1 * b.2 - a.2 * b.1

theorem det2_dir (i j : Fin 6) (h : j = i + 1 ∨ j = i - 1) :
    det2 (toP (latDir i)) (toP (latDir j)) ≠ 0 := by
  have e : det2 (toP (latDir i)) (toP (latDir j)) =
      (((latDir i).1 * (latDir j).2 - (latDir i).2 * (latDir j).1 : ℤ) : ℝ) := by
    simp [det2, toP]
  rw [e, Int.cast_ne_zero]
  have h1 : ∀ i : Fin 6, (latDir i).1 * (latDir (i + 1)).2 - (latDir i).2 * (latDir (i + 1)).1 ≠ 0 := by
    decide
  have h2 : ∀ i : Fin 6, (latDir i).1 * (latDir (i - 1)).2 - (latDir i).2 * (latDir (i - 1)).1 ≠ 0 := by
    decide
  rcases h with rfl | rfl
  · exact h1 i
  · exact h2 i

/-- Coordinates in a basis of the plane. -/
theorem eq_comb (a b z : P) (hD : det2 a b ≠ 0) :
    z = (det2 z b / det2 a b) • a + (det2 a z / det2 a b) • b := by
  unfold det2 at *
  ext <;> simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;>
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff hD] <;> ring

theorem linear_ext_det (L L' : P →ₗ[ℝ] P) {a b : P} (hD : det2 a b ≠ 0) (ha : L a = L' a)
    (hb : L b = L' b) : L = L' := by
  refine LinearMap.ext fun z => ?_
  rw [eq_comb a b z hD]
  simp only [map_add, map_smul, ha, hb]

/-- The linear map with prescribed images of a basis. -/
def linOf (a b u w : P) : P →ₗ[ℝ] P :=
  ((b.2 / det2 a b) • LinearMap.fst ℝ ℝ ℝ - (b.1 / det2 a b) • LinearMap.snd ℝ ℝ ℝ).smulRight u +
    ((a.1 / det2 a b) • LinearMap.snd ℝ ℝ ℝ - (a.2 / det2 a b) • LinearMap.fst ℝ ℝ ℝ).smulRight w

theorem linOf_a (a b u w : P) (hD : det2 a b ≠ 0) : linOf a b u w a = u := by
  unfold det2 at hD
  simp only [linOf, LinearMap.add_apply, LinearMap.smulRight_apply, LinearMap.sub_apply,
    LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply, det2, smul_eq_mul]
  have h1 : b.2 / (a.1 * b.2 - a.2 * b.1) * a.1 - b.1 / (a.1 * b.2 - a.2 * b.1) * a.2 = 1 := by
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← sub_div, div_eq_one_iff_eq hD]; ring
  have h2 : a.1 / (a.1 * b.2 - a.2 * b.1) * a.2 - a.2 / (a.1 * b.2 - a.2 * b.1) * a.1 = 0 := by
    field_simp; ring
  rw [h1, h2]; simp

theorem linOf_b (a b u w : P) (hD : det2 a b ≠ 0) : linOf a b u w b = w := by
  unfold det2 at hD
  simp only [linOf, LinearMap.add_apply, LinearMap.smulRight_apply, LinearMap.sub_apply,
    LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply, det2, smul_eq_mul]
  have h1 : b.2 / (a.1 * b.2 - a.2 * b.1) * b.1 - b.1 / (a.1 * b.2 - a.2 * b.1) * b.2 = 0 := by
    field_simp; ring
  have h2 : a.1 / (a.1 * b.2 - a.2 * b.1) * b.2 - a.2 / (a.1 * b.2 - a.2 * b.1) * b.1 = 1 := by
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← sub_div, div_eq_one_iff_eq hD]
  rw [h1, h2]; simp

/-- An affine map preserves weighted averages. -/
theorem aff_avg {ι : Type*} (k : Aff) (s : Finset ι) (w : ι → ℝ) (p : ι → P)
    (hw : ∑ i ∈ s, w i ≠ 0) :
    k ((∑ i ∈ s, w i)⁻¹ • ∑ i ∈ s, w i • p i) = (∑ i ∈ s, w i)⁻¹ • ∑ i ∈ s, w i • k (p i) := by
  rw [AffineMap.decomp k]
  simp only [Pi.add_apply, map_smul, map_sum, smul_add, Finset.sum_add_distrib, Finset.smul_sum]
  congr 1
  rw [← Finset.smul_sum, ← Finset.sum_smul, smul_smul, inv_mul_cancel₀ hw, one_smul]

theorem aff_comb3 (k : Aff) (x y z : P) : k (x + y - z) = k x + k y - k z := by
  rw [AffineMap.decomp k]
  simp only [Pi.add_apply, map_sub, map_add]; abel

end SphericalLogEnergy.Strain.Dev

/-! ## Rigidity and transitions of the barycentric charts -/

namespace SphericalLogEnergy.Strain.Dev

open Smale7.ErrorControl.RouteAGL (triAt MemT region)
open Finset

variable {N : ℕ} {Z : Fin N → Space}

/-- The third vertex of a triangle of `T`. -/
theorem third_vertex {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) {a b : Fin N}
    (ha : a ∈ triVerts t) (hb : b ∈ triVerts t) (hab : a ≠ b) :
    ∃ c, triVerts t = {a, b, c} ∧ c ≠ a ∧ c ≠ b := by
  obtain ⟨h1, h2, -⟩ := Smale7.ErrorControl.RouteAGL.mem_surfTri.mp ht
  have d12 : t.1 ≠ t.2.1 := h1.ne
  have d23 : t.2.1 ≠ t.2.2 := h2.ne
  have d13 : t.1 ≠ t.2.2 := (h1.trans h2).ne
  simp only [triVerts, Finset.mem_insert, Finset.mem_singleton] at ha hb
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
    first
    | exact absurd rfl hab
    | exact ⟨t.2.2, by simp [triVerts], d13.symm, d23.symm⟩
    | exact ⟨t.2.1, by ext x; simp [triVerts]; tauto, d12.symm, d23⟩
    | exact ⟨t.2.2, by ext x; simp [triVerts]; tauto, d23.symm, d13.symm⟩
    | exact ⟨t.1, by ext x; simp [triVerts]; tauto, d13, d12⟩
    | exact ⟨t.2.1, by ext x; simp [triVerts]; tauto, d23, d12.symm⟩
    | exact ⟨t.1, by ext x; simp [triVerts]; tauto, d12, d13⟩

theorem mem_three {a b c u : Fin N} (h : u ∈ ({a, b, c} : Finset (Fin N))) : u = a ∨ u = b ∨ u = c := by
  simpa using h

/-- The rhombus relation for admissible positions: two triangles of the star sharing the edge
`ab` have apexes with `q c + q c' = q a + q b`. -/
theorem rhombus_rel {σ : Finset (Fin N)} {q : Fin N → ℤ × ℤ} (hq : GoodPos Z σ q)
    {t t₀ : Fin N × Fin N × Fin N} (ht : t ∈ T Z) (ht₀ : t₀ ∈ T Z) (hσt : σ ⊆ triVerts t)
    (hσt₀ : σ ⊆ triVerts t₀) {a b c c' : Fin N} (h₀ : triVerts t₀ = {a, b, c})
    (h : triVerts t = {a, b, c'}) (hab : a ≠ b) (hca : c ≠ a) (hcb : c ≠ b) (hc'a : c' ≠ a)
    (hc'b : c' ≠ b) (hcc' : c ≠ c') : q c' = q a + q b - q c := by
  have m0 : ∀ u ∈ ({a, b, c} : Finset (Fin N)), u ∈ triVerts t₀ := fun u hu => h₀ ▸ hu
  have m1 : ∀ u ∈ ({a, b, c'} : Finset (Fin N)), u ∈ triVerts t := fun u hu => h ▸ hu
  obtain ⟨i, hi⟩ := hq.adj t₀ ht₀ hσt₀ a (m0 a (by simp)) b (m0 b (by simp)) hab
  obtain ⟨j, hj⟩ := hq.adj t₀ ht₀ hσt₀ a (m0 a (by simp)) c (m0 c (by simp)) hca.symm
  obtain ⟨l, hl⟩ := hq.adj t₀ ht₀ hσt₀ b (m0 b (by simp)) c (m0 c (by simp)) hcb.symm
  obtain ⟨j', hj'⟩ := hq.adj t ht hσt a (m1 a (by simp)) c' (m1 c' (by simp)) hc'a.symm
  obtain ⟨l', hl'⟩ := hq.adj t ht hσt b (m1 b (by simp)) c' (m1 c' (by simp)) hc'b.symm
  have e1 : latDir j - latDir i = latDir l := by rw [← hi, ← hj, ← hl]; abel
  have e2 : latDir j' - latDir i = latDir l' := by rw [← hi, ← hj', ← hl']; abel
  have hjj : j ≠ j' := by
    rintro rfl
    exact hcc' (hq.inj t₀ ht₀ t ht hσt₀ hσt c (m0 c (by simp)) c' (m1 c' (by simp))
      (by have := hj.trans hj'.symm; simpa using this))
  have := dir_rhombus i j j' (dir_adj i j l e1) (dir_adj i j' l' e2) hjj
  have hc' : q c' = q a + latDir j' := by rw [← hj']; abel
  rw [hc', show latDir j' = latDir i - latDir j by rw [← this]; abel, ← hi, ← hj]; abel


theorem triVerts_inj {t t' : Fin N × Fin N × Fin N} (ht : t ∈ T Z) (ht' : t' ∈ T Z)
    (h : triVerts t = triVerts t') : t = t' := by
  obtain ⟨h1, h2, -⟩ := Smale7.ErrorControl.RouteAGL.mem_surfTri.mp ht
  obtain ⟨h1', h2', -⟩ := Smale7.ErrorControl.RouteAGL.mem_surfTri.mp ht'
  obtain ⟨i, j, k⟩ := t
  obtain ⟨i', j', k'⟩ := t'
  have e := Smale7.ErrorControl.RouteAGL.sorted_eq h1' h2' h1 h2 fun m hm => by
    have : m ∈ triVerts (i, j, k) := by simpa [triVerts] using hm
    rw [h] at this; simpa [triVerts] using this
  simpa using e

/-- Adjacency on a triangle from its three directed sides. -/
theorem adj_of_tri {q : Fin N → ℤ × ℤ} {x y z : Fin N} {i j l : Fin 6} (hi : q y - q x = latDir i)
    (hj : q z - q x = latDir j) (hl : q z - q y = latDir l) :
    ∀ a ∈ ({x, y, z} : Finset (Fin N)), ∀ b ∈ ({x, y, z} : Finset (Fin N)), a ≠ b →
      ∃ m, q b - q a = latDir m := by
  have neg : ∀ {a b : Fin N} {m : Fin 6}, q b - q a = latDir m → q a - q b = latDir (m + 3) :=
    fun h => by rw [latDir_add3, ← h]; abel
  intro a ha b hb hab
  rcases mem_three ha with rfl | rfl | rfl <;> rcases mem_three hb with rfl | rfl | rfl <;>
    first
    | exact absurd rfl hab
    | exact ⟨_, hi⟩
    | exact ⟨_, hj⟩
    | exact ⟨_, hl⟩
    | exact ⟨_, neg hi⟩
    | exact ⟨_, neg hj⟩
    | exact ⟨_, neg hl⟩

/-- A hexagonal frame at `v`: the link of `v` is the 6-cycle `nb 0, …, nb 5`. -/
structure HexFrame (v : Fin N) (nb : Fin 6 → Fin N) : Prop where
  inj : Function.Injective nb
  ne : ∀ k, nb k ≠ v
  tri : ∀ t ∈ T Z, v ∈ triVerts t → ∃ k, triVerts t = {v, nb k, nb (k + 1)}
  ex : ∀ k, ∃ t ∈ T Z, triVerts t = {v, nb k, nb (k + 1)}

open Classical in
/-- Vertex-chart positions from a frame. -/
def framePos (nb : Fin 6 → Fin N) (u : Fin N) : ℤ × ℤ :=
  if h : ∃ k, nb k = u then latDir h.choose else 0

theorem framePos_nb {nb : Fin 6 → Fin N} (hinj : Function.Injective nb) (k : Fin 6) :
    framePos nb (nb k) = latDir k := by
  have h : ∃ k', nb k' = nb k := ⟨k, rfl⟩
  simp only [framePos, dif_pos h]; rw [hinj h.choose_spec]

theorem framePos_v {v : Fin N} {nb : Fin 6 → Fin N} (hne : ∀ k, nb k ≠ v) : framePos nb v = 0 := by
  have h : ¬ ∃ k, nb k = v := fun ⟨k, hk⟩ => hne k hk
  simp [framePos, h]

theorem goodPos_frame {v : Fin N} {nb : Fin 6 → Fin N} (hf : HexFrame (Z := Z) v nb) :
    GoodPos Z {v} (framePos nb) := by
  have hk1 : ∀ k : Fin 6, k ≠ k + 1 := by decide
  constructor
  · intro t ht hσ a ha b hb hab
    obtain ⟨k, hk⟩ := hf.tri t ht (Finset.singleton_subset_iff.mp hσ)
    rw [hk] at ha hb
    refine adj_of_tri (i := k) (j := k + 1) (l := k + 2) ?_ ?_ ?_ a ha b hb hab
    · rw [framePos_nb hf.inj, framePos_v hf.ne, sub_zero]
    · rw [framePos_nb hf.inj, framePos_v hf.ne, sub_zero]
    · rw [framePos_nb hf.inj, framePos_nb hf.inj, latDir_rec]
  · intro t ht t' ht' hσ hσ' a ha b hb hab
    obtain ⟨k, hk⟩ := hf.tri t ht (Finset.singleton_subset_iff.mp hσ)
    obtain ⟨k', hk'⟩ := hf.tri t' ht' (Finset.singleton_subset_iff.mp hσ')
    rw [hk] at ha; rw [hk'] at hb
    have hv : ∀ m, latDir m ≠ 0 := by decide
    have key : ∀ u ∈ ({v, nb k, nb (k + 1)} : Finset (Fin N)), u = v ∨ ∃ m, u = nb m := by
      intro u hu; rcases mem_three hu with h | h | h
      · exact Or.inl h
      · exact Or.inr ⟨_, h⟩
      · exact Or.inr ⟨_, h⟩
    have key' : ∀ u ∈ ({v, nb k', nb (k' + 1)} : Finset (Fin N)), u = v ∨ ∃ m, u = nb m := by
      intro u hu; rcases mem_three hu with h | h | h
      · exact Or.inl h
      · exact Or.inr ⟨_, h⟩
      · exact Or.inr ⟨_, h⟩
    rcases key a ha with rfl | ⟨m, rfl⟩ <;> rcases key' b hb with rfl | ⟨m', rfl⟩
    · rfl
    · rw [framePos_v hf.ne, framePos_nb hf.inj] at hab; exact absurd hab.symm (hv m')
    · rw [framePos_v hf.ne, framePos_nb hf.inj] at hab; exact absurd hab (hv m)
    · rw [framePos_nb hf.inj, framePos_nb hf.inj] at hab; rw [latDir_injective hab]

variable (G : ConeGeom Z)
include G

theorem chartF_cone (q : Fin N → ℤ × ℤ) {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) {z : Space}
    (hz : z ∈ cone Z t) : chartF Z q z = (∑ k, coordL Z t k z)⁻¹ •
      ∑ k, coordL Z t k z • toP (q (triIdx t k)) := by
  unfold chartF
  rw [W_eq G ht hz, sum_wt ht z (fun _ c => c) (fun _ => rfl),
    sum_wt ht z (fun u c => c • toP (q u)) (fun _ => zero_smul _ _)]

/-- **Rigidity** of an admissible chart. -/
theorem chart_rigid {σ : Finset (Fin N)} {q : Fin N → ℤ × ℤ} (hq : GoodPos Z σ q) {S : Set Space}
    (hSo : IsOpen S) (hSne : S.Nonempty) (hS : S ⊆ ostar Z σ) (g g' : Aff)
    (h : ∀ y ∈ S, g (chartF Z q y) = g' (chartF Z q y)) : g = g' := by
  obtain ⟨z, hz⟩ := hSne
  obtain ⟨hz0, hzσ⟩ := hS hz
  obtain ⟨t, ht, hzt⟩ := G.cover z hz0
  have hli := G.indep t ht
  set Q : Fin 3 → P := fun k => toP (q (triIdx t k)) with hQ
  set s := ∑ k, coordL Z t k z with hs_def
  have hs : 0 < s := by
    have := sum_W_pos G hz0
    rwa [W_eq G ht hzt, sum_wt ht z (fun _ c => c) (fun _ => rfl)] at this
  set cz := chartF Z q z with hcz_def
  have hcz : s • cz = ∑ k, coordL Z t k z • Q k := by
    rw [hcz_def, chartF_cone G q ht hzt, smul_smul, mul_inv_cancel₀ hs.ne', one_smul]
  have key : ∀ k, g.linear (Q k - cz) = g'.linear (Q k - cz) := by
    intro k
    have hcont : Continuous fun ε : ℝ => z + ε • triVec Z t k := by fun_prop
    have hev : ∀ᶠ ε in 𝓝[>] (0 : ℝ), z + ε • triVec Z t k ∈ S :=
      ((hcont.tendsto' 0 z (by simp)).mono_left nhdsWithin_le_nhds).eventually (hSo.mem_nhds hz)
    obtain ⟨ε, hεS, hε⟩ := (hev.and self_mem_nhdsWithin).exists
    have hε0 : 0 < ε := hε
    set z' := z + ε • triVec Z t k with hz'
    have hc' : ∀ j, coordL Z t j z' = coordL Z t j z + if j = k then ε else 0 := by
      intro j
      simp only [z', map_add, map_smul, coordL_vert hli, smul_eq_mul]
      split_ifs <;> simp
    have hz't : z' ∈ cone Z t := fun j => by
      rw [hc']; have := hzt j; split_ifs <;> linarith
    have hsum : ∑ j, coordL Z t j z' = s + ε := by
      simp only [hc', Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
      rfl
    have hsum2 : ∑ j, coordL Z t j z' • Q j = s • cz + ε • Q k := by
      simp only [hc', add_smul, Finset.sum_add_distrib, ite_smul, zero_smul,
        Finset.sum_ite_eq', Finset.mem_univ, if_true, hcz]
    have hch : chartF Z q z' = cz + (ε / (s + ε)) • (Q k - cz) := by
      rw [chartF_cone G q ht hz't]
      change (∑ j, coordL Z t j z')⁻¹ • ∑ j, coordL Z t j z' • Q j = _
      rw [hsum, hsum2]
      have hse : s + ε ≠ 0 := by positivity
      ext <;> simp only [Prod.smul_fst, Prod.smul_snd, Prod.fst_add, Prod.snd_add, Prod.fst_sub,
        Prod.snd_sub, smul_eq_mul] <;> field_simp <;> ring
    have h1 := h z hz
    have h2 := h z' hεS
    rw [hch] at h2
    rw [AffineMap.decomp g, AffineMap.decomp g'] at h1 h2
    simp only [Pi.add_apply, map_add, map_smul] at h1 h2
    have hδ : ε / (s + ε) ≠ 0 := by positivity
    refine smul_right_injective P hδ (show (ε / (s + ε)) • g.linear (Q k - cz) =
      (ε / (s + ε)) • g'.linear (Q k - cz) by
        have h3 : g.linear cz + g 0 = g'.linear cz + g' 0 := h1
        calc _ = (g.linear cz + (ε / (s + ε)) • g.linear (Q k - cz) + g 0) - (g.linear cz + g 0) := by abel
          _ = (g'.linear cz + (ε / (s + ε)) • g'.linear (Q k - cz) + g' 0) - (g'.linear cz + g' 0) := by
              rw [h2, h3]
          _ = _ := by abel)
  -- the three vertex positions span
  have hσt := hzσ t ht hzt
  have m : ∀ k, triIdx t k ∈ triVerts t := fun k => mem_triVerts_iff.mpr ⟨k, rfl⟩
  have ne : ∀ i j : Fin 3, i ≠ j → triIdx t i ≠ triIdx t j := fun i j hij => (triIdx_injective ht).ne hij
  obtain ⟨i, hi⟩ := hq.adj t ht hσt _ (m 0) _ (m 1) (ne 0 1 (by decide))
  obtain ⟨j, hj⟩ := hq.adj t ht hσt _ (m 0) _ (m 2) (ne 0 2 (by decide))
  obtain ⟨l, hl⟩ := hq.adj t ht hσt _ (m 1) _ (m 2) (ne 1 2 (by decide))
  have e1 : latDir j - latDir i = latDir l := by rw [← hi, ← hj, ← hl]; abel
  have hD := det2_dir i j (dir_adj i j l e1)
  have hQ1 : Q 1 - Q 0 = toP (latDir i) := by simp only [hQ, ← toP_sub, hi]
  have hQ2 : Q 2 - Q 0 = toP (latDir j) := by simp only [hQ, ← toP_sub, hj]
  have k01 : ∀ a b, g.linear (Q a - Q b) = g'.linear (Q a - Q b) := fun a b => by
    have e : Q a - Q b = (Q a - cz) - (Q b - cz) := by abel
    rw [e, map_sub g.linear (Q a - cz), map_sub g'.linear (Q a - cz), key a, key b]
  have hlin : g.linear = g'.linear := by
    refine linear_ext_det _ _ hD ?_ ?_
    · rw [← hQ1]; exact k01 1 0
    · rw [← hQ2]; exact k01 2 0
  exact AffineMap.ext_linear hlin (h z hz)


/-- **Transition** between two admissible charts with different centres: one affine map matches
the positions on every triangle containing `σ ∪ τ`. -/
theorem chart_trans {σ τ : Finset (Fin N)} (hσ : σ.Nonempty) (hτ : τ.Nonempty) (hne : σ ≠ τ)
    {q q' : Fin N → ℤ × ℤ} (hq : GoodPos Z σ q) (hq' : GoodPos Z τ q') {x : Space}
    (hx : x ∈ ostar Z σ ∩ ostar Z τ) :
    ∃ k : Aff, ∀ t ∈ T Z, σ ⊆ triVerts t → τ ⊆ triVerts t → ∀ u ∈ triVerts t,
      k (toP (q u)) = toP (q' u) := by
  classical
  obtain ⟨t₀, ht₀, hxt₀⟩ := G.cover x hx.1.1
  have hσ₀ := hx.1.2 t₀ ht₀ hxt₀
  have hτ₀ := hx.2.2 t₀ ht₀ hxt₀
  -- two distinct vertices `a, b` of `σ ∪ τ`
  obtain ⟨a, b, ha, hb, hab⟩ : ∃ a b, a ∈ σ ∪ τ ∧ b ∈ σ ∪ τ ∧ a ≠ b := by
    by_contra hc
    push Not at hc
    obtain ⟨a, ha⟩ := hσ
    have hall : ∀ u ∈ σ ∪ τ, u = a := fun u hu => hc u a hu (Finset.mem_union_left _ ha)
    apply hne
    obtain ⟨b, hb⟩ := hτ
    have hba := hall b (Finset.mem_union_right _ hb)
    ext u; constructor
    · intro hu; rw [hall u (Finset.mem_union_left _ hu)]; rw [← hba]; exact hb
    · intro hu; rw [hall u (Finset.mem_union_right _ hu)]; exact ha
  have hsub : ∀ t ∈ T Z, σ ⊆ triVerts t → τ ⊆ triVerts t → a ∈ triVerts t ∧ b ∈ triVerts t :=
    fun t _ h1 h2 => ⟨Finset.union_subset h1 h2 ha, Finset.union_subset h1 h2 hb⟩
  obtain ⟨ha₀, hb₀⟩ := hsub t₀ ht₀ hσ₀ hτ₀
  obtain ⟨c, hc₀, hca, hcb⟩ := third_vertex ht₀ ha₀ hb₀ hab
  have m0 : ∀ u ∈ ({a, b, c} : Finset (Fin N)), u ∈ triVerts t₀ := fun u hu => hc₀ ▸ hu
  obtain ⟨i, hi⟩ := hq.adj t₀ ht₀ hσ₀ a (m0 a (by simp)) b (m0 b (by simp)) hab
  obtain ⟨j, hj⟩ := hq.adj t₀ ht₀ hσ₀ a (m0 a (by simp)) c (m0 c (by simp)) hca.symm
  obtain ⟨l, hl⟩ := hq.adj t₀ ht₀ hσ₀ b (m0 b (by simp)) c (m0 c (by simp)) hcb.symm
  have e1 : latDir j - latDir i = latDir l := by rw [← hi, ← hj, ← hl]; abel
  have hD := det2_dir i j (dir_adj i j l e1)
  set Q := fun u => toP (q u)
  set Q' := fun u => toP (q' u)
  set L := linOf (toP (latDir i)) (toP (latDir j)) (Q' b - Q' a) (Q' c - Q' a)
  let k : Aff := AffineMap.const ℝ P (Q' a - L (Q a)) + L.toAffineMap
  have hk : ∀ z, k z = Q' a + L (z - Q a) := fun z => by
    simp only [k, AffineMap.coe_add, Pi.add_apply, AffineMap.const_apply,
      LinearMap.coe_toAffineMap, map_sub]
    abel
  have kb : k (Q b) = Q' b := by
    rw [hk, show Q b - Q a = toP (latDir i) by simp only [Q, ← toP_sub, hi], linOf_a _ _ _ _ hD]
    abel
  have kc : k (Q c) = Q' c := by
    rw [hk, show Q c - Q a = toP (latDir j) by simp only [Q, ← toP_sub, hj], linOf_b _ _ _ _ hD]
    abel
  have ka : k (Q a) = Q' a := by rw [hk]; simp
  refine ⟨k, fun t ht hσt hτt u hu => ?_⟩
  obtain ⟨hat, hbt⟩ := hsub t ht hσt hτt
  obtain ⟨c', hc', hc'a, hc'b⟩ := third_vertex ht hat hbt hab
  rw [hc'] at hu
  rcases mem_three hu with rfl | rfl | rfl
  · exact ka
  · exact kb
  · by_cases hcc : c = u
    · subst hcc; exact kc
    have r := rhombus_rel hq ht ht₀ hσt hσ₀ hc₀ hc' hab hca hcb hc'a hc'b hcc
    have r' := rhombus_rel hq' ht ht₀ hτt hτ₀ hc₀ hc' hab hca hcb hc'a hc'b hcc
    change k (toP (q u)) = toP (q' u)
    rw [r, r', toP_sub, toP_add, toP_sub, toP_add, aff_comb3]
    exact congrArg₂ _ (congrArg₂ _ ka kb) kc

/-- The chart relation on the overlap of two open stars. -/
theorem chart_rel {σ τ : Finset (Fin N)} {q q' : Fin N → ℤ × ℤ} (k : Aff)
    (hk : ∀ t ∈ T Z, σ ⊆ triVerts t → τ ⊆ triVerts t → ∀ u ∈ triVerts t,
      k (toP (q u)) = toP (q' u)) {z : Space} (hz : z ∈ ostar Z σ ∩ ostar Z τ) :
    chartF Z q' z = k (chartF Z q z) := by
  obtain ⟨t, ht, hzt⟩ := G.cover z hz.1.1
  unfold chartF
  rw [aff_avg k Finset.univ _ _ (sum_W_pos G hz.1.1).ne']
  congr 1
  refine Finset.sum_congr rfl fun u _ => ?_
  by_cases hu : W Z z u = 0
  · simp [hu]
  · rw [hk t ht (hz.1.2 t ht hzt) (hz.2.2 t ht hzt) u (mem_of_W_ne G ht hzt hu)]


/-- Edge charts: an edge of `T` lying in exactly two triangles has admissible positions. -/
theorem goodPos_edge {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) {a b : Fin N}
    (ha : a ∈ triVerts t) (hb : b ∈ triVerts t) (hab : a ≠ b) : ∃ q, GoodPos Z {a, b} q := by
  classical
  obtain ⟨c, hc, hca, hcb⟩ := third_vertex ht ha hb hab
  obtain ⟨t', ht', htt, ha', hb', hall⟩ := G.edge2 t ht a ha b hb hab
  obtain ⟨c', hc', hc'a, hc'b⟩ := third_vertex ht' ha' hb' hab
  have hcc : c ≠ c' := by
    rintro rfl; exact htt (triVerts_inj ht' ht (hc'.trans hc.symm))
  let q : Fin N → ℤ × ℤ := fun u =>
    if u = a then 0 else if u = b then (1, 0) else if u = c then (0, 1) else if u = c' then (1, -1)
    else 0
  have qa : q a = 0 := by simp [q]
  have qb : q b = (1, 0) := by simp [q, hab.symm]
  have qc : q c = (0, 1) := by simp [q, hca, hcb]
  have qc' : q c' = (1, -1) := by simp [q, hc'a, hc'b, hcc.symm]
  have two : ∀ s ∈ T Z, {a, b} ⊆ triVerts s → s = t ∨ s = t' := fun s hs hsub =>
    hall s hs (hsub (by simp)) (hsub (by simp))
  refine ⟨q, ⟨fun s hs hsub x hx y hy hxy => ?_, fun s hs s' hs' hsub hsub' x hx y hy hxy => ?_⟩⟩
  · rcases two s hs hsub with rfl | rfl
    · rw [hc] at hx hy
      exact adj_of_tri (i := 0) (j := 1) (l := 2) (by rw [qa, qb]; decide) (by rw [qa, qc]; decide)
        (by rw [qb, qc]; decide) x hx y hy hxy
    · rw [hc'] at hx hy
      exact adj_of_tri (i := 0) (j := 5) (l := 4) (by rw [qa, qb]; decide) (by rw [qa, qc']; decide)
        (by rw [qb, qc']; decide) x hx y hy hxy
  · have hV : ∀ s ∈ T Z, {a, b} ⊆ triVerts s → ∀ u ∈ triVerts s, u = a ∨ u = b ∨ u = c ∨ u = c' := by
      intro s hs hsub u hu
      rcases two s hs hsub with rfl | rfl
      · rw [hc] at hu; rcases mem_three hu with h | h | h <;> simp [h]
      · rw [hc'] at hu; rcases mem_three hu with h | h | h <;> simp [h]
    rcases hV s hs hsub x hx with rfl | rfl | rfl | rfl <;>
      rcases hV s' hs' hsub' y hy with rfl | rfl | rfl | rfl <;>
      first
      | rfl
      | (simp only [qa, qb, qc, qc'] at hxy; exact absurd hxy (by decide))


/-! ### The atlas of a triangulated sphere -/

omit G in
variable (Z) in
/-- Admissible chart centres: nonempty vertex sets with admissible positions. -/
def Centre : Type := {σ : Finset (Fin N) // σ.Nonempty ∧ ∃ q, GoodPos Z σ q}

/-- Positions of a centre. -/
noncomputable def Centre.pos (c : Centre Z) : Fin N → ℤ × ℤ := c.2.2.choose

/-- **The flat atlas**: barycentric charts on the open stars of the admissible centres. -/
noncomputable def atlas : FlatAtlas (TopCat.of Space) (Centre Z) where
  dom c := ostar Z c.1
  isOpen_dom c := isOpen_ostar c.1
  isPreconnected_dom c := isPreconnected_ostar G c.2.1
  chart c := chartF Z c.pos
  trans i j x hi hj := by
    by_cases h : i = j
    · subst h; exact ⟨AffineMap.id ℝ P, Filter.Eventually.of_forall fun _ => rfl⟩
    · have hne : i.1 ≠ j.1 := fun e => h (Subtype.ext e)
      obtain ⟨k, hk⟩ := chart_trans G i.2.1 j.2.1 hne i.2.2.choose_spec j.2.2.choose_spec
        (x := x) ⟨hi, hj⟩
      refine ⟨k, ?_⟩
      filter_upwards [((isOpen_ostar i.1).inter (isOpen_ostar j.1)).mem_nhds ⟨hi, hj⟩] with z hz
      exact chart_rel G k hk hz
  rigid c S hSo hSne hS g g' h := chart_rigid G c.2.2.choose_spec hSo hSne hS g g' h

theorem ostar_of_W {σ : Finset (Fin N)} {x : Space} (hx : x ≠ 0) (h : ∀ u ∈ σ, W Z x u ≠ 0) :
    x ∈ ostar Z σ :=
  ⟨hx, fun _ ht hxt u hu => mem_of_W_ne G ht hxt (h u hu)⟩

end SphericalLogEnergy.Strain.Dev

/-! ## The cone over a cap -/

namespace SphericalLogEnergy.Strain.Dev

open Real
open scoped RealInnerProductSpace

/-- The open cone over the cap of angular radius `R` around `y`. -/
def capCone (y : Space) (R : ℝ) : Set Space := {x | Real.cos R * ‖x‖ < ⟪x, y⟫}

theorem isOpen_capCone (y : Space) (R : ℝ) : IsOpen (capCone y R) :=
  isOpen_lt (by fun_prop) (by fun_prop)

theorem convex_capCone (y : Space) {R : ℝ} (hR : 0 ≤ Real.cos R) : Convex ℝ (capCone y R) := by
  refine convex_iff_forall_pos.mpr fun x hx z hz a b ha hb hab => ?_
  simp only [capCone, Set.mem_setOf_eq] at hx hz ⊢
  have h1 : ‖a • x + b • z‖ ≤ a * ‖x‖ + b * ‖z‖ := by
    calc _ ≤ ‖a • x‖ + ‖b • z‖ := norm_add_le _ _
      _ = _ := by rw [norm_smul, norm_smul, Real.norm_of_nonneg ha.le, Real.norm_of_nonneg hb.le]
  rw [inner_add_left, real_inner_smul_left, real_inner_smul_left]
  calc Real.cos R * ‖a • x + b • z‖ ≤ Real.cos R * (a * ‖x‖ + b * ‖z‖) :=
        mul_le_mul_of_nonneg_left h1 hR
    _ = a * (Real.cos R * ‖x‖) + b * (Real.cos R * ‖z‖) := by ring
    _ < a * ⟪x, y⟫ + b * ⟪z, y⟫ := by
        have := mul_lt_mul_of_pos_left hx ha
        have := mul_lt_mul_of_pos_left hz hb
        linarith

theorem zero_not_mem_capCone (y : Space) (R : ℝ) : (0 : Space) ∉ capCone y R := by
  simp [capCone]

theorem mem_capCone_of_angle {p y : Space} (hp : ‖p‖ = 1) (hy : ‖y‖ = 1) {R : ℝ} (hR : R ≤ π)
    (h : InnerProductGeometry.angle p y < R) : p ∈ capCone y R := by
  simp only [capCone, Set.mem_setOf_eq, hp, mul_one]
  rw [Smale7.ErrorControl.RouteAGL.angle_unit hp hy] at h
  have hb := abs_real_inner_le_norm p y
  rw [hp, hy, mul_one, abs_le] at hb
  have := Real.cos_lt_cos_of_nonneg_of_le_pi (Real.arccos_nonneg _) hR h
  rwa [Real.cos_arccos hb.1 hb.2] at this

theorem angle_lt_of_mem_capCone {p y : Space} (hp : ‖p‖ = 1) (hy : ‖y‖ = 1) {R : ℝ} (hR0 : 0 ≤ R)
    (h : p ∈ capCone y R) : InnerProductGeometry.angle p y < R := by
  simp only [capCone, Set.mem_setOf_eq, hp, mul_one] at h
  rw [Smale7.ErrorControl.RouteAGL.angle_unit hp hy]
  by_contra hc
  push Not at hc
  have := Real.cos_le_cos_of_nonneg_of_le_pi hR0 (Real.arccos_le_pi _) hc
  have hb := abs_real_inner_le_norm p y
  rw [hp, hy, mul_one, abs_le] at hb
  rw [Real.cos_arccos hb.1 hb.2] at this
  linarith

theorem capCone_of_smul {p y : Space} {R c : ℝ} (hc : 0 < c) (h : c • p ∈ capCone y R) :
    p ∈ capCone y R := by
  simp only [capCone, Set.mem_setOf_eq, norm_smul, Real.norm_of_nonneg hc.le,
    real_inner_smul_left] at h ⊢
  nlinarith

end SphericalLogEnergy.Strain.Dev

/-! ## Covering the cap by charts; evaluation at neighbours -/

namespace SphericalLogEnergy.Strain.Dev

open Smale7.ErrorControl.RouteAGL (triAt MemT region)
open Finset Filter Topology

variable {N : ℕ} {Z : Fin N → Space} (G : ConeGeom Z)
include G

omit G in
/-- Hexagonal vertices are chart centres. -/
theorem centre_of_frame {v : Fin N} {nb : Fin 6 → Fin N} (hf : HexFrame (Z := Z) v nb) :
    ∃ c : Centre Z, c.1 = {v} :=
  ⟨⟨{v}, singleton_nonempty v, framePos nb, goodPos_frame hf⟩, rfl⟩

/-- **The cap is covered by chart domains**: no covering hypothesis is needed, the only
non-flat points (defect vertices) lie outside the cap. -/
theorem cap_cover {y : Space} {R : ℝ} (hy : ‖y‖ = 1) (hR0 : 0 ≤ R)
    (hZ : ∀ i, ‖Z i‖ = 1) (hdf : CapDefectFree Z y R)
    (hfr : ∀ v, deg Z v = 6 → ∃ nb, HexFrame (Z := Z) v nb) :
    capCone y R ⊆ ⋃ c : Centre Z, (atlas G).dom c := by
  intro x hx
  have hx0 : x ≠ 0 := fun h => zero_not_mem_capCone y R (h ▸ hx)
  obtain ⟨t, ht, hxt⟩ := G.cover x hx0
  simp only [Set.mem_iUnion]
  by_cases hpair : ∃ a ∈ triVerts t, ∃ b ∈ triVerts t, a ≠ b ∧ W Z x a ≠ 0 ∧ W Z x b ≠ 0
  · obtain ⟨a, ha, b, hb, hab, hWa, hWb⟩ := hpair
    obtain ⟨q, hq⟩ := goodPos_edge G ht ha hb hab
    refine ⟨⟨{a, b}, insert_nonempty _ _, q, hq⟩, ostar_of_W G hx0 fun u hu => ?_⟩
    rcases Finset.mem_insert.mp hu with rfl | hu
    · exact hWa
    · rw [Finset.mem_singleton.mp hu]; exact hWb
  · push Not at hpair
    obtain ⟨v, -, hv⟩ := Finset.exists_ne_zero_of_sum_ne_zero (sum_W_pos G hx0).ne'
    have hvt := mem_of_W_ne G ht hxt hv
    have hzero : ∀ u, u ≠ v → W Z x u = 0 := by
      intro u huv
      by_contra hu
      exact hu (hpair v hvt u (mem_of_W_ne G ht hxt hu) (Ne.symm huv) hv)
    have hxv : x = W Z x v • Z v := by
      conv_lhs => rw [← sum_W_smul G ht hxt]
      rw [Finset.sum_eq_single v (fun u _ hu => by rw [hzero u hu, zero_smul]) (by simp)]
    have hpos : 0 < W Z x v := lt_of_le_of_ne (W_nonneg G v) (Ne.symm hv)
    have hZv : Z v ∈ capCone y R := capCone_of_smul hpos (hxv ▸ hx)
    have hdeg := hdf v (angle_lt_of_mem_capCone (hZ v) hy hR0 hZv)
    obtain ⟨nb, hf⟩ := hfr v hdeg
    obtain ⟨c, hc⟩ := centre_of_frame hf
    refine ⟨c, ?_⟩
    show x ∈ ostar Z c.1
    rw [hc]; exact ostar_of_W G hx0 fun u hu => by rw [Finset.mem_singleton.mp hu]; exact hv

/-- **Evaluation at a neighbour.** If a flat function `f` on the cap cone equals `g ∘ chart` near
the vertex `v`, then at every vertex `w` sharing a triangle with `v` (both in the cap),
`f (Z w) = g (pos_v w)`. The two charts are compared on the open triangle. -/
theorem neighbour_eval {y : Space} {R : ℝ} (hR : 0 ≤ Real.cos R) {f : Space → P}
    (hf : ∀ x ∈ capCone y R, FlatAt (atlas G) f x) {cv cw : Centre Z} {v w : Fin N}
    (hcv : cv.1 = {v}) (hcw : cw.1 = {w}) (hvw : v ≠ w) {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z)
    (hv : v ∈ triVerts t) (hw : w ∈ triVerts t) (hZv : Z v ∈ capCone y R)
    (hZw : Z w ∈ capCone y R) {g : Aff} (hg : ∀ᶠ x in 𝓝 (Z v), f x = g (chartF Z cv.pos x)) :
    f (Z w) = g (toP (cv.pos w)) := by
  have hli := G.indep t ht
  -- the open triangle inside the cap
  set S := {x : Space | ∀ k, 0 < coordL Z t k x} ∩ capCone y R with hS
  have hSo : IsOpen S := by
    refine IsOpen.inter ?_ (isOpen_capCone y R)
    have : {x : Space | ∀ k, 0 < coordL Z t k x} = ⋂ k, (coordL Z t k) ⁻¹' Set.Ioi 0 := by
      ext; simp
    rw [this]; exact isOpen_iInter_of_finite fun k => isOpen_Ioi.preimage (coordL_continuous t k)
  have hSc : IsPreconnected S := by
    refine Convex.isPreconnected (Convex.inter ?_ (convex_capCone y hR))
    have : {x : Space | ∀ k, 0 < coordL Z t k x} = ⋂ k, {x | 0 < coordL Z t k x} := by ext; simp
    rw [this]
    exact convex_iInter fun k => convex_halfSpace_gt (coordL Z t k).isLinear 0
  have hSstar : ∀ u ∈ triVerts t, S ⊆ ostar Z {u} := by
    intro u hu x hx
    have hx0 : x ≠ 0 := fun h => zero_not_mem_capCone y R (h ▸ hx.2)
    have hxt : x ∈ cone Z t := fun k => (hx.1 k).le
    refine ostar_of_W G hx0 fun u' hu' => ?_
    rw [Finset.mem_singleton.mp hu']
    obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hu
    rw [W_eq G ht hxt, wt_idx ht]; exact (hx.1 k).ne'
  -- points of `S` near any vertex of `t` in the cap
  have hnear : ∀ u ∈ triVerts t, Z u ∈ capCone y R → ∀ U ∈ 𝓝 (Z u), (U ∩ S).Nonempty := by
    intro u hu hZu U hU
    obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hu
    set d := ∑ j, triVec Z t j
    have hcont : Continuous fun ε : ℝ => Z (triIdx t k) + ε • d := by fun_prop
    have hev : ∀ᶠ ε in 𝓝[>] (0 : ℝ), Z (triIdx t k) + ε • d ∈ U ∩ capCone y R :=
      ((hcont.tendsto' 0 _ (by simp)).mono_left nhdsWithin_le_nhds).eventually
        (Filter.inter_mem hU ((isOpen_capCone y R).mem_nhds hZu))
    obtain ⟨ε, hε1, hε⟩ := (hev.and self_mem_nhdsWithin).exists
    have hε0 : (0 : ℝ) < ε := hε
    refine ⟨_, hε1.1, fun j => ?_, hε1.2⟩
    have e : coordL Z t j (Z (triIdx t k) + ε • d) = (if j = k then 1 else 0) + ε := by
      have h1 := coordL_vert hli k j
      simp only [triVec] at h1
      simp only [d, map_add, map_smul, map_sum, smul_eq_mul, h1]
      congr 1
      have : ∑ i, coordL Z t j (triVec Z t i) = 1 := by
        simp [coordL_vert hli]
      rw [this, mul_one]
    rw [e]; split_ifs <;> linarith
  have hvS := hSstar v hv
  have hwS := hSstar w hw
  -- `f = g ∘ chart_v` on `S`
  obtain ⟨U, hU, hUo, hvU⟩ := eventually_nhds_iff.mp hg
  obtain ⟨x₀, hx₀U, hx₀S⟩ := hnear v hv hZv U (hUo.mem_nhds hvU)
  have hdomv : S ⊆ (atlas G).dom cv := by
    show S ⊆ ostar Z cv.1; rw [hcv]; exact hvS
  have hdomw : S ⊆ (atlas G).dom cw := by
    show S ⊆ ostar Z cw.1; rw [hcw]; exact hwS
  have flat_g : ∀ (c : Centre Z) (g : Aff), ∀ x ∈ (atlas G).dom c,
      FlatAt (atlas G) (fun z => g ((atlas G).chart c z)) x :=
    fun c g x hx => ⟨c, hx, g, Filter.Eventually.of_forall fun _ => rfl⟩
  have I1 := flat_identity_on (A := atlas G) hSo hSc hdomv (fun x hx => hf x hx.2)
    (fun x hx => flat_g cv g x (hdomv hx)) hx₀S
    (by filter_upwards [hUo.mem_nhds hx₀U] with z hz using hU z hz)
  -- `f = g' ∘ chart_w` near `Z w`, hence on `S`
  have hZwdom : Z w ∈ (atlas G).dom cw := by
    show Z w ∈ ostar Z cw.1; rw [hcw]; exact vert_mem_ostar G ht hw
  obtain ⟨g', hg'⟩ := (hf (Z w) hZw).any hZwdom
  obtain ⟨U', hU', hU'o, hwU'⟩ := eventually_nhds_iff.mp hg'
  obtain ⟨x₁, hx₁U, hx₁S⟩ := hnear w hw hZw U' (hU'o.mem_nhds hwU')
  have I2 := flat_identity_on (A := atlas G) hSo hSc hdomw (fun x hx => hf x hx.2)
    (fun x hx => flat_g cw g' x (hdomw hx)) hx₁S
    (by filter_upwards [hU'o.mem_nhds hx₁U] with z hz using hU' z hz)
  -- transition between the two charts
  have hne : cv.1 ≠ cw.1 := by
    rw [hcv, hcw]; intro h; exact hvw (Finset.singleton_injective h)
  obtain ⟨k, hk⟩ := chart_trans G cv.2.1 cw.2.1 hne cv.2.2.choose_spec cw.2.2.choose_spec
    (x := x₀) ⟨hdomv hx₀S, hdomw hx₀S⟩
  have hrel : ∀ z ∈ S, chartF Z cw.pos z = k (chartF Z cv.pos z) := fun z hz =>
    chart_rel G k hk ⟨hdomv hz, hdomw hz⟩
  have hgk : g = g'.comp k := by
    refine chart_rigid G cv.2.2.choose_spec hSo ⟨x₀, hx₀S⟩ (fun z hz => hdomv hz) g (g'.comp k)
      fun z hz => ?_
    have e1 := (I1 z hz).self_of_nhds
    have e2 := (I2 z hz).self_of_nhds
    simp only at e1 e2
    change g (chartF Z cv.pos z) = g' (k (chartF Z cv.pos z))
    rw [← hrel z hz]; exact e1.symm.trans e2
  have hσv : cv.1 ⊆ triVerts t := by rw [hcv]; exact Finset.singleton_subset_iff.mpr hv
  have hσw : cw.1 ⊆ triVerts t := by rw [hcw]; exact Finset.singleton_subset_iff.mpr hw
  have hkw := hk t ht hσv hσw w hw
  rw [hg'.self_of_nhds]
  change g' (chartF Z cw.pos (Z w)) = g (toP (cv.pos w))
  rw [chartF_vert G _ ht hw, hgk, AffineMap.coe_comp, Function.comp_apply]
  exact congrArg g' hkw.symm


omit G in
theorem three_distinct {a b c : Fin N} (h : ({a, b, c} : Finset (Fin N)).card = 3) :
    a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  refine ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩ <;> subst e
  · have := Finset.card_le_two (a := a) (b := c); simp at h; omega
  · have := Finset.card_le_two (a := b) (b := a); simp at h; omega
  · have := Finset.card_le_two (a := a) (b := b); simp at h; omega

omit G in
theorem card_triVerts {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) : (triVerts t).card = 3 := by
  obtain ⟨h1, h2, -⟩ := Smale7.ErrorControl.RouteAGL.mem_surfTri.mp ht
  unfold triVerts
  rw [Finset.card_insert_of_notMem, Finset.card_pair h2.ne]
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
  exact ⟨h1.ne, (h1.trans h2).ne⟩

omit G in
/-- The star property gives the six lattice triangles at `ξ` as triangles of `T`, pairwise
distinct. -/
theorem latStar_tri (hZ : HullConfig Z) {E : ℤ × ℤ → Fin N} {ξ : ℤ × ℤ} (hst : LatStar Z E ξ)
    (hdeg : deg Z (E ξ) = 6) :
    (∀ j : Fin 6, ∃ t ∈ T Z,
      triVerts t = ({E ξ, E (ξ + latDir j), E (ξ + latDir (j + 1))} : Finset (Fin N))) ∧
    Function.Injective fun j : Fin 6 =>
      ({E ξ, E (ξ + latDir j), E (ξ + latDir (j + 1))} : Finset (Fin N)) := by
  classical
  set f := fun j : Fin 6 =>
    ({E ξ, E (ξ + latDir j), E (ξ + latDir (j + 1))} : Finset (Fin N)) with hf
  have hmem : ∀ j, ∃ t ∈ T Z, triVerts t = f j := by
    intro j
    have : f j ∈ (triAt Z (E ξ)).image triVerts := by
      unfold LatStar at hst; rw [hst]; exact Finset.mem_image_of_mem _ (Finset.mem_univ j)
    obtain ⟨t, ht, e⟩ := Finset.mem_image.mp this
    exact ⟨t, (Finset.mem_filter.mp ht).1, e⟩
  refine ⟨hmem, ?_⟩
  have hcard : (triAt Z (E ξ)).card = 6 := by
    have := deg_eq_card_triAt hZ (E ξ); rw [hdeg] at this; exact_mod_cast this
  have hinjT : Set.InjOn triVerts (triAt Z (E ξ) : Set (Fin N × Fin N × Fin N)) :=
    fun t ht t' ht' e => triVerts_inj (Finset.mem_filter.mp ht).1 (Finset.mem_filter.mp ht').1 e
  have h6 : (Finset.univ.image f).card = (Finset.univ : Finset (Fin 6)).card := by
    unfold LatStar at hst
    rw [← hst, Finset.card_image_of_injOn hinjT, hcard]; rfl
  have := Finset.card_image_iff.mp h6
  exact fun a b e => this (Finset.mem_coe.mpr (Finset.mem_univ a))
    (Finset.mem_coe.mpr (Finset.mem_univ b)) e

omit G in
/-- **Hexagon recurrence of admissible positions along the lattice labelling.** -/
theorem pos_rec (hZ : HullConfig Z) {E : ℤ × ℤ → Fin N} {ξ : ℤ × ℤ} (hst : LatStar Z E ξ)
    (hdeg : deg Z (E ξ) = 6) {q : Fin N → ℤ × ℤ} (hq : GoodPos Z {E ξ} q) (j : Fin 6) :
    (∃ a b : Fin 6, q (E (ξ + latDir j)) - q (E ξ) = latDir a ∧
      q (E (ξ + latDir (j + 1))) - q (E ξ) = latDir b ∧ (b = a + 1 ∨ b = a - 1)) ∧
    q (E (ξ + latDir (j + 2))) - q (E ξ) =
      (q (E (ξ + latDir (j + 1))) - q (E ξ)) - (q (E (ξ + latDir j)) - q (E ξ)) := by
  obtain ⟨hmem, hinj⟩ := latStar_tri hZ hst hdeg
  set v := E ξ
  set e := fun j : Fin 6 => E (ξ + latDir j)
  have tri : ∀ j : Fin 6, ∃ t ∈ T Z, triVerts t = {v, e j, e (j + 1)} := hmem
  have adj : ∀ j : Fin 6, ∃ a b : Fin 6, q (e j) - q v = latDir a ∧
      q (e (j + 1)) - q v = latDir b ∧ (b = a + 1 ∨ b = a - 1) := by
    intro j
    obtain ⟨t, ht, htv⟩ := tri j
    have d := three_distinct (htv ▸ card_triVerts ht)
    have hσ : {v} ⊆ triVerts t := by rw [htv]; simp
    have m : ∀ u ∈ ({v, e j, e (j + 1)} : Finset (Fin N)), u ∈ triVerts t := fun u hu => htv ▸ hu
    obtain ⟨a, ha⟩ := hq.adj t ht hσ v (m v (by simp)) (e j) (m _ (by simp)) d.1
    obtain ⟨b, hb⟩ := hq.adj t ht hσ v (m v (by simp)) (e (j + 1)) (m _ (by simp)) d.2.1
    obtain ⟨l, hl⟩ := hq.adj t ht hσ (e j) (m _ (by simp)) (e (j + 1)) (m _ (by simp)) d.2.2
    exact ⟨a, b, ha, hb, dir_adj a b l (by rw [← ha, ← hb, ← hl]; abel)⟩
  refine ⟨adj j, ?_⟩
  obtain ⟨a, b, ha, hb, hab⟩ := adj j
  obtain ⟨b', c, hb', hc, hbc⟩ := adj (j + 1)
  have f2 : j + 1 + 1 = j + 2 := (by decide : ∀ j : Fin 6, j + 1 + 1 = j + 2) j
  rw [f2] at hc
  have hbb : b' = b := latDir_injective (hb'.symm.trans hb)
  rw [hbb] at hbc
  -- `e j ≠ e (j + 2)`, hence `a ≠ c`
  have hne : e j ≠ e (j + 2) := by
    intro h
    have : ({v, e j, e (j + 1)} : Finset (Fin N)) = {v, e (j + 1), e (j + 1 + 1)} := by
      rw [f2, ← h, Finset.pair_comm]
    have := hinj this
    exact absurd this ((by decide : ∀ j : Fin 6, j ≠ j + 1) j)
  have hac : a ≠ c := by
    rintro rfl
    obtain ⟨t, ht, htv⟩ := tri j
    obtain ⟨t', ht', htv'⟩ := tri (j + 1)
    rw [f2] at htv'
    refine hne (hq.inj t ht t' ht' (by rw [htv]; simp) (by rw [htv']; simp) (e j) (by rw [htv]; simp)
      (e (j + 2)) (by rw [htv']; simp) ?_)
    have := ha.trans hc.symm; simpa using this
  rw [hc, hb, ha]; exact dir_rec a b c hab hbc (Ne.symm hac)

end SphericalLogEnergy.Strain.Dev

/-! ## Injectivity of `E` -/

namespace SphericalLogEnergy.Strain.Dev

open Smale7.ErrorControl.RouteAGL (triAt MemT region)
open Finset Filter Topology Real

theorem latPt_add (a b : ℤ × ℤ) : latPt (a + b) = latPt a + latPt b := by
  simp only [latPt, Prod.fst_add, Prod.snd_add]; push_cast; ring

theorem latNorm_add_dir (ξ : ℤ × ℤ) (j : Fin 6) : latNorm (ξ + latDir j) ≤ latNorm ξ + 1 := by
  unfold latNorm
  rw [latPt_add]
  have := latNorm_latDir j; unfold latNorm at this
  calc _ ≤ ‖latPt ξ‖ + ‖latPt (latDir j)‖ := norm_add_le _ _
    _ = _ := by rw [this]

theorem linV_injective (V : ℤ × ℤ → P)
    (hD : det2 (V (latDir 0) - V 0) (V (latDir 1) - V 0) ≠ 0) : Function.Injective (linV V) := by
  intro ξ η h
  set u := V (latDir 0) - V 0
  set w := V (latDir 1) - V 0
  unfold linV at h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at h1 h2
  unfold det2 at hD
  have ha : ((ξ.1 : ℝ) - η.1) * (u.1 * w.2 - u.2 * w.1) = 0 := by linear_combination w.2 * h1 - w.1 * h2
  have hb : ((ξ.2 : ℝ) - η.2) * (u.1 * w.2 - u.2 * w.1) = 0 := by linear_combination u.1 * h2 - u.2 * h1
  have ea := (mul_eq_zero.mp ha).resolve_right hD
  have eb := (mul_eq_zero.mp hb).resolve_right hD
  exact Prod.ext (by exact_mod_cast sub_eq_zero.mp ea) (by exact_mod_cast sub_eq_zero.mp eb)

variable {N : ℕ} {Z : Fin N → Space}

/-- **N7 under the geometric input.** A map `E` with the star property on the lattice disk of
radius `s + 1`, landing in a defect-free cap, is injective on the disk of radius `s`. No covering
hypothesis: the cap cone is covered by vertex and edge charts (`cap_cover`). -/
theorem devInjective_of_geom (hZ : HullConfig Z) (G : ConeGeom Z)
    (hfr : ∀ v, deg Z v = 6 → ∃ nb, HexFrame (Z := Z) v nb) {y : Space} {R : ℝ} (hy : ‖y‖ = 1)
    (hR0 : 0 < R) (hR : R ≤ π / 8) (hdf : CapDefectFree Z y R) (E : ℤ × ℤ → Fin N) (s : ℝ)
    (hE : ∀ ξ : ℤ × ℤ, latNorm ξ < s + 1 →
      InnerProductGeometry.angle (Z (E ξ)) y < R ∧ LatStar Z E ξ) :
    Set.InjOn E {ξ | latNorm ξ < s} := by
  intro ξ₁ hξ₁ ξ₂ hξ₂ hEq
  have hs : 0 < s := lt_of_le_of_lt (latNorm_nonneg _) hξ₁
  have hRpi : R ≤ π := by linarith [Real.pi_pos]
  have hcos : 0 ≤ Real.cos R :=
    Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith [Real.pi_pos]) (by linarith)
  have inCap : ∀ ζ, latNorm ζ < s + 1 → Z (E ζ) ∈ capCone y R := fun ζ h =>
    mem_capCone_of_angle (hZ.2.1 _) hy hRpi (hE ζ h).1
  have hex : ∀ ζ, latNorm ζ < s + 1 → deg Z (E ζ) = 6 := fun ζ h => hdf _ (hE ζ h).1
  have centre : ∀ ζ, latNorm ζ < s + 1 → ∃ c : Centre Z, c.1 = {E ζ} := fun ζ h => by
    obtain ⟨nb, hf⟩ := hfr _ (hex ζ h); exact centre_of_frame hf
  have tri : ∀ ζ, latNorm ζ < s + 1 → ∀ j : Fin 6, ∃ t ∈ T Z,
      triVerts t = ({E ζ, E (ζ + latDir j), E (ζ + latDir (j + 1))} : Finset (Fin N)) :=
    fun ζ h => (latStar_tri hZ (hE ζ h).2 (hex ζ h)).1
  have inTri : ∀ ζ, latNorm ζ < s + 1 → ∃ t ∈ T Z, E ζ ∈ triVerts t := fun ζ h => by
    obtain ⟨t, ht, e⟩ := tri ζ h 0; exact ⟨t, ht, by rw [e]; simp⟩
  have h0 : latNorm (0 : ℤ × ℤ) < s + 1 := by
    have : latNorm (0 : ℤ × ℤ) = 0 := by simp [latNorm, latPt]
    rw [this]; linarith
  obtain ⟨c₀, hc₀⟩ := centre 0 h0
  have hx₀ : Z (E 0) ∈ (atlas G).dom c₀ := by
    obtain ⟨t, ht, hm⟩ := inTri 0 h0
    show Z (E 0) ∈ ostar Z c₀.1; rw [hc₀]; exact vert_mem_ostar G ht hm
  haveI : ContractibleSpace (capCone y R) :=
    (convex_capCone y hcos).contractibleSpace ⟨_, inCap 0 h0⟩
  haveI : LocallyPathConnectedSpace (capCone y R) :=
    (isOpen_capCone y R).locallyPathConnectedSpace
  obtain ⟨dev, hflat, hdev0⟩ := dev_exists (X := TopCat.of Space) (A := atlas G) (capCone y R)
    (isOpen_capCone y R) (cap_cover G hy hR0.le hZ.2.1 hdf hfr) (inCap 0 h0) hx₀
  set V : ℤ × ℤ → P := fun ζ => dev (Z (E ζ)) with hV
  -- evaluation of `V` around a lattice point through any local affine form at the centre
  have eval : ∀ ζ, latNorm ζ < s → ∀ (c : Centre Z), c.1 = {E ζ} → ∀ g : Aff,
      (∀ᶠ x in 𝓝 (Z (E ζ)), dev x = g (chartF Z c.pos x)) →
      V ζ = g (toP (c.pos (E ζ))) ∧ ∀ j, V (ζ + latDir j) = g (toP (c.pos (E (ζ + latDir j)))) := by
    intro ζ hζ c hc g hg
    have hζ1 : latNorm ζ < s + 1 := by linarith
    obtain ⟨t, ht, hm⟩ := inTri ζ hζ1
    refine ⟨by rw [hV]; simp only; rw [hg.self_of_nhds, chartF_vert G _ ht hm], fun j => ?_⟩
    have hj1 : latNorm (ζ + latDir j) < s + 1 := by linarith [latNorm_add_dir ζ j]
    obtain ⟨cw, hcw⟩ := centre _ hj1
    obtain ⟨t', ht', htv⟩ := tri ζ hζ1 j
    have d := three_distinct (htv ▸ card_triVerts ht')
    exact neighbour_eval G hcos hflat hc hcw d.1 ht' (by rw [htv]; simp) (by rw [htv]; simp)
      (inCap ζ hζ1) (inCap _ hj1) hg
  -- the hexagon recurrence on the disk of radius `s`
  have hrec : ∀ ζ : ℤ × ℤ, latNorm ζ < s → ∀ j : Fin 6,
      V (ζ + latDir (j + 2)) = V (ζ + latDir (j + 1)) - V (ζ + latDir j) + V ζ := by
    intro ζ hζ j
    have hζ1 : latNorm ζ < s + 1 := by linarith
    obtain ⟨c, hc⟩ := centre ζ hζ1
    have hq : GoodPos Z {E ζ} c.pos := hc ▸ c.2.2.choose_spec
    have hdom : Z (E ζ) ∈ (atlas G).dom c := by
      obtain ⟨t, ht, hm⟩ := inTri ζ hζ1
      show Z (E ζ) ∈ ostar Z c.1; rw [hc]; exact vert_mem_ostar G ht hm
    obtain ⟨g, hg⟩ := (hflat _ (inCap ζ hζ1)).any hdom
    obtain ⟨ev0, evj⟩ := eval ζ hζ c hc g hg
    have pr := (pos_rec hZ (hE ζ hζ1).2 (hex ζ hζ1) hq j).2
    have e : c.pos (E (ζ + latDir (j + 2))) =
        c.pos (E (ζ + latDir (j + 1))) + c.pos (E ζ) - c.pos (E (ζ + latDir j)) := by
      rw [sub_eq_iff_eq_add.mp pr]; abel
    rw [evj, evj, evj, ev0, e, toP_sub, toP_add, aff_comb3]; abel
  have haff := lattice_affine V hrec
  -- injectivity of the affine extension: at `0` the developing map is the chart itself
  have hD : det2 (V (latDir 0) - V 0) (V (latDir 1) - V 0) ≠ 0 := by
    have hq : GoodPos Z {E 0} c₀.pos := hc₀ ▸ c₀.2.2.choose_spec
    have hg : ∀ᶠ x in 𝓝 (Z (E 0)), dev x = (AffineMap.id ℝ P) (chartF Z c₀.pos x) := hdev0
    have h0s : latNorm (0 : ℤ × ℤ) < s := by
      have : latNorm (0 : ℤ × ℤ) = 0 := by simp [latNorm, latPt]
      rw [this]; exact hs
    obtain ⟨ev0, evj⟩ := eval 0 h0s c₀ hc₀ _ hg
    obtain ⟨a, b, ha, hb, hab⟩ := (pos_rec hZ (hE 0 h0).2 (hex 0 h0) hq 0).1
    have e0 := evj 0
    have e1 := evj 1
    simp only [zero_add] at e0 e1 ha hb
    rw [e0, e1, ev0]
    simp only [AffineMap.id_apply]
    rw [← toP_sub, ← toP_sub, ha, hb]
    exact det2_dir a b hab
  have e₁ := (haff ξ₁ hξ₁).1
  have e₂ := (haff ξ₂ hξ₂).1
  have : V ξ₁ = V ξ₂ := by simp only [hV, hEq]
  exact linV_injective V hD (e₁.symm.trans (this.trans e₂))

end SphericalLogEnergy.Strain.Dev

/-! ## The geometric input holds for the hull triangulation -/

namespace SphericalLogEnergy.Strain.Dev

open Smale7.ErrorControl.RouteAGL (triAt MemT region surfTri mem_surfTri OnTri Bary bary
  genericRescale genericRescale_spec exists_goodRescale rescale inner_rescale surf_cover)
open Finset
open scoped RealInnerProductSpace

variable {N : ℕ} {Z : Fin N → Space}

theorem hull_indep (hZ : HullConfig Z) {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) :
    LinearIndependent ℝ (triVec Z t) := by
  obtain ⟨h1, h2, -⟩ := mem_surfTri.mp ht
  rw [Fintype.linearIndependent_iff]
  intro g hg
  rw [Fin.sum_univ_three] at hg
  obtain ⟨e0, e1, e2⟩ := Fan.lin3 hZ ht (Or.inl rfl) (Or.inr (Or.inl rfl)) (Or.inr (Or.inr rfl))
    h1.ne (h1.trans h2).ne h2.ne hg
  intro i; fin_cases i
  · exact e0
  · exact e1
  · exact e2

theorem sum_supp {M : Type*} [AddCommMonoid M] {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z)
    (f : Fin N → M) (hf : ∀ u ∉ triVerts t, f u = 0) : ∑ u, f u = ∑ k, f (triIdx t k) := by
  classical
  rw [← Finset.sum_subset (Finset.subset_univ (Finset.univ.image (triIdx t)))]
  · rw [Finset.sum_image fun i _ j _ h => triIdx_injective ht h]
  · intro u _ hu
    refine hf u fun hm => ?_
    obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hm; exact hu (by simp)

theorem hull_cover (hZ : HullConfig Z) (x : Space) (hx : x ≠ 0) : ∃ t ∈ T Z, x ∈ cone Z t := by
  have hxn : 0 < ‖x‖ := norm_pos_iff.mpr hx
  set p := ‖x‖⁻¹ • x with hp_def
  have hp : ‖p‖ = 1 := by
    rw [hp_def, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hxn.ne']
  obtain ⟨t, ht, a, b, ha, hb, hab, hpB⟩ := surf_cover hZ.2.1 hZ.2.2.1 hZ.2.2.2 hZ.1 hp
  set B := Bary Z t a b with hB_def
  have hB : B ≠ 0 := by
    intro h; rw [hpB, h, smul_zero, norm_zero] at hp; exact zero_ne_one hp
  have hBn : 0 < ‖B‖ := norm_pos_iff.mpr hB
  set c := ‖x‖ * ‖B‖⁻¹ with hc_def
  have hc : 0 < c := by positivity
  have hxB : x = c • B := by
    have : x = ‖x‖ • p := by rw [hp_def, smul_smul, mul_inv_cancel₀ hxn.ne', one_smul]
    rw [this, hpB, smul_smul]
  refine ⟨t, ht, fun k => ?_⟩
  have e : x = ∑ j, (![c * (1 - a - b), c * a, c * b] j) • triVec Z t j := by
    rw [hxB, Fin.sum_univ_three]
    simp only [hB_def, Bary, bary, triVec, triIdx]
    simp only [Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    module
  rw [e, coordL_comb (hull_indep hZ ht)]
  fin_cases k
  · exact mul_nonneg hc.le (by simp; linarith)
  · exact mul_nonneg hc.le (by simpa using ha)
  · exact mul_nonneg hc.le (by simpa using hb)

/-- Supporting planes of the triangles of `T`, after one common positive rescaling. -/
theorem hull_exposure (hZ : HullConfig Z) : ∃ c : Fin N → ℝ, (∀ m, 0 < c m) ∧
    ∀ t ∈ T Z, ∃ (u : Space) (h : ℝ), 0 < h ∧ (∀ m ∈ triVerts t, c m * ⟪u, Z m⟫ = h) ∧
      ∀ m ∉ triVerts t, c m * ⟪u, Z m⟫ < h := by
  obtain ⟨y, hy, he⟩ := genericRescale_spec (exists_goodRescale hZ.2.1 hZ.2.2.1 hZ.2.2.2)
  refine ⟨fun m => (y m)⁻¹, fun m => inv_pos.mpr (hy.1 m), fun t ht => ?_⟩
  obtain ⟨-, -, -, -, -, u, e2, e3, hlt⟩ := mem_surfTri.mp ht
  rw [he] at e2 e3 hlt
  simp only [inner_rescale] at e2 e3 hlt
  have hval : ∀ m ∈ triVerts t, (y m)⁻¹ * ⟪u, Z m⟫ = (y t.1)⁻¹ * ⟪u, Z t.1⟫ := by
    intro m hm
    simp only [triVerts, Finset.mem_insert, Finset.mem_singleton] at hm
    rcases hm with rfl | rfl | rfl
    · rfl
    · exact e2.symm
    · exact e3.symm
  have hlt' : ∀ m ∉ triVerts t, (y m)⁻¹ * ⟪u, Z m⟫ < (y t.1)⁻¹ * ⟪u, Z t.1⟫ := by
    intro m hm
    simp only [triVerts, Finset.mem_insert, Finset.mem_singleton, not_or] at hm
    exact hlt m hm.1 hm.2.1 hm.2.2
  obtain ⟨m0, hm0⟩ : ∃ m, m ∉ triVerts t := by
    by_contra hcon
    push Not at hcon
    have := Finset.card_le_card (fun m (_ : m ∈ (Finset.univ : Finset (Fin N))) => hcon m)
    rw [Finset.card_univ, Fintype.card_fin, card_triVerts ht] at this
    have := hZ.1; omega
  have hu0 : u ≠ 0 := by
    rintro rfl; have := hlt' m0 hm0; simp at this
  obtain ⟨m1, hm1⟩ := hZ.2.2.2 u hu0
  have hpos : 0 < (y m1)⁻¹ * ⟪u, Z m1⟫ := mul_pos (inv_pos.mpr (hy.1 m1)) hm1
  refine ⟨u, _, ?_, hval, hlt'⟩
  by_cases hm : m1 ∈ triVerts t
  · rw [← hval m1 hm]; exact hpos
  · exact hpos.trans (hlt' m1 hm)

/-- Evaluating a supporting functional on two weight vectors of the same point. -/
theorem exposure_eval {c : Fin N → ℝ} (hc : ∀ m, 0 < c m) {u : Space} {S : Finset (Fin N)} {h : ℝ}
    (heq : ∀ m ∈ S, c m * ⟪u, Z m⟫ = h) {μ ν : Fin N → ℝ} (hμ : ∀ m ∉ S, μ m = 0)
    (e : ∑ m, μ m • Z m = ∑ m, ν m • Z m) :
    h * ∑ m, μ m / c m = h * ∑ m, ν m / c m - ∑ m, ν m / c m * (h - c m * ⟪u, Z m⟫) := by
  have ev : ∀ l : Fin N → ℝ, ⟪u, ∑ m, l m • Z m⟫ = ∑ m, l m / c m * (c m * ⟪u, Z m⟫) := by
    intro l
    rw [inner_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [real_inner_smul_right]; field_simp [(hc m).ne']
  have e1 := ev μ
  have e2 := ev ν
  rw [e] at e1
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
  have : ∑ m, μ m / c m * (c m * ⟪u, Z m⟫) = ∑ m, h * (μ m / c m) := by
    refine Finset.sum_congr rfl fun m _ => ?_
    by_cases hm : m ∈ S
    · rw [heq m hm, mul_comm]
    · rw [hμ m hm]; simp
  rw [← this, ← e1, e2]
  refine Finset.sum_congr rfl fun m _ => ?_
  ring

theorem hull_face (hZ : HullConfig Z) {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z)
    {t' : Fin N × Fin N × Fin N} (ht' : t' ∈ T Z) (x : Space) (hx : x ∈ cone Z t)
    (hx' : x ∈ cone Z t') : wt Z t x = wt Z t' x := by
  obtain ⟨c, hc, hexp⟩ := hull_exposure hZ
  have nonneg : ∀ s ∈ T Z, x ∈ cone Z s → ∀ m, 0 ≤ wt Z s x m := by
    intro s hs hxs m
    by_cases hm : m ∈ triVerts s
    · obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hm; rw [wt_idx hs]; exact hxs k
    · rw [wt_of_not_mem x hm]
  have hsum : ∀ s ∈ T Z, ∑ m, wt Z s x m • Z m = x := fun s hs =>
    (sum_wt hs x (fun u c => c • Z u) (fun _ => zero_smul _ _)).trans
      (sum_coordL (hull_indep hZ hs) x)
  set l := wt Z t x
  set l' := wt Z t' x
  have hl0 := nonneg t ht hx
  have hl'0 := nonneg t' ht' hx'
  obtain ⟨u, h, hh, heq, hlt⟩ := hexp t ht
  obtain ⟨u', h', hh', heq', hlt'⟩ := hexp t' ht'
  have E1 := exposure_eval hc heq (fun m hm => wt_of_not_mem x hm)
    ((hsum t ht).trans (hsum t' ht').symm)
  have E2 := exposure_eval hc heq' (fun m hm => wt_of_not_mem x hm)
    ((hsum t' ht').trans (hsum t ht).symm)
  have term : ∀ (S : Finset (Fin N)) (u : Space) (h : ℝ), (∀ m ∈ S, c m * ⟪u, Z m⟫ = h) →
      (∀ m ∉ S, c m * ⟪u, Z m⟫ < h) → ∀ (ν : Fin N → ℝ), (∀ m, 0 ≤ ν m) →
      ∀ m, 0 ≤ ν m / c m * (h - c m * ⟪u, Z m⟫) := by
    intro S u h heq hlt ν hν m
    refine mul_nonneg (div_nonneg (hν m) (hc m).le) ?_
    by_cases hm : m ∈ S
    · rw [heq m hm, sub_self]
    · exact (sub_pos.mpr (hlt m hm)).le
  have D1 := Finset.sum_nonneg fun m (_ : m ∈ Finset.univ) =>
    term (triVerts t) u h heq hlt l' hl'0 m
  have D2 := Finset.sum_nonneg fun m (_ : m ∈ Finset.univ) =>
    term (triVerts t') u' h' heq' hlt' l hl0 m
  have hS : ∑ m, l m / c m ≤ ∑ m, l' m / c m := by
    by_contra hcon; push Not at hcon; nlinarith
  have hS' : ∑ m, l' m / c m ≤ ∑ m, l m / c m := by
    by_contra hcon; push Not at hcon; nlinarith
  have hD : ∑ m, l' m / c m * (h - c m * ⟪u, Z m⟫) = 0 := by
    have : ∑ m, l m / c m = ∑ m, l' m / c m := le_antisymm hS hS'
    rw [this] at E1; linarith
  have hz := (Finset.sum_eq_zero_iff_of_nonneg fun m (_ : m ∈ Finset.univ) =>
    term (triVerts t) u h heq hlt l' hl'0 m).mp hD
  have hsupp : ∀ m ∉ triVerts t, l' m = 0 := by
    intro m hm
    have := hz m (Finset.mem_univ _)
    rcases mul_eq_zero.mp this with h0 | h0
    · rcases div_eq_zero_iff.mp h0 with h1 | h1
      · exact h1
      · exact absurd h1 (hc m).ne'
    · exact absurd h0 (sub_pos.mpr (hlt m hm)).ne'
  -- `l'` is a weight vector on `t`, hence equals the coordinates of `x` in `t`
  have hx2 : x = ∑ k, l' (triIdx t k) • triVec Z t k := by
    rw [← hsum t' ht', sum_supp ht (fun m => l' m • Z m)
      (fun m hm => by simp [hsupp m hm])]
    rfl
  funext m
  by_cases hm : m ∈ triVerts t
  · obtain ⟨k, rfl⟩ := mem_triVerts_iff.mp hm
    show wt Z t x (triIdx t k) = l' (triIdx t k)
    rw [wt_idx ht]
    conv_lhs => rw [hx2]
    rw [coordL_comb (hull_indep hZ ht)]
  · show wt Z t x m = l' m
    rw [wt_of_not_mem x hm, hsupp m hm]

/-- Every edge of `T` lies in exactly two triangles (from the link cycle, N3). -/
theorem hull_edge2 (hZ : HullConfig Z) {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) {a : Fin N}
    (ha : a ∈ triVerts t) {b : Fin N} (hb : b ∈ triVerts t) (hab : a ≠ b) :
    ∃ t' ∈ T Z, t' ≠ t ∧ a ∈ triVerts t' ∧ b ∈ triVerts t' ∧
      ∀ t'' ∈ T Z, a ∈ triVerts t'' → b ∈ triVerts t'' → t'' = t ∨ t'' = t' := by
  obtain ⟨σ, nb, hinj, htri⟩ := Fan.linkCycle_holds N Z hZ a
  set ρ := finRotate (deg Z a)
  have inA : ∀ t'' ∈ T Z, a ∈ triVerts t'' → t'' ∈ triAt Z a := fun t'' h1 h2 =>
    Fan.mem_triAt_iff.mpr ⟨h1, Fan.memT_iff.mpr h2⟩
  have idx : ∀ t'' (h : t'' ∈ triAt Z a), (σ (σ.symm ⟨t'', h⟩)).1 = t'' := fun t'' h => by
    rw [Equiv.apply_symm_apply]
  have memT : ∀ k, (σ k).1 ∈ T Z := fun k => (Fan.mem_triAt_iff.mp (σ k).2).1
  have hρ : ∀ k, ρ k ≠ k := by
    intro k hk
    have h3 := card_triVerts (memT k)
    rw [htri k, hk] at h3
    have e : ({a, nb k, nb k} : Finset (Fin N)) = {a, nb k} := by simp
    have := Finset.card_le_two (a := a) (b := nb k)
    rw [e] at h3; omega
  -- `b` is a link vertex
  obtain ⟨j, hj⟩ : ∃ j, nb j = b := by
    have := idx t (inA t ht ha)
    have hb' : b ∈ triVerts (σ (σ.symm ⟨t, inA t ht ha⟩)).1 := by rw [this]; exact hb
    rw [htri] at hb'
    rcases mem_three hb' with h | h | h
    · exact absurd h.symm hab
    · exact ⟨_, h.symm⟩
    · exact ⟨_, h.symm⟩
  have charb : ∀ k, b ∈ triVerts (σ k).1 → k = j ∨ k = ρ.symm j := by
    intro k hk
    rw [htri] at hk
    rcases mem_three hk with h | h | h
    · exact absurd h.symm hab
    · exact Or.inl (hinj (h.symm.trans hj.symm))
    · exact Or.inr (by rw [Equiv.eq_symm_apply]; exact hinj (h.symm.trans hj.symm))
  set A := (σ j).1
  set B := (σ (ρ.symm j)).1
  have hAB : A ≠ B := by
    intro e
    have := σ.injective (Subtype.ext e)
    refine hρ j ?_
    calc ρ j = ρ (ρ.symm j) := by rw [← this]
      _ = j := Equiv.apply_symm_apply ρ j
  have hAa : a ∈ triVerts A := by simp only [A]; rw [htri]; simp
  have hAb : b ∈ triVerts A := by simp only [A]; rw [htri, hj]; simp
  have hBa : a ∈ triVerts B := by simp only [B]; rw [htri]; simp
  have hBb : b ∈ triVerts B := by
    simp only [B]; rw [htri, Equiv.apply_symm_apply, hj]; simp
  have two : ∀ t'' ∈ T Z, a ∈ triVerts t'' → b ∈ triVerts t'' → t'' = A ∨ t'' = B := by
    intro t'' h1 h2 h3
    have e := idx t'' (inA t'' h1 h2)
    rw [← e] at h3 ⊢
    rcases charb _ h3 with h | h
    · left; rw [h]
    · right; rw [h]
  rcases two t ht ha hb with rfl | rfl
  · exact ⟨B, memT _, hAB.symm, hBa, hBb, fun t'' h1 h2 h3 => two t'' h1 h2 h3⟩
  · refine ⟨A, memT _, hAB, hAa, hAb, fun t'' h1 h2 h3 => (two t'' h1 h2 h3).symm⟩

/-- **The geometric input holds** for every hull configuration. -/
theorem hull_coneGeom (hZ : HullConfig Z) : ConeGeom Z :=
  ⟨fun _ ht => hull_indep hZ ht, fun _ ht _ ht' x hx hx' => hull_face hZ ht ht' x hx hx',
    hull_cover hZ, fun _ ht _ ha _ hb hab => hull_edge2 hZ ht ha hb hab⟩

/-- Hexagonal frames at degree-6 vertices (from the link cycle, N3). -/
theorem hull_hexFrame (hZ : HullConfig Z) (v : Fin N) (hdeg : deg Z v = 6) :
    ∃ nb, HexFrame (Z := Z) v nb := by
  obtain ⟨σ, nb, hinj, htri⟩ := Fan.linkCycle_holds N Z hZ v
  have key : ∀ (d : ℕ), d = 6 → ∀ (σ : Fin d ≃ triAt Z v) (nb : Fin d → Fin N),
      Function.Injective nb → (∀ k, triVerts (σ k : Fin N × Fin N × Fin N) =
        {v, nb k, nb (finRotate _ k)}) → ∃ nb, HexFrame (Z := Z) v nb := by
    rintro d rfl σ nb hinj htri
    have hrot : ∀ k : Fin 6, finRotate 6 k = k + 1 := fun k => finRotate_apply k
    have memT : ∀ k, (σ k).1 ∈ T Z := fun k => (Fan.mem_triAt_iff.mp (σ k).2).1
    refine ⟨nb, hinj, fun k => ?_, fun t ht hv => ?_, fun k => ⟨_, memT k, by rw [htri, hrot]⟩⟩
    · have d3 := three_distinct (htri k ▸ card_triVerts (memT k))
      exact d3.1.symm
    · have h : t ∈ triAt Z v := Fan.mem_triAt_iff.mpr ⟨ht, Fan.memT_iff.mpr hv⟩
      refine ⟨σ.symm ⟨t, h⟩, ?_⟩
      have e : (σ (σ.symm ⟨t, h⟩)).1 = t := by rw [Equiv.apply_symm_apply]
      rw [← hrot, ← htri, e]
  exact key _ hdeg σ nb hinj htri

/-- **N7 (`DevInjective`).** On a defect-free cap, a lattice labelling with the star property is
injective. No covering hypothesis is needed. -/
theorem devInjective_holds : DevInjectiveStatement :=
  fun _ _ hZ _ _ hy hR0 hR hdf E s hE =>
    devInjective_of_geom hZ (hull_coneGeom hZ) (hull_hexFrame hZ) hy hR0 hR hdf E s hE

end SphericalLogEnergy.Strain.Dev
