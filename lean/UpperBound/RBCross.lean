import Mathlib
import UpperBound.RBUpperSplit

/-!
# Route B, node U4: cross-terrace pair bound (abstract inequalities)

Blueprint: `tasks/active/RB-U-blueprint.md`, node U4; paper proof: `tasks/active/RB-U4-notes.md`.

The multiplicative part of the ring split (`RBUpper.multEnergy`, node U1) is
`E_mult = -½ ∑_{a<b} g_ab log(1 - 2ρ_ab cos χ_ab + ρ_ab²)`, `g_ab = gcd(m_a, m_b)`,
`ρ_ab = (ζ_a/ζ_b)^{lcm(m_a, m_b)} ∈ [0, 1)`.  Node U4 bounds the pairs `a < b` lying in different
terraces.  This file contains the abstract inequalities, stated for arbitrary sequences
(`m`, `ρ`, `χ`, a terrace index `τ`, a hemisphere predicate); it is not tied to the explicit
construction U0.

Per pair (independent of the phase `χ`):
* `sq_one_sub_le_quad` : `(1 - ρ)² ≤ 1 - 2ρ cos χ + ρ²` for `0 ≤ ρ`.
* `pair_term_le` : `-½ g log(1 - 2ρ cos χ + ρ²) ≤ g · (-log(1 - ρ))` for `0 ≤ g`, `0 ≤ ρ < 1`.
* `neg_log_one_sub_le`, `neg_log_one_sub_le_of_le`, `neg_log_one_sub_le_two_mul` :
  `-log(1 - ρ) ≤ ρ/(1 - ρ) ≤ ρ/(1 - r)` (`ρ ≤ r < 1`), and `≤ 2ρ` for `ρ ≤ ½`.
* `pair_term_le_two_mul` : `-½ g log(…) ≤ 2gρ` for `0 ≤ ρ ≤ ½`;
  `pair_term_le_div` : `-½ g log(…) ≤ gρ/(1 - r)` for `0 ≤ ρ ≤ r < 1`.

Charging to seams (same hemisphere):
* `toEnd τ a = #{b ≥ a : τ b = τ a}` (rings from `a` to the end of its terrace).
* `terrace_charge` : if `τ` is monotone and `F a b ≤ M(τ a) r^{b-a}` for the selected pairs with
  `τ a ≠ τ b`, then `∑ F ≤ r/(1 - r)² · ∑_{t ∈ τ(univ)} M t`.
* `cross_same_le` : the same for the actual pair terms, given `ρ_ab ≤ r^{b-a}`:
  `∑ -½ g log(…) ≤ r/(1 - r)³ · ∑_{t ∈ τ(univ)} M t`, where `m_a = M(τ a)`.

Opposite hemispheres:
* `cross_opposite_le` : if `ρ_ab ≤ x_a y_b` and `ρ_ab ≤ r < 1` for `a` north, `b` south, then
  `∑ -½ g log(…) ≤ (∑_north √m_a x_a)(∑_south √m_b y_b)/(1 - r)`.
* `sum_le_of_rank` : `∑_{a∈s} w_a ≤ W/(1 - q)` if `w_a ≤ W q^{rk a}` with `rk` injective on `s`.

Decay of `ρ` along a hemisphere:
* `step_decay` : one step `j → j+1` of `μ · ½(log(u'/u) + log(v/v'))` is `≥ κ(1 - δ)(u' + v')/2`
  under the strain hypotheses (`κ u'v' ≤ μ'², μ²`), see the notes §3.
* `sum_steps_ge` : telescoping `c (b - a) ≤ Λ (ξ_b - ξ_a)` from per-step bounds.
* `exp_neg_le_pow` : `exp(-Λ(ξ_b - ξ_a)) ≤ (e^{-c})^{b-a}`.
* `log_zeta`, `ringRho_eq_exp` : `log ζ(z) = ½(log(1 - z) - log(1 + z))` and
  `ρ_ab = exp(-lcm · (log ζ_b - log ζ_a))`.

Per-ring decay toward the poles (opposite-hemisphere factor `∑ √m_a e^{-m_a|ξ_a|}`):
* `le_neg_log_zeta` : `z ≤ -log ζ(z)` (`= artanh z`) for `0 ≤ z < 1`;
  `half_log_three_le_neg_log_zeta` : `½ log 3 ≤ -log ζ(z)` for `½ ≤ z < 1`.
* `polar_sum_le` : `∑_{a∈s} √m_a e^{-λ m_a} ≤ (120/λ⁵)(1/β² + 2/α²)` if `m_a ≥ 1`,
  `m_a² ≥ α rk(a) + β` with `rk` injective (crude constant; the notes use an integral bound).

Not formalized here (paper only, notes §3–§4): the derivation of the hypotheses of these lemmas
from the strain bound `|σ_k| ≤ 1/4` and the zonal heights, the uniform bound `ρ_ab ≤ e^{-c₁}`
for opposite pairs, and the bookkeeping that splits `RBUpper.multEnergy` into in-terrace,
same-hemisphere and opposite-hemisphere pairs (node U7).
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RBCross

open Finset

/-! ### Per-pair bounds -/

/-- `(1 - ρ)² ≤ 1 - 2ρ cos χ + ρ²` for `ρ ≥ 0`. -/
theorem sq_one_sub_le_quad {ρ : ℝ} (hρ : 0 ≤ ρ) (χ : ℝ) :
    (1 - ρ) ^ 2 ≤ 1 - 2 * ρ * Real.cos χ + ρ ^ 2 := by
  nlinarith [mul_le_mul_of_nonneg_left (Real.cos_le_one χ) hρ]


