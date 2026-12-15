import Mathlib
import Foundations.Sphere
import Foundations.Permutation

/-!
# Route B, node U1 / U8b: algebraic core of the exact ring split (Kabra et al., Lemma 4.1)

Blueprint: `tasks/active/RB-U-blueprint.md`, nodes U1 and U8(b); paper proof:
`tasks/active/RB-U1-notes.md`.

A *ring point* at height `z ∈ (-1, 1)` and angle `θ` is
`ringPt z θ = (√(1 - z²) cos θ, √(1 - z²) sin θ, z) ∈ ℝ³`.  Ring `k` carries the `m` points
`ringPt z (ringAngle m α j)`, `ringAngle m α j = 2π (j / m + α)`, `j < m`.
The stereographic radius is `zeta z = √((1 - z)/(1 + z))`.

This file proves the algebra of the split, on concrete real/complex quantities; it does **not**
re-index `V N X` into pole/ring blocks (node U8a).

* `ringPt_dist_sq` : `‖ringPt z_a θ_a - ringPt z_b θ_b‖² = 2 - 2 z_a z_b - 2 r_a r_b cos(θ_a - θ_b)`.
* `chordal_factor` : `‖ringPt z_a θ_a - ringPt z_b θ_b‖² =
    (1 + z_a)(1 - z_b) · normSq (1 - (ζ_a/ζ_b) e^{i(θ_a - θ_b)})`.
* `pole_dist_sq_north`, `pole_dist_sq_south`, `north_south_dist` : `2(1 - z)`, `2(1 + z)`, `2`.
* `prod_one_sub_mul_pow` : `∏_{ℓ<m} (1 - v ω^ℓ) = 1 - v^m` (`ω` primitive `m`-th root).
* `prod_prod_one_sub` : `∏_{j<m_a} ∏_{ℓ<m_b} (1 - c ω_a^j ω_b^ℓ) = (1 - c^Λ)^g`,
  `g = gcd(m_a, m_b)`, `Λ = lcm(m_a, m_b)`.
* `prod_erase_sub_pow` : `|∏_{ℓ ≠ j} (ω^j - ω^ℓ)| = m`.
* `two_ring_prod` : `∏_{j,ℓ} ‖x_{a,j} - x_{b,ℓ}‖² = ((1+z_a)(1-z_b))^{m_a m_b} · (1 - 2ρ cos χ + ρ²)^g`,
  with `ρ = (ζ_a/ζ_b)^Λ`, `χ = 2πΛ(α_a - α_b)`.
* `two_ring_energy` : for `z_b < z_a`,
  `∑_{j,ℓ} -log‖x_{a,j} - x_{b,ℓ}‖ = -(m_a m_b/2) log((1+z_a)(1-z_b)) - (g/2) log(1 - 2ρ cos χ + ρ²)`.
* `intra_ring_prod` : `∏_{j<ℓ<m} ‖x_j - x_ℓ‖² = (1 - z²)^{m(m-1)/2} m^m`.
* `intra_ring_energy` : `∑_{j<ℓ<m} -log‖x_j - x_ℓ‖ = -(m(m-1)/4) log(1 - z²) - (m/2) log m`.
* `pole_energy` : `∑_j -log‖x_j - n‖ = -(m/2)(log 2 + log(1 - z))`, same with `s`, `log(1 + z)`.
* `cos_ringChi_stagger`, `half_log_pair_sign` : parity stagger on equal rings gives
  `cos χ_ab = (-1)^{a+b}` and `½ log(1 - 2ρs + ρ²) = log(1 - sρ)` for `s² = 1`, `0 ≤ ρ < 1`.
* `ring_split` : **exact split** `blockEnergy = zonalEnergy + multEnergy` for a ring
  configuration (`m_k ≥ 1`, `1 > z_0 > ⋯ > z_{K-1} > -1`, arbitrary phases), where
  `blockEnergy` is the log energy written block by block (pole pair, ring–pole, intra-ring,
  `a < b` ring pairs), `zonalEnergy` has the weights
  `ω⁺_k = ½ m_k (S′_k + ½(m_k - 1))`, `ω⁻_k = ½ m_k (S_k + ½(m_k - 1))` and the `-(N-1) log 2` term,
  and `multEnergy = -½ ∑_{a<b} g_ab log(1 - 2ρ_ab cos χ_ab + ρ_ab²)`.
* `omega_zonal`, `zonalEnergy_zonal` : at zonal heights `z_k = (S′_k - S_k)/n`,
  `ω^±_k = (n/4) m_k (1 ± z_k)` and `E_zonal = -(n/4) ∑ m_k φ(z_k) - ½ ∑ m_k log m_k - n log 2`.

Node U8a (imports `Geometry.Sphere`, `Geometry.Permutation` for `Vstar_le_V`, `V_two_mul`):
* `RingIdx m = Unit ⊕ ((Σ k, Fin (m k)) ⊕ Unit)`, `ringY` (north pole, ring points, south pole),
  `ringEquiv : RingIdx m ≃ Fin (1 + (∑ m + 1))` (north ↦ 0, `(k, j) ↦ 1 + m_0 + ⋯ + m_{k-1} + j`,
  south ↦ `N - 1`), `ringConfig hN : Config N` for `hN : N = ∑ m + 2`.
* `sum_ringY_eq` : `∑_{s,t} -log‖Y s - Y t‖ = 2 · blockEnergy` (ordered pairs; diagonal `log 0 = 0`).
* `V_ringY_comp` : `V N (ringY ∘ e⁻¹) = blockEnergy m z α` for every `e : RingIdx m ≃ Fin N`
  (no hypotheses); `V_ringConfig` is the case `e = ringEquiv`.
* `ringY_norm`, `ringY_injective`, `adm_ringY_comp`, `ringConfig_adm` : admissibility under
  `-1 < z_k < 1` and `StrictAnti z`.
* `V_ringConfig_split` : `V N (ringConfig) = zonalEnergy + multEnergy`;
  `Vstar_le_split` : `Vstar N ≤ zonalEnergy m z + multEnergy m z α`.
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RBUpper

open Finset Complex

/-- Ambient space `ℝ³`. -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)

/-- The point at height `z` and azimuth `θ` on the unit sphere (for `|z| ≤ 1`). -/
def ringPt (z θ : ℝ) : E3 :=
  !₂[Real.sqrt (1 - z ^ 2) * Real.cos θ, Real.sqrt (1 - z ^ 2) * Real.sin θ, z]

/-- North pole `(0, 0, 1)`. -/
def northPole : E3 := !₂[0, 0, 1]

/-- South pole `(0, 0, -1)`. -/
def southPole : E3 := !₂[0, 0, -1]

/-- Stereographic radius `ζ(z) = √((1 - z)/(1 + z)) = tan(θ/2)`. -/
def zeta (z : ℝ) : ℝ := Real.sqrt ((1 - z) / (1 + z))

/-- Azimuth of point `j` on a ring of `m` points with phase `α`: `2π (j/m + α)`. -/
def ringAngle (m : ℕ) (α : ℝ) (j : ℕ) : ℝ := 2 * Real.pi * ((j : ℝ) / m + α)

/-! ### Norms in `ℝ³` -/

theorem norm_sub_sq_E3 (x y : E3) :
    ‖x - y‖ ^ 2 = (x 0 - y 0) ^ 2 + (x 1 - y 1) ^ 2 + (x 2 - y 2) ^ 2 := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity), Fin.sum_univ_three]
  simp [Real.norm_eq_abs, sq_abs]

/-- Squared chord between two ring points. -/
theorem ringPt_dist_sq {za zb : ℝ} (ha : za ^ 2 ≤ 1) (hb : zb ^ 2 ≤ 1) (θa θb : ℝ) :
    ‖ringPt za θa - ringPt zb θb‖ ^ 2 =
      2 - 2 * za * zb - 2 * Real.sqrt (1 - za ^ 2) * Real.sqrt (1 - zb ^ 2) * Real.cos (θa - θb) := by
  rw [norm_sub_sq_E3]
  simp only [ringPt]
  simp
  have h1 := Real.sq_sqrt (show (0:ℝ) ≤ 1 - za ^ 2 by linarith)
  have h2 := Real.sq_sqrt (show (0:ℝ) ≤ 1 - zb ^ 2 by linarith)
  have h3 := Real.sin_sq_add_cos_sq θa
  have h4 := Real.sin_sq_add_cos_sq θb
  rw [Real.cos_sub]
  linear_combination (Real.cos θa ^ 2 + Real.sin θa ^ 2) * h1 +
    (Real.cos θb ^ 2 + Real.sin θb ^ 2) * h2 + (1 - za ^ 2) * h3 + (1 - zb ^ 2) * h4

