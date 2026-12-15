import Mathlib
import LowerBound.S3Statements
import HullGeometry.RouteATriComb

/-!
# S3 node N3: the star of a vertex closes up (`SumSph`, `LinkCycle`, `StarNbhd`)

Tree L3-lean, wave 1, node N3 of `tasks/E-in/S3-lean-blueprint.md` §2 (notes:
`tasks/E-in/W1-fan-lean.md`). Discharges the three N3 interfaces of `Paper2/S3Statements.lean`:

* `sumSphAngle_holds : SumSphAngleStatement` — `Σ_{t ∋ v} A_t(v) = 2π` for the hull triangulation
  `T = surfTri` (no angle defect at any vertex);
* `linkCycle_holds : LinkCycleStatement` — the link of `v` is one cycle `nb 0, …, nb (deg − 1)`;
* `starNbhd_holds : StarNbhdStatement` — the closed star of `v` is a neighbourhood of `Z v`.

Extra export: `linkCycle_oriented` (the cycle turns counterclockwise in a tangent frame, each step by
the spherical angle of its triangle), for the star charts of N6/N7.

**Route (no measure theory, no new topology).** Part 1 (`IsFan`, pure planar geometry in `ℂ`): finitely
many cones `cone(z (s t), z (e t))` with opening angle in `(0, π)`, pairwise disjoint *open* cones, and
every end ray shared with a second cone. Then the start/end maps are injective (two cones on the same
side of a ray overlap), `next t` (the cone starting where `t` ends) is a permutation, the cumulative
angle along an orbit is `2π m` (`exp_eq_one_iff`), `m = 1` (otherwise a direction is covered twice),
and every cone lies on the orbit of any other (otherwise its interior meets a cone of the orbit). Hence
`Σ ang = 2π` and the cones form one cycle (`IsFan.sum_ang`, `IsFan.cycle`).
Part 2 (sphere): in a tangent frame `TFrame` at `Z v` the triangles at `v` give such a fan. Orientation
and nondegeneracy from the linear independence of the vertices of a hull facet (`lin3`); disjointness
from Route A's `surfTri_int` (a direction in two open projected cones gives one point `M Z_v + …` that is
a positive combination for both triangles, `fan_disj`); the shared end ray from `card_Etri` (each edge in
exactly two triangles). `sphAngle` is the complex angle of the frame coordinates (`TFrame.sphAngle_eq`).
`StarNbhd` from `surf_cover`, `vertex_mem` and `region_closed`.

Standard axioms only; no H1, no constants.
-/

noncomputable section
open Real
open scoped RealInnerProductSpace

namespace SphericalLogEnergy.Strain.Fan


section Planar

open Complex

/-- Open planar cone spanned by `p q`. -/
def OC (p q w : ℂ) : Prop := ∃ α β : ℝ, 0 < α ∧ 0 < β ∧ w = (α : ℂ) * p + (β : ℂ) * q

theorem OC_mul {p q w : ℂ} (c : ℂ) (h : OC p q w) : OC (c * p) (c * q) (c * w) := by
  obtain ⟨α, β, ha, hb, rfl⟩ := h
  exact ⟨α, β, ha, hb, by ring⟩

theorem OC_comm {p q w : ℂ} : OC p q w ↔ OC q p w := by
  constructor <;> rintro ⟨α, β, ha, hb, rfl⟩ <;> exact ⟨β, α, hb, ha, by ring⟩

theorem OC_smul {p q w : ℂ} {r : ℝ} (hr : 0 < r) (h : OC p q w) : OC p q ((r : ℂ) * w) := by
  obtain ⟨α, β, ha, hb, rfl⟩ := h
  exact ⟨r * α, r * β, mul_pos hr ha, mul_pos hr hb, by push_cast; ring⟩

theorem exp_mem_OC {φ θ r : ℝ} (h0 : 0 < φ) (h1 : φ < θ) (h2 : θ < Real.pi) (hr : 0 < r) :
    OC 1 ((r : ℂ) * exp (θ * I)) (exp (φ * I)) := by
  have hs : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi (by linarith) h2
  have hs1 : 0 < Real.sin (θ - φ) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs2 : 0 < Real.sin φ := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
  refine ⟨Real.sin (θ - φ) / Real.sin θ, Real.sin φ / (Real.sin θ * r), div_pos hs1 hs,
    div_pos hs2 (mul_pos hs hr), ?_⟩
  apply Complex.ext
  · simp only [exp_ofReal_mul_I_re, add_re, mul_re, ofReal_re, ofReal_im, one_re, one_im,
      exp_ofReal_mul_I_im, mul_zero, sub_zero, zero_mul]
    rw [Real.sin_sub]
    field_simp
    ring
  · simp only [exp_ofReal_mul_I_im, add_im, mul_im, ofReal_re, ofReal_im, one_re, one_im,
      exp_ofReal_mul_I_re, mul_zero, zero_mul, add_zero, zero_add]
    field_simp


section Fan

variable {ι β : Type*} (z : β → ℂ) (s e : ι → β)

/-- A planar fan: oriented cones `(z (s t), z (e t))` with angle in `(0, π)`, pairwise disjoint
open cones, and every end ray shared with a second cone. -/
structure IsFan : Prop where
  ori : ∀ t, 0 < (z (e t) / z (s t)).im
  disj : ∀ t t', t ≠ t' → ∀ w, OC (z (s t)) (z (e t)) w → OC (z (s t')) (z (e t')) w → False
  adj : ∀ t, ∃ t', t' ≠ t ∧ (s t' = e t ∨ e t' = e t)

/-- The (oriented) opening angle of the cone `t`. -/
def ang (t : ι) : ℝ := arg (z (e t) / z (s t))

namespace IsFan

variable {z s e} (hF : IsFan z s e)
include hF

theorem zs_ne (t : ι) : z (s t) ≠ 0 := by
  intro h; have := hF.ori t; rw [h, div_zero, zero_im] at this; exact lt_irrefl _ this

theorem ze_ne (t : ι) : z (e t) ≠ 0 := by
  intro h; have := hF.ori t; rw [h, zero_div, zero_im] at this; exact lt_irrefl _ this

theorem ang_pos (t : ι) : 0 < ang z s e t := by
  have h := hF.ori t
  rcases (arg_nonneg_iff.mpr h.le).lt_or_eq with h1 | h1
  · exact h1
  · have := (arg_eq_zero_iff.mp h1.symm).2; linarith

