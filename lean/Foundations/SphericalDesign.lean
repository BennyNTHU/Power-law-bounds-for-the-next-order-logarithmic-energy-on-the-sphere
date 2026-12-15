import Mathlib

/-!
# A measure-free spherical design inequality (PL-M02 R3-low experiment)

Status: experiment for the R3-low feasibility note (`tasks/PL-M02-R3-low-feasibility.md`).
No claim about Smale's Seventh Problem.

For points `xᵢ ∈ ℝ³` written as `xᵢ = (zᵢ, rᵢ)` with `zᵢ ∈ ℂ ≅ ℝ²` and `rᵢ ∈ ℝ`, the inner
product is `⟨xᵢ, xⱼ⟩ = Re (zᵢ * conj zⱼ) + rᵢ rⱼ`.  For arbitrary real weights `a` we prove

* `sum_inner3_pow_nonneg`: `∑ᵢⱼ aᵢ aⱼ ⟨xᵢ, xⱼ⟩ᵏ ≥ 0` for every `k`;
* `design_ineq`: `(∑ᵢ aᵢ ‖xᵢ‖^{2m})² ≤ (2m+1) ∑ᵢⱼ aᵢ aⱼ ⟨xᵢ, xⱼ⟩^{2m}`.

For unit vectors of `EuclideanSpace ℝ (Fin 3)` this gives `sum_inner_pow_nonneg` and
`sq_card_div_le_sum_inner_pow` (`∑ᵢⱼ ⟨xᵢ, xⱼ⟩^{2m} ≥ N² / (2m+1)`).
The proof is an explicit sum-of-squares expansion (binomial theorem twice and
`2 Re w = w + conj w`) followed by a finite Cauchy–Schwarz inequality; no measure theory and no
spherical harmonics are used.  The only combinatorial identity needed is
`∑_{j ≤ m} 4^{m-j} C(2j, j) = (2m+1) C(2m, m)`.
-/

open Finset ComplexConjugate

namespace Smale7.LowerBound

variable {ι : Type*} [Fintype ι]

/-! ## The planar kernel `(Re (z conj w))ᵏ` -/

