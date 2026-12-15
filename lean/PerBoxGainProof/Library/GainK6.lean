import PerBoxGainProof.Library.QuadTaylor

/-!
# K6 pilot: Smale7's per-(sub)box gain claim, verbatim copy (box-trial side)

Copied from `Smale7/lean/Paper2/QuadGain.lean` (2026-12-10): `GainClaim`, `QuadClaim`, `dq`, `leafOK`,
`gainClaim_of_quad`. Only change: `boxNeed` and `sq_le_max_of_mem` are restated here (Smale7's `etaS ^ 2` is `1/400`).
-/

noncomputable section
open Real
namespace BoxTrial.K6
open SphericalLogEnergy SphericalLogEnergy.Sector

theorem sq_le_max_of_mem {x lo hi c : ℝ} (h1 : lo ≤ x) (h2 : x ≤ hi) :
    (x - c) ^ 2 ≤ max ((lo - c) ^ 2) ((hi - c) ^ 2) := by
  rcases le_total x c with h | h
  · exact le_max_of_le_left (by nlinarith)
  · exact le_max_of_le_right (by nlinarith)

def boxNeed (b : Box) : ℝ :=
  min (4 * √3 * max (((b.dl : ℝ) - inradius) ^ 2) (((b.dh : ℝ) - inradius) ^ 2)) (1 / 400)

/-- **Gain claim on a box** `b` for `K`: `min(4√3(d − d_*)², η₁²) ≤ K·(finiteAction − 1.9·10⁻¹³)` on `b`.
Pointwise, so it passes to unions of sub-boxes for free (`gainClaim_join`). -/
def GainClaim (K : ℝ) (b : Box) : Prop :=
  ∀ d m w : ℝ, b.Contains d m w →
    min (4 * √3 * (d - inradius) ^ 2) (1 / 400) ≤ K * (latticeModel.finiteAction d m w - 19 / 10 ^ 14)

/-- Rational centre of the per-box quadratics, `|d_* − dq| ≤ 10⁻¹⁵` (`d_* = 0.53728496591177095977…`). -/
def dq : ℚ := 537284965911771 / 10 ^ 15

theorem inradius_near_dq : |inradius - (dq : ℝ)| ≤ 1 / 10 ^ 15 := by
  have e : inradius = sqrt (2 / sqrt 3) / 2 := rfl
  have hlo : (1.7320508075688772 : ℝ) ≤ sqrt 3 := le_sqrt_of_sq_le (by norm_num)
  have hhi : sqrt 3 ≤ (1.7320508075688773 : ℝ) := sqrt_le_iff.mpr ⟨by norm_num, by norm_num⟩
  have h3 : (0 : ℝ) < sqrt 3 := by positivity
  have a1 : (2 * (537284965911770 / 10 ^ 15 : ℝ)) ^ 2 ≤ 2 / sqrt 3 := by
    rw [le_div_iff₀ h3]; nlinarith
  have a2 : 2 / sqrt 3 ≤ (2 * (537284965911772 / 10 ^ 15 : ℝ)) ^ 2 := by
    rw [div_le_iff₀ h3]; nlinarith
  have b1 : 2 * (537284965911770 / 10 ^ 15 : ℝ) ≤ sqrt (2 / sqrt 3) := le_sqrt_of_sq_le a1
  have b2 : sqrt (2 / sqrt 3) ≤ 2 * (537284965911772 / 10 ^ 15 : ℝ) :=
    sqrt_le_iff.mpr ⟨by norm_num, a2⟩
  rw [e, abs_le]; unfold dq; push_cast
  constructor <;> linarith

/-- `(d − d_*)² ≤ (1 + 10⁻³)(d − dq)² + 1001·(10⁻¹⁵)²`. -/
theorem sq_le_dq (d : ℝ) :
    (d - inradius) ^ 2 ≤ (1 + 1 / 1000) * (d - dq) ^ 2 + 1001 * (1 / 10 ^ 15) ^ 2 := by
  have h := inradius_near_dq
  set δ := (dq : ℝ) - inradius with hδ
  have hδ2 : δ ^ 2 ≤ (1 / 10 ^ 15) ^ 2 := by
    rw [hδ, ← sq_abs, abs_sub_comm]; exact pow_le_pow_left₀ (abs_nonneg _) h 2
  have e : d - inradius = (d - dq) + δ := by rw [hδ]; ring
  rw [e]
  nlinarith [sq_nonneg (d - dq - 1000 * δ)]

/-- Rational upper bound of `max_{d ∈ b}(d − d_*)²` using `|d_* − dq| ≤ 10⁻¹⁵` (sharper than K4's `maxSqQ`,
which only uses `d_* ∈ [0.5372, 0.5373]`; this matters for the thin boxes next to `p*`). -/
def maxSqDQ (b : Box) : ℚ :=
  max (max ((b.dl - (dq - 1 / 10 ^ 15)) ^ 2) ((b.dl - (dq + 1 / 10 ^ 15)) ^ 2))
    (max ((b.dh - (dq - 1 / 10 ^ 15)) ^ 2) ((b.dh - (dq + 1 / 10 ^ 15)) ^ 2))

/-- Rational upper bound of `boxNeed b` (`4√3 ≤ 6.9282033`, `η₁² = 1/400`). -/
def boxNeedDQ (b : Box) : ℚ := min (69282033 / 10000000 * maxSqDQ b) (1 / 400)

theorem boxNeed_le_DQ (b : Box) : boxNeed b ≤ ((boxNeedDQ b : ℚ) : ℝ) := by
  have hi := abs_le.mp inradius_near_dq
  have hi1 : (dq : ℝ) - 1 / 10 ^ 15 ≤ inradius := by linarith [hi.1]
  have hi2 : inradius ≤ (dq : ℝ) + 1 / 10 ^ 15 := by linarith [hi.2]
  have h3 : 4 * √3 ≤ (69282033 / 10000000 : ℝ) := by
    have : √3 ≤ 1.73205081 := Real.sqrt_le_iff.mpr ⟨by norm_num, by norm_num⟩
    linarith
  have hx (x : ℚ) : ((x : ℝ) - inradius) ^ 2 ≤
      max (((x : ℝ) - ((dq : ℝ) - 1 / 10 ^ 15)) ^ 2) (((x : ℝ) - ((dq : ℝ) + 1 / 10 ^ 15)) ^ 2) := by
    have := sq_le_max_of_mem (x := inradius) (c := (x : ℝ)) hi1 hi2
    have e1 : ((x : ℝ) - inradius) ^ 2 = (inradius - x) ^ 2 := by ring
    have e2 : ((x : ℝ) - ((dq : ℝ) - 1 / 10 ^ 15)) ^ 2 = ((dq : ℝ) - 1 / 10 ^ 15 - x) ^ 2 := by ring
    have e3 : ((x : ℝ) - ((dq : ℝ) + 1 / 10 ^ 15)) ^ 2 = ((dq : ℝ) + 1 / 10 ^ 15 - x) ^ 2 := by ring
    rw [e1, e2, e3]; exact this
  have hM : max (((b.dl : ℝ) - inradius) ^ 2) (((b.dh : ℝ) - inradius) ^ 2) ≤ ((maxSqDQ b : ℚ) : ℝ) := by
    unfold maxSqDQ; push_cast
    exact max_le_max (hx b.dl) (hx b.dh)
  have hM0 : 0 ≤ max (((b.dl : ℝ) - inradius) ^ 2) (((b.dh : ℝ) - inradius) ^ 2) :=
    le_max_of_le_left (sq_nonneg _)
  unfold boxNeed boxNeedDQ
  push_cast
  refine min_le_min ?_ (by norm_num)
  calc 4 * √3 * max (((b.dl : ℝ) - inradius) ^ 2) (((b.dh : ℝ) - inradius) ^ 2)
      ≤ 69282033 / 10000000 * max (((b.dl : ℝ) - inradius) ^ 2) (((b.dh : ℝ) - inradius) ^ 2) :=
        mul_le_mul_of_nonneg_right h3 hM0
    _ ≤ 69282033 / 10000000 * ((maxSqDQ b : ℚ) : ℝ) := by gcongr

/-- Floor and quadratic on a box: `fl ≤ finiteAction` and `κ(d − dq)² − τ ≤ finiteAction` on `b`. -/
def QuadClaim (fl κ τ : ℚ) (b : Box) : Prop :=
  ∀ d m w : ℝ, b.Contains d m w →
    ((fl : ℚ) : ℝ) ≤ latticeModel.finiteAction d m w ∧
    ((κ : ℚ) : ℝ) * (d - dq) ^ 2 - ((τ : ℚ) : ℝ) ≤ latticeModel.finiteAction d m w

/-- Rational upper bounds: `c₁ = 4√3(1 + 10⁻³) ≤ 6.9351315`, `A = 4√3·1001·10⁻³⁰ ≤ 7·10⁻²⁷`. -/
def c1Q : ℚ := 69351315 / 10000000
def AqQ : ℚ := 7 / 10 ^ 27

/-- Leaf check: the floor pays (`boxNeed b ≤ K(fl − e)`, as in K4) or the quadratic pays
(`κ > 0`, `c₁ ≤ Kκ`, `c₁(τ + fl) + κ(A + K·e) ≤ Kκ·fl`), `e = 1.9·10⁻¹³`. -/
def leafOK (fl κ τ : ℚ) (K : ℚ) (b : Box) : Bool :=
  decide (boxNeedDQ b ≤ K * (fl - 19 / 10 ^ 14)) ||
  decide (0 < κ ∧ c1Q ≤ K * κ ∧ 0 ≤ τ + fl ∧ c1Q * (τ + fl) + κ * (AqQ + K * (19 / 10 ^ 14)) ≤ K * κ * fl)

/-- **The per-(sub)box certificate lemma**: floor + quadratic + `leafOK` ⇒ gain claim. -/
theorem gainClaim_of_quad {fl κ τ K : ℚ} {b : Box} (hK : 0 ≤ K) (hq : QuadClaim fl κ τ b)
    (hok : leafOK fl κ τ K b = true) : GainClaim K b := by
  intro d m w hx
  obtain ⟨hf, hqd⟩ := hq d m w hx
  set F := latticeModel.finiteAction d m w
  have hK' : (0 : ℝ) ≤ (K : ℝ) := by exact_mod_cast hK
  unfold leafOK at hok
  rcases Bool.or_eq_true_iff.mp hok with h2 | h2
  · have h3 : (((boxNeedDQ b : ℚ)) : ℝ) ≤ (((K * (fl - 19 / 10 ^ 14) : ℚ)) : ℝ) :=
      Rat.cast_le.mpr (of_decide_eq_true h2)
    push_cast at h3
    have hd := sq_le_max_of_mem (c := inradius) hx.1 hx.2.1
    have h4 : 0 ≤ 4 * √3 := by positivity
    have hmin : min (4 * √3 * (d - inradius) ^ 2) (1 / 400) ≤ boxNeed b := by
      unfold boxNeed
      exact min_le_min (mul_le_mul_of_nonneg_left hd h4) (by norm_num)
    have h5 : (K : ℝ) * ((fl : ℝ) - 19 / 10 ^ 14) ≤ (K : ℝ) * (F - 19 / 10 ^ 14) :=
      mul_le_mul_of_nonneg_left (by linarith) hK'
    linarith [boxNeed_le_DQ b]
  · obtain ⟨hk, hc, hτ, hi⟩ := of_decide_eq_true h2
    have hk' : (0 : ℝ) < ((κ : ℚ) : ℝ) := by exact_mod_cast hk
    have hc' : ((c1Q : ℚ) : ℝ) ≤ (K : ℝ) * ((κ : ℚ) : ℝ) := by exact_mod_cast hc
    set k : ℝ := ((κ : ℚ) : ℝ)
    set t : ℝ := ((τ : ℚ) : ℝ)
    set φ : ℝ := ((fl : ℚ) : ℝ)
    set C : ℝ := ((c1Q : ℚ) : ℝ)
    set A : ℝ := ((AqQ : ℚ) : ℝ)
    have hi' : C * (t + φ) + k * (A + (K : ℝ) * (19 / 10 ^ 14)) ≤ (K : ℝ) * k * φ := by
      have := Rat.cast_le (K := ℝ) |>.mpr hi; push_cast at this ⊢; linarith
    have hs3 : √3 ≤ 1.73205081 := Real.sqrt_le_iff.mpr ⟨by norm_num, by norm_num⟩
    have h3 : (0 : ℝ) ≤ √3 := Real.sqrt_nonneg _
    have hC : 4 * √3 * (1 + 1 / 1000) ≤ C := by simp only [C, c1Q]; push_cast; nlinarith
    have hA : 4 * √3 * (1001 * (1 / 10 ^ 15) ^ 2) ≤ A := by simp only [A, AqQ]; push_cast; nlinarith
    have hu := mul_le_mul_of_nonneg_left (sq_le_dq d) (by positivity : (0:ℝ) ≤ 4 * √3)
    have hv : k * (d - dq) ^ 2 ≤ F + t := by linarith
    have hv0 : 0 ≤ (d - (dq : ℝ)) ^ 2 := sq_nonneg _
    -- k·4√3·u ≤ C·(F + t) + k·A
    have e1 : k * (4 * √3 * (d - inradius) ^ 2) ≤ C * (F + t) + k * A := by
      have a1 : k * (4 * √3 * (d - inradius) ^ 2) ≤
          4 * √3 * (1 + 1 / 1000) * (k * (d - dq) ^ 2) + k * (4 * √3 * (1001 * (1 / 10 ^ 15) ^ 2)) := by
        have := mul_le_mul_of_nonneg_left hu hk'.le; nlinarith
      have a2 : 4 * √3 * (1 + 1 / 1000) * (k * (d - dq) ^ 2) ≤ C * (F + t) := by
        have hFt : 0 ≤ F + t := le_trans (mul_nonneg hk'.le hv0) hv
        calc 4 * √3 * (1 + 1 / 1000) * (k * (d - dq) ^ 2) ≤ 4 * √3 * (1 + 1 / 1000) * (F + t) :=
              mul_le_mul_of_nonneg_left hv (by positivity)
          _ ≤ C * (F + t) := mul_le_mul_of_nonneg_right hC hFt
      have a3 : k * (4 * √3 * (1001 * (1 / 10 ^ 15) ^ 2)) ≤ k * A := mul_le_mul_of_nonneg_left hA hk'.le
      linarith
    have hF : ((K : ℝ) * k - C) * φ ≤ ((K : ℝ) * k - C) * F := mul_le_mul_of_nonneg_left hf (by linarith)
    have key : k * (4 * √3 * (d - inradius) ^ 2) ≤ k * ((K : ℝ) * (F - 19 / 10 ^ 14)) := by nlinarith
    have h4 : 4 * √3 * (d - inradius) ^ 2 ≤ (K : ℝ) * (F - 19 / 10 ^ 14) := le_of_mul_le_mul_left key hk'
    exact (min_le_left _ _).trans h4

end BoxTrial.K6
