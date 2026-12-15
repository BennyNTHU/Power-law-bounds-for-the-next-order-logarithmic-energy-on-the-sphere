import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubMargin
import FastPhysical

/-!
# Threshold-parameterised box margins (per-box floors)

`BoxMarginAt b t` : the finite action is `≥ t` on the box `b` (non-strict, so that `t` can be the exact
rational lower bound a box proof computes). Chandler's `BoxMargin b` is `BoxMarginAt`-with-`t > 1e-10`
(`boxMargin_of_at`). Route lemmas:

* `valueMarginAt` : the value route (`valueMarginFromNodes`) with the final sum check at `t`
  (`marginCheck b lo t`); the expensive node checks are the SAME facts as in `VBox{n}`, so an already proved
  value box gets its own floor by re-using `whole_ok`/`node_checks` (`open private`), no re-run.
* `taylorMarginAt` : the Taylor route with threshold `t` (`t ≤ quadLower`).
* `boxMarginAt_join`, `boxMarginAt_mono` : sub-box trees (tleaf/E3) and weakening.
-/

namespace BoxTrial
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Set
open Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen
open Smale7.Fast.Profile.Param (Jet Point actionJet ActionRegularAt actionJet_valid actionJet_value)

def BoxMarginAt (b : Box) (t : ℚ) : Prop :=
  ∀ {d m w : ℝ}, b.Contains d m w → (t : ℝ) ≤ latticeModel.finiteAction d m w

theorem boxMarginAt_mono {b : Box} {t t' : ℚ} (h : BoxMarginAt b t) (ht : t' ≤ t) : BoxMarginAt b t' :=
  fun hx => (Rat.cast_le.mpr ht).trans (h hx)

theorem boxMargin_of_at {b : Box} {t : ℚ} (h : BoxMarginAt b t) (ht : (1:ℚ)/10000000000 < t) :
    BoxMargin b := by
  intro d m w hx
  have h1 : (((1:ℚ)/10000000000 : ℚ) : ℝ) < (t : ℝ) := Rat.cast_lt.mpr ht
  have e : (((1:ℚ)/10000000000 : ℚ) : ℝ) = 1/10000000000 := by push_cast; ring
  rw [e] at h1
  exact h1.trans_le (h hx)

theorem boxMarginAt_join {b : Box} (a : Fin 3) (c : ℚ) {t₁ t₂ : ℚ}
    (hl : BoxMarginAt (cutBox b a c false) t₁) (hr : BoxMarginAt (cutBox b a c true) t₂) :
    BoxMarginAt b (min t₁ t₂) := by
  intro d m w hx
  rcases contains_cut a c hx with h | h
  · exact (Rat.cast_le.mpr (min_le_left _ _)).trans (hl h)
  · exact (Rat.cast_le.mpr (min_le_right _ _)).trans (hr h)

/-- Value route with the final sum checked at `t`. -/
theorem valueMarginAt {b : Box} {cache : Cache} {lo : Fin 96 → ℚ} {t : ℚ}
    (checks : ∀ i, nodeCover b i (cache i) = true)
    (nodes : ∀ i, nodeLowerCheck b i (cache i) (lo i) = true)
    (total : marginCheck b lo t = true) : BoxMarginAt b t := by
  intro d m w hx
  let p : Point := ![d,m,w]
  have bound (i : Fin 96) : (lo i:ℝ) ≤ latticeModel.integrand d m w (Gauss.node i) := by
    have h := (nodeJet_mem (checks i) (p := p) hx).1.1.1
    rw [Param.nodeJet_value] at h
    exact (Rat.cast_le.mpr (of_decide_eq_true (nodes i))).trans h
  exact margin b lo t total p hx bound

def taylorCheckAt (Jc Jb : Jet IntervalRat) (b : Box) (s : Fin 3 → ℚ) (t : ℚ) : Bool :=
  decide (∀ i, 0 < s i) && decide (t ≤ quadLower Jc Jb (radius b) s)