/-- `-log(1 - ρ) ≤ ρ/(1 - ρ)` for `ρ < 1`. -/
theorem neg_log_one_sub_le {ρ : ℝ} (hρ1 : ρ < 1) : -Real.log (1 - ρ) ≤ ρ / (1 - ρ) := by
  have h1 : 0 < 1 - ρ := by linarith
  have h := Real.one_sub_inv_le_log_of_pos h1
  have he : 1 - (1 - ρ)⁻¹ = -(ρ / (1 - ρ)) := by
    field_simp
    ring
  linarith

/-- `-log(1 - ρ) ≤ ρ/(1 - r)` for `0 ≤ ρ ≤ r < 1`. -/
theorem neg_log_one_sub_le_of_le {ρ r : ℝ} (hρ0 : 0 ≤ ρ) (hρr : ρ ≤ r) (hr1 : r < 1) :
    -Real.log (1 - ρ) ≤ ρ / (1 - r) :=
  (neg_log_one_sub_le (lt_of_le_of_lt hρr hr1)).trans
    (div_le_div_of_nonneg_left hρ0 (by linarith) (by linarith))


/-- **Phase-free pair bound**: `-½ g log(1 - 2ρ cos χ + ρ²) ≤ g · (-log(1 - ρ))`. -/
theorem pair_term_le {g ρ : ℝ} (hg : 0 ≤ g) (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1) (χ : ℝ) :
    -(1 / 2) * (g * Real.log (1 - 2 * ρ * Real.cos χ + ρ ^ 2)) ≤ g * -Real.log (1 - ρ) := by
  have h1 : 0 < 1 - ρ := by linarith
  have hlog : 2 * Real.log (1 - ρ) ≤ Real.log (1 - 2 * ρ * Real.cos χ + ρ ^ 2) := by
    have hp := Real.log_pow (1 - ρ) 2
    push_cast at hp
    rw [← hp]
    exact Real.log_le_log (by positivity) (sq_one_sub_le_quad hρ0 χ)
  nlinarith [mul_le_mul_of_nonneg_left hlog hg]

/-- `-½ g log(1 - 2ρ cos χ + ρ²) ≤ gρ/(1 - r)` for `0 ≤ ρ ≤ r < 1`. -/
theorem pair_term_le_div {g ρ r : ℝ} (hg : 0 ≤ g) (hρ0 : 0 ≤ ρ) (hρr : ρ ≤ r) (hr1 : r < 1)
    (χ : ℝ) :
    -(1 / 2) * (g * Real.log (1 - 2 * ρ * Real.cos χ + ρ ^ 2)) ≤ g * ρ / (1 - r) := by
  have h := pair_term_le hg hρ0 (lt_of_le_of_lt hρr hr1) χ
  have h2 := mul_le_mul_of_nonneg_left (neg_log_one_sub_le_of_le hρ0 hρr hr1) hg
  rw [mul_div_assoc]
  linarith


/-- `gcd(m_a, m_b) ≤ √m_a √m_b` for positive `m_a`, `m_b`. -/
theorem gcd_le_sqrt_mul {ma mb : ℕ} (ha : 0 < ma) (hb : 0 < mb) :
    (Nat.gcd ma mb : ℝ) ≤ Real.sqrt ma * Real.sqrt mb := by
  have h1 : (Nat.gcd ma mb : ℝ) ≤ ma := by exact_mod_cast Nat.gcd_le_left mb ha
  have h2 : (Nat.gcd ma mb : ℝ) ≤ mb := by exact_mod_cast Nat.gcd_le_right (n := mb) ma hb
  have h0 : (0 : ℝ) ≤ Nat.gcd ma mb := by positivity
  rw [← Real.sqrt_mul (by positivity)]
  apply Real.le_sqrt_of_sq_le
  nlinarith

/-- `gcd(m_a, m_b) ≤ m_a` as reals. -/
theorem gcd_le_left_real {ma mb : ℕ} (ha : 0 < ma) : (Nat.gcd ma mb : ℝ) ≤ ma := by
  exact_mod_cast Nat.gcd_le_left mb ha

/-! ### Geometric sums over finite sets with injective exponents -/

/-- `∑_{a∈s} q^{rk a} ≤ q^e/(1 - q)` if `rk` is injective on `s` with values `≥ e`. -/
theorem sum_pow_rank_le {ι : Type*} (s : Finset ι) (rk : ι → ℕ) (hinj : Set.InjOn rk s) (e : ℕ)
    (he : ∀ a ∈ s, e ≤ rk a) {q : ℝ} (hq0 : 0 ≤ q) (hq1 : q < 1) :
    ∑ a ∈ s, q ^ rk a ≤ q ^ e / (1 - q) := by
  classical
  rw [show (∑ a ∈ s, q ^ rk a) = ∑ d ∈ s.image rk, q ^ d from (sum_image hinj).symm]
  set n := (s.image rk).sup id + 1
  have hsub : s.image rk ⊆ Ico e n := by
    intro d hd
    rw [mem_Ico]
    obtain ⟨a, ha, rfl⟩ := mem_image.mp hd
    refine ⟨he a ha, ?_⟩
    have : id (rk a) ≤ (s.image rk).sup id := le_sup hd
    simp only [id] at this
    omega
  calc ∑ d ∈ s.image rk, q ^ d ≤ ∑ d ∈ Ico e n, q ^ d :=
        sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => pow_nonneg hq0 _)
    _ ≤ q ^ e / (1 - q) := geom_sum_Ico_le_of_lt_one hq0 hq1