/-- Sum-of-squares expansion of the kernel `(Re (z conj w))ᵏ`. -/
theorem two_pow_mul_sum_re_pow (b : ι → ℝ) (z : ι → ℂ) (k : ℕ) :
    (2 : ℝ) ^ k * ∑ i, ∑ j, b i * b j * ((z i * conj (z j)).re) ^ k =
      ∑ h ∈ range (k + 1), (k.choose h : ℝ) *
        Complex.normSq (∑ i, (b i : ℂ) * (z i ^ h * conj (z i) ^ (k - h))) := by
  apply Complex.ofReal_injective
  have hterm : ∀ i j : ι, (((2 : ℝ) ^ k * (b i * b j * ((z i * conj (z j)).re) ^ k) : ℝ) : ℂ) =
      ∑ h ∈ range (k + 1), (k.choose h : ℂ) *
        (((b i : ℂ) * (z i ^ h * conj (z i) ^ (k - h))) *
          conj ((b j : ℂ) * (z j ^ h * conj (z j) ^ (k - h)))) := by
    intro i j
    have e : (((2 : ℝ) ^ k * (b i * b j * ((z i * conj (z j)).re) ^ k) : ℝ) : ℂ) =
        (b i : ℂ) * b j * (z i * conj (z j) + conj (z i * conj (z j))) ^ k := by
      rw [Complex.add_conj]; push_cast; ring
    rw [e, add_pow, mul_sum]
    refine Finset.sum_congr rfl fun h _ => ?_
    simp only [map_mul, map_pow, Complex.conj_conj, Complex.conj_ofReal]
    ring
  have hnorm : ∀ h : ℕ,
      ((Complex.normSq (∑ i, (b i : ℂ) * (z i ^ h * conj (z i) ^ (k - h))) : ℝ) : ℂ) =
        ∑ i, ∑ j, ((b i : ℂ) * (z i ^ h * conj (z i) ^ (k - h))) *
          conj ((b j : ℂ) * (z j ^ h * conj (z j) ^ (k - h))) := by
    intro h
    rw [← Complex.mul_conj, map_sum, Finset.sum_mul_sum]
  calc ((((2 : ℝ) ^ k * ∑ i, ∑ j, b i * b j * ((z i * conj (z j)).re) ^ k) : ℝ) : ℂ)
      = ∑ i, ∑ j, (((2 : ℝ) ^ k * (b i * b j * ((z i * conj (z j)).re) ^ k) : ℝ) : ℂ) := by
        simp only [Finset.mul_sum, Complex.ofReal_sum]
    _ = ∑ i, ∑ j, ∑ h ∈ range (k + 1), (k.choose h : ℂ) *
          (((b i : ℂ) * (z i ^ h * conj (z i) ^ (k - h))) *
            conj ((b j : ℂ) * (z j ^ h * conj (z j) ^ (k - h)))) := by
        simp only [hterm]
    _ = ∑ i, ∑ h ∈ range (k + 1), ∑ j, (k.choose h : ℂ) *
          (((b i : ℂ) * (z i ^ h * conj (z i) ^ (k - h))) *
            conj ((b j : ℂ) * (z j ^ h * conj (z j) ^ (k - h)))) :=
        Finset.sum_congr rfl fun i _ => Finset.sum_comm
    _ = ∑ h ∈ range (k + 1), ∑ i, ∑ j, (k.choose h : ℂ) *
          (((b i : ℂ) * (z i ^ h * conj (z i) ^ (k - h))) *
            conj ((b j : ℂ) * (z j ^ h * conj (z j) ^ (k - h)))) := Finset.sum_comm
    _ = ((∑ h ∈ range (k + 1), (k.choose h : ℝ) *
          Complex.normSq (∑ i, (b i : ℂ) * (z i ^ h * conj (z i) ^ (k - h))) : ℝ) : ℂ) := by
        rw [Complex.ofReal_sum]
        refine Finset.sum_congr rfl fun h _ => ?_
        rw [Complex.ofReal_mul, Complex.ofReal_natCast, hnorm, Finset.mul_sum]
        simp only [Finset.mul_sum]

/-- Positive semidefiniteness of `(Re (z conj w))ᵏ`. -/
theorem sum_re_pow_nonneg (b : ι → ℝ) (z : ι → ℂ) (k : ℕ) :
    0 ≤ ∑ i, ∑ j, b i * b j * ((z i * conj (z j)).re) ^ k := by
  have h := two_pow_mul_sum_re_pow b z k
  have hr : 0 ≤ ∑ h ∈ range (k + 1), (k.choose h : ℝ) *
      Complex.normSq (∑ i, (b i : ℂ) * (z i ^ h * conj (z i) ^ (k - h))) :=
    Finset.sum_nonneg fun _ _ => mul_nonneg (Nat.cast_nonneg _) (Complex.normSq_nonneg _)
  rw [← h] at hr
  exact nonneg_of_mul_nonneg_right hr (by positivity)

/-- The central (`h = l`) square of the expansion at `k = 2l`. -/
theorem central_term_le (b : ι → ℝ) (z : ι → ℂ) (l : ℕ) :
    ((2 * l).choose l : ℝ) * (∑ i, b i * Complex.normSq (z i) ^ l) ^ 2 ≤
      (4 : ℝ) ^ l * ∑ i, ∑ j, b i * b j * ((z i * conj (z j)).re) ^ (2 * l) := by
  have h4 : (4 : ℝ) ^ l = 2 ^ (2 * l) := by rw [pow_mul]; norm_num
  rw [h4, two_pow_mul_sum_re_pow]
  have hmem : l ∈ range (2 * l + 1) := Finset.mem_range.mpr (by omega)
  refine le_trans (le_of_eq ?_) (Finset.single_le_sum
    (f := fun h => ((2 * l).choose h : ℝ) *
      Complex.normSq (∑ i, (b i : ℂ) * (z i ^ h * conj (z i) ^ (2 * l - h))))
    (fun h _ => mul_nonneg (Nat.cast_nonneg _) (Complex.normSq_nonneg _)) hmem)
  have hS : (∑ i, (b i : ℂ) * (z i ^ l * conj (z i) ^ (2 * l - l))) =
      ((∑ i, b i * Complex.normSq (z i) ^ l : ℝ) : ℂ) := by
    rw [show 2 * l - l = l by omega, Complex.ofReal_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Complex.ofReal_mul, Complex.ofReal_pow, ← Complex.mul_conj, mul_pow]
  simp only [hS, Complex.normSq_ofReal]
  ring

