import PerBoxGainProof.Enclosures.Library.TaylorMargin

/-!
# K6 pilot: per-box quadratic lower bounds `f − κ(d − q)² ≥ quadLowerK` (Taylor route)

Same packets as `TaylorMargin.taylorMargin` (centre jet `Jc`, box jet `Jb`); the quadratic `κ(d − q)²` is
subtracted exactly: centre value `− κ(c_d − q)²`, `d`-gradient `− 2κ(c_d − q)`, `dd`-curvature `− 2κ`.
So a quad check costs exactly one T step (no new packets).
-/

namespace BoxTrial.K6
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Set
open Smale7.Fast.Profile Smale7.Fast.Profile.Frozen
open Smale7.Fast.Profile.Param (Jet Point actionJet ActionRegularAt actionJet_valid actionJet_value)
open BoxTrial

def absHiShift (I : IntervalRat) (a : ℚ) : ℚ := max |I.lo - a| |I.hi - a|

theorem abs_sub_le_absHiShift {I : IntervalRat} {x : ℝ} (hx : x ∈ I) (a : ℚ) :
    |x - a| ≤ (absHiShift I a : ℝ) := by
  have h := (IntervalRat.mem_def x I).mp hx
  unfold absHiShift; push_cast
  rcases le_total 0 (x - a) with h0 | h0
  · rw [abs_of_nonneg h0]
    exact le_trans (by linarith [h.2, le_abs_self ((I.hi : ℝ) - a)]) (le_max_right _ _)
  · rw [abs_of_nonpos h0]
    exact le_trans (by linarith [h.1, neg_abs_le ((I.lo : ℝ) - a)]) (le_max_left _ _)

def centerD (b : Box) : ℚ := (b.dl + b.dh) / 2

/-- Lower bound of `finiteAction − κ(d − q)²` on `b`. -/
def quadLowerK (Jc Jb : Jet IntervalRat) (b : Box) (s : Fin 3 → ℚ) (κ q : ℚ) : ℚ :=
  Jc.value.lo - κ * (centerD b - q) ^ 2
    + axisLower (lam Jb.hess s 0 - 2 * κ) (absHiShift (Jc.grad 0) (2 * κ * (centerD b - q))) (radius b 0)
    + axisLower (lam Jb.hess s 1) (absHi (Jc.grad 1)) (radius b 1)
    + axisLower (lam Jb.hess s 2) (absHi (Jc.grad 2)) (radius b 2)

theorem taylorQuad {b : Box} {Jb Jc : Jet IntervalRat}
    (hb : PacketValid b Jb) (hc : PacketValid (centerBox b) Jc) {s : Fin 3 → ℚ} (hs : ∀ i, 0 < s i)
    (κ q : ℚ) {d m w : ℝ} (hx : b.Contains d m w) :
    ((quadLowerK Jc Jb b s κ q : ℚ) : ℝ) ≤ latticeModel.finiteAction d m w - (κ : ℝ) * (d - q) ^ 2 := by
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
  set a : ℝ := ((centerD b : ℚ) : ℝ) - q with ha
  have hc0 : c 0 = ((centerD b : ℚ) : ℝ) := by simp [c, centerD]
  have hd : d = c 0 + v 0 := by
    simp only [v, p, Pi.sub_apply, Matrix.cons_val_zero]; ring
  set g0 := (actionJet latticeModel c).grad 0
  have hG0 : |g0 - 2 * κ * a| ≤ ((absHiShift (Jc.grad 0) (2 * κ * (centerD b - q)) : ℚ) : ℝ) := by
    have := abs_sub_le_absHiShift (Cc.2.1 0) (2 * κ * (centerD b - q))
    rw [ha]; push_cast at this ⊢; exact this
  have ax0 := axisLower_le (lam Jb.hess s 0 - 2 * κ) _ (radius b 0) hG0 (hr 0)
  have ax1 := axisLower_le (lam Jb.hess s 1) _ (radius b 1) (abs_le_absHi (Cc.2.1 1)) (hr 1)
  have ax2 := axisLower_le (lam Jb.hess s 2) _ (radius b 2) (abs_le_absHi (Cc.2.1 2)) (hr 2)
  simp only [Fin.sum_univ_three, lamR] at hseg
  rw [hpv] at hseg
  have hsq : (d - q) ^ 2 = a ^ 2 + 2 * a * v 0 + v 0 ^ 2 := by rw [hd, hc0, ha]; ring
  unfold quadLowerK
  push_cast at ax0 ⊢
  rw [hsq]
  rw [← ha]
  nlinarith [ax0, ax1, ax2, hseg, hval]


end BoxTrial.K6