/-- Distance from a ring point to the north pole: `‖x - n‖² = 2(1 - z)`. -/
theorem pole_dist_sq_north {z : ℝ} (hz : z ^ 2 ≤ 1) (θ : ℝ) :
    ‖ringPt z θ - northPole‖ ^ 2 = 2 * (1 - z) := by
  rw [norm_sub_sq_E3]
  simp only [ringPt, northPole]
  simp
  have h1 := Real.sq_sqrt (show (0:ℝ) ≤ 1 - z ^ 2 by linarith)
  have h3 := Real.sin_sq_add_cos_sq θ
  linear_combination (Real.cos θ ^ 2 + Real.sin θ ^ 2) * h1 + (1 - z ^ 2) * h3

/-- Distance from a ring point to the south pole: `‖x - s‖² = 2(1 + z)`. -/
theorem pole_dist_sq_south {z : ℝ} (hz : z ^ 2 ≤ 1) (θ : ℝ) :
    ‖ringPt z θ - southPole‖ ^ 2 = 2 * (1 + z) := by
  rw [norm_sub_sq_E3]
  simp only [ringPt, southPole]
  simp
  have h1 := Real.sq_sqrt (show (0:ℝ) ≤ 1 - z ^ 2 by linarith)
  have h3 := Real.sin_sq_add_cos_sq θ
  linear_combination (Real.cos θ ^ 2 + Real.sin θ ^ 2) * h1 + (1 - z ^ 2) * h3

/-- `‖n - s‖ = 2`. -/
theorem north_south_dist : ‖northPole - southPole‖ = 2 := by
  have h : ‖northPole - southPole‖ ^ 2 = 2 ^ 2 := by
    rw [norm_sub_sq_E3]; simp [northPole, southPole]; norm_num
  exact (pow_left_inj₀ (norm_nonneg _) (by norm_num) two_ne_zero).mp h

/-! ### Chordal factorization -/

/-- `|1 - c e^{iΔ}|² = 1 - 2c cos Δ + c²` for real `c`. -/
theorem normSq_one_sub_mul_exp (c Δ : ℝ) :
    normSq (1 - (c : ℂ) * exp ((Δ : ℂ) * I)) = 1 - 2 * c * Real.cos Δ + c ^ 2 := by
  rw [normSq_apply]
  simp [exp_ofReal_mul_I_re, exp_ofReal_mul_I_im]
  have h := Real.sin_sq_add_cos_sq Δ
  linear_combination c ^ 2 * h

/-- `|e^{ia} - e^{ib}|² = 2 - 2 cos(a - b)`. -/
theorem normSq_exp_sub_exp (a b : ℝ) :
    normSq (exp ((a : ℂ) * I) - exp ((b : ℂ) * I)) = 2 - 2 * Real.cos (a - b) := by
  rw [normSq_apply]
  simp [exp_ofReal_mul_I_re, exp_ofReal_mul_I_im]
  rw [Real.cos_sub]
  have h1 := Real.sin_sq_add_cos_sq a
  have h2 := Real.sin_sq_add_cos_sq b
  linear_combination h1 + h2

theorem zeta_sq {z : ℝ} (h1 : -1 < z) (h2 : z < 1) : zeta z ^ 2 = (1 - z) / (1 + z) :=
  Real.sq_sqrt (div_nonneg (by linarith) (by linarith))

theorem zeta_pos {z : ℝ} (h1 : -1 < z) (h2 : z < 1) : 0 < zeta z :=
  Real.sqrt_pos.mpr (div_pos (by linarith) (by linarith))

/-- **Chordal factorization** (K. E.1):
`‖x_a - x_b‖² = (1 + z_a)(1 - z_b) |1 - (ζ_a/ζ_b) e^{i(θ_a - θ_b)}|²`. -/
theorem chordal_factor {za zb : ℝ} (ha1 : -1 < za) (ha2 : za < 1) (hb1 : -1 < zb) (hb2 : zb < 1)
    (θa θb : ℝ) :
    ‖ringPt za θa - ringPt zb θb‖ ^ 2 =
      (1 + za) * (1 - zb) *
        normSq (1 - ((zeta za / zeta zb : ℝ) : ℂ) * exp (((θa - θb : ℝ) : ℂ) * I)) := by
  have hza : za ^ 2 ≤ 1 := by nlinarith
  have hzb : zb ^ 2 ≤ 1 := by nlinarith
  rw [ringPt_dist_sq hza hzb, normSq_one_sub_mul_exp]
  set c := zeta za / zeta zb with hc
  have hζa := zeta_sq ha1 ha2
  have hζb := zeta_sq hb1 hb2
  have hpa := zeta_pos ha1 ha2
  have hpb := zeta_pos hb1 hb2
  have hpa1 : (0:ℝ) < 1 + za := by linarith
  have hpb1 : (0:ℝ) < 1 - zb := by linarith
  have hc2 : c ^ 2 * ((1 + za) * (1 - zb)) = (1 - za) * (1 + zb) := by
    rw [hc, div_pow, hζa, hζb]
    field_simp
  have hc0 : 0 ≤ c := div_nonneg hpa.le hpb.le
  have hc1 : c * ((1 + za) * (1 - zb)) = Real.sqrt (1 - za ^ 2) * Real.sqrt (1 - zb ^ 2) := by
    have hR : 0 ≤ Real.sqrt (1 - za ^ 2) * Real.sqrt (1 - zb ^ 2) := by positivity
    have hL : 0 ≤ c * ((1 + za) * (1 - zb)) := by positivity
    refine (pow_left_inj₀ hL hR two_ne_zero).mp ?_
    have e1 := Real.sq_sqrt (show (0:ℝ) ≤ 1 - za ^ 2 by linarith)
    have e2 := Real.sq_sqrt (show (0:ℝ) ≤ 1 - zb ^ 2 by linarith)
    linear_combination ((1 + za) * (1 - zb)) * hc2 - Real.sqrt (1 - zb ^ 2) ^ 2 * e1 -
      (1 - za ^ 2) * e2
  linear_combination (2 * Real.cos (θa - θb)) * hc1 - hc2

/-! ### Cyclotomic products -/

/-- **Single cyclotomic product**: `∏_{ℓ<m} (1 - v ω^ℓ) = 1 - v^m`. -/
theorem prod_one_sub_mul_pow {ω : ℂ} {m : ℕ} (hω : IsPrimitiveRoot ω m) (hm : 0 < m) (v : ℂ) :
    ∏ ℓ ∈ range m, (1 - v * ω ^ ℓ) = 1 - v ^ m := by
  have h := X_pow_sub_C_eq_prod hω hm (rfl : v ^ m = v ^ m)
  have h2 := congrArg (Polynomial.eval 1) h
  simp [Polynomial.eval_prod] at h2
  rw [h2]
  exact prod_congr rfl fun _ _ => by ring

/-- `g`-fold repetition of the single product. -/
theorem prod_range_mul_one_sub {η : ℂ} {q : ℕ} (hη : IsPrimitiveRoot η q) (hq : 0 < q) (w : ℂ)
    (r : ℕ) : ∏ j ∈ range (q * r), (1 - w * η ^ j) = (1 - w ^ q) ^ r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Nat.mul_succ, prod_range_add, ih, pow_succ]
    congr 1
    rw [← prod_one_sub_mul_pow hη hq w]
    refine prod_congr rfl fun i _ => ?_
    rw [pow_add, pow_mul, hη.pow_eq_one, one_pow, one_mul]