/-- `∑_{a∈s} w_a ≤ W/(1 - q)` if `w_a ≤ W q^{rk a}` with `rk` injective on `s` (e.g. the rank of a
ring counted from the equator). -/
theorem sum_le_of_rank {ι : Type*} (s : Finset ι) (w : ι → ℝ) (rk : ι → ℕ)
    (hinj : Set.InjOn rk s) {W q : ℝ} (hW : 0 ≤ W) (hq0 : 0 ≤ q) (hq1 : q < 1)
    (hw : ∀ a ∈ s, w a ≤ W * q ^ rk a) :
    ∑ a ∈ s, w a ≤ W / (1 - q) := by
  calc ∑ a ∈ s, w a ≤ ∑ a ∈ s, W * q ^ rk a := sum_le_sum hw
    _ = W * ∑ a ∈ s, q ^ rk a := (mul_sum _ _ _).symm
    _ ≤ W * (q ^ 0 / (1 - q)) :=
        mul_le_mul_of_nonneg_left (sum_pow_rank_le s rk hinj 0 (fun _ _ => Nat.zero_le _) hq0 hq1) hW
    _ = W / (1 - q) := by rw [pow_zero]; ring

/-! ### Charging same-hemisphere cross-terrace pairs to seams -/

section Charge

variable {K : ℕ}

/-- `toEnd τ a = #{b ≥ a : τ b = τ a}`: the number of rings from `a` to the end of its terrace
(`a` included), for a terrace index `τ`. -/
def toEnd (τ : Fin K → ℕ) (a : Fin K) : ℕ :=
  (univ.filter (fun b : Fin K => a ≤ b ∧ τ b = τ a)).card

theorem one_le_toEnd (τ : Fin K → ℕ) (a : Fin K) : 1 ≤ toEnd τ a :=
  Finset.card_pos.mpr ⟨a, by simp⟩


/-- A ring `b > a` in a later terrace is at least `toEnd τ a` rings after `a`. -/
theorem toEnd_le_sub (τ : Fin K → ℕ) (hτ : Monotone τ) {a b : Fin K} (hab : a < b)
    (hne : τ a ≠ τ b) : toEnd τ a ≤ (b : ℕ) - a := by
  have hsub : univ.filter (fun c : Fin K => a ≤ c ∧ τ c = τ a) ⊆ Ico a b := by
    intro c hc
    simp only [mem_filter, mem_univ, true_and] at hc
    rw [mem_Ico]
    refine ⟨hc.1, ?_⟩
    by_contra h
    push Not at h
    have h1 : τ b ≤ τ c := hτ h
    have h2 : τ a ≤ τ b := hτ hab.le
    rw [hc.2] at h1
    exact hne (le_antisymm h2 h1)
  calc toEnd τ a ≤ (Ico a b).card := card_le_card hsub
    _ = (b : ℕ) - a := Fin.card_Ico a b