/-! ## The kernel `⟨x, y⟩ᵏ` on `ℝ³ = ℂ × ℝ` -/

/-- `Q n k = ∑ᵢⱼ (aᵢ rᵢ^{n-k}) (aⱼ rⱼ^{n-k}) (Re (zᵢ conj zⱼ))ᵏ`. -/
noncomputable def Qk (a : ι → ℝ) (z : ι → ℂ) (r : ι → ℝ) (n k : ℕ) : ℝ :=
  ∑ i, ∑ j, (a i * r i ^ (n - k)) * (a j * r j ^ (n - k)) * ((z i * conj (z j)).re) ^ k

/-- `T m l = ∑ᵢ aᵢ rᵢ^{2m-2l} |zᵢ|^{2l}`. -/
noncomputable def Tl (a : ι → ℝ) (z : ι → ℂ) (r : ι → ℝ) (m l : ℕ) : ℝ :=
  ∑ i, a i * r i ^ (2 * m - 2 * l) * Complex.normSq (z i) ^ l

theorem Qk_nonneg (a : ι → ℝ) (z : ι → ℂ) (r : ι → ℝ) (n k : ℕ) : 0 ≤ Qk a z r n k :=
  sum_re_pow_nonneg (fun i => a i * r i ^ (n - k)) z k

/-- Binomial expansion of `(Re (zᵢ conj zⱼ) + rᵢ rⱼ)ⁿ` in the last coordinate. -/
theorem sum_inner3_pow_expand (a : ι → ℝ) (z : ι → ℂ) (r : ι → ℝ) (n : ℕ) :
    ∑ i, ∑ j, a i * a j * ((z i * conj (z j)).re + r i * r j) ^ n =
      ∑ k ∈ range (n + 1), (n.choose k : ℝ) * Qk a z r n k := by
  simp only [Qk, add_pow, Finset.mul_sum]
  conv_lhs => arg 2; ext i; rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => ?_
  ring

/-- Positive semidefiniteness of `⟨x, y⟩ᵏ` on `ℝ³`, all `k`. -/
theorem sum_inner3_pow_nonneg (a : ι → ℝ) (z : ι → ℂ) (r : ι → ℝ) (n : ℕ) :
    0 ≤ ∑ i, ∑ j, a i * a j * ((z i * conj (z j)).re + r i * r j) ^ n := by
  rw [sum_inner3_pow_expand]
  exact Finset.sum_nonneg fun k _ => mul_nonneg (Nat.cast_nonneg _) (Qk_nonneg a z r n k)

/-! ## Combinatorial identities -/

/-- `∑_{j ≤ m} 4^{m-j} C(2j, j) = (2m+1) C(2m, m)`. -/
theorem sum_four_pow_mul_centralBinom (m : ℕ) :
    ∑ j ∈ range (m + 1), 4 ^ (m - j) * Nat.centralBinom j =
      (2 * m + 1) * Nat.centralBinom m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, Nat.sub_self, pow_zero, one_mul]
    have h1 : ∑ j ∈ range (m + 1), 4 ^ (m + 1 - j) * Nat.centralBinom j =
        4 * ∑ j ∈ range (m + 1), 4 ^ (m - j) * Nat.centralBinom j := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j hj => ?_
      have hj' : j ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
      rw [show m + 1 - j = (m - j) + 1 by omega, pow_succ]
      ring
    rw [h1, ih]
    have h2 := Nat.succ_mul_centralBinom_succ m
    nlinarith [h2]

