import FrozenPackets

/-!
# Second-order Taylor margin for a box

Given an interval jet `Jc` valid at the centre of a box `b` and an interval jet
`Jb` valid on the whole box (Chandler's `PacketValid`), the finite action on `b`
is bounded below by the C++ checker's `quadratic_lower` formula:
centre value, minus gradient terms, plus a per-axis quadratic whose curvature is
the Hessian diagonal lower end minus a scaled Gershgorin row sum.
-/

namespace BoxTrial
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Set
open Smale7.Fast.Profile Smale7.Fast.Profile.Frozen
open Smale7.Fast.Profile.Param (Jet Point actionJet ActionRegularAt actionJet_valid actionJet_value)

/-! ## Analytic part: second-order bound along a segment -/

theorem segment_lower {c v : Point} {m : ℝ}
    (reg : ∀ t ∈ Icc (0:ℝ) 1, ActionRegularAt latticeModel (c + t • v))
    (hm : ∀ t ∈ Icc (0:ℝ) 1,
      m ≤ ∑ i, ∑ j, (actionJet latticeModel (c + t • v)).hess i j * v j * v i) :
    (actionJet latticeModel c).value + (∑ i, (actionJet latticeModel c).grad i * v i) + m / 2
      ≤ (actionJet latticeModel (c + v)).value := by
  have hq (t : ℝ) : HasDerivAt (fun t : ℝ => c + t • v) v t := by
    have h := ((hasDerivAt_id t).smul_const v).const_add c
    simpa using h
  let φ : ℝ → ℝ := fun t => (actionJet latticeModel (c + t • v)).value
  let φ' : ℝ → ℝ := fun t => ∑ i, (actionJet latticeModel (c + t • v)).grad i * v i
  let φ'' : ℝ → ℝ := fun t => ∑ i, ∑ j, (actionJet latticeModel (c + t • v)).hess i j * v j * v i
  have d1 : ∀ t ∈ Icc (0:ℝ) 1, HasDerivAt φ (φ' t) t := by
    intro t ht
    have hv := (actionJet_valid (reg t ht)).1
    have h := hv.comp_hasDerivAt (x := t) (hq t)
    rw [Jet.linear_apply] at h
    exact h
  have d2 : ∀ t ∈ Icc (0:ℝ) 1, HasDerivAt φ' (φ'' t) t := by
    intro t ht
    have hv := (actionJet_valid (reg t ht)).2
    have each : ∀ i ∈ (Finset.univ : Finset (Fin 3)),
        HasDerivAt (fun s : ℝ => (actionJet latticeModel (c + s • v)).grad i * v i)
          ((∑ j, (actionJet latticeModel (c + t • v)).hess i j * v j) * v i) t := by
      intro i _
      have h := ((hv i).comp_hasDerivAt (x := t) (hq t)).mul_const (v i)
      rw [Jet.linear_apply] at h
      simp only [Function.comp_def] at h
      exact h
    have h := HasDerivAt.sum each
    have hf : (∑ i, fun s : ℝ => (actionJet latticeModel (c + s • v)).grad i * v i) = φ' := by
      funext s
      exact Finset.sum_apply _ _ _
    rw [hf] at h
    exact h.congr_deriv (Finset.sum_congr rfl fun i _ => Finset.sum_mul _ _ _)
  let h1 : ℝ → ℝ := fun t => φ' t - φ' 0 - m * t
  have dh1 : ∀ t ∈ Icc (0:ℝ) 1, HasDerivAt h1 (φ'' t - m) t := by
    intro t ht
    have h := ((d2 t ht).sub_const (φ' 0)).sub ((hasDerivAt_id t).const_mul m)
    exact h.congr_deriv (by ring)
  have mono1 : MonotoneOn h1 (Icc 0 1) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (f' := fun t => φ'' t - m) (convex_Icc 0 1)
    · exact fun t ht => (dh1 t ht).continuousAt.continuousWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      exact (dh1 t (Ioo_subset_Icc_self ht)).hasDerivWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      have h : m ≤ φ'' t := hm t (Ioo_subset_Icc_self ht)
      show 0 ≤ φ'' t - m
      linarith
  have h1pos : ∀ t ∈ Icc (0:ℝ) 1, 0 ≤ h1 t := by
    intro t ht
    have h := mono1 (left_mem_Icc.mpr zero_le_one) ht ht.1
    have e : h1 0 = 0 := by simp [h1]
    linarith
  let h0 : ℝ → ℝ := fun t => φ t - φ 0 - t * φ' 0 - m * t ^ 2 / 2
  have dh0 : ∀ t ∈ Icc (0:ℝ) 1, HasDerivAt h0 (h1 t) t := by
    intro t ht
    have a := ((d1 t ht).sub_const (φ 0)).sub ((hasDerivAt_id t).mul_const (φ' 0))
    have b := ((hasDerivAt_pow 2 t).const_mul m).div_const 2
    have h := a.sub b
    exact h.congr_deriv (by simp only [h1]; push_cast; ring)
  have mono0 : MonotoneOn h0 (Icc 0 1) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (f' := h1) (convex_Icc 0 1)
    · exact fun t ht => (dh0 t ht).continuousAt.continuousWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      exact (dh0 t (Ioo_subset_Icc_self ht)).hasDerivWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      exact h1pos t (Ioo_subset_Icc_self ht)
  have key := mono0 (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one) zero_le_one
  have k' : φ 0 - φ 0 - 0 * φ' 0 - m * 0 ^ 2 / 2 ≤ φ 1 - φ 0 - 1 * φ' 0 - m * 1 ^ 2 / 2 := key
  have e0 : φ 0 = (actionJet latticeModel c).value := by simp only [φ, zero_smul, add_zero]
  have e1 : φ 1 = (actionJet latticeModel (c + v)).value := by simp only [φ, one_smul]
  have e2 : φ' 0 = ∑ i, (actionJet latticeModel c).grad i * v i := by
    simp only [φ', zero_smul, add_zero]
  rw [e0, e1, e2] at k'
  linarith

/-! ## Algebraic part -/

theorem pair_lower {H A k x y : ℝ} (hA : |H| ≤ A) (hk : 0 < k) :
    -(A / 2) * (k * x ^ 2 + y ^ 2 / k) ≤ H * y * x := by
  have h1 : |H * y * x| ≤ A * (|x| * |y|) := by
    rw [abs_mul, abs_mul]
    have := mul_le_mul_of_nonneg_right hA (mul_nonneg (abs_nonneg y) (abs_nonneg x))
    nlinarith [abs_nonneg x, abs_nonneg y]
  have h2 : 2 * (|x| * |y|) ≤ k * x ^ 2 + y ^ 2 / k := by
    have hsq : 0 ≤ (k * |x| - |y|) ^ 2 := sq_nonneg _
    have e : k * x ^ 2 + y ^ 2 / k - 2 * (|x| * |y|) = (k * |x| - |y|) ^ 2 / k := by
      field_simp
      rw [← sq_abs x, ← sq_abs y]
      ring
    have : 0 ≤ (k * |x| - |y|) ^ 2 / k := div_nonneg hsq hk.le
    linarith
  have hA0 : 0 ≤ A := (abs_nonneg _).trans hA
  have := neg_abs_le (H * y * x)
  nlinarith

def absHi (I : IntervalRat) : ℚ := max |I.lo| |I.hi|

theorem abs_le_absHi {I : IntervalRat} {x : ℝ} (hx : x ∈ I) : |x| ≤ (absHi I : ℝ) := by
  have h := (IntervalRat.mem_def x I).mp hx
  rw [absHi, abs_le]
  push_cast
  constructor
  · have : -((I.lo : ℝ)) ≤ |(I.lo:ℝ)| := neg_le_abs _
    have := le_max_left |(I.lo:ℝ)| |(I.hi:ℝ)|
    linarith [h.1]
  · have : (I.hi : ℝ) ≤ |(I.hi:ℝ)| := le_abs_self _
    have := le_max_right |(I.lo:ℝ)| |(I.hi:ℝ)|
    linarith [h.2]

/-- Curvature lower bound on axis `i`: diagonal lower end minus the scaled row sum. -/
def lam (H : Fin 3 → Fin 3 → IntervalRat) (s : Fin 3 → ℚ) (i : Fin 3) : ℚ :=
  (H i i).lo - ∑ j, if j = i then 0 else (absHi (H i j) + absHi (H j i)) / 2 * (s j / s i)

theorem quadratic_form_lower {H : Fin 3 → Fin 3 → IntervalRat} {s : Fin 3 → ℚ}
    (hs : ∀ i, 0 < s i) {h : Fin 3 → Fin 3 → ℝ} (hh : ∀ i j, h i j ∈ H i j) (v : Point) :
    ∑ i, ((lam H s i : ℚ) : ℝ) * v i ^ 2 ≤ ∑ i, ∑ j, h i j * v j * v i := by
  have hs' : ∀ i, (0:ℝ) < s i := fun i => by exact_mod_cast hs i
  have diag (i : Fin 3) : ((H i i).lo : ℝ) * v i ^ 2 ≤ h i i * v i * v i := by
    have := ((IntervalRat.mem_def _ _).mp (hh i i)).1
    nlinarith [sq_nonneg (v i)]
  have off (i j : Fin 3) :
      -(((absHi (H i j) : ℚ) : ℝ) / 2) * (((s j : ℝ) / s i) * v i ^ 2 + ((s i : ℝ) / s j) * v j ^ 2)
        ≤ h i j * v j * v i := by
    have h := pair_lower (x := v i) (y := v j) (abs_le_absHi (hh i j)) (div_pos (hs' j) (hs' i))
    have e : v j ^ 2 / ((s j : ℝ) / s i) = ((s i : ℝ) / s j) * v j ^ 2 := by
      field_simp [(hs' i).ne', (hs' j).ne']
    rwa [e] at h
  have e01 := off 0 1; have e02 := off 0 2; have e10 := off 1 0
  have e12 := off 1 2; have e20 := off 2 0; have e21 := off 2 1
  have d0 := diag 0; have d1 := diag 1; have d2 := diag 2
  simp only [lam, Fin.sum_univ_three, Fin.isValue]
  simp only [Fin.isValue, Fin.reduceEq, ↓reduceIte]
  push_cast
  linarith

def axisLower (l g r : ℚ) : ℚ :=
  if 0 < l ∧ g ≤ l * r then -(g ^ 2) / (2 * l) else -(g * r) + l * r ^ 2 / 2

theorem axisLower_le (l G r : ℚ) {g x : ℝ} (hg : |g| ≤ G) (hx : |x| ≤ r) :
    ((axisLower l G r : ℚ) : ℝ) ≤ g * x + l * x ^ 2 / 2 := by
  have gx : -((G:ℝ) * |x|) ≤ g * x := by
    have := abs_mul g x ▸ neg_abs_le (g * x)
    have h2 : |g| * |x| ≤ G * |x| := mul_le_mul_of_nonneg_right hg (abs_nonneg x)
    linarith
  have hG : (0:ℝ) ≤ G := (abs_nonneg g).trans hg
  have hx2 : x ^ 2 = |x| ^ 2 := (sq_abs x).symm
  unfold axisLower
  split_ifs with hc
  · obtain ⟨hl, _⟩ := hc
    have hl' : (0:ℝ) < l := by exact_mod_cast hl
    push_cast
    have : 0 ≤ ((l:ℝ) * |x| - G) ^ 2 / (2 * l) := div_nonneg (sq_nonneg _) (by linarith)
    have e : -((G:ℝ) ^ 2) / (2 * l) + ((l:ℝ) * |x| - G) ^ 2 / (2 * l) =
        -(G * |x|) + l * |x| ^ 2 / 2 := by
      field_simp
      ring
    rw [hx2]
    linarith
  · push_cast
    rw [hx2]
    have ha : 0 ≤ |x| := abs_nonneg x
    by_cases hl : (l:ℝ) ≤ 0
    · have : (l:ℝ) * r ^ 2 ≤ l * |x| ^ 2 := by
        apply mul_le_mul_of_nonpos_left _ hl
        nlinarith
      nlinarith
    · push Not at hl
      have hl' : (0:ℚ) < l := by exact_mod_cast hl
      have hgr : (l:ℝ) * r < G := by
        have : ¬ (G ≤ l * r) := fun h => hc ⟨hl', h⟩
        push Not at this
        exact_mod_cast this
      have : 0 ≤ ((r:ℝ) - |x|) * (G - l * (|x| + r) / 2) := by
        apply mul_nonneg (by linarith)
        nlinarith
      nlinarith

/-! ## The box theorem -/

def radius (b : Box) : Fin 3 → ℚ := ![(b.dh - b.dl) / 2, (b.mh - b.ml) / 2, (b.wh - b.wl) / 2]

def quadLower (Jc Jb : Jet IntervalRat) (r s : Fin 3 → ℚ) : ℚ :=
  Jc.value.lo + ∑ i, axisLower (lam Jb.hess s i) (absHi (Jc.grad i)) (r i)

def taylorCheck (Jc Jb : Jet IntervalRat) (b : Box) (s : Fin 3 → ℚ) : Bool :=
  decide (∀ i, 0 < s i) && decide ((1:ℚ) / 10000000000 < quadLower Jc Jb (radius b) s)

theorem taylorMargin {b : Box} {Jb Jc : Jet IntervalRat}
    (hb : PacketValid b Jb) (hc : PacketValid (centerBox b) Jc) {s : Fin 3 → ℚ}
    (pass : taylorCheck Jc Jb b s = true) : BoxMargin b := by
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
  have : ((1:ℚ) / 10000000000 : ℝ) < ((quadLower Jc Jb (radius b) s : ℚ) : ℝ) := by
    exact_mod_cast hpass
  push_cast at this
  linarith


end BoxTrial