/-- `toEnd` strictly decreases along a terrace. -/
theorem toEnd_lt (τ : Fin K → ℕ) {a a' : Fin K} (h : a < a') (heq : τ a' = τ a) :
    toEnd τ a' < toEnd τ a := by
  apply card_lt_card
  rw [Finset.ssubset_iff_of_subset]
  · refine ⟨a, by simp, ?_⟩
    simp only [mem_filter, mem_univ, true_and, not_and]
    intro h'
    exact absurd h' (not_le.mpr h)
  · intro c hc
    simp only [mem_filter, mem_univ, true_and] at hc ⊢
    exact ⟨h.le.trans hc.1, hc.2.trans heq⟩

/-- Within one terrace, `∑_a r^{toEnd τ a} ≤ r/(1 - r)`. -/
theorem fiber_geom (τ : Fin K → ℕ) (t : ℕ) {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1) :
    ∑ a ∈ univ.filter (fun a : Fin K => τ a = t), r ^ toEnd τ a ≤ r / (1 - r) := by
  have hinj : Set.InjOn (toEnd τ) (univ.filter (fun a : Fin K => τ a = t) : Finset (Fin K)) := by
    intro a ha a' ha' h
    simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at ha ha'
    rcases lt_trichotomy a a' with hlt | heq | hgt
    · exact absurd h (toEnd_lt τ hlt (ha'.trans ha.symm)).ne'
    · exact heq
    · exact absurd h (toEnd_lt τ hgt (ha.trans ha'.symm)).ne
  have h := sum_pow_rank_le _ (toEnd τ) hinj 1 (fun a _ => one_le_toEnd τ a) hr0 hr1
  simpa using h

/-- `∑_{b ∈ s} r^{b - a} ≤ r^e/(1 - r)` when every `b ∈ s` satisfies `a < b` and `e ≤ b - a`. -/
theorem sum_pow_sub_le (a : Fin K) (s : Finset (Fin K)) (e : ℕ)
    (hs : ∀ b ∈ s, a < b ∧ e ≤ (b : ℕ) - a) {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1) :
    ∑ b ∈ s, r ^ ((b : ℕ) - a) ≤ r ^ e / (1 - r) := by
  have hinj : Set.InjOn (fun b : Fin K => (b : ℕ) - a) s := by
    intro b hb b' hb' h
    have h1 := hs b hb
    have h2 := hs b' hb'
    simp only at h
    have : (b : ℕ) = b' := by
      have := Fin.lt_def.mp h1.1
      have := Fin.lt_def.mp h2.1
      omega
    exact Fin.ext this
  exact sum_pow_rank_le s (fun b : Fin K => (b : ℕ) - a) hinj e (fun b hb => (hs b hb).2) hr0 hr1

/-- **Charging to seams.** Let `τ` be a monotone terrace index and `P` any selection of pairs.
If `F a b ≤ M(τ a) r^{b-a}` for all selected pairs `a < b` in different terraces, then
`∑ F ≤ r/(1 - r)² · ∑_{t ∈ τ(univ)} M t`.  (Each ring `a` is charged `M(τ a) r^{toEnd τ a}/(1 - r)`,
and a terrace sums to at most `M_t r/(1 - r)²`.) -/
theorem terrace_charge (τ : Fin K → ℕ) (hτ : Monotone τ) (P : Fin K → Fin K → Prop)
    [DecidableRel P] (M : ℕ → ℝ) (hM : ∀ a, 0 ≤ M (τ a)) (F : Fin K → Fin K → ℝ) {r : ℝ}
    (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hF : ∀ a b, a < b → τ a ≠ τ b → P a b → F a b ≤ M (τ a) * r ^ ((b : ℕ) - a)) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2 ∧ P q.1 q.2),
        F q.1 q.2 ≤ r / (1 - r) ^ 2 * ∑ t ∈ univ.image τ, M t := by
  have h1r : 0 < 1 - r := by linarith
  have hsplit : ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2 ∧ P q.1 q.2),
      F q.1 q.2 = ∑ a, ∑ b ∈ univ.filter (fun b => a < b ∧ τ a ≠ τ b ∧ P a b), F a b := by
    rw [sum_filter, Fintype.sum_prod_type]
    simp_rw [sum_filter]
  rw [hsplit]
  calc ∑ a, ∑ b ∈ univ.filter (fun b => a < b ∧ τ a ≠ τ b ∧ P a b), F a b
      ≤ ∑ a, M (τ a) * (r ^ toEnd τ a / (1 - r)) := by
        apply sum_le_sum
        intro a _
        calc ∑ b ∈ univ.filter (fun b => a < b ∧ τ a ≠ τ b ∧ P a b), F a b
            ≤ ∑ b ∈ univ.filter (fun b => a < b ∧ τ a ≠ τ b ∧ P a b),
                M (τ a) * r ^ ((b : ℕ) - a) := by
              apply sum_le_sum
              intro b hb
              simp only [mem_filter, mem_univ, true_and] at hb
              exact hF a b hb.1 hb.2.1 hb.2.2
          _ = M (τ a) * ∑ b ∈ univ.filter (fun b => a < b ∧ τ a ≠ τ b ∧ P a b),
                r ^ ((b : ℕ) - a) := (mul_sum _ _ _).symm
          _ ≤ M (τ a) * (r ^ toEnd τ a / (1 - r)) := by
              apply mul_le_mul_of_nonneg_left _ (hM a)
              apply sum_pow_sub_le a _ _ _ hr0 hr1
              intro b hb
              simp only [mem_filter, mem_univ, true_and] at hb
              exact ⟨hb.1, toEnd_le_sub τ hτ hb.1 hb.2.1⟩
    _ = ∑ t ∈ univ.image τ, ∑ a ∈ univ.filter (fun a => τ a = t),
          M (τ a) * (r ^ toEnd τ a / (1 - r)) :=
        (sum_fiberwise_of_maps_to (fun a _ => mem_image_of_mem τ (mem_univ a)) _).symm
    _ = ∑ t ∈ univ.image τ, M t / (1 - r) *
          ∑ a ∈ univ.filter (fun a => τ a = t), r ^ toEnd τ a := by
        apply sum_congr rfl
        intro t _
        rw [mul_sum]
        apply sum_congr rfl
        intro a ha
        simp only [mem_filter, mem_univ, true_and] at ha
        rw [ha]
        ring
    _ ≤ ∑ t ∈ univ.image τ, M t / (1 - r) * (r / (1 - r)) := by
        apply sum_le_sum
        intro t ht
        obtain ⟨a, _, rfl⟩ := mem_image.mp ht
        exact mul_le_mul_of_nonneg_left (fiber_geom τ _ hr0 hr1) (div_nonneg (hM a) h1r.le)
    _ = r / (1 - r) ^ 2 * ∑ t ∈ univ.image τ, M t := by
        rw [mul_sum]
        apply sum_congr rfl
        intro t _
        field_simp

/-- **Same-hemisphere cross-terrace pairs.** Rings `a : Fin K` with populations `m a > 0`,
constant on terraces (`m a = M(τ a)`, `τ` monotone).  If `0 ≤ ρ_ab ≤ r^{b-a}` for the selected
pairs (`P`, e.g. "same hemisphere") in different terraces, then
`∑ -½ gcd(m_a, m_b) log(1 - 2ρ_ab cos χ_ab + ρ_ab²) ≤ r/(1 - r)³ · ∑_{t ∈ τ(univ)} M t`. -/
theorem cross_same_le (m : Fin K → ℕ) (hm : ∀ a, 0 < m a) (τ : Fin K → ℕ) (hτ : Monotone τ)
    (P : Fin K → Fin K → Prop) [DecidableRel P] (M : ℕ → ℝ) (hmM : ∀ a, (m a : ℝ) = M (τ a))
    (ρ χ : Fin K → Fin K → ℝ) {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hρ0 : ∀ a b, a < b → τ a ≠ τ b → P a b → 0 ≤ ρ a b)
    (hρ : ∀ a b, a < b → τ a ≠ τ b → P a b → ρ a b ≤ r ^ ((b : ℕ) - a)) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2 ∧ P q.1 q.2),
        -(1 / 2) * ((Nat.gcd (m q.1) (m q.2) : ℝ) *
          Real.log (1 - 2 * ρ q.1 q.2 * Real.cos (χ q.1 q.2) + ρ q.1 q.2 ^ 2)) ≤
      r / (1 - r) ^ 3 * ∑ t ∈ univ.image τ, M t := by
  have h1r : 0 < 1 - r := by linarith
  have hM : ∀ a, 0 ≤ M (τ a) / (1 - r) := fun a => div_nonneg (by rw [← hmM]; positivity) h1r.le
  have key := terrace_charge τ hτ P (fun t => M t / (1 - r)) hM
    (fun a b => -(1 / 2) * ((Nat.gcd (m a) (m b) : ℝ) *
      Real.log (1 - 2 * ρ a b * Real.cos (χ a b) + ρ a b ^ 2))) hr0 hr1 ?_
  · calc _ ≤ r / (1 - r) ^ 2 * ∑ t ∈ univ.image τ, M t / (1 - r) := key
      _ = r / (1 - r) ^ 3 * ∑ t ∈ univ.image τ, M t := by
        rw [← sum_div]
        field_simp
  · intro a b hab hne hP
    have hd : 1 ≤ (b : ℕ) - a := by
      have := Fin.lt_def.mp hab
      omega
    have hrd : r ^ ((b : ℕ) - a) ≤ r := by
      calc r ^ ((b : ℕ) - a) ≤ r ^ 1 := pow_le_pow_of_le_one hr0 hr1.le hd
        _ = r := pow_one r
    have hρab := hρ a b hab hne hP
    have hρ0' := hρ0 a b hab hne hP
    have hg0 : (0 : ℝ) ≤ Nat.gcd (m a) (m b) := by positivity
    have h1 := pair_term_le_div hg0 hρ0' (hρab.trans hrd) hr1 (χ a b)
    have h2 : (Nat.gcd (m a) (m b) : ℝ) * ρ a b ≤ M (τ a) * r ^ ((b : ℕ) - a) := by
      rw [← hmM]
      exact mul_le_mul (gcd_le_left_real (hm a)) hρab hρ0' (by positivity)
    calc _ ≤ (Nat.gcd (m a) (m b) : ℝ) * ρ a b / (1 - r) := h1
      _ ≤ M (τ a) * r ^ ((b : ℕ) - a) / (1 - r) := div_le_div_of_nonneg_right h2 h1r.le
      _ = M (τ a) / (1 - r) * r ^ ((b : ℕ) - a) := by ring

/-- **Opposite hemispheres.** Let `H` mark the northern rings and let `Q` select pairs `(a, b)`
with `a` north and `b` south.  If `0 ≤ ρ_ab ≤ r < 1` and `ρ_ab ≤ x_a y_b` for all `a` north,
`b` south, then
`∑_Q -½ gcd(m_a, m_b) log(1 - 2ρ cos χ + ρ²) ≤ (∑_north √m_a x_a)(∑_south √m_b y_b)/(1 - r)`. -/
theorem cross_opposite_le (m : Fin K → ℕ) (hm : ∀ a, 0 < m a) (H : Fin K → Prop)
    [DecidablePred H] (Q : Fin K → Fin K → Prop) [DecidableRel Q]
    (hQ : ∀ a b, Q a b → H a ∧ ¬ H b) (ρ χ : Fin K → Fin K → ℝ) (x y : Fin K → ℝ) {r : ℝ}
    (hr1 : r < 1)
    (hρ0 : ∀ a b, H a → ¬ H b → 0 ≤ ρ a b) (hρr : ∀ a b, H a → ¬ H b → ρ a b ≤ r)
    (hρxy : ∀ a b, H a → ¬ H b → ρ a b ≤ x a * y b) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => Q q.1 q.2),
        -(1 / 2) * ((Nat.gcd (m q.1) (m q.2) : ℝ) *
          Real.log (1 - 2 * ρ q.1 q.2 * Real.cos (χ q.1 q.2) + ρ q.1 q.2 ^ 2)) ≤
      (∑ a ∈ univ.filter H, Real.sqrt (m a) * x a) *
        (∑ b ∈ univ.filter (fun b => ¬ H b), Real.sqrt (m b) * y b) / (1 - r) := by
  have h1r : 0 < 1 - r := by linarith
  set W : Fin K × Fin K → ℝ := fun q =>
    Real.sqrt (m q.1) * x q.1 * (Real.sqrt (m q.2) * y q.2) / (1 - r) with hW
  have hterm : ∀ a b, H a → ¬ H b →
      -(1 / 2) * ((Nat.gcd (m a) (m b) : ℝ) *
        Real.log (1 - 2 * ρ a b * Real.cos (χ a b) + ρ a b ^ 2)) ≤ W (a, b) := by
    intro a b ha hb
    have hg0 : (0 : ℝ) ≤ Nat.gcd (m a) (m b) := by positivity
    have h1 := pair_term_le_div hg0 (hρ0 a b ha hb) (hρr a b ha hb) hr1 (χ a b)
    have hxy0 : 0 ≤ x a * y b := (hρ0 a b ha hb).trans (hρxy a b ha hb)
    have hs : 0 ≤ Real.sqrt (m a) * Real.sqrt (m b) := by positivity
    have h2 : (Nat.gcd (m a) (m b) : ℝ) * ρ a b ≤
        Real.sqrt (m a) * Real.sqrt (m b) * (x a * y b) :=
      mul_le_mul (gcd_le_sqrt_mul (hm a) (hm b)) (hρxy a b ha hb) (hρ0 a b ha hb) hs
    calc _ ≤ (Nat.gcd (m a) (m b) : ℝ) * ρ a b / (1 - r) := h1
      _ ≤ Real.sqrt (m a) * Real.sqrt (m b) * (x a * y b) / (1 - r) :=
          div_le_div_of_nonneg_right h2 h1r.le
      _ = W (a, b) := by rw [hW]; ring
  have hW0 : ∀ a b, H a → ¬ H b → 0 ≤ W (a, b) := by
    intro a b ha hb
    have hxy0 : 0 ≤ x a * y b := (hρ0 a b ha hb).trans (hρxy a b ha hb)
    have : W (a, b) = Real.sqrt (m a) * Real.sqrt (m b) * (x a * y b) / (1 - r) := by
      rw [hW]; ring
    rw [this]
    positivity
  have hsub : univ.filter (fun q : Fin K × Fin K => Q q.1 q.2) ⊆
      (univ.filter H) ×ˢ (univ.filter (fun b => ¬ H b)) := by
    intro q hq
    simp only [mem_filter, mem_univ, true_and] at hq
    simp only [mem_product, mem_filter, mem_univ, true_and]
    exact hQ q.1 q.2 hq
  calc _ ≤ ∑ q ∈ univ.filter (fun q : Fin K × Fin K => Q q.1 q.2), W q := by
        apply sum_le_sum
        intro q hq
        simp only [mem_filter, mem_univ, true_and] at hq
        exact hterm q.1 q.2 (hQ q.1 q.2 hq).1 (hQ q.1 q.2 hq).2
    _ ≤ ∑ q ∈ (univ.filter H) ×ˢ (univ.filter (fun b => ¬ H b)), W q := by
        apply sum_le_sum_of_subset_of_nonneg hsub
        intro q hq _
        simp only [mem_product, mem_filter, mem_univ, true_and] at hq
        exact hW0 q.1 q.2 hq.1 hq.2
    _ = _ := by
        rw [sum_product, sum_mul_sum, sum_div]
        apply sum_congr rfl
        intro a _
        rw [sum_div]

end Charge

/-! ### Decay of `ρ` along a hemisphere -/

/-- **One step of the decay.** Rings `j` (heights data `u`, `v`) and `j + 1` (`u'`, `v'`), with
`u' = u + Δ`, `v = v' + Δ`, `0 ≤ Δ ≤ δ v`, `δ ≤ 1`.  If `μ' ≤ Δ` and both `μ'²` and `μ²` are
`≥ κ u'v'`, then `μ · ½(log(u'/u) + log(v/v')) ≥ κ(1 - δ)(u' + v')/2`.

Northern use (notes §3): `μ = m_b` (the equator-side end of the pair), `μ' = m_{j+1}`,
`κ = (9/16)s₀N/n²`, `u' + v' = 2n`; the right side is `(9/16)s₀(N/n)(1 - δ)`.  The southern case
is the same statement with `(u, u', v, v') ↦ (v', v, u', u)`. -/
theorem step_decay {u u' v v' Δ μ μ' κ δ : ℝ} (hu : 0 < u) (hv' : 0 < v') (hu' : u' = u + Δ)
    (hv : v = v' + Δ) (hΔ0 : 0 ≤ Δ) (hΔδ : Δ ≤ δ * v) (hδ1 : δ ≤ 1) (hμ'Δ : μ' ≤ Δ)
    (hμ' : 0 ≤ μ') (hμ : 0 ≤ μ) (hκ : 0 ≤ κ) (h1 : κ * (u' * v') ≤ μ' ^ 2)
    (h2 : κ * (u' * v') ≤ μ ^ 2) :
    κ * (1 - δ) * ((u' + v') / 2) ≤ μ * ((Real.log (u' / u) + Real.log (v / v')) / 2) := by
  have hu'0 : 0 < u' := by rw [hu']; linarith
  have hv0 : 0 < v := by rw [hv]; linarith
  have hδ0 : 0 ≤ δ := by
    by_contra h
    push Not at h
    nlinarith
  -- log(u'/u) ≥ Δ/u', log(v/v') ≥ Δ/v
  have hL1 : Δ / u' ≤ Real.log (u' / u) := by
    have := Real.one_sub_inv_le_log_of_pos (div_pos hu'0 hu)
    have he : 1 - (u' / u)⁻¹ = Δ / u' := by
      rw [inv_div]; field_simp; rw [hu']; ring
    linarith
  have hL2 : Δ / v ≤ Real.log (v / v') := by
    have := Real.one_sub_inv_le_log_of_pos (div_pos hv0 hv')
    have he : 1 - (v / v')⁻¹ = Δ / v := by
      rw [inv_div]; field_simp; rw [hv]; ring
    linarith
  -- μ μ' ≥ κ u' v'
  have hX : 0 ≤ κ * (u' * v') := by positivity
  have hmm : κ * (u' * v') ≤ μ * μ' := by
    have hsq : (κ * (u' * v')) ^ 2 ≤ (μ * μ') ^ 2 := by
      rw [mul_pow μ μ']
      calc (κ * (u' * v')) ^ 2 = (κ * (u' * v')) * (κ * (u' * v')) := by ring
        _ ≤ μ ^ 2 * μ' ^ 2 := mul_le_mul h2 h1 hX (sq_nonneg μ)
    exact (pow_le_pow_iff_left₀ hX (mul_nonneg hμ hμ') two_ne_zero).mp hsq
  -- 1/v ≥ (1 - δ)/v'
  have hv'v : (1 - δ) * v ≤ v' := by rw [hv] at hΔδ ⊢; nlinarith
  have hinv : (1 - δ) / v' ≤ 1 / v := by
    rw [div_le_div_iff₀ hv' hv0]; linarith
  have hsum : μ * μ' * ((1 - δ) / u' + (1 - δ) / v') ≤ μ * (Δ / u' + Δ / v) := by
    have hmm0 : 0 ≤ μ * μ' := mul_nonneg hμ hμ'
    have a1 : μ * μ' * ((1 - δ) / u') ≤ μ * (Δ / u') := by
      rw [mul_div_assoc', mul_div_assoc']
      apply div_le_div_of_nonneg_right _ hu'0.le
      nlinarith [mul_le_mul_of_nonneg_left hμ'Δ hμ]
    have a2 : μ * μ' * ((1 - δ) / v') ≤ μ * (Δ / v) := by
      calc μ * μ' * ((1 - δ) / v') ≤ μ * μ' * (1 / v) := mul_le_mul_of_nonneg_left hinv hmm0
        _ = μ * (μ' / v) := by ring
        _ ≤ μ * (Δ / v) :=
            mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right hμ'Δ hv0.le) hμ
    nlinarith
  have hfin : κ * (1 - δ) * (u' + v') = κ * (u' * v') * ((1 - δ) / u' + (1 - δ) / v') := by
    field_simp
    ring
  have hstep : κ * (u' * v') * ((1 - δ) / u' + (1 - δ) / v') ≤
      μ * μ' * ((1 - δ) / u' + (1 - δ) / v') := by
    apply mul_le_mul_of_nonneg_right hmm
    have : 0 ≤ 1 - δ := by linarith
    positivity
  have hlog : μ * (Δ / u' + Δ / v) ≤ μ * (Real.log (u' / u) + Real.log (v / v')) :=
    mul_le_mul_of_nonneg_left (by linarith) hμ
  nlinarith

/-- Telescoping: if `c ≤ Λ(ξ_{j+1} - ξ_j)` for `a ≤ j < b`, then `c (b - a) ≤ Λ(ξ_b - ξ_a)`. -/
theorem sum_steps_ge (ξ : ℕ → ℝ) (Λ c : ℝ) {a b : ℕ} (hab : a ≤ b)
    (h : ∀ j, a ≤ j → j < b → c ≤ Λ * (ξ (j + 1) - ξ j)) :
    c * ((b : ℝ) - a) ≤ Λ * (ξ b - ξ a) := by
  induction b, hab using Nat.le_induction with
  | base => simp
  | succ k hak ih =>
    have h1 := ih (fun j hj hjk => h j hj (by omega))
    have h2 := h k hak (by omega)
    push_cast
    nlinarith

/-- `exp(-Λ(ξ_b - ξ_a)) ≤ (e^{-c})^{b-a}` under the per-step bounds of `sum_steps_ge`. -/
theorem exp_neg_le_pow (ξ : ℕ → ℝ) (Λ c : ℝ) {a b : ℕ} (hab : a ≤ b)
    (h : ∀ j, a ≤ j → j < b → c ≤ Λ * (ξ (j + 1) - ξ j)) :
    Real.exp (-(Λ * (ξ b - ξ a))) ≤ Real.exp (-c) ^ (b - a) := by
  rw [← Real.exp_nat_mul]
  apply Real.exp_le_exp.mpr
  have := sum_steps_ge ξ Λ c hab h
  have hc : ((b - a : ℕ) : ℝ) = (b : ℝ) - a := by push_cast [Nat.cast_sub hab]; ring
  rw [hc]
  linarith

/-! ### `ρ` as an exponential -/

/-- `log ζ(z) = ½(log(1 - z) - log(1 + z))` for `-1 < z < 1`. -/
theorem log_zeta {z : ℝ} (h1 : -1 < z) (h2 : z < 1) :
    Real.log (RBUpper.zeta z) = (Real.log (1 - z) - Real.log (1 + z)) / 2 := by
  unfold RBUpper.zeta
  rw [Real.log_sqrt (div_nonneg (by linarith) (by linarith)),
    Real.log_div (by linarith) (by linarith)]

/-- `ρ_ab = exp(-lcm(m_a, m_b) · (log ζ_b - log ζ_a))`. -/
theorem ringRho_eq_exp {za zb : ℝ} (ha1 : -1 < za) (ha2 : za < 1) (hb1 : -1 < zb) (hb2 : zb < 1)
    (ma mb : ℕ) :
    RBUpper.ringRho za zb ma mb =
      Real.exp (-((Nat.lcm ma mb : ℝ) *
        (Real.log (RBUpper.zeta zb) - Real.log (RBUpper.zeta za)))) := by
  have hpa := RBUpper.zeta_pos ha1 ha2
  have hpb := RBUpper.zeta_pos hb1 hb2
  unfold RBUpper.ringRho
  rw [← Real.exp_log (div_pos hpa hpb), ← Real.exp_nat_mul, Real.log_div hpa.ne' hpb.ne']
  congr 1
  ring

/-! ### The polar part of the opposite-hemisphere factor -/

/-- `∑_{a∈s} 1/(α rk(a) + β)² ≤ 1/β² + 2/α²` for `rk` injective on `s`, `α, β > 0`. -/
theorem inv_sq_sum_le {ι : Type*} (s : Finset ι) (rk : ι → ℕ) (hinj : Set.InjOn rk s) {α β : ℝ}
    (hα : 0 < α) (hβ : 0 < β) :
    ∑ a ∈ s, 1 / (α * rk a + β) ^ 2 ≤ 1 / β ^ 2 + 2 / α ^ 2 := by
  classical
  rw [show (∑ a ∈ s, 1 / (α * rk a + β) ^ 2) = ∑ k ∈ s.image rk, 1 / (α * k + β) ^ 2 from
    (sum_image (f := fun k : ℕ => 1 / (α * k + β) ^ 2) hinj).symm]
  set n := (s.image rk).sup id + 1
  have hsub : s.image rk ⊆ range n := by
    intro d hd
    rw [mem_range]
    have : id d ≤ (s.image rk).sup id := le_sup hd
    simp only [id] at this
    omega
  have hn : 0 < n := by omega
  calc ∑ k ∈ s.image rk, 1 / (α * k + β) ^ 2 ≤ ∑ k ∈ range n, 1 / (α * k + β) ^ 2 :=
        sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => by positivity)
    _ = 1 / β ^ 2 + ∑ k ∈ Ioo 0 n, 1 / (α * k + β) ^ 2 := by
        rw [range_eq_Ico, Ico_eq_cons_Ioo hn, sum_cons]
        simp
    _ ≤ 1 / β ^ 2 + ∑ k ∈ Ioo 0 n, (1 / α ^ 2) * ((k : ℝ) ^ 2)⁻¹ := by
        gcongr with k hk
        have hk0 : (0 : ℝ) < k := by
          have := (mem_Ioo.mp hk).1; exact_mod_cast this
        have he : 1 / α ^ 2 * ((k : ℝ) ^ 2)⁻¹ = ((α * k) ^ 2)⁻¹ := by
          field_simp
        rw [he, one_div]
        apply inv_anti₀ (by positivity)
        apply pow_le_pow_left₀ (by positivity)
        linarith
    _ ≤ 1 / β ^ 2 + (1 / α ^ 2) * 2 := by
        rw [← mul_sum]
        gcongr
        have := sum_Ioo_inv_sq_le (α := ℝ) 0 n
        simpa using this
    _ = 1 / β ^ 2 + 2 / α ^ 2 := by ring

/-- `√μ e^{-λμ} ≤ (120/λ⁵) · 1/A²` for `μ ≥ 1`, `0 < A ≤ μ²` (from `e^x ≥ x⁵/5!`). -/
theorem polar_term_le {μ lam A : ℝ} (hlam : 0 < lam) (hm1 : 1 ≤ μ) (hA : 0 < A) (hm : A ≤ μ ^ 2) :
    Real.sqrt μ * Real.exp (-(lam * μ)) ≤ 120 / lam ^ 5 * (1 / A ^ 2) := by
  have hμ0 : 0 < μ := by linarith
  have hx : 0 ≤ lam * μ := by positivity
  have he := Real.pow_div_factorial_le_exp (lam * μ) hx 5
  have hf : ((Nat.factorial 5 : ℕ) : ℝ) = 120 := by norm_num [Nat.factorial]
  rw [hf] at he
  have hpos : 0 < (lam * μ) ^ 5 := by positivity
  have hexp : Real.exp (-(lam * μ)) ≤ 120 / (lam * μ) ^ 5 := by
    rw [Real.exp_neg, inv_le_iff_one_le_mul₀ (Real.exp_pos _)]
    rw [div_le_iff₀ (by norm_num : (0:ℝ) < 120)] at he
    calc (1 : ℝ) = (lam * μ) ^ 5 / (lam * μ) ^ 5 := (div_self hpos.ne').symm
      _ ≤ (Real.exp (lam * μ) * 120) / (lam * μ) ^ 5 := by gcongr
      _ = 120 / (lam * μ) ^ 5 * Real.exp (lam * μ) := by ring
  have hsq : Real.sqrt μ ≤ μ := by
    rw [Real.sqrt_le_left (by linarith)]
    nlinarith
  calc Real.sqrt μ * Real.exp (-(lam * μ)) ≤ μ * (120 / (lam * μ) ^ 5) :=
        mul_le_mul hsq hexp (Real.exp_pos _).le hμ0.le
    _ = 120 / lam ^ 5 * (1 / (μ ^ 2) ^ 2) := by field_simp
    _ ≤ 120 / lam ^ 5 * (1 / A ^ 2) := by
        gcongr

/-- **Polar sum.** If `rk` is injective on `s`, `m_a ≥ 1` and `m_a² ≥ α rk(a) + β` (`α, β > 0`), then
`∑_{a∈s} √m_a e^{-λ m_a} ≤ (120/λ⁵)(1/β² + 2/α²)`.  Notes §4.3: northern rings with `z_a > ½`,
`rk(a) = a` (index from the pole), `α = 6κ₀`, `β = 4κ₀`, `κ₀ = (9/16)s₀`, `λ = ½ log 3`. -/
theorem polar_sum_le {ι : Type*} (s : Finset ι) (m : ι → ℝ) (rk : ι → ℕ) (hinj : Set.InjOn rk s)
    {α β lam : ℝ} (hα : 0 < α) (hβ : 0 < β) (hlam : 0 < lam) (hm1 : ∀ a ∈ s, 1 ≤ m a)
    (hm : ∀ a ∈ s, α * rk a + β ≤ m a ^ 2) :
    ∑ a ∈ s, Real.sqrt (m a) * Real.exp (-(lam * m a)) ≤
      120 / lam ^ 5 * (1 / β ^ 2 + 2 / α ^ 2) := by
  calc ∑ a ∈ s, Real.sqrt (m a) * Real.exp (-(lam * m a))
      ≤ ∑ a ∈ s, 120 / lam ^ 5 * (1 / (α * rk a + β) ^ 2) := by
        apply sum_le_sum
        intro a ha
        exact polar_term_le hlam (hm1 a ha) (by positivity) (hm a ha)
    _ = 120 / lam ^ 5 * ∑ a ∈ s, 1 / (α * rk a + β) ^ 2 := (mul_sum _ _ _).symm
    _ ≤ 120 / lam ^ 5 * (1 / β ^ 2 + 2 / α ^ 2) :=
        mul_le_mul_of_nonneg_left (inv_sq_sum_le s rk hinj hα hβ) (by positivity)

/-- `-log ζ(z) = ½(log(1 + z) - log(1 - z))` (`= artanh z`) is `≥ z` for `0 ≤ z < 1`. -/
theorem le_neg_log_zeta {z : ℝ} (h0 : 0 ≤ z) (h1 : z < 1) : z ≤ -Real.log (RBUpper.zeta z) := by
  rw [log_zeta (by linarith) h1]
  have hs := Real.hasSum_log_sub_log_of_abs_lt_one (by rw [abs_of_nonneg h0]; exact h1)
  have := le_hasSum hs 0 (fun k _ => by positivity)
  simp at this
  linarith

/-- `-log ζ(z) ≥ ½ log 3` (`= artanh ½`) for `½ ≤ z < 1`. -/
theorem half_log_three_le_neg_log_zeta {z : ℝ} (h0 : 1 / 2 ≤ z) (h1 : z < 1) :
    Real.log 3 / 2 ≤ -Real.log (RBUpper.zeta z) := by
  rw [log_zeta (by linarith) h1]
  have h3 : 3 * (1 - z) ≤ 1 + z := by linarith
  have h : Real.log 3 + Real.log (1 - z) ≤ Real.log (1 + z) := by
    rw [← Real.log_mul (by norm_num) (by linarith)]
    exact Real.log_le_log (by nlinarith) h3
  linarith

end RBCross
end ErrorControl
end Smale7