/-- `C(m,l)² C(2m,m) = C(2m,2l) C(2l,l) C(2(m-l), m-l)`. -/
theorem choose_sq_mul_centralBinom (m l : ℕ) (hl : l ≤ m) :
    (m.choose l : ℝ) ^ 2 * ((2 * m).choose m : ℝ) =
      ((2 * m).choose (2 * l) : ℝ) * ((2 * l).choose l : ℝ) *
        ((2 * (m - l)).choose (m - l) : ℝ) := by
  have h1 : 2 * m - m = m := by omega
  have h2 : 2 * l - l = l := by omega
  have h3 : 2 * m - 2 * l = 2 * (m - l) := by omega
  have h4 : 2 * (m - l) - (m - l) = m - l := by omega
  rw [Nat.cast_choose ℝ hl, Nat.cast_choose ℝ (by omega : m ≤ 2 * m),
    Nat.cast_choose ℝ (by omega : 2 * l ≤ 2 * m), Nat.cast_choose ℝ (by omega : l ≤ 2 * l),
    Nat.cast_choose ℝ (by omega : m - l ≤ 2 * (m - l)), h1, h2, h3, h4]
  field_simp

/-- `∑_{l ≤ m} C(m,l)² 4^l / (C(2m,2l) C(2l,l)) = 2m+1`. -/
theorem sum_weight_eq (m : ℕ) :
    ∑ l ∈ range (m + 1), (m.choose l : ℝ) ^ 2 * 4 ^ l /
      (((2 * m).choose (2 * l) : ℝ) * ((2 * l).choose l : ℝ)) = 2 * (m : ℝ) + 1 := by
  have hc : (0 : ℝ) < ((2 * m).choose m : ℝ) := by exact_mod_cast Nat.choose_pos (by omega)
  have key : ∀ l ∈ range (m + 1), (m.choose l : ℝ) ^ 2 * 4 ^ l /
      (((2 * m).choose (2 * l) : ℝ) * ((2 * l).choose l : ℝ)) =
      (4 : ℝ) ^ l * ((2 * (m - l)).choose (m - l) : ℝ) / ((2 * m).choose m : ℝ) := by
    intro l hl
    have hl' : l ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hl)
    have hA : (0 : ℝ) < ((2 * m).choose (2 * l) : ℝ) := by
      exact_mod_cast Nat.choose_pos (by omega)
    have hB : (0 : ℝ) < ((2 * l).choose l : ℝ) := by exact_mod_cast Nat.choose_pos (by omega)
    rw [div_eq_div_iff (by positivity) hc.ne']
    have := choose_sq_mul_centralBinom m l hl'
    linear_combination (4 : ℝ) ^ l * this
  rw [Finset.sum_congr rfl key, ← Finset.sum_div, div_eq_iff hc.ne']
  have hN := sum_four_pow_mul_centralBinom m
  simp only [Nat.centralBinom_eq_two_mul_choose] at hN
  have hN' : ∑ j ∈ range (m + 1), (4 : ℝ) ^ (m - j) * ((2 * j).choose j : ℝ) =
      (2 * m + 1) * ((2 * m).choose m : ℝ) := by exact_mod_cast hN
  rw [← hN', ← Finset.sum_range_reflect (fun j => (4 : ℝ) ^ (m - j) * ((2 * j).choose j : ℝ))
    (m + 1)]
  refine Finset.sum_congr rfl fun l hl => ?_
  have hl' : l ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hl)
  have e1 : m + 1 - 1 - l = m - l := by omega
  have e2 : m - (m - l) = l := by omega
  simp only [e1, e2]

/-! ## The design inequality -/

/-- **Design inequality on `S²`** (Sidelnikov's bound, weighted form):
`(∑ᵢ aᵢ (|zᵢ|² + rᵢ²)^m)² ≤ (2m+1) ∑ᵢⱼ aᵢ aⱼ (Re (zᵢ conj zⱼ) + rᵢ rⱼ)^{2m}` for all real
weights `a`. -/
theorem design_ineq (a : ι → ℝ) (z : ι → ℂ) (r : ι → ℝ) (m : ℕ) :
    (∑ i, a i * (Complex.normSq (z i) + r i ^ 2) ^ m) ^ 2 ≤
      (2 * m + 1) * ∑ i, ∑ j, a i * a j * ((z i * conj (z j)).re + r i * r j) ^ (2 * m) := by
  -- the even part of the expansion
  have hinj : Set.InjOn (fun l : ℕ => 2 * l) (range (m + 1)) := fun x _ y _ h => by
    have h' : 2 * x = 2 * y := h
    omega
  have hsub : ∑ l ∈ range (m + 1), ((2 * m).choose (2 * l) : ℝ) * Qk a z r (2 * m) (2 * l) ≤
      ∑ k ∈ range (2 * m + 1), ((2 * m).choose k : ℝ) * Qk a z r (2 * m) k := by
    calc ∑ l ∈ range (m + 1), ((2 * m).choose (2 * l) : ℝ) * Qk a z r (2 * m) (2 * l)
        = ∑ k ∈ (range (m + 1)).image (fun l => 2 * l),
            ((2 * m).choose k : ℝ) * Qk a z r (2 * m) k :=
          (Finset.sum_image (f := fun k => ((2 * m).choose k : ℝ) * Qk a z r (2 * m) k)
            hinj).symm
      _ ≤ ∑ k ∈ range (2 * m + 1), ((2 * m).choose k : ℝ) * Qk a z r (2 * m) k := by
          apply Finset.sum_le_sum_of_subset_of_nonneg
          · intro k hk
            rw [Finset.mem_image] at hk
            obtain ⟨l, hl, rfl⟩ := hk
            rw [Finset.mem_range] at hl ⊢
            omega
          · intro k _ _
            exact mul_nonneg (Nat.cast_nonneg _) (Qk_nonneg a z r _ k)
  -- the central squares
  have hT : ∀ l ∈ range (m + 1),
      ((2 * m).choose (2 * l) : ℝ) * ((2 * l).choose l : ℝ) / 4 ^ l * Tl a z r m l ^ 2 ≤
        ((2 * m).choose (2 * l) : ℝ) * Qk a z r (2 * m) (2 * l) := by
    intro l _
    have h' : ((2 * l).choose l : ℝ) * Tl a z r m l ^ 2 ≤ (4 : ℝ) ^ l * Qk a z r (2 * m) (2 * l) :=
      central_term_le (fun i => a i * r i ^ (2 * m - 2 * l)) z l
    have h'' := mul_le_mul_of_nonneg_left h' (Nat.cast_nonneg ((2 * m).choose (2 * l)) :
      (0 : ℝ) ≤ ((2 * m).choose (2 * l) : ℝ))
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
    nlinarith [h'']
  -- the left-hand side in terms of `Tl`
  have hA : ∑ i, a i * (Complex.normSq (z i) + r i ^ 2) ^ m =
      ∑ l ∈ range (m + 1), (m.choose l : ℝ) * Tl a z r m l := by
    simp only [Tl, add_pow, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun l hl => Finset.sum_congr rfl fun i _ => ?_
    have hl' : l ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hl)
    have e : (r i ^ 2) ^ (m - l) = r i ^ (2 * m - 2 * l) := by
      rw [← pow_mul]; congr 1; omega
    rw [e]; ring
  -- Cauchy–Schwarz
  have hf : ∀ l ∈ range (m + 1), (0 : ℝ) ≤ (m.choose l : ℝ) ^ 2 * 4 ^ l /
      (((2 * m).choose (2 * l) : ℝ) * ((2 * l).choose l : ℝ)) := fun l _ => by positivity
  have hg : ∀ l ∈ range (m + 1), (0 : ℝ) ≤
      ((2 * m).choose (2 * l) : ℝ) * ((2 * l).choose l : ℝ) / 4 ^ l * Tl a z r m l ^ 2 :=
    fun l _ => by positivity
  have hrfg : ∀ l ∈ range (m + 1), ((m.choose l : ℝ) * Tl a z r m l) ^ 2 ≤
      (m.choose l : ℝ) ^ 2 * 4 ^ l / (((2 * m).choose (2 * l) : ℝ) * ((2 * l).choose l : ℝ)) *
        (((2 * m).choose (2 * l) : ℝ) * ((2 * l).choose l : ℝ) / 4 ^ l * Tl a z r m l ^ 2) := by
    intro l hl
    have hl' : l ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hl)
    have hA : (0 : ℝ) < ((2 * m).choose (2 * l) : ℝ) := by
      exact_mod_cast Nat.choose_pos (by omega)
    have hB : (0 : ℝ) < ((2 * l).choose l : ℝ) := by exact_mod_cast Nat.choose_pos (by omega)
    apply le_of_eq
    field_simp
  have hCS := Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul (range (m + 1)) hf hg hrfg
  rw [sum_weight_eq] at hCS
  rw [hA, sum_inner3_pow_expand]
  calc (∑ l ∈ range (m + 1), (m.choose l : ℝ) * Tl a z r m l) ^ 2
      ≤ (2 * m + 1) * ∑ l ∈ range (m + 1),
          ((2 * m).choose (2 * l) : ℝ) * ((2 * l).choose l : ℝ) / 4 ^ l * Tl a z r m l ^ 2 :=
        hCS
    _ ≤ (2 * m + 1) * ∑ l ∈ range (m + 1),
          ((2 * m).choose (2 * l) : ℝ) * Qk a z r (2 * m) (2 * l) :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum hT) (by positivity)
    _ ≤ (2 * m + 1) * ∑ k ∈ range (2 * m + 1), ((2 * m).choose k : ℝ) * Qk a z r (2 * m) k :=
        mul_le_mul_of_nonneg_left hsub (by positivity)

/-! ## Unit vectors in `EuclideanSpace ℝ (Fin 3)` -/

section Euclid


variable {N : ℕ}

private lemma inner_eq_re (x y : EuclideanSpace ℝ (Fin 3)) :
    inner ℝ x y = ((⟨x 0, x 1⟩ : ℂ) * conj (⟨y 0, y 1⟩ : ℂ)).re + x 2 * y 2 := by
  simp only [PiLp.inner_apply, Real.inner_apply, Fin.sum_univ_three,
    Complex.mul_re, Complex.conj_re, Complex.conj_im]
  ring

private lemma normSq_add_sq (x : EuclideanSpace ℝ (Fin 3)) :
    Complex.normSq (⟨x 0, x 1⟩ : ℂ) + x 2 ^ 2 = ‖x‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three, Complex.normSq_mk]
  simp only [Real.norm_eq_abs, sq_abs]
  ring

/-- Positive semidefiniteness of `⟨x, y⟩ᵏ`: `∑ᵢⱼ ⟨xᵢ, xⱼ⟩ᵏ ≥ 0` for every `k` (odd `k`
included) and every finite family in `ℝ³`. -/
theorem sum_inner_pow_nonneg (x : Fin N → EuclideanSpace ℝ (Fin 3)) (k : ℕ) :
    0 ≤ ∑ i, ∑ j, inner ℝ (x i) (x j) ^ k := by
  have h := sum_inner3_pow_nonneg (fun _ => (1 : ℝ)) (fun i => (⟨x i 0, x i 1⟩ : ℂ))
    (fun i => x i 2) k
  simpa only [one_mul, inner_eq_re] using h

/-- **Design inequality for unit vectors**: `∑ᵢⱼ ⟨xᵢ, xⱼ⟩^{2m} ≥ N² / (2m+1)`. -/
theorem sq_card_div_le_sum_inner_pow (x : Fin N → EuclideanSpace ℝ (Fin 3))
    (hx : ∀ i, ‖x i‖ = 1) (m : ℕ) :
    (N : ℝ) ^ 2 / (2 * m + 1) ≤ ∑ i, ∑ j, inner ℝ (x i) (x j) ^ (2 * m) := by
  have h := design_ineq (fun _ => (1 : ℝ)) (fun i => (⟨x i 0, x i 1⟩ : ℂ)) (fun i => x i 2) m
  simp only [normSq_add_sq, hx, one_pow, mul_one, one_mul, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul] at h
  simp only [inner_eq_re]
  rw [div_le_iff₀ (by positivity)]
  linarith
end Euclid

end Smale7.LowerBound