theorem ang_lt_pi (t : ι) : ang z s e t < Real.pi := arg_lt_pi_iff.mpr (Or.inr (hF.ori t).ne')

theorem rat_pos (t : ι) : 0 < ‖z (e t) / z (s t)‖ :=
  norm_pos_iff.mpr (div_ne_zero (hF.ze_ne t) (hF.zs_ne t))

theorem ze_eq (t : ι) :
    z (e t) = z (s t) * ((‖z (e t) / z (s t)‖ : ℂ) * exp (ang z s e t * I)) := by
  rw [ang, norm_mul_exp_arg_mul_I, mul_div_cancel₀ _ (hF.zs_ne t)]

/-- Points of the open cone `t`, in polar form from its start ray. -/
theorem cone_pt (t : ι) {φ R : ℝ} (h0 : 0 < φ) (h1 : φ < ang z s e t) (hR : 0 < R) :
    OC (z (s t)) (z (e t)) (z (s t) * ((R : ℂ) * exp (φ * I))) := by
  have := OC_mul (z (s t)) (OC_smul hR (exp_mem_OC h0 h1 (hF.ang_lt_pi t) (hF.rat_pos t)))
  rwa [mul_one, ← hF.ze_eq t] at this

theorem s_inj : Function.Injective s := by
  intro t t' h
  by_contra hne
  have ha := hF.ang_pos t
  have ha' := hF.ang_pos t'
  set φ := min (ang z s e t) (ang z s e t') / 2 with hφ
  have hm : 0 < min (ang z s e t) (ang z s e t') := lt_min ha ha'
  have p0 : 0 < φ := by positivity
  have p1 : φ < ang z s e t := by
    have := min_le_left (ang z s e t) (ang z s e t'); linarith
  have p2 : φ < ang z s e t' := by
    have := min_le_right (ang z s e t) (ang z s e t'); linarith
  refine hF.disj t t' hne (z (s t) * (((1 : ℝ) : ℂ) * exp (φ * I))) (hF.cone_pt t p0 p1 one_pos) ?_
  rw [h]; exact hF.cone_pt t' p0 p2 one_pos

theorem e_inj : Function.Injective e := by
  intro t t' h
  by_contra hne
  have ha := hF.ang_pos t
  have ha' := hF.ang_pos t'
  set φ := min (ang z s e t) (ang z s e t') / 2 with hφ
  have hm : 0 < min (ang z s e t) (ang z s e t') := lt_min ha ha'
  have p0 : 0 < φ := by positivity
  have p1 : φ < ang z s e t := by
    have := min_le_left (ang z s e t) (ang z s e t'); linarith
  have p2 : φ < ang z s e t' := by
    have := min_le_right (ang z s e t) (ang z s e t'); linarith
  have key : ∀ u : ι, φ < ang z s e u →
      OC (z (s u)) (z (e u)) (z (e u) * exp (-(φ : ℂ) * I)) := by
    intro u hu
    have hc := hF.cone_pt u (φ := ang z s e u - φ) (R := ‖z (e u) / z (s u)‖) (by linarith)
      (by linarith) (hF.rat_pos u)
    convert hc using 1
    nth_rewrite 1 [hF.ze_eq u]
    have : ((ang z s e u - φ : ℝ) : ℂ) * I = (ang z s e u : ℂ) * I + (-(φ : ℂ) * I) := by
      push_cast; ring
    rw [this, Complex.exp_add]; ring
  refine hF.disj t t' hne _ (key t p1) ?_
  rw [h]; exact key t' p2

theorem exists_next (t : ι) : ∃ t', s t' = e t := by
  obtain ⟨t', hne, h | h⟩ := hF.adj t
  · exact ⟨t', h⟩
  · exact absurd (hF.e_inj h) hne

omit hF in
/-- The next cone around the vertex: its start ray is the end ray of `t`. -/
def next (hF : IsFan z s e) (t : ι) : ι := (hF.exists_next t).choose

theorem next_spec (t : ι) : s (hF.next t) = e t := (hF.exists_next t).choose_spec

theorem next_inj : Function.Injective hF.next := by
  intro t t' h
  apply hF.e_inj
  rw [← hF.next_spec t, ← hF.next_spec t', h]


/-! ### The orbit of a cone under `next` -/

/-- `k`-th cone after `t0`. -/
def orb (t0 : ι) (k : ℕ) : ι := hF.next^[k] t0

/-- Cumulative angle `Θ_k = Σ_{j<k} ang (orb j)`. -/
def Th (t0 : ι) (k : ℕ) : ℝ := ∑ j ∈ Finset.range k, ang z s e (hF.orb t0 j)

/-- Cumulative modulus. -/
def Rk (t0 : ι) (k : ℕ) : ℝ := ∏ j ∈ Finset.range k, ‖z (e (hF.orb t0 j)) / z (s (hF.orb t0 j))‖

theorem orb_zero (t0 : ι) : hF.orb t0 0 = t0 := rfl

theorem orb_succ (t0 : ι) (k : ℕ) : hF.orb t0 (k + 1) = hF.next (hF.orb t0 k) :=
  Function.iterate_succ_apply' _ _ _

theorem Th_succ (t0 : ι) (k : ℕ) : hF.Th t0 (k + 1) = hF.Th t0 k + ang z s e (hF.orb t0 k) :=
  Finset.sum_range_succ _ _

theorem Th_zero (t0 : ι) : hF.Th t0 0 = 0 := Finset.sum_range_zero _

theorem Rk_pos (t0 : ι) (k : ℕ) : 0 < hF.Rk t0 k :=
  Finset.prod_pos fun _ _ => hF.rat_pos _

theorem Th_strictMono (t0 : ι) : StrictMono (hF.Th t0) :=
  strictMono_nat_of_lt_succ fun k => by rw [hF.Th_succ]; linarith [hF.ang_pos (hF.orb t0 k)]

theorem zs_orb (t0 : ι) (k : ℕ) :
    z (s (hF.orb t0 k)) = z (s t0) * ((hF.Rk t0 k : ℂ) * exp (hF.Th t0 k * I)) := by
  induction k with
  | zero => simp [orb_zero, Rk, Th]
  | succ k ih =>
    have h1 : z (s (hF.orb t0 (k + 1))) = z (e (hF.orb t0 k)) := by
      rw [hF.orb_succ, hF.next_spec]
    have h2 : hF.Rk t0 (k + 1) =
        hF.Rk t0 k * ‖z (e (hF.orb t0 k)) / z (s (hF.orb t0 k))‖ := Finset.prod_range_succ _ _
    rw [h1, hF.ze_eq (hF.orb t0 k), h2, hF.Th_succ]
    generalize ‖z (e (hF.orb t0 k)) / z (s (hF.orb t0 k))‖ = r
    rw [ih]
    push_cast
    rw [add_mul, Complex.exp_add]
    ring

/-- A point at cumulative angle `x ∈ (Θ_k, Θ_{k+1})` lies in the open cone `orb k`. -/
theorem mem_orb_cone (t0 : ι) {k : ℕ} {x ρ : ℝ} (h1 : hF.Th t0 k < x) (h2 : x < hF.Th t0 (k + 1))
    (hρ : 0 < ρ) :
    OC (z (s (hF.orb t0 k))) (z (e (hF.orb t0 k))) (z (s t0) * ((ρ : ℂ) * exp (x * I))) := by
  rw [hF.Th_succ] at h2
  have hR := hF.Rk_pos t0 k
  have hc := hF.cone_pt (hF.orb t0 k) (φ := x - hF.Th t0 k) (R := ρ / hF.Rk t0 k) (by linarith)
    (by linarith) (div_pos hρ hR)
  convert hc using 1
  rw [hF.zs_orb]
  have hR' : (hF.Rk t0 k : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  have : (x : ℂ) * I = (hF.Th t0 k : ℂ) * I + ((x - hF.Th t0 k : ℝ) : ℂ) * I := by
    push_cast; ring
  rw [this, Complex.exp_add]
  push_cast
  field_simp

/-- Locating a cumulative angle between consecutive `Θ`'s. -/
theorem locate (t0 : ι) {x : ℝ} {n : ℕ} (hx0 : 0 < x) (hxn : x < hF.Th t0 n)
    (hnot : ∀ k ≤ n, hF.Th t0 k ≠ x) : ∃ k < n, hF.Th t0 k < x ∧ x < hF.Th t0 (k + 1) := by
  classical
  have hn : n ≠ 0 := by rintro rfl; rw [hF.Th_zero] at hxn; linarith
  have hex : ∃ k, x < hF.Th t0 (k + 1) := ⟨n - 1, by rwa [Nat.sub_add_cancel (by omega)]⟩
  set k := Nat.find hex with hk
  have hk1 : x < hF.Th t0 (k + 1) := Nat.find_spec hex
  have hkn : k < n := by
    have := Nat.find_min' hex (show x < hF.Th t0 (n - 1 + 1) by rwa [Nat.sub_add_cancel (by omega)])
    omega
  refine ⟨k, hkn, ?_, hk1⟩
  rcases Nat.eq_zero_or_eq_succ_pred k with h0 | hs
  · rw [h0, hF.Th_zero]; exact hx0
  · have hmin := Nat.find_min hex (show k - 1 < k by omega)
    rw [Nat.sub_add_cancel (by omega)] at hmin
    push Not at hmin
    exact lt_of_le_of_ne hmin (hnot k hkn.le)

/-! ### The orbit closes after one full turn and contains every cone -/

section Finite

variable [Finite ι]

theorem period_pos (t0 : ι) : 0 < Function.minimalPeriod hF.next t0 :=
  Function.minimalPeriod_pos_of_mem_periodicPts (hF.next_inj.mem_periodicPts t0)

omit [Finite ι] in
theorem orb_ne (t0 : ι) {k : ℕ} (h0 : 0 < k) (hk : k < Function.minimalPeriod hF.next t0) :
    hF.orb t0 k ≠ t0 := by
  intro h
  have := Function.IsPeriodicPt.minimalPeriod_le h0 h
  omega

omit [Finite ι] in
theorem Th_period_int (t0 : ι) :
    ∃ m : ℤ, hF.Th t0 (Function.minimalPeriod hF.next t0) = m * (2 * Real.pi) := by
  set n := Function.minimalPeriod hF.next t0
  have h := hF.zs_orb t0 n
  rw [show hF.orb t0 n = t0 from Function.iterate_minimalPeriod] at h
  have h2 : (hF.Rk t0 n : ℂ) * exp (hF.Th t0 n * I) = 1 :=
    mul_left_cancel₀ (hF.zs_ne t0) (h.symm.trans (mul_one _).symm)
  have h3 : hF.Rk t0 n = 1 := by
    have := congrArg norm h2
    rwa [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, norm_one, Complex.norm_real,
      Real.norm_of_nonneg (hF.Rk_pos t0 n).le] at this
  rw [h3, ofReal_one, one_mul] at h2
  obtain ⟨m, hm⟩ := Complex.exp_eq_one_iff.mp h2
  refine ⟨m, ?_⟩
  have := congrArg Complex.im hm
  simpa using this

/-- **One full turn.** The cumulative angle over one period is `2π`. -/
theorem Th_period (t0 : ι) : hF.Th t0 (Function.minimalPeriod hF.next t0) = 2 * Real.pi := by
  set n := Function.minimalPeriod hF.next t0 with hn
  have hnpos := hF.period_pos t0
  have hpos : 0 < hF.Th t0 n := by
    have := hF.Th_strictMono t0 hnpos; rwa [hF.Th_zero] at this
  obtain ⟨m, hm⟩ := hF.Th_period_int t0
  rw [← hn] at hm
  have hpi := Real.pi_pos
  have hm1 : 1 ≤ m := by
    by_contra hc
    push Not at hc
    have : (m : ℝ) ≤ 0 := by exact_mod_cast (show m ≤ 0 by omega)
    nlinarith
  suffices m ≤ 1 by
    have : m = 1 := le_antisymm this hm1
    rw [hm, this]; push_cast; ring
  by_contra hc
  push Not at hc
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast (show (2 : ℤ) ≤ m by omega)
  have hbig : 4 * Real.pi ≤ hF.Th t0 n := by rw [hm]; nlinarith
  -- a generic direction just after the start ray of `t0`
  have ha0 := hF.ang_pos t0
  have hapi := hF.ang_lt_pi t0
  classical
  obtain ⟨ψ, hψ, hψS⟩ := (Set.Ioo_infinite ha0).exists_notMem_finset
    ((Finset.range (n + 1)).image fun k => hF.Th t0 k - 2 * Real.pi)
  obtain ⟨hψ0, hψ1⟩ := hψ
  obtain ⟨k, hkn, hk1, hk2⟩ := hF.locate t0 (x := 2 * Real.pi + ψ) (n := n) (by linarith)
    (by linarith) (fun k hk he => hψS (Finset.mem_image.mpr
      ⟨k, Finset.mem_range.mpr (by omega), by linarith⟩))
  have hk0 : k ≠ 0 := by
    rintro rfl
    rw [zero_add, hF.Th_succ, hF.Th_zero, zero_add, hF.orb_zero] at hk2
    linarith
  have hne := hF.orb_ne t0 (Nat.pos_of_ne_zero hk0) hkn
  have c1 := hF.mem_orb_cone t0 hk1 hk2 one_pos
  have c2 := hF.cone_pt t0 hψ0 hψ1 one_pos
  have e : (((2 * Real.pi + ψ : ℝ)) : ℂ) * I = 2 * Real.pi * I + (ψ : ℂ) * I := by
    push_cast; ring
  rw [e, Complex.exp_add, Complex.exp_two_pi_mul_I, one_mul] at c1
  exact hF.disj _ _ hne _ c1 c2

/-- **The orbit of any cone contains every cone.** -/
theorem orb_surj (t0 t : ι) : ∃ k < Function.minimalPeriod hF.next t0, hF.orb t0 k = t := by
  classical
  set n := Function.minimalPeriod hF.next t0 with hn
  by_contra hc
  push Not at hc
  have hTn := hF.Th_period t0
  rw [← hn] at hTn
  have hpi := Real.pi_pos
  -- polar form of the start ray of `t` relative to that of `t0`
  set q := z (s t) / z (s t0) with hq
  have hq0 : q ≠ 0 := div_ne_zero (hF.zs_ne t) (hF.zs_ne t0)
  set α := arg q
  set α' := if 0 ≤ α then α else α + 2 * Real.pi with hα'
  have hα1 : 0 ≤ α' := by
    rw [hα']; split_ifs with h
    · exact h
    · linarith [neg_pi_lt_arg q]
  have hα2 : α' < 2 * Real.pi := by
    rw [hα']; split_ifs with h
    · linarith [arg_le_pi q]
    · push Not at h; linarith
  have hexp : exp ((α' : ℂ) * I) = exp ((α : ℂ) * I) := by
    rw [hα']; split_ifs
    · rfl
    · push_cast; rw [add_mul, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
  have hst : z (s t) = z (s t0) * ((‖q‖ : ℂ) * exp ((α' : ℂ) * I)) := by
    rw [hexp, norm_mul_exp_arg_mul_I, hq, mul_div_cancel₀ _ (hF.zs_ne t0)]
  have hqpos : 0 < ‖q‖ := norm_pos_iff.mpr hq0
  have ha0 := hF.ang_pos t
  have hapi := hF.ang_lt_pi t
  obtain ⟨φ, hφ, hφS⟩ := (Set.Ioo_infinite ha0).exists_notMem_finset
    ((Finset.range (n + 1)).image (fun k => hF.Th t0 k - α') ∪
      (Finset.range (n + 1)).image (fun k => hF.Th t0 k + 2 * Real.pi - α'))
  obtain ⟨hφ0, hφ1⟩ := hφ
  have c1 := hF.cone_pt t hφ0 hφ1 one_pos
  have hP : z (s t) * (((1 : ℝ) : ℂ) * exp ((φ : ℂ) * I)) =
      z (s t0) * ((‖q‖ : ℂ) * exp (((α' + φ : ℝ) : ℂ) * I)) := by
    rw [hst]; push_cast; rw [add_mul, Complex.exp_add]; ring
  rw [hP] at c1
  have finish : ∀ x : ℝ, 0 < x → x < 2 * Real.pi → (∀ k ≤ n, hF.Th t0 k ≠ x) →
      exp (((α' + φ : ℝ) : ℂ) * I) = exp ((x : ℂ) * I) → False := by
    intro x hx0 hx1 hxS hxe
    obtain ⟨k, hkn, hk1, hk2⟩ := hF.locate t0 (n := n) hx0 (by rw [hTn]; exact hx1) hxS
    have c2 := hF.mem_orb_cone t0 hk1 hk2 hqpos
    rw [← hxe] at c2
    exact hF.disj _ _ (Ne.symm (hc k hkn)) _ c1 c2
  by_cases hlt : α' + φ < 2 * Real.pi
  · exact finish (α' + φ) (by linarith) hlt (fun k hk he => hφS (Finset.mem_union_left _
      (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (by omega), by linarith⟩))) rfl
  · push Not at hlt
    have hne : α' + φ ≠ 2 * Real.pi := by
      intro he
      apply hφS (Finset.mem_union_right _ (Finset.mem_image.mpr
        ⟨0, Finset.mem_range.mpr (by omega), by rw [hF.Th_zero]; linarith⟩))
    refine finish (α' + φ - 2 * Real.pi) (by
        rcases hlt.lt_or_eq with h | h
        · linarith
        · exact absurd h.symm hne) (by linarith)
      (fun k hk he => hφS (Finset.mem_union_right _
        (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (by omega), by linarith⟩))) ?_
    have : (((α' + φ : ℝ)) : ℂ) * I = (((α' + φ - 2 * Real.pi : ℝ)) : ℂ) * I + 2 * Real.pi * I := by
      push_cast; ring
    rw [this, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]

end Finite

section Fintype

variable [Fintype ι]

theorem orb_bij (t0 : ι) :
    Function.Bijective fun k : Fin (Function.minimalPeriod hF.next t0) => hF.orb t0 k := by
  refine ⟨fun a b h => Fin.ext (Function.iterate_injOn_Iio_minimalPeriod
    (Set.mem_Iio.mpr a.2) (Set.mem_Iio.mpr b.2) h), fun t => ?_⟩
  obtain ⟨k, hk, h⟩ := hF.orb_surj t0 t
  exact ⟨⟨k, hk⟩, h⟩

theorem card_eq (t0 : ι) : Fintype.card ι = Function.minimalPeriod hF.next t0 := by
  rw [← Fintype.card_of_bijective (hF.orb_bij t0), Fintype.card_fin]

/-- **The angles of a planar fan sum to `2π`.** -/
theorem sum_ang (t0 : ι) : ∑ t, ang z s e t = 2 * Real.pi := by
  rw [← (hF.orb_bij t0).sum_comp (ang z s e),
    Fin.sum_univ_eq_sum_range (fun k => ang z s e (hF.orb t0 k))]
  exact hF.Th_period t0

/-- **The link is one cycle.** For `d = #ι`, the cones are `σ 0, …, σ (d−1)` and `next` is the
rotation `k ↦ k + 1 (mod d)`. -/
theorem cycle (t0 : ι) (d : ℕ) (hd : d = Fintype.card ι) :
    ∃ σ : Fin d ≃ ι, ∀ k, hF.next (σ k) = σ (finRotate d k) := by
  have hd' : d = Function.minimalPeriod hF.next t0 := hd.trans (hF.card_eq t0)
  have hpos := hF.period_pos t0
  obtain ⟨m, rfl⟩ : ∃ m, d = m + 1 := ⟨d - 1, by omega⟩
  refine ⟨(finCongr hd').trans (Equiv.ofBijective _ (hF.orb_bij t0)), fun k => ?_⟩
  simp only [Equiv.trans_apply, finCongr_apply, Equiv.ofBijective_apply, Fin.val_cast,
    finRotate_apply]
  rw [← hF.orb_succ, Fin.val_add, Fin.val_one', Nat.add_mod_mod, orb, orb]
  have := Function.iterate_mod_minimalPeriod_eq (f := hF.next) (x := t0) (n := k + 1)
  rw [← hd'] at this
  exact this.symm

end Fintype

end IsFan

end Fan


end Planar

open Smale7.ErrorControl.RouteAGL

/-- An orthonormal tangent frame `(f1, f2)` at the unit vector `x`, with the decomposition of
`ℝ³ = ℝx ⊕ ℝf1 ⊕ ℝf2`. -/
structure TFrame (x : Space) where
  f1 : Space
  f2 : Space
  h11 : ⟪f1, f1⟫ = 1
  h22 : ⟪f2, f2⟫ = 1
  h12 : ⟪f1, f2⟫ = 0
  h1x : ⟪f1, x⟫ = 0
  h2x : ⟪f2, x⟫ = 0
  dec : ∀ r : Space, r = ⟪r, x⟫ • x + ⟪r, f1⟫ • f1 + ⟪r, f2⟫ • f2

theorem TFrame.nonempty {x : Space} (hx : ‖x‖ = 1) : Nonempty (TFrame x) := by
  have hx0 : x ≠ 0 := by rw [← norm_ne_zero_iff, hx]; norm_num
  have hxx : ⟪x, x⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hx]; norm_num
  haveI : Fact (Module.finrank ℝ Space = 2 + 1) := ⟨by simp⟩
  let b := OrthonormalBasis.fromOrthogonalSpanSingleton (𝕜 := ℝ) 2 hx0
  have hon := b.orthonormal
  have hperp : ∀ i, ⟪(b i : Space), x⟫ = 0 := fun i => by
    rw [real_inner_comm]; exact Submodule.mem_orthogonal_singleton_iff_inner_right.mp (b i).2
  have hn : ∀ i, ⟪(b i : Space), (b i : Space)⟫ = 1 := fun i => by
    rw [real_inner_self_eq_norm_sq]
    have := hon.1 i
    have e : ‖(b i : Space)‖ = ‖b i‖ := rfl
    rw [e, this]; norm_num
  have h01 : ⟪(b 0 : Space), (b 1 : Space)⟫ = 0 := by
    have := hon.2 (show (0 : Fin 2) ≠ 1 by decide)
    exact this
  refine ⟨⟨b 0, b 1, hn 0, hn 1, h01, hperp 0, hperp 1, fun r => ?_⟩⟩
  have hP : r - ⟪r, x⟫ • x ∈ (ℝ ∙ x)ᗮ := by
    rw [Submodule.mem_orthogonal_singleton_iff_inner_right, inner_sub_right,
      real_inner_smul_right, hxx, real_inner_comm]; ring
  have key := congrArg Subtype.val (b.sum_repr' ⟨_, hP⟩)
  rw [Fin.sum_univ_two] at key
  simp only [Submodule.coe_add, Submodule.coe_smul, Submodule.coe_inner] at key
  have hc : ∀ i, ⟪(b i : Space), r - ⟪r, x⟫ • x⟫ = ⟪r, (b i : Space)⟫ := fun i => by
    rw [inner_sub_right, real_inner_smul_right, hperp i, mul_zero, sub_zero, real_inner_comm]
  rw [hc 0, hc 1] at key
  rw [add_assoc, key]; abel

namespace TFrame

variable {x : Space} (F : TFrame x)

/-- Complex coordinate of the tangent projection in the frame `(f1, f2)`. -/
def cz (p : Space) : ℂ := ⟨⟪p, F.f1⟫, ⟪p, F.f2⟫⟩

theorem cz_add (p q : Space) : F.cz (p + q) = F.cz p + F.cz q := by
  apply Complex.ext <;> simp [cz, inner_add_left]

theorem cz_sub (p q : Space) : F.cz (p - q) = F.cz p - F.cz q := by
  apply Complex.ext <;> simp [cz, inner_sub_left]

theorem cz_smul (a : ℝ) (p : Space) : F.cz (a • p) = (a : ℂ) * F.cz p := by
  apply Complex.ext <;> simp [cz, real_inner_smul_left]

theorem eq_of_cz_eq_zero {r : Space} (h : F.cz r = 0) : r = ⟪r, x⟫ • x := by
  have h1 : ⟪r, F.f1⟫ = 0 := by simpa [cz] using congrArg Complex.re h
  have h2 : ⟪r, F.f2⟫ = 0 := by simpa [cz] using congrArg Complex.im h
  conv_lhs => rw [F.dec r]
  rw [h1, h2, zero_smul, zero_smul, add_zero, add_zero]

theorem proj_eq (p : Space) : p - ⟪p, x⟫ • x = ⟪p, F.f1⟫ • F.f1 + ⟪p, F.f2⟫ • F.f2 := by
  rw [sub_eq_iff_eq_add', ← add_assoc]; exact F.dec p

theorem inner_proj (p q : Space) :
    ⟪p - ⟪p, x⟫ • x, q - ⟪q, x⟫ • x⟫ = ⟪F.cz p, F.cz q⟫ := by
  have h21 : ⟪F.f2, F.f1⟫ = 0 := by rw [real_inner_comm]; exact F.h12
  rw [F.proj_eq, F.proj_eq, Complex.inner]
  simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
    F.h11, F.h22, F.h12, h21, cz, Complex.mul_re, Complex.conj_re,
    Complex.conj_im]
  ring

theorem sphAngle_eq (p q : Space) :
    sphAngle p x q = InnerProductGeometry.angle (F.cz p) (F.cz q) := by
  unfold sphAngle InnerProductGeometry.angle
  simp only [norm_eq_sqrt_real_inner (F := Space), norm_eq_sqrt_real_inner (F := ℂ), F.inner_proj]

end TFrame

/-! ### Triangles at a vertex -/

section Tri

variable {N : ℕ} {Z : Fin N → Space}

theorem mem_triAt_iff {v : Fin N} {t : Fin N × Fin N × Fin N} :
    t ∈ triAt Z v ↔ t ∈ surfTri Z ∧ MemT v t := by
  simp only [triAt, Finset.mem_filter]

theorem memT_iff {c : Fin N} {t : Fin N × Fin N × Fin N} : MemT c t ↔ c ∈ triVerts t := by
  simp only [MemT, triVerts, Finset.mem_insert, Finset.mem_singleton]
  constructor <;> rintro (h | h | h) <;> simp [h]

omit Z in
theorem opp_cases {t : Fin N × Fin N × Fin N} (h1 : t.1 < t.2.1) (h2 : t.2.1 < t.2.2) {v : Fin N}
    (hv : MemT v t) :
    (v = t.1 ∧ oppPair t v = (t.2.1, t.2.2)) ∨ (v = t.2.1 ∧ oppPair t v = (t.1, t.2.2)) ∨
      (v = t.2.2 ∧ oppPair t v = (t.1, t.2.1)) := by
  unfold oppPair
  rcases hv with h | h | h
  · left; exact ⟨h.symm, by rw [if_pos h.symm]⟩
  · right; left
    refine ⟨h.symm, ?_⟩
    rw [if_neg (by rw [← h]; exact h1.ne'), if_pos h.symm]
  · right; right
    refine ⟨h.symm, ?_⟩
    rw [if_neg (by rw [← h]; exact (h1.trans h2).ne'), if_neg (by rw [← h]; exact h2.ne')]

/-- The two other vertices of a triangle at `v`. -/
theorem opp_spec {t : Fin N × Fin N × Fin N} (ht : t ∈ surfTri Z) {v : Fin N} (hv : MemT v t) :
    (oppPair t v).1 ≠ v ∧ (oppPair t v).2 ≠ v ∧ (oppPair t v).1 ≠ (oppPair t v).2 ∧
      triVerts t = {v, (oppPair t v).1, (oppPair t v).2} := by
  obtain ⟨h1, h2, -⟩ := mem_surfTri.mp ht
  have h3 := h1.trans h2
  obtain ⟨a, b, c⟩ := t
  simp only at h1 h2 h3
  rcases opp_cases (t := (a, b, c)) h1 h2 hv with ⟨rfl, e⟩ | ⟨rfl, e⟩ | ⟨rfl, e⟩ <;> rw [e] <;>
    simp only [triVerts] <;> refine ⟨by omega, by omega, by omega, ?_⟩
  · trivial
  · exact Finset.insert_comm _ _ _
  · ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto

/-- The vertices of a triangle of `T` are linearly independent (they lie on a supporting plane
`⟪u, ·⟫ = c > 0` and are affinely independent). -/
theorem lin3 (hZ : HullConfig Z) {t : Fin N × Fin N × Fin N} (ht : t ∈ surfTri Z) {p q r : Fin N}
    (hp : MemT p t) (hq : MemT q t) (hr : MemT r t) (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r)
    {α β γ : ℝ} (h : α • Z p + β • Z q + γ • Z r = 0) : α = 0 ∧ β = 0 ∧ γ = 0 := by
  obtain ⟨hN, hu, hinj, hpos⟩ := hZ
  obtain ⟨u, e2, e3, hc, -⟩ := surfTri_weak hu hinj hpos hN ht
  have hm : ∀ m, MemT m t → ⟪u, Z m⟫ = ⟪u, Z t.1⟫ := by
    rintro m (hh | hh | hh) <;> rw [← hh]
    · exact e2
    · exact e3
  have hsum : α + β + γ = 0 := by
    have := congrArg (fun w => ⟪u, w⟫) h
    simp only [inner_add_right, real_inner_smul_right, inner_zero_right, hm p hp, hm q hq,
      hm r hr] at this
    have : (α + β + γ) * ⟪u, Z t.1⟫ = 0 := by linarith
    rcases mul_eq_zero.mp this with h0 | h0
    · exact h0
    · linarith
  have e : β • (Z q - Z p) + γ • (Z r - Z p) = α • Z p + β • Z q + γ • Z r - (α + β + γ) • Z p := by
    module
  rw [h, hsum, zero_smul, sub_zero] at e
  obtain ⟨hb, hg⟩ := lin_indep_of_unit (hu p) (hu q) (hu r) (hinj.ne hpq) (hinj.ne hpr)
    (hinj.ne hqr) e
  exact ⟨by linarith, hb, hg⟩

/-- A positive combination of the vertices of `t` projects radially into the relative interior of
the spherical triangle `t`. -/
theorem onTri_pos (t : Fin N × Fin N × Fin N) {p : Space} {l1 l2 l3 : ℝ} (h1 : 0 < l1)
    (h2 : 0 < l2) (h3 : 0 < l3) (hp : p = l1 • Z t.1 + l2 • Z t.2.1 + l3 • Z t.2.2) :
    ∃ a b, OnTri Z t (‖p‖⁻¹ • p) a b ∧ 0 < a ∧ 0 < b ∧ a + b < 1 := by
  have hL : 0 < l1 + l2 + l3 := by positivity
  refine ⟨l2 / (l1 + l2 + l3), l3 / (l1 + l2 + l3), ⟨(div_pos h2 hL).le, (div_pos h3 hL).le, ?_, ?_⟩,
    div_pos h2 hL, div_pos h3 hL, ?_⟩
  · rw [← add_div, div_le_one hL]; linarith
  · have hB : Bary Z t (l2 / (l1 + l2 + l3)) (l3 / (l1 + l2 + l3)) = (l1 + l2 + l3)⁻¹ • p := by
      apply smul_right_injective Space hL.ne'
      simp only [Bary, bary, smul_add, smul_sub, smul_smul]
      rw [mul_div_cancel₀ _ hL.ne', mul_div_cancel₀ _ hL.ne', mul_inv_cancel₀ hL.ne', one_smul, hp]
      module
    rw [hB, normalize_smul (inv_pos.mpr hL)]
  · rw [← add_div, div_lt_one hL]; linarith

/-- Reordering a positive combination `μ₀ Z_v + μ₁ Z_a + μ₂ Z_b` to the vertex order of `t`. -/
theorem reorder {t : Fin N × Fin N × Fin N} (ht : t ∈ surfTri Z) {v : Fin N} (hv : MemT v t)
    {μ0 μ1 μ2 : ℝ} (h0 : 0 < μ0) (h1 : 0 < μ1) (h2 : 0 < μ2) :
    ∃ l1 l2 l3 : ℝ, 0 < l1 ∧ 0 < l2 ∧ 0 < l3 ∧
      μ0 • Z v + μ1 • Z (oppPair t v).1 + μ2 • Z (oppPair t v).2 =
        l1 • Z t.1 + l2 • Z t.2.1 + l3 • Z t.2.2 := by
  obtain ⟨g1, g2, -⟩ := mem_surfTri.mp ht
  rcases opp_cases g1 g2 hv with ⟨rfl, e⟩ | ⟨rfl, e⟩ | ⟨rfl, e⟩ <;> rw [e]
  · exact ⟨μ0, μ1, μ2, h0, h1, h2, rfl⟩
  · exact ⟨μ1, μ0, μ2, h1, h0, h2, by abel⟩
  · exact ⟨μ1, μ2, μ0, h1, h2, h0, by abel⟩

end Tri

/-! ### The fan at a vertex -/

section VertexFan

variable {N : ℕ} {Z : Fin N → Space} {v : Fin N}

/-- The triangles of `T` at `v`, as a type. -/
abbrev Tri (Z : Fin N → Space) (v : Fin N) := {t // t ∈ triAt Z v}

/-- The two other vertices of a triangle at `v`. -/
def oa (t : Tri Z v) : Fin N := (oppPair t.1 v).1
/-- The two other vertices of a triangle at `v`. -/
def ob (t : Tri Z v) : Fin N := (oppPair t.1 v).2

/-- Start vertex of the triangle `t` at `v`, counterclockwise in the frame `F`. -/
def sV (F : TFrame (Z v)) (t : Tri Z v) : Fin N :=
  if 0 < (F.cz (Z (ob t)) / F.cz (Z (oa t))).im then oa t else ob t

/-- End vertex of the triangle `t` at `v`, counterclockwise in the frame `F`. -/
def eV (F : TFrame (Z v)) (t : Tri Z v) : Fin N :=
  if 0 < (F.cz (Z (ob t)) / F.cz (Z (oa t))).im then ob t else oa t

theorem se_cases (F : TFrame (Z v)) (t : Tri Z v) :
    (sV F t = oa t ∧ eV F t = ob t ∧ 0 < (F.cz (Z (ob t)) / F.cz (Z (oa t))).im) ∨
      (sV F t = ob t ∧ eV F t = oa t ∧ ¬ 0 < (F.cz (Z (ob t)) / F.cz (Z (oa t))).im) := by
  unfold sV eV; split_ifs with h
  · exact Or.inl ⟨rfl, rfl, h⟩
  · exact Or.inr ⟨rfl, rfl, h⟩

theorem tri_spec (t : Tri Z v) :
    t.1 ∈ surfTri Z ∧ MemT v t.1 ∧ oa t ≠ v ∧ ob t ≠ v ∧ oa t ≠ ob t ∧
      triVerts t.1 = {v, oa t, ob t} ∧ MemT (oa t) t.1 ∧ MemT (ob t) t.1 := by
  obtain ⟨hs, hv⟩ := mem_triAt_iff.mp t.2
  obtain ⟨h1, h2, h3, h4⟩ := opp_spec hs hv
  refine ⟨hs, hv, h1, h2, h3, h4, ?_, ?_⟩ <;> rw [memT_iff, h4] <;> simp [oa, ob]

theorem triVerts_fan (F : TFrame (Z v)) (t : Tri Z v) :
    triVerts t.1 = {v, sV F t, eV F t} ∧ sV F t ≠ v ∧ eV F t ≠ v ∧ MemT (sV F t) t.1 ∧
      MemT (eV F t) t.1 := by
  obtain ⟨-, -, h1, h2, -, h4, m1, m2⟩ := tri_spec t
  rcases se_cases F t with ⟨e1, e2, -⟩ | ⟨e1, e2, -⟩ <;> rw [e1, e2]
  · exact ⟨h4, h1, h2, m1, m2⟩
  · exact ⟨by rw [h4, Finset.pair_comm], h2, h1, m2, m1⟩

/-- The two other vertices of a triangle at `v` are not aligned with `v` seen from the tangent
plane. -/
theorem im_ne (hZ : HullConfig Z) (F : TFrame (Z v)) (t : Tri Z v) :
    (F.cz (Z (ob t)) / F.cz (Z (oa t))).im ≠ 0 := by
  obtain ⟨hs, hv, h1, h2, h3, -, m1, m2⟩ := tri_spec t
  intro h
  by_cases ha : F.cz (Z (oa t)) = 0
  · have hr := F.eq_of_cz_eq_zero ha
    have e : (1 : ℝ) • Z (oa t) + (-⟪Z (oa t), Z v⟫) • Z v + (0 : ℝ) • Z (ob t) = 0 := by
      rw [one_smul, zero_smul, add_zero, neg_smul, ← sub_eq_add_neg, sub_eq_zero]; exact hr
    have := (lin3 hZ hs m1 hv m2 h1 h3 (Ne.symm h2) e).1
    norm_num at this
  · set c := (F.cz (Z (ob t)) / F.cz (Z (oa t))).re
    have hq : F.cz (Z (ob t)) / F.cz (Z (oa t)) = (c : ℂ) := Complex.ext (by simp [c]) (by simp [h])
    have hb : F.cz (Z (ob t)) = (c : ℂ) * F.cz (Z (oa t)) := by
      rw [← hq, div_mul_cancel₀ _ ha]
    have hz : F.cz (Z (ob t) - c • Z (oa t)) = 0 := by
      rw [F.cz_sub, F.cz_smul, hb, sub_self]
    have hr := F.eq_of_cz_eq_zero hz
    have e : (1 : ℝ) • Z (ob t) + (-c) • Z (oa t) + (-⟪Z (ob t) - c • Z (oa t), Z v⟫) • Z v = 0 := by
      rw [one_smul, neg_smul, neg_smul, ← sub_eq_add_neg, ← sub_eq_add_neg, sub_eq_zero]
      exact hr
    have := (lin3 hZ hs m2 m1 hv (Ne.symm h3) h2 h1 e).1
    norm_num at this

/-- Interiors of the projected cones of two different triangles at `v` are disjoint
(from `surfTri_int`: relative interiors of different triangles of `T` are disjoint). -/
theorem fan_disj (hZ : HullConfig Z) (F : TFrame (Z v)) {t t' : Fin N × Fin N × Fin N}
    (ht : t ∈ triAt Z v) (ht' : t' ∈ triAt Z v) (hne : t ≠ t') {w : ℂ}
    (hw : OC (F.cz (Z (oppPair t v).1)) (F.cz (Z (oppPair t v).2)) w)
    (hw' : OC (F.cz (Z (oppPair t' v).1)) (F.cz (Z (oppPair t' v).2)) w) : False := by
  obtain ⟨hN, hu, hinj, hpos⟩ := hZ
  obtain ⟨hs, hv⟩ := mem_triAt_iff.mp ht
  obtain ⟨hs', hv'⟩ := mem_triAt_iff.mp ht'
  obtain ⟨α, β, hα, hβ, rfl⟩ := hw
  obtain ⟨α', β', hα', hβ', he⟩ := hw'
  have hcz : F.cz (α • Z (oppPair t v).1 + β • Z (oppPair t v).2 -
      (α' • Z (oppPair t' v).1 + β' • Z (oppPair t' v).2)) = 0 := by
    rw [F.cz_sub, F.cz_add, F.cz_add, F.cz_smul, F.cz_smul, F.cz_smul, F.cz_smul, he, sub_self]
  have hrv := F.eq_of_cz_eq_zero hcz
  set γ := ⟪α • Z (oppPair t v).1 + β • Z (oppPair t v).2 -
      (α' • Z (oppPair t' v).1 + β' • Z (oppPair t' v).2), Z v⟫
  have hM : 0 < |γ| + 1 := by positivity
  have hMγ : 0 < |γ| + 1 + γ := by have := neg_abs_le γ; linarith
  have hab : α • Z (oppPair t v).1 + β • Z (oppPair t v).2 =
      γ • Z v + (α' • Z (oppPair t' v).1 + β' • Z (oppPair t' v).2) := by
    rw [← hrv]; abel
  obtain ⟨l1, l2, l3, p1, p2, p3, e1⟩ := reorder hs hv hM hα hβ
  obtain ⟨l1', l2', l3', p1', p2', p3', e2⟩ := reorder hs' hv' hMγ hα' hβ'
  have e3 : (|γ| + 1) • Z v + α • Z (oppPair t v).1 + β • Z (oppPair t v).2 =
      (|γ| + 1 + γ) • Z v + α' • Z (oppPair t' v).1 + β' • Z (oppPair t' v).2 := by
    rw [add_assoc, hab]; module
  obtain ⟨a, b, hO, ha, hb, hab'⟩ := onTri_pos t p1 p2 p3 e1
  obtain ⟨a', b', hO', -⟩ := onTri_pos t' p1' p2' p3' (e3.trans e2)
  exact hne (surfTri_int hu hinj hpos hN hs t' hs' hO ha hb hab' hO').symm

theorem cone_iff (F : TFrame (Z v)) (t : Tri Z v) (w : ℂ) :
    OC (F.cz (Z (sV F t))) (F.cz (Z (eV F t))) w ↔
      OC (F.cz (Z (oppPair t.1 v).1)) (F.cz (Z (oppPair t.1 v).2)) w := by
  rcases se_cases F t with ⟨e1, e2, -⟩ | ⟨e1, e2, -⟩ <;> rw [e1, e2]
  · rfl
  · exact OC_comm

/-- **The star of `v` is a planar fan** in the tangent plane at `Z v`. -/
theorem isFan (hZ : HullConfig Z) (F : TFrame (Z v)) :
    IsFan (fun c => F.cz (Z c)) (sV F) (eV F) where
  ori t := by
    have hne := im_ne hZ F t
    rcases se_cases F t with ⟨e1, e2, h⟩ | ⟨e1, e2, h⟩ <;> simp only [e1, e2]
    · exact h
    · have hlt : (F.cz (Z (ob t)) / F.cz (Z (oa t))).im < 0 := lt_of_le_of_ne (not_lt.mp h) hne
      have hw : F.cz (Z (ob t)) / F.cz (Z (oa t)) ≠ 0 := fun h0 => hne (by rw [h0, Complex.zero_im])
      rw [← inv_div, Complex.inv_im]
      exact div_pos (neg_pos.mpr hlt) (Complex.normSq_pos.mpr hw)
  disj t t' hne w hw hw' := by
    rw [cone_iff] at hw hw'
    exact fan_disj hZ F t.2 t'.2 (fun h => hne (Subtype.ext h)) hw hw'
  adj t := by
    obtain ⟨hN, hu, hinj, hpos⟩ := hZ
    obtain ⟨hs, hv, -⟩ := tri_spec t
    obtain ⟨-, -, hev, -, heT⟩ := triVerts_fan F t
    have hp := pair_of_two hu hinj hpos hN hs hv heT (Ne.symm hev)
    have hc := card_Etri hu hinj hpos hN hp
    obtain ⟨t'', h1, h2⟩ := Finset.exists_mem_ne (by omega : 1 < (Etri Z v (eV F t)).card) t.1
    obtain ⟨hs'', hv'', he''⟩ := mem_Etri.mp h1
    let t' : Tri Z v := ⟨t'', mem_triAt_iff.mpr ⟨hs'', hv''⟩⟩
    refine ⟨t', fun h => h2 (congrArg Subtype.val h), ?_⟩
    have hmem := memT_iff.mp he''
    rw [(triVerts_fan F t').1] at hmem
    simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
    rcases hmem with h | h | h
    · exact absurd h hev
    · exact Or.inl h.symm
    · exact Or.inr h.symm

/-- The spherical angle of `t` at `v` is the opening angle of its cone. -/
theorem sphAngle_fan (hZ : HullConfig Z) (F : TFrame (Z v)) (t : Tri Z v) :
    sphAngleAt Z t.1 v = ang (fun c => F.cz (Z c)) (sV F) (eV F) t := by
  have hF := isFan hZ F
  have hs0 := hF.zs_ne t
  have he0 := hF.ze_ne t
  have hpos := (hF.ang_pos t).le
  have hA : sphAngleAt Z t.1 v = InnerProductGeometry.angle (F.cz (Z (oa t))) (F.cz (Z (ob t))) :=
    F.sphAngle_eq _ _
  rw [hA]
  unfold ang at hpos ⊢
  rcases se_cases F t with ⟨e1, e2, -⟩ | ⟨e1, e2, -⟩ <;> simp only [e1, e2] at hs0 he0 hpos ⊢
  · rw [InnerProductGeometry.angle_comm, Complex.angle_eq_abs_arg he0 hs0, abs_of_nonneg hpos]
  · rw [Complex.angle_eq_abs_arg he0 hs0, abs_of_nonneg hpos]

theorem triAt_nonempty (hZ : HullConfig Z) (v : Fin N) : (triAt Z v).Nonempty := by
  obtain ⟨hN, hu, hinj, hpos⟩ := hZ
  obtain ⟨t, ht, a, b, hO⟩ := surf_cover hu hinj hpos hN (hu v)
  exact ⟨t, mem_triAt_iff.mpr ⟨ht, vertex_mem hu hinj hpos hN ht hO⟩⟩

end VertexFan

/-! ### The three N3 statements -/

/-- **N3 (Σ_{t∋v} A_t(v) = 2π).** -/
theorem sum_sphAngle {N : ℕ} {Z : Fin N → Space} (hZ : HullConfig Z) (v : Fin N) :
    ∑ t ∈ triAt Z v, sphAngleAt Z t v = 2 * π := by
  obtain ⟨F⟩ := TFrame.nonempty (hZ.2.1 v)
  obtain ⟨t0, ht0⟩ := triAt_nonempty hZ v
  rw [← Finset.sum_coe_sort]
  rw [Fintype.sum_congr _ _ (sphAngle_fan hZ F)]
  exact (isFan hZ F).sum_ang ⟨t0, ht0⟩

theorem sumSphAngle_holds : SumSphAngleStatement := fun _ _ hZ v => sum_sphAngle hZ v

/-- **N3 (the link of a vertex is one cycle).** -/
theorem linkCycle_holds : LinkCycleStatement := by
  intro N Z hZ v
  obtain ⟨F⟩ := TFrame.nonempty (hZ.2.1 v)
  obtain ⟨t0, ht0⟩ := triAt_nonempty hZ v
  have hF := isFan hZ F
  have hd : deg Z v = Fintype.card (Tri Z v) := by
    have := deg_eq_card_triAt hZ v
    rw [Fintype.card_coe]; exact_mod_cast this.symm
  obtain ⟨σ, hσ⟩ := hF.cycle ⟨t0, ht0⟩ (deg Z v) hd
  refine ⟨σ, fun k => sV F (σ k), hF.s_inj.comp σ.injective, fun k => ?_⟩
  rw [(triVerts_fan F (σ k)).1]
  simp only
  rw [← hσ k, hF.next_spec]


end SphericalLogEnergy.Strain.Fan