/-- **Double cyclotomic product**:
`∏_{j<m_a} ∏_{ℓ<m_b} (1 - c ω_a^j ω_b^ℓ) = (1 - c^{lcm(m_a,m_b)})^{gcd(m_a,m_b)}`. -/
theorem prod_prod_one_sub {ωa ωb : ℂ} {ma mb : ℕ} (ha : IsPrimitiveRoot ωa ma)
    (hb : IsPrimitiveRoot ωb mb) (hma : 0 < ma) (hmb : 0 < mb) (c : ℂ) :
    ∏ j ∈ range ma, ∏ ℓ ∈ range mb, (1 - c * ωa ^ j * ωb ^ ℓ) =
      (1 - c ^ Nat.lcm ma mb) ^ Nat.gcd ma mb := by
  obtain ⟨g, hg⟩ : ∃ g, g = Nat.gcd ma mb := ⟨_, rfl⟩
  have hgpos : 0 < g := hg ▸ Nat.gcd_pos_of_pos_left _ hma
  obtain ⟨a', ha'⟩ : ∃ a', a' = ma / g := ⟨_, rfl⟩
  obtain ⟨b', hb'⟩ : ∃ b', b' = mb / g := ⟨_, rfl⟩
  have hma' : ma = g * a' := by
    rw [ha', hg]; exact (Nat.mul_div_cancel' (Nat.gcd_dvd_left ma mb)).symm
  have hmb' : mb = g * b' := by
    rw [hb', hg]; exact (Nat.mul_div_cancel' (Nat.gcd_dvd_right ma mb)).symm
  have ha'pos : 0 < a' := by
    rcases Nat.eq_zero_or_pos a' with h | h
    · rw [h, mul_zero] at hma'; omega
    · exact h
  have hcop : Nat.Coprime b' a' := by
    rw [ha', hb', hg]; exact (Nat.coprime_div_gcd_div_gcd (hg ▸ hgpos)).symm
  have hη : IsPrimitiveRoot (ωa ^ mb) a' := by
    rw [hmb', pow_mul]
    exact (ha.pow hma hma').pow_of_coprime b' hcop
  have hinner : ∀ j, ∏ ℓ ∈ range mb, (1 - c * ωa ^ j * ωb ^ ℓ) =
      1 - c ^ mb * (ωa ^ mb) ^ j := by
    intro j
    rw [prod_one_sub_mul_pow hb hmb (c * ωa ^ j)]
    ring
  simp_rw [hinner]
  have hlcm : Nat.lcm ma mb = a' * mb := by
    have h1 := Nat.gcd_mul_lcm ma mb
    rw [← hg] at h1
    apply Nat.eq_of_mul_eq_mul_left hgpos
    rw [h1, hma']; ring
  rw [← hg, hlcm, show ma = a' * g by rw [hma', mul_comm], prod_range_mul_one_sub hη ha'pos, ← pow_mul,
    mul_comm mb a']

/-- `∏_{ℓ ≠ j} (ω^j - ω^ℓ) = m (ω^j)^{m-1}` (the derivative of `X^m - 1` at `ω^j`). -/
theorem prod_erase_sub {ω : ℂ} {m : ℕ} (hω : IsPrimitiveRoot ω m) (hm : 0 < m) (j : Fin m) :
    ∏ ℓ ∈ univ.erase j, (ω ^ (j : ℕ) - ω ^ (ℓ : ℕ)) = (m : ℂ) * (ω ^ (j : ℕ)) ^ (m - 1) := by
  classical
  set a := ω ^ (j : ℕ) with ha_def
  have ha : a ^ m = 1 := by rw [ha_def, ← pow_mul, mul_comm, pow_mul, hω.pow_eq_one, one_pow]
  have h1 : (Polynomial.X - Polynomial.C a) *
      ∏ ℓ ∈ univ.erase j, (Polynomial.X - Polynomial.C (ω ^ (ℓ : ℕ))) =
      Polynomial.X ^ m - Polynomial.C 1 := by
    rw [ha_def, mul_prod_erase univ (fun ℓ : Fin m => Polynomial.X - Polynomial.C (ω ^ (ℓ : ℕ)))
      (mem_univ j)]
    rw [Fin.prod_univ_eq_prod_range (fun i => Polynomial.X - Polynomial.C (ω ^ i)) m]
    rw [X_pow_sub_C_eq_prod hω hm (one_pow m)]
    simp
  have h2 : (Polynomial.X - Polynomial.C a) *
      ∑ i ∈ range m, Polynomial.X ^ i * (Polynomial.C a) ^ (m - 1 - i) =
      Polynomial.X ^ m - Polynomial.C 1 := by
    rw [mul_comm, geom_sum₂_mul, ← Polynomial.C_pow, ha]
  have h3 := mul_left_cancel₀ (Polynomial.X_sub_C_ne_zero a) (h1.trans h2.symm)
  have h4 := congrArg (Polynomial.eval a) h3
  simp only [Polynomial.eval_prod, Polynomial.eval_finsetSum, Polynomial.eval_sub,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_mul, Polynomial.eval_pow] at h4
  rw [h4]
  rw [sum_congr rfl (fun i hi => by
    rw [← pow_add, show i + (m - 1 - i) = m - 1 by have := mem_range.mp hi; omega])]
  rw [sum_const, card_range, nsmul_eq_mul]

/-- `|∏_{ℓ ≠ j} (ω^j - ω^ℓ)| = m`. -/
theorem norm_prod_erase_sub {ω : ℂ} {m : ℕ} (hω : IsPrimitiveRoot ω m) (hm : 0 < m) (j : Fin m) :
    ∏ ℓ ∈ univ.erase j, ‖ω ^ (j : ℕ) - ω ^ (ℓ : ℕ)‖ = m := by
  rw [← norm_prod, prod_erase_sub hω hm j, norm_mul, norm_pow, norm_pow, hω.norm'_eq_one hm.ne']
  simp

/-- Pairing an ordered product over `j < ℓ` with its swap gives the product over `j ≠ ℓ`. -/
theorem prod_lt_mul_prod_lt_swap {m : ℕ} {M : Type*} [CommMonoid M] (F : Fin m × Fin m → M) :
    (∏ p ∈ univ.filter (fun p : Fin m × Fin m => p.1 < p.2), F p) *
      (∏ p ∈ univ.filter (fun p : Fin m × Fin m => p.1 < p.2), F p.swap) =
      ∏ j : Fin m, ∏ ℓ ∈ univ.erase j, F (j, ℓ) := by
  classical
  rw [prod_filter, prod_filter]
  have hsw : ∏ p : Fin m × Fin m, (if p.1 < p.2 then F p.swap else 1) =
      ∏ p : Fin m × Fin m, (if p.2 < p.1 then F p else 1) :=
    Fintype.prod_equiv (Equiv.prodComm _ _) _ _ (fun p => by simp [Equiv.prodComm])
  rw [hsw, ← prod_mul_distrib]
  simp_rw [← filter_ne', prod_filter]
  rw [← Fintype.prod_prod_type (f := fun p : Fin m × Fin m => if p.2 ≠ p.1 then F p else 1)]
  refine prod_congr rfl fun p _ => ?_
  rcases lt_trichotomy p.1 p.2 with h | h | h
  · simp [h, h.ne', not_lt.mpr h.le]
  · simp [h]
  · simp [h, h.ne, not_lt.mpr h.le]

/-- Number of pairs `j < ℓ` in `Fin m`: `2 · #{j < ℓ} = m (m - 1)`. -/
theorem card_pairs_lt (m : ℕ) :
    (univ.filter (fun p : Fin m × Fin m => p.1 < p.2)).card * 2 = m * (m - 1) := by
  have h := prod_lt_mul_prod_lt_swap (m := m) (M := ℕ) (fun _ => 2)
  simp only [prod_const, card_erase_of_mem (mem_univ _), card_univ, Fintype.card_fin] at h
  rw [← pow_add, ← pow_mul] at h
  have := Nat.pow_right_injective le_rfl h
  rw [mul_comm m]
  omega

/-! ### Ring points as roots of unity -/

/-- `e^{i φ_j} = e^{2πiα} ω^j` with `ω = e^{2πi/m}`. -/
theorem exp_ringAngle {m : ℕ} (hm : m ≠ 0) (α : ℝ) (j : ℕ) :
    exp ((ringAngle m α j : ℂ) * I) =
      exp (((2 * Real.pi * α : ℝ) : ℂ) * I) * exp (2 * Real.pi * I / m) ^ j := by
  rw [← exp_nat_mul, ← exp_add]
  congr 1
  simp only [ringAngle]
  push_cast
  have : (m : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hm
  field_simp
  ring

/-- Squared chord between two points of the same ring:
`‖x_j - x_ℓ‖² = (1 - z²) |ω^j - ω^ℓ|²`. -/
theorem intra_dist_sq {z : ℝ} (hz : z ^ 2 ≤ 1) (m : ℕ) (α : ℝ) (j ℓ : ℕ) :
    ‖ringPt z (ringAngle m α j) - ringPt z (ringAngle m α ℓ)‖ ^ 2 =
      (1 - z ^ 2) * ‖exp (2 * Real.pi * I / m) ^ j - exp (2 * Real.pi * I / m) ^ ℓ‖ ^ 2 := by
  rw [ringPt_dist_sq hz hz, Complex.sq_norm, ← exp_nat_mul, ← exp_nat_mul]
  have e : ∀ k : ℕ, (k : ℂ) * (2 * Real.pi * I / m) = ((2 * Real.pi * k / m : ℝ) : ℂ) * I := by
    intro k; push_cast; ring
  rw [e, e, normSq_exp_sub_exp]
  have hd : ringAngle m α j - ringAngle m α ℓ = 2 * Real.pi * j / m - 2 * Real.pi * ℓ / m := by
    simp only [ringAngle]; ring
  rw [hd]
  have e1 := Real.mul_self_sqrt (show (0:ℝ) ≤ 1 - z ^ 2 by linarith)
  linear_combination (-2 * Real.cos (2 * Real.pi * j / m - 2 * Real.pi * ℓ / m)) * e1

/-! ### Intra-ring pairs -/

/-- **Intra-ring product**: `∏_{j<ℓ<m} ‖x_j - x_ℓ‖² = (1 - z²)^{m(m-1)/2} m^m`. -/
theorem intra_ring_prod {z : ℝ} (hz1 : -1 < z) (hz2 : z < 1) {m : ℕ} (hm : 0 < m) (α : ℝ) :
    ∏ p ∈ univ.filter (fun p : Fin m × Fin m => p.1 < p.2),
      ‖ringPt z (ringAngle m α p.1) - ringPt z (ringAngle m α p.2)‖ ^ 2 =
      (1 - z ^ 2) ^ (m * (m - 1) / 2) * (m : ℝ) ^ m := by
  have hz : z ^ 2 ≤ 1 := by nlinarith
  set ω : ℂ := exp (2 * Real.pi * I / m) with hω_def
  have hω : IsPrimitiveRoot ω m := Complex.isPrimitiveRoot_exp m hm.ne'
  simp_rw [intra_dist_sq hz m α]
  rw [prod_mul_distrib, prod_const]
  have hc : (univ.filter (fun p : Fin m × Fin m => p.1 < p.2)).card = m * (m - 1) / 2 := by
    have := card_pairs_lt m; omega
  rw [hc]
  congr 1
  have h := prod_lt_mul_prod_lt_swap (M := ℝ)
    (fun p : Fin m × Fin m => ‖ω ^ (p.1 : ℕ) - ω ^ (p.2 : ℕ)‖)
  simp only [Prod.fst_swap, Prod.snd_swap] at h
  have hsym : ∀ p : Fin m × Fin m,
      ‖ω ^ (p.2 : ℕ) - ω ^ (p.1 : ℕ)‖ = ‖ω ^ (p.1 : ℕ) - ω ^ (p.2 : ℕ)‖ :=
    fun p => norm_sub_rev _ _
  rw [prod_congr rfl (fun p _ => hsym p)] at h
  rw [prod_congr rfl (fun j _ => norm_prod_erase_sub hω hm j), prod_const, card_univ,
    Fintype.card_fin] at h
  rw [prod_pow, sq, h]

/-- **Intra-ring energy**: `∑_{j<ℓ<m} -log‖x_j - x_ℓ‖ = -(m(m-1)/4) log(1 - z²) - (m/2) log m`. -/
theorem intra_ring_energy {z : ℝ} (hz1 : -1 < z) (hz2 : z < 1) {m : ℕ} (hm : 0 < m) (α : ℝ) :
    ∑ p ∈ univ.filter (fun p : Fin m × Fin m => p.1 < p.2),
      -Real.log ‖ringPt z (ringAngle m α p.1) - ringPt z (ringAngle m α p.2)‖ =
      -((m : ℝ) * (m - 1) / 4) * Real.log (1 - z ^ 2) - ((m : ℝ) / 2) * Real.log m := by
  have hprod := intra_ring_prod hz1 hz2 hm α
  have hz : 0 < 1 - z ^ 2 := by nlinarith
  have hmR : (0:ℝ) < m := by exact_mod_cast hm
  have hne : ∀ p ∈ univ.filter (fun p : Fin m × Fin m => p.1 < p.2),
      ‖ringPt z (ringAngle m α p.1) - ringPt z (ringAngle m α p.2)‖ ^ 2 ≠ 0 := by
    have h0 : (1 - z ^ 2) ^ (m * (m - 1) / 2) * (m : ℝ) ^ m ≠ 0 := by positivity
    rw [← hprod] at h0
    exact prod_ne_zero_iff.mp h0
  have hlog : ∀ x : E3, -Real.log ‖x‖ = -(1 / 2) * Real.log (‖x‖ ^ 2) := by
    intro x; rw [Real.log_pow]; push_cast; ring
  simp_rw [hlog]
  rw [← mul_sum, ← Real.log_prod hne, hprod, Real.log_mul (by positivity) (by positivity),
    Real.log_pow, Real.log_pow]
  have hk : ((m * (m - 1) / 2 : ℕ) : ℝ) = (m : ℝ) * (m - 1) / 2 := by
    have h2 := card_pairs_lt m
    have h3 : (m * (m - 1) / 2) * 2 = m * (m - 1) := by omega
    have h4 : (((m * (m - 1) / 2) * 2 : ℕ) : ℝ) = ((m * (m - 1) : ℕ) : ℝ) := by rw [h3]
    push_cast [Nat.cast_sub (show 1 ≤ m from hm)] at h4
    linarith
  rw [hk]
  ring

/-! ### Pole pairs -/

/-- Pole pairs of one ring: `∑_j -log‖x_j - n‖ = -(m/2)(log 2 + log(1 - z))`, and the same with
`log(1 + z)` for the south pole. -/
theorem pole_energy {z : ℝ} (hz1 : -1 < z) (hz2 : z < 1) (m : ℕ) (α : ℝ) :
    (∑ j : Fin m, -Real.log ‖ringPt z (ringAngle m α j) - northPole‖ =
      -((m : ℝ) / 2) * (Real.log 2 + Real.log (1 - z))) ∧
    (∑ j : Fin m, -Real.log ‖ringPt z (ringAngle m α j) - southPole‖ =
      -((m : ℝ) / 2) * (Real.log 2 + Real.log (1 + z))) := by
  have hz : z ^ 2 ≤ 1 := by nlinarith
  have hlog : ∀ x : E3, -Real.log ‖x‖ = -(1 / 2) * Real.log (‖x‖ ^ 2) := by
    intro x; rw [Real.log_pow]; push_cast; ring
  constructor
  · simp_rw [hlog, pole_dist_sq_north hz, Real.log_mul (two_ne_zero) (by linarith : 1 - z ≠ 0)]
    rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; ring
  · simp_rw [hlog, pole_dist_sq_south hz, Real.log_mul (two_ne_zero) (by linarith : 1 + z ≠ 0)]
    rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; ring

/-! ### Pairs of distinct rings -/

/-- `ρ_ab = (ζ_a/ζ_b)^{lcm(m_a, m_b)}`. -/
def ringRho (za zb : ℝ) (ma mb : ℕ) : ℝ := (zeta za / zeta zb) ^ Nat.lcm ma mb

/-- `χ_ab = 2π lcm(m_a, m_b) (α_a - α_b)`. -/
def ringChi (ma mb : ℕ) (αa αb : ℝ) : ℝ := 2 * Real.pi * Nat.lcm ma mb * (αa - αb)

/-- **Two-ring product** (K. E.1): for rings `a`, `b` with `m_a`, `m_b` points,
`∏_{j,ℓ} ‖x_{a,j} - x_{b,ℓ}‖² = ((1 + z_a)(1 - z_b))^{m_a m_b} (1 - 2ρ cos χ + ρ²)^{gcd(m_a,m_b)}`. -/
theorem two_ring_prod {za zb : ℝ} (ha1 : -1 < za) (ha2 : za < 1) (hb1 : -1 < zb) (hb2 : zb < 1)
    {ma mb : ℕ} (hma : 0 < ma) (hmb : 0 < mb) (αa αb : ℝ) :
    ∏ j : Fin ma, ∏ ℓ : Fin mb,
        ‖ringPt za (ringAngle ma αa j) - ringPt zb (ringAngle mb αb ℓ)‖ ^ 2 =
      ((1 + za) * (1 - zb)) ^ (ma * mb) *
        (1 - 2 * ringRho za zb ma mb * Real.cos (ringChi ma mb αa αb) +
          ringRho za zb ma mb ^ 2) ^ Nat.gcd ma mb := by
  set c : ℝ := zeta za / zeta zb with hc
  set ωa : ℂ := exp (2 * Real.pi * I / ma) with hωa_def
  set ωb : ℂ := (exp (2 * Real.pi * I / mb))⁻¹ with hωb_def
  set A : ℂ := exp (((2 * Real.pi * (αa - αb) : ℝ) : ℂ) * I) with hA_def
  have hωa : IsPrimitiveRoot ωa ma := Complex.isPrimitiveRoot_exp ma hma.ne'
  have hωb : IsPrimitiveRoot ωb mb := (Complex.isPrimitiveRoot_exp mb hmb.ne').inv
  have hA : A = exp (((2 * Real.pi * αa : ℝ) : ℂ) * I) / exp (((2 * Real.pi * αb : ℝ) : ℂ) * I) := by
    rw [hA_def, ← exp_sub]; congr 1; push_cast; ring
  have hexp : ∀ j ℓ : ℕ, exp (((ringAngle ma αa j - ringAngle mb αb ℓ : ℝ) : ℂ) * I) =
      A * ωa ^ j * ωb ^ ℓ := by
    intro j ℓ
    rw [ofReal_sub, sub_mul, exp_sub, exp_ringAngle hma.ne', exp_ringAngle hmb.ne', ← hωa_def,
      hωb_def, inv_pow, hA, div_eq_mul_inv, mul_inv, div_eq_mul_inv]
    ring
  have hfac : ∀ j ℓ : ℕ,
      ‖ringPt za (ringAngle ma αa j) - ringPt zb (ringAngle mb αb ℓ)‖ ^ 2 =
        (1 + za) * (1 - zb) * normSq (1 - ((c : ℂ) * A) * ωa ^ j * ωb ^ ℓ) := by
    intro j ℓ
    rw [chordal_factor ha1 ha2 hb1 hb2, hexp, ← hc]
    congr 3
    ring
  rw [Fin.prod_univ_eq_prod_range (fun j : ℕ => ∏ ℓ : Fin mb,
    ‖ringPt za (ringAngle ma αa j) - ringPt zb (ringAngle mb αb ℓ)‖ ^ 2) ma]
  rw [prod_congr rfl fun j _ => Fin.prod_univ_eq_prod_range (fun ℓ : ℕ =>
    ‖ringPt za (ringAngle ma αa j) - ringPt zb (ringAngle mb αb ℓ)‖ ^ 2) mb]
  simp_rw [hfac, prod_mul_distrib, prod_const, card_range]
  have hns : ∏ j ∈ range ma, ∏ ℓ ∈ range mb, normSq (1 - ((c : ℂ) * A) * ωa ^ j * ωb ^ ℓ) =
      normSq (∏ j ∈ range ma, ∏ ℓ ∈ range mb, (1 - ((c : ℂ) * A) * ωa ^ j * ωb ^ ℓ)) := by
    simp [map_prod]
  rw [hns, prod_prod_one_sub hωa hωb hma hmb, map_pow, mul_pow, ← ofReal_pow, ← pow_mul]
  have hAL : A ^ Nat.lcm ma mb = exp ((ringChi ma mb αa αb : ℂ) * I) := by
    rw [hA_def, ← exp_nat_mul]; congr 1; simp only [ringChi]; push_cast; ring
  rw [hAL, normSq_one_sub_mul_exp]
  simp only [ringRho, ← hc]
  rw [mul_pow (1 + za) (1 - zb) (ma * mb)]
  ring

/-- `0 ≤ ζ_a/ζ_b < 1` for `z_b < z_a`. -/
theorem zeta_ratio_lt_one {za zb : ℝ} (ha1 : -1 < za) (ha2 : za < 1) (hb1 : -1 < zb)
    (hb2 : zb < 1) (hab : zb < za) : 0 ≤ zeta za / zeta zb ∧ zeta za / zeta zb < 1 := by
  have hpa := zeta_pos ha1 ha2
  have hpb := zeta_pos hb1 hb2
  refine ⟨div_nonneg hpa.le hpb.le, (div_lt_one hpb).mpr ?_⟩
  apply Real.sqrt_lt_sqrt (div_nonneg (by linarith) (by linarith))
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]
  nlinarith

/-- **Two-ring energy**: for `z_b < z_a`,
`∑_{j,ℓ} -log‖x_{a,j} - x_{b,ℓ}‖ =
  -(m_a m_b/2) log((1 + z_a)(1 - z_b)) - (g/2) log(1 - 2ρ cos χ + ρ²)`. -/
theorem two_ring_energy {za zb : ℝ} (ha1 : -1 < za) (ha2 : za < 1) (hb1 : -1 < zb) (hb2 : zb < 1)
    (hab : zb < za) {ma mb : ℕ} (hma : 0 < ma) (hmb : 0 < mb) (αa αb : ℝ) :
    ∑ j : Fin ma, ∑ ℓ : Fin mb,
        -Real.log ‖ringPt za (ringAngle ma αa j) - ringPt zb (ringAngle mb αb ℓ)‖ =
      -((ma : ℝ) * mb / 2) * Real.log ((1 + za) * (1 - zb)) -
        ((Nat.gcd ma mb : ℝ) / 2) *
          Real.log (1 - 2 * ringRho za zb ma mb * Real.cos (ringChi ma mb αa αb) +
            ringRho za zb ma mb ^ 2) := by
  have hprod := two_ring_prod ha1 ha2 hb1 hb2 hma hmb αa αb
  obtain ⟨hc0, hc1⟩ := zeta_ratio_lt_one ha1 ha2 hb1 hb2 hab
  set ρ := ringRho za zb ma mb with hρ
  set χ := ringChi ma mb αa αb
  have hρ0 : 0 ≤ ρ := pow_nonneg hc0 _
  have hρ1 : ρ < 1 := pow_lt_one₀ hc0 hc1 (Nat.lcm_ne_zero hma.ne' hmb.ne')
  have hQ : 0 < 1 - 2 * ρ * Real.cos χ + ρ ^ 2 := by
    nlinarith [Real.cos_le_one χ, mul_le_mul_of_nonneg_left (Real.cos_le_one χ) hρ0]
  have hP : 0 < (1 + za) * (1 - zb) := mul_pos (by linarith) (by linarith)
  have hne : ∀ j ∈ (univ : Finset (Fin ma)), ∏ ℓ : Fin mb,
      ‖ringPt za (ringAngle ma αa j) - ringPt zb (ringAngle mb αb ℓ)‖ ^ 2 ≠ 0 := by
    have h0 : ((1 + za) * (1 - zb)) ^ (ma * mb) *
        (1 - 2 * ρ * Real.cos χ + ρ ^ 2) ^ Nat.gcd ma mb ≠ 0 := by positivity
    rw [← hprod] at h0
    exact prod_ne_zero_iff.mp h0
  have hlog : ∀ x : E3, -Real.log ‖x‖ = -(1 / 2) * Real.log (‖x‖ ^ 2) := by
    intro x; rw [Real.log_pow]; push_cast; ring
  simp_rw [hlog]
  rw [sum_congr rfl fun j hj => by
    rw [← mul_sum, ← Real.log_prod (prod_ne_zero_iff.mp (hne j hj))]]
  rw [← mul_sum, ← Real.log_prod hne, hprod, Real.log_mul (by positivity) (by positivity),
    Real.log_pow, Real.log_pow]
  push_cast
  ring

/-! ### Parity stagger -/

/-- Parity stagger `α_k = (k mod 2)/(2m)` on two rings of equal population `m`:
`cos χ_ab = (-1)^{a+b}`. -/
theorem cos_ringChi_stagger {m : ℕ} (hm : 0 < m) (a b : ℕ) :
    Real.cos (ringChi m m (((a % 2 : ℕ) : ℝ) / (2 * m)) (((b % 2 : ℕ) : ℝ) / (2 * m))) =
      (-1) ^ (a + b) := by
  have hmR : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  have hχ : ringChi m m (((a % 2 : ℕ) : ℝ) / (2 * m)) (((b % 2 : ℕ) : ℝ) / (2 * m)) =
      Real.pi * (((a % 2 : ℕ) : ℝ) - ((b % 2 : ℕ) : ℝ)) := by
    simp only [ringChi, Nat.lcm_self]
    field_simp
  rw [hχ, pow_add]
  rcases Nat.mod_two_eq_zero_or_one a with ha | ha <;>
    rcases Nat.mod_two_eq_zero_or_one b with hb | hb
  · rw [ha, hb, (Nat.even_iff.mpr ha).neg_one_pow, (Nat.even_iff.mpr hb).neg_one_pow]; simp
  · rw [ha, hb, (Nat.even_iff.mpr ha).neg_one_pow, (Nat.odd_iff.mpr hb).neg_one_pow]; simp
  · rw [ha, hb, (Nat.odd_iff.mpr ha).neg_one_pow, (Nat.even_iff.mpr hb).neg_one_pow]; simp
  · rw [ha, hb, (Nat.odd_iff.mpr ha).neg_one_pow, (Nat.odd_iff.mpr hb).neg_one_pow]; simp

/-- Pair term with `cos χ = s`, `s² = 1` (parity stagger inside a terrace):
`½ log(1 - 2ρ s + ρ²) = log(1 - sρ)` for `0 ≤ ρ < 1`. -/
theorem half_log_pair_sign {ρ s : ℝ} (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1) (hs : s ^ 2 = 1) :
    (1 / 2) * Real.log (1 - 2 * ρ * s + ρ ^ 2) = Real.log (1 - s * ρ) := by
  have habs : |s| = 1 := by
    have := sq_abs s; rw [hs] at this
    nlinarith [abs_nonneg s, sq_nonneg (|s| - 1), sq_nonneg (|s| + 1)]
  have hpos : 0 < 1 - s * ρ := by
    have : s * ρ ≤ ρ := by
      have := le_abs_self s; rw [habs] at this; nlinarith
    linarith
  have hsq : 1 - 2 * ρ * s + ρ ^ 2 = (1 - s * ρ) ^ 2 := by linear_combination (-ρ ^ 2) * hs
  rw [hsq, Real.log_pow]; push_cast; ring

/-! ### Assembly: block energy of a ring configuration -/

section Assembly

variable {K : ℕ} (m : Fin K → ℕ) (z α : Fin K → ℝ)

/-- Point `j` of ring `k`. -/
def cfgPt (k : Fin K) (j : Fin (m k)) : E3 := ringPt (z k) (ringAngle (m k) (α k) j)

/-- The log energy of a ring configuration, written block by block: the pole pair, ring–pole
pairs, intra-ring pairs and pairs of distinct rings (`a < b`).  Identifying this with `V N X`
is node U8a and is not done here. -/
def blockEnergy : ℝ :=
  -Real.log ‖northPole - southPole‖
  + ∑ k, ∑ j : Fin (m k), -Real.log ‖cfgPt m z α k j - northPole‖
  + ∑ k, ∑ j : Fin (m k), -Real.log ‖cfgPt m z α k j - southPole‖
  + ∑ k, ∑ p ∈ univ.filter (fun p : Fin (m k) × Fin (m k) => p.1 < p.2),
      -Real.log ‖cfgPt m z α k p.1 - cfgPt m z α k p.2‖
  + ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2),
      ∑ j : Fin (m q.1), ∑ ℓ : Fin (m q.2), -Real.log ‖cfgPt m z α q.1 j - cfgPt m z α q.2 ℓ‖

/-- `S_k`: number of points above ring `k`, north pole included. -/
def Sabove (k : Fin K) : ℝ := 1 + ∑ i ∈ univ.filter (· < k), (m i : ℝ)

/-- `S′_k`: number of points below ring `k`, south pole included. -/
def Sbelow (k : Fin K) : ℝ := 1 + ∑ i ∈ univ.filter (k < ·), (m i : ℝ)

/-- `ω⁺_k = ½ m_k (S′_k + ½(m_k - 1))`. -/
def omegaPlus (k : Fin K) : ℝ := (m k : ℝ) / 2 * (Sbelow m k + ((m k : ℝ) - 1) / 2)

/-- `ω⁻_k = ½ m_k (S_k + ½(m_k - 1))`. -/
def omegaMinus (k : Fin K) : ℝ := (m k : ℝ) / 2 * (Sabove m k + ((m k : ℝ) - 1) / 2)

/-- `E_zonal = -∑_k [ω⁺_k log(1 + z_k) + ω⁻_k log(1 - z_k)] - ½ ∑_k m_k log m_k - (N - 1) log 2`,
with `N - 1 = 1 + ∑_k m_k`. -/
def zonalEnergy : ℝ :=
  -∑ k, (omegaPlus m k * Real.log (1 + z k) + omegaMinus m k * Real.log (1 - z k))
  - (1 / 2) * ∑ k, (m k : ℝ) * Real.log (m k)
  - (1 + ∑ k, (m k : ℝ)) * Real.log 2

/-- `E_mult = -½ ∑_{a<b} gcd(m_a, m_b) log(1 - 2ρ_ab cos χ_ab + ρ_ab²)`. -/
def multEnergy : ℝ :=
  -(1 / 2) * ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2),
    (Nat.gcd (m q.1) (m q.2) : ℝ) *
      Real.log (1 - 2 * ringRho (z q.1) (z q.2) (m q.1) (m q.2) *
        Real.cos (ringChi (m q.1) (m q.2) (α q.1) (α q.2)) +
        ringRho (z q.1) (z q.2) (m q.1) (m q.2) ^ 2)

omit m z α in
/-- Splitting a sum over ordered pairs `a < b` by the first index. -/
theorem sum_pairs_fst {M : Type*} [AddCommMonoid M] (f : Fin K → Fin K → M) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2), f q.1 q.2 =
      ∑ a, ∑ b ∈ univ.filter (a < ·), f a b := by
  rw [sum_filter, Fintype.sum_prod_type]
  simp_rw [sum_filter]

omit m z α in
/-- Splitting a sum over ordered pairs `a < b` by the second index. -/
theorem sum_pairs_snd {M : Type*} [AddCommMonoid M] (f : Fin K → Fin K → M) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2), f q.1 q.2 =
      ∑ b, ∑ a ∈ univ.filter (· < b), f a b := by
  rw [sum_filter, Fintype.sum_prod_type_right]
  simp_rw [sum_filter]

/-- **Exact split (K. Lemma 4.1)**: for populations `m_k ≥ 1`, heights
`1 > z_0 > ⋯ > z_{K-1} > -1` and arbitrary phases,
`blockEnergy = E_zonal + E_mult`. -/
theorem ring_split (hm : ∀ k, 0 < m k) (hz : ∀ k, -1 < z k ∧ z k < 1) (hanti : StrictAnti z) :
    blockEnergy m z α = zonalEnergy m z + multEnergy m z α := by
  have hns : -Real.log ‖northPole - southPole‖ = -Real.log 2 := by rw [north_south_dist]
  have hN : ∀ k, ∑ j : Fin (m k), -Real.log ‖cfgPt m z α k j - northPole‖ =
      -((m k : ℝ) / 2) * (Real.log 2 + Real.log (1 - z k)) :=
    fun k => (pole_energy (hz k).1 (hz k).2 (m k) (α k)).1
  have hS : ∀ k, ∑ j : Fin (m k), -Real.log ‖cfgPt m z α k j - southPole‖ =
      -((m k : ℝ) / 2) * (Real.log 2 + Real.log (1 + z k)) :=
    fun k => (pole_energy (hz k).1 (hz k).2 (m k) (α k)).2
  have hI : ∀ k, ∑ p ∈ univ.filter (fun p : Fin (m k) × Fin (m k) => p.1 < p.2),
      -Real.log ‖cfgPt m z α k p.1 - cfgPt m z α k p.2‖ =
      -((m k : ℝ) * (m k - 1) / 4) * (Real.log (1 + z k) + Real.log (1 - z k)) -
        ((m k : ℝ) / 2) * Real.log (m k) := by
    intro k
    have h := intra_ring_energy (hz k).1 (hz k).2 (hm k) (α k)
    have h1 : 1 - z k ^ 2 = (1 + z k) * (1 - z k) := by ring
    rw [h1, Real.log_mul (by linarith [(hz k).1]) (by linarith [(hz k).2])] at h
    exact h
  have hX : ∀ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2),
      ∑ j : Fin (m q.1), ∑ ℓ : Fin (m q.2), -Real.log ‖cfgPt m z α q.1 j - cfgPt m z α q.2 ℓ‖ =
      (-((m q.1 : ℝ) * m q.2 / 2) * Real.log (1 + z q.1) +
        -((m q.1 : ℝ) * m q.2 / 2) * Real.log (1 - z q.2)) +
      -(1 / 2) * ((Nat.gcd (m q.1) (m q.2) : ℝ) *
        Real.log (1 - 2 * ringRho (z q.1) (z q.2) (m q.1) (m q.2) *
          Real.cos (ringChi (m q.1) (m q.2) (α q.1) (α q.2)) +
          ringRho (z q.1) (z q.2) (m q.1) (m q.2) ^ 2)) := by
    intro q hq
    have hlt : q.1 < q.2 := (mem_filter.mp hq).2
    have h := two_ring_energy (hz q.1).1 (hz q.1).2 (hz q.2).1 (hz q.2).2 (hanti hlt)
      (hm q.1) (hm q.2) (α q.1) (α q.2)
    rw [Real.log_mul (by linarith [(hz q.1).1]) (by linarith [(hz q.2).2])] at h
    simp only [cfgPt]
    rw [h]
    ring
  rw [blockEnergy, hns, sum_congr rfl (fun k _ => hN k), sum_congr rfl (fun k _ => hS k),
    sum_congr rfl (fun k _ => hI k), sum_congr rfl hX, sum_add_distrib, sum_add_distrib,
    sum_pairs_fst (fun a b => -((m a : ℝ) * m b / 2) * Real.log (1 + z a)),
    sum_pairs_snd (fun a b => -((m a : ℝ) * m b / 2) * Real.log (1 - z b))]
  rw [zonalEnergy, multEnergy, ← mul_sum]
  simp only [omegaPlus, omegaMinus, Sabove, Sbelow]
  have e1 : ∀ a : Fin K, ∑ b ∈ univ.filter (a < ·), -((m a : ℝ) * m b / 2) * Real.log (1 + z a) =
      -((m a : ℝ) / 2) * Real.log (1 + z a) * ∑ b ∈ univ.filter (a < ·), (m b : ℝ) := by
    intro a; rw [mul_sum]; exact sum_congr rfl fun b _ => by ring
  have e2 : ∀ b : Fin K, ∑ a ∈ univ.filter (· < b), -((m a : ℝ) * m b / 2) * Real.log (1 - z b) =
      -((m b : ℝ) / 2) * Real.log (1 - z b) * ∑ a ∈ univ.filter (· < b), (m a : ℝ) := by
    intro b; rw [mul_sum]; exact sum_congr rfl fun a _ => by ring
  rw [sum_congr rfl (fun a _ => e1 a), sum_congr rfl (fun b _ => e2 b)]
  rw [show ∀ (L SA SB SC SD SE X : ℝ), L + SA + SB + SC + (SD + SE + X) =
      L + (SA + SB + SC + SD + SE) + X from fun _ _ _ _ _ _ _ => by ring]
  rw [← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
  rw [show ∀ (SF SG SH L X : ℝ), -SF - 1 / 2 * SG - (1 + SH) * L + X =
      -L + (-SF - 1 / 2 * SG - SH * L) + X from fun _ _ _ _ _ => by ring]
  rw [mul_sum univ (fun k => (m k : ℝ) * Real.log (m k)) (1 / 2), sum_mul, ← sum_neg_distrib,
    ← sum_sub_distrib, ← sum_sub_distrib]
  congr 2
  exact sum_congr rfl fun k _ => by ring

omit z α in
/-- `S_k + m_k + S′_k = 2 + ∑ m = N`. -/
theorem Sabove_add_Sbelow (k : Fin K) :
    Sabove m k + m k + Sbelow m k = 2 + ∑ i, (m i : ℝ) := by
  have h : ∀ i : Fin K, (m i : ℝ) = (if i < k then (m i : ℝ) else 0) +
      (if i = k then (m i : ℝ) else 0) + (if k < i then (m i : ℝ) else 0) := by
    intro i
    rcases lt_trichotomy i k with hik | hik | hik
    · simp [hik, hik.ne, not_lt.mpr hik.le]
    · simp [hik]
    · simp [hik, hik.ne', not_lt.mpr hik.le]
  rw [sum_congr rfl (fun i _ => h i), sum_add_distrib, sum_add_distrib, Sabove, Sbelow,
    sum_filter, sum_filter, sum_ite_eq' univ k (fun i => (m i : ℝ))]
  simp only [mem_univ, if_true]
  ring


end Assembly

/-! ### U8a: the ring configuration as a configuration `Fin N → ℝ³` -/

section Config

variable {K : ℕ} (m : Fin K → ℕ) (z α : Fin K → ℝ)

/-- Index type of a ring configuration: north pole, the points `(k, j)`, south pole. -/
abbrev RingIdx := Unit ⊕ ((Σ k : Fin K, Fin (m k)) ⊕ Unit)

/-- The points of the ring configuration on `RingIdx m`. -/
def ringY : RingIdx m → E3
  | Sum.inl _ => northPole
  | Sum.inr (Sum.inl p) => cfgPt m z α p.1 p.2
  | Sum.inr (Sum.inr _) => southPole

/-- Pair kernel `-log‖x - y‖`. -/
def logKer (x y : E3) : ℝ := -Real.log ‖x - y‖

omit m z α in
theorem logKer_comm (x y : E3) : logKer x y = logKer y x := by
  simp only [logKer]; rw [norm_sub_rev]

omit m z α in
theorem logKer_self (x : E3) : logKer x x = 0 := by simp [logKer]

omit m z α in
/-- A symmetric double sum over `Fin n` is its diagonal plus twice the sum over `i < j`. -/
theorem sum_sum_symm {n : ℕ} (g : Fin n → Fin n → ℝ) (hg : ∀ i j, g i j = g j i) :
    ∑ i, ∑ j, g i j = ∑ i, g i i +
      2 * ∑ q ∈ univ.filter (fun q : Fin n × Fin n => q.1 < q.2), g q.1 q.2 := by
  rw [← Fintype.sum_prod_type' g]
  have hpt : ∀ p : Fin n × Fin n, g p.1 p.2 = (if p.1 < p.2 then g p.1 p.2 else 0) +
      (if p.1 = p.2 then g p.1 p.2 else 0) + (if p.2 < p.1 then g p.1 p.2 else 0) := by
    intro p
    rcases lt_trichotomy p.1 p.2 with h | h | h
    · simp [h, h.ne, not_lt.mpr h.le]
    · simp [h]
    · simp [h, h.ne', not_lt.mpr h.le]
  have hsw : ∑ p : Fin n × Fin n, (if p.2 < p.1 then g p.1 p.2 else 0) =
      ∑ p : Fin n × Fin n, (if p.1 < p.2 then g p.1 p.2 else 0) :=
    Fintype.sum_equiv (Equiv.prodComm _ _) _ _ (fun p => by simp [Equiv.prodComm, hg p.1 p.2])
  have hdiag : ∑ p : Fin n × Fin n, (if p.1 = p.2 then g p.1 p.2 else 0) = ∑ i, g i i := by
    rw [Fintype.sum_prod_type]
    refine sum_congr rfl fun i _ => ?_
    rw [sum_ite_eq univ i (fun j => g i j)]
    simp
  rw [sum_congr rfl (fun p _ => hpt p), sum_add_distrib, sum_add_distrib, hsw, hdiag,
    ← sum_filter]
  ring

/-- Ordered-pair double sum of the ring configuration: `∑_{s,t} -log‖Y s - Y t‖ = 2 E_block`. -/
theorem sum_ringY_eq :
    ∑ s : RingIdx m, ∑ t : RingIdx m, logKer (ringY m z α s) (ringY m z α t) =
      2 * blockEnergy m z α := by
  simp only [Fintype.sum_sum_type, Fintype.sum_sigma, univ_unique, sum_singleton, ringY]
  set x := cfgPt m z α with hx
  have hA : ∀ k (j : Fin (m k)), logKer northPole (x k j) = logKer (x k j) northPole :=
    fun _ _ => logKer_comm _ _
  have hB : ∀ k (j : Fin (m k)), logKer southPole (x k j) = logKer (x k j) southPole :=
    fun _ _ => logKer_comm _ _
  have hRR : ∑ k, ∑ j : Fin (m k), ∑ k', ∑ j' : Fin (m k'), logKer (x k j) (x k' j') =
      2 * ∑ k, ∑ p ∈ univ.filter (fun p : Fin (m k) × Fin (m k) => p.1 < p.2),
        logKer (x k p.1) (x k p.2) +
      2 * ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2),
        ∑ j : Fin (m q.1), ∑ ℓ : Fin (m q.2), logKer (x q.1 j) (x q.2 ℓ) := by
    rw [sum_congr rfl (fun k _ => sum_comm)]
    rw [sum_sum_symm (fun k k' => ∑ j : Fin (m k), ∑ ℓ : Fin (m k'), logKer (x k j) (x k' ℓ))
      (fun k k' => by
        rw [sum_comm]
        exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => logKer_comm _ _)]
    congr 1
    rw [mul_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [sum_sum_symm (fun j ℓ => logKer (x k j) (x k ℓ)) (fun _ _ => logKer_comm _ _)]
    simp [logKer_self]
  simp_rw [logKer_self, hA, hB, sum_add_distrib]
  rw [hRR, logKer_comm southPole northPole]
  simp only [blockEnergy, logKer, hx]
  ring

/-- **U8a, energy**: for any indexing `e : RingIdx m ≃ Fin N`, the configuration
`X = ringY ∘ e⁻¹` has `V N X = blockEnergy m z α`.  No hypotheses: both sides are the same
finite sum (`log 0 = 0` makes the diagonal vanish). -/
theorem V_ringY_comp {N : ℕ} (e : RingIdx m ≃ Fin N) :
    V N (ringY m z α ∘ e.symm) = blockEnergy m z α := by
  set X : Config N := ringY m z α ∘ e.symm with hX
  have h2 := Geometry.V_two_mul N X
  have hdrop : ∀ p : Fin N × Fin N,
      (if p.1 ≠ p.2 then Real.log (1 / ‖X p.1 - X p.2‖) else 0) = logKer (X p.1) (X p.2) := by
    intro p
    by_cases h : p.1 = p.2
    · simp [h, logKer]
    · simp [h, logKer, Real.log_inv]
  rw [sum_congr rfl (fun p _ => hdrop p), Fintype.sum_prod_type] at h2
  have hre : ∑ i : Fin N, ∑ j : Fin N, logKer (X i) (X j) =
      ∑ s : RingIdx m, ∑ t : RingIdx m, logKer (ringY m z α s) (ringY m z α t) := by
    rw [hX]
    simp only [Function.comp_apply]
    rw [Equiv.sum_comp e.symm (fun s => ∑ j : Fin N, logKer (ringY m z α s) (ringY m z α (e.symm j)))]
    exact sum_congr rfl fun s _ => Equiv.sum_comp e.symm (fun t => logKer (ringY m z α s) (ringY m z α t))
  rw [hre, sum_ringY_eq] at h2
  linarith

omit m z α in
/-- Ring points are unit vectors. -/
theorem ringPt_norm {z : ℝ} (hz : z ^ 2 ≤ 1) (θ : ℝ) : ‖ringPt z θ‖ = 1 := by
  have h : ‖ringPt z θ‖ ^ 2 = 1 ^ 2 := by
    have := norm_sub_sq_E3 (ringPt z θ) 0
    rw [sub_zero] at this
    rw [this]
    simp only [ringPt]
    simp
    have h1 := Real.sq_sqrt (show (0:ℝ) ≤ 1 - z ^ 2 by linarith)
    have h3 := Real.sin_sq_add_cos_sq θ
    linear_combination (Real.cos θ ^ 2 + Real.sin θ ^ 2) * h1 + (1 - z ^ 2) * h3
  exact (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).mp h

omit m z α in
theorem ringPt_two (z θ : ℝ) : ringPt z θ 2 = z := by simp [ringPt]

/-- All points of the ring configuration are unit vectors. -/
theorem ringY_norm (hz : ∀ k, -1 < z k ∧ z k < 1) (s : RingIdx m) : ‖ringY m z α s‖ = 1 := by
  rcases s with _ | (⟨k, j⟩ | _)
  · have h : ‖northPole‖ ^ 2 = 1 ^ 2 := by
      have := norm_sub_sq_E3 northPole 0
      rw [sub_zero] at this; rw [this]; simp [northPole]
    exact (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).mp h
  · exact ringPt_norm (by nlinarith [hz k]) _
  · have h : ‖southPole‖ ^ 2 = 1 ^ 2 := by
      have := norm_sub_sq_E3 southPole 0
      rw [sub_zero] at this; rw [this]; simp [southPole]
    exact (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).mp h

/-- The points of the ring configuration are pairwise distinct. -/
theorem ringY_injective (hz : ∀ k, -1 < z k ∧ z k < 1) (hanti : StrictAnti z) :
    Function.Injective (ringY m z α) := by
  intro s t h
  have h2 := congrArg (fun v : E3 => v 2) h
  rcases s with u | (⟨k, j⟩ | u) <;> rcases t with u' | (⟨k', j'⟩ | u')
  · rfl
  · simp [ringY, cfgPt, ringPt_two, northPole] at h2; linarith [hz k']
  · simp [ringY, northPole, southPole] at h2; norm_num at h2
  · simp [ringY, cfgPt, ringPt_two, northPole] at h2; linarith [hz k]
  · simp only [ringY, cfgPt, ringPt_two] at h2
    obtain rfl : k = k' := hanti.injective h2
    have hmk : 0 < m k := Fin.pos j
    have hω := Complex.isPrimitiveRoot_exp (m k) hmk.ne'
    have hz2 : z k ^ 2 ≤ 1 := by nlinarith [hz k]
    have hpos : 0 < 1 - z k ^ 2 := by nlinarith [hz k]
    simp only [ringY, cfgPt] at h
    have hd := intra_dist_sq hz2 (m k) (α k) j j'
    rw [h, sub_self, norm_zero, zero_pow two_ne_zero] at hd
    have hn : ‖exp (2 * Real.pi * I / (m k)) ^ (j : ℕ) - exp (2 * Real.pi * I / (m k)) ^ (j' : ℕ)‖ ^ 2
        = 0 := by
      rcases mul_eq_zero.mp hd.symm with h0 | h0
      · linarith
      · exact h0
    have he := sub_eq_zero.mp (norm_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp hn))
    have hjj := hω.pow_inj j.isLt j'.isLt he
    obtain rfl : j = j' := Fin.ext hjj
    rfl
  · simp [ringY, cfgPt, ringPt_two, southPole] at h2; linarith [hz k]
  · simp [ringY, northPole, southPole] at h2; norm_num at h2
  · simp [ringY, cfgPt, ringPt_two, southPole] at h2; linarith [hz k']
  · rfl

/-- **U8a, admissibility**: `ringY ∘ e⁻¹` is admissible. -/
theorem adm_ringY_comp (hz : ∀ k, -1 < z k ∧ z k < 1) (hanti : StrictAnti z) {N : ℕ}
    (e : RingIdx m ≃ Fin N) : Adm N (ringY m z α ∘ e.symm) :=
  ⟨fun _ => ringY_norm m z α hz _, (ringY_injective m z α hz hanti).comp e.symm.injective⟩

/-- Explicit indexing: north pole `↦ 0`, point `j` of ring `k` `↦ 1 + (m_0 + ⋯ + m_{k-1}) + j`,
south pole `↦ N - 1`, with `N = 1 + (∑ m + 1)`. -/
def ringEquiv : RingIdx m ≃ Fin (1 + ((∑ k, m k) + 1)) :=
  (Equiv.sumCongr finOneEquiv.symm (Equiv.sumCongr finSigmaFinEquiv finOneEquiv.symm)).trans
    ((Equiv.sumCongr (Equiv.refl _) finSumFinEquiv).trans finSumFinEquiv)

/-- The ring configuration as an element of `Config N`, `N = ∑ m + 2`, listed as north pole,
rings `0, …, K-1` (each in order `j = 0, …, m_k - 1`), south pole. -/
def ringConfig {N : ℕ} (hN : N = ∑ k, m k + 2) : Config N :=
  ringY m z α ∘ ((ringEquiv m).trans (finCongr (by omega))).symm

theorem ringConfig_adm (hz : ∀ k, -1 < z k ∧ z k < 1) (hanti : StrictAnti z) {N : ℕ}
    (hN : N = ∑ k, m k + 2) : Adm N (ringConfig m z α hN) :=
  adm_ringY_comp m z α hz hanti _

theorem V_ringConfig {N : ℕ} (hN : N = ∑ k, m k + 2) :
    V N (ringConfig m z α hN) = blockEnergy m z α :=
  V_ringY_comp m z α _

/-- **U1 + U8a**: for every ring configuration (`m_k ≥ 1`, `1 > z_0 > ⋯ > z_{K-1} > -1`,
arbitrary phases) with `N = ∑ m + 2`,
`V N (ringConfig) = E_zonal + E_mult` and hence `V*_N ≤ E_zonal + E_mult`. -/
theorem V_ringConfig_split (hm : ∀ k, 0 < m k) (hz : ∀ k, -1 < z k ∧ z k < 1)
    (hanti : StrictAnti z) {N : ℕ} (hN : N = ∑ k, m k + 2) :
    V N (ringConfig m z α hN) = zonalEnergy m z + multEnergy m z α := by
  rw [V_ringConfig, ring_split m z α hm hz hanti]

theorem Vstar_le_split (hm : ∀ k, 0 < m k) (hz : ∀ k, -1 < z k ∧ z k < 1)
    (hanti : StrictAnti z) {N : ℕ} (hN : N = ∑ k, m k + 2) :
    Vstar N ≤ zonalEnergy m z + multEnergy m z α := by
  rw [← V_ringConfig_split m z α hm hz hanti hN]
  exact Geometry.Vstar_le_V (ringConfig_adm m z α hz hanti hN)

end Config

end RBUpper
end ErrorControl
end Smale7