/-- Taylor route with threshold `t` (same proof as `taylorMargin`, threshold kept). -/
theorem taylorMarginAt {b : Box} {Jb Jc : Jet IntervalRat}
    (hb : PacketValid b Jb) (hc : PacketValid (centerBox b) Jc) {s : Fin 3 → ℚ} {t : ℚ}
    (pass : taylorCheckAt Jc Jb b s t = true) : BoxMarginAt b t := by
  obtain ⟨hs, hpass⟩ := Bool.and_eq_true_iff.mp pass
  have hs : ∀ i, 0 < s i := of_decide_eq_true hs
  have hpass := of_decide_eq_true hpass
  intro d m w hx
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hx
  let p : Point := ![d, m, w]
  let c : Point := ![((b.dl + b.dh) / 2 : ℚ), ((b.ml + b.mh) / 2 : ℚ), ((b.wl + b.wh) / 2 : ℚ)]
  let v : Point := p - c
  have hcC : (centerBox b).Contains (c 0) (c 1) (c 2) := by
    simp [centerBox, Box.Contains, c]
  obtain ⟨Cc, _⟩ := hc c hcC
  have seg (t : ℝ) (ht : t ∈ Icc (0:ℝ) 1) : b.Contains ((c + t • v) 0) ((c + t • v) 1) ((c + t • v) 2) := by
    obtain ⟨t0, t1⟩ := ht
    have mid (lo hi x : ℝ) (hl : lo ≤ x) (hh : x ≤ hi) :
        lo ≤ (lo + hi) / 2 + t * (x - (lo + hi) / 2) ∧ (lo + hi) / 2 + t * (x - (lo + hi) / 2) ≤ hi := by
      constructor <;> nlinarith
    have a := mid _ _ _ h1 h2
    have b' := mid _ _ _ h3 h4
    have e := mid _ _ _ h5 h6
    simp only [Box.Contains, c, v, p, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons]
    push_cast
    exact ⟨a.1, a.2, b'.1, b'.2, e.1, e.2⟩
  let lamR : Fin 3 → ℝ := fun i => ((lam Jb.hess s i : ℚ) : ℝ)
  have hseg := segment_lower (c := c) (v := v) (m := ∑ i, lamR i * v i ^ 2)
    (fun t ht => ((hb _ (seg t ht)).2))
    (fun t ht => quadratic_form_lower hs ((hb _ (seg t ht)).1.2.2) v)
  have cv : c + v = p := by simp [v]
  rw [cv] at hseg
  have hval : ((Jc.value.lo : ℚ) : ℝ) ≤ (actionJet latticeModel c).value :=
    ((IntervalRat.mem_def _ _).mp Cc.1).1
  have hpv : (actionJet latticeModel p).value = latticeModel.finiteAction d m w := by
    rw [actionJet_value]; rfl
  have hr : ∀ i, |v i| ≤ ((radius b i : ℚ) : ℝ) := by
    intro i
    fin_cases i <;>
      simp only [radius, v, p, c, Pi.sub_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.zero_eta, Fin.mk_one,
        Fin.reduceFinMk, Fin.isValue] <;>
      push_cast <;> rw [abs_le] <;> constructor <;> linarith
  have hax : ∀ i, ((axisLower (lam Jb.hess s i) (absHi (Jc.grad i)) (radius b i) : ℚ) : ℝ) ≤
      (actionJet latticeModel c).grad i * v i + lamR i * v i ^ 2 / 2 :=
    fun i => axisLower_le _ _ _ (abs_le_absHi (Cc.2.1 i)) (hr i)
  have hsum : ∑ i, ((axisLower (lam Jb.hess s i) (absHi (Jc.grad i)) (radius b i) : ℚ) : ℝ) ≤
      (∑ i, (actionJet latticeModel c).grad i * v i) + (∑ i, lamR i * v i ^ 2) / 2 := by
    rw [Finset.sum_div, ← Finset.sum_add_distrib]
    exact Finset.sum_le_sum fun i _ => hax i
  have hq : ((quadLower Jc Jb (radius b) s : ℚ) : ℝ) ≤ latticeModel.finiteAction d m w := by
    rw [← hpv]
    unfold quadLower
    push_cast
    linarith
  exact (Rat.cast_le.mpr hpass).trans hq

/-! ## Target floors for the gain constant (verbatim copy of `Smale7/lean/Paper2/PerBoxGain.lean`) -/

/-- Rational upper bound of `max_{d ∈ b, d_* ∈ [0.5372, 0.5373]}(d − d_*)²`. -/
def maxSqQ (b : Box) : ℚ :=
  max (max ((b.dl - 5372 / 10000) ^ 2) ((b.dl - 5373 / 10000) ^ 2))
    (max ((b.dh - 5372 / 10000) ^ 2) ((b.dh - 5373 / 10000) ^ 2))

/-- Rational upper bound of `min(4√3·max_b (d − d_*)², η₁²)`. -/
def boxNeedQ (b : Box) : ℚ := min (69282033 / 10000000 * maxSqQ b) (1 / 400)

/-- The floor box `b` must carry for gain constant `K` (Smale7 `PerBoxGain.floorOfK`). -/
def floorOfK (K : ℚ) : ℕ → Box → ℚ :=
  fun _ b => max (1 / 10000000000 + 1 / 100000000000000000) (boxNeedQ b / K + 19 / 10 ^ 14)

end BoxTrial
