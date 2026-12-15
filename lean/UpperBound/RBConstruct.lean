import Mathlib
import UpperBound.RBUpperSplit
import UpperBound.RBLedger
import UpperBound.RBTerrace
import UpperBound.RBCross
import UpperBound.RBStrainE2
import UpperBound.RBCrossGlue

/-!
# Route B, nodes U0 / U6: the explicit terraced ring configuration

Paper proofs: `tasks/active/RB-U06-notes.md`.  Blueprint: `tasks/active/RB-U-blueprint.md`, U0, U6.
Numerics: `Python/rb_u0_construct.py`.

## Part A (generic, computable): the sweep, the band and the population list

* `sweep Lf Mf H f S` : the terraces `(S, L, M)` produced by the northern sweep from `S` with
  `f` steps of fuel; a terrace is accepted iff `S - 1 + L M ≤ H`, and then `S ↦ S + L M`.
* `bandPops R Leq` : `Leq - R % Leq` rings of `R / Leq`, then `R % Leq` rings of `R / Leq + 1`.
* `popsOf Lf Mf H f N` : north ++ band ++ reverse north, the band absorbing
  `R = N - 2 - 2 (S_end - 1)` points.
* `popsOf_sum`, `popsOf_pos` : if `2 H ≤ N - 2`, `M ≥ 1` everywhere and `Leq ∈ {0} ∪ [1, R]`,
  then the populations are `≥ 1` and sum to `N - 2`.

## Part B (generic): zonal heights, admissibility, `V*_N ≤ E_zonal + E_mult`

* `zonalZ m k = (S′_k - S_k)/n`, `n = 1 + ∑ m`; `zonalZ_mem`, `zonalZ_strictAnti`.
* `Vstar_le_pops` : for every list of positive populations with sum `N - 2`, the ring
  configuration at zonal heights with parity stagger satisfies `V*_N ≤ E_zonal + E_mult` (U1).

## Parts C–F: the concrete rule, counting (U6(c)), the terrace envelope (U0(b),(c))

## Parts G–K (`N ≥ 10⁴` unless stated)

* `pops_good` : `|σ| ≤ 1/4` (`GoodRing`) on every ring; `Send_stop`, `band_facts`, `band_good`.
* bridges: `ledger_hyps` (`RBLedger.zonal_upper`), `blocks_terraceHyp` (`RBTerrace.TerraceHyp`),
  `cross_hyps`, `pops_zonalRings` (`RBCrossGlue.ZonalRings`).
* `rings_le` (`K ≤ 2.7√N`), `terrace_strain`, `band_strain`, `strain_total` (U6(a)),
  `pops_eq_expand`, `blocks_M_sum`, `blockData_spec` (blocks), `seams_le` (U6(b)).
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RBConstruct

open Finset

/-! ## Part A: the generic sweep -/

/-- The northern sweep with fuel `f`: list of accepted terraces `(S, L, M)`. -/
def sweep (Lf Mf : ℕ → ℕ) (H : ℕ) : ℕ → ℕ → List (ℕ × ℕ × ℕ)
  | 0, _ => []
  | f + 1, S =>
    if S - 1 + Lf S * Mf S ≤ H then (S, Lf S, Mf S) :: sweep Lf Mf H f (S + Lf S * Mf S) else []

/-- The value of `S` when the sweep stops (`S_end`). -/
def sweepEnd (Lf Mf : ℕ → ℕ) (H : ℕ) : ℕ → ℕ → ℕ
  | 0, S => S
  | f + 1, S =>
    if S - 1 + Lf S * Mf S ≤ H then sweepEnd Lf Mf H f (S + Lf S * Mf S) else S

/-- Ring populations of a list of terraces. -/
def terracePops (ts : List (ℕ × ℕ × ℕ)) : List ℕ := ts.flatMap (fun t => List.replicate t.2.1 t.2.2)

/-- The equatorial band: `Leq - R % Leq` rings of `R / Leq`, then `R % Leq` rings of `R / Leq + 1`. -/
def bandPops (R Leq : ℕ) : List ℕ :=
  List.replicate (Leq - R % Leq) (R / Leq) ++ List.replicate (R % Leq) (R / Leq + 1)

/-- Points left for the band. -/
def bandR (Lf Mf : ℕ → ℕ) (H f N : ℕ) : ℕ := N - 2 - 2 * (sweepEnd Lf Mf H f 1 - 1)

/-- The full population list (north, band, south) for a band length `Leq`. -/
def popsOf (Lf Mf : ℕ → ℕ) (H f N Leq : ℕ) : List ℕ :=
  terracePops (sweep Lf Mf H f 1) ++ bandPops (bandR Lf Mf H f N) Leq
    ++ (terracePops (sweep Lf Mf H f 1)).reverse

lemma terracePops_sum (ts : List (ℕ × ℕ × ℕ)) :
    (terracePops ts).sum = (ts.map (fun t => t.2.1 * t.2.2)).sum := by
  induction ts with
  | nil => simp [terracePops]
  | cons t ts ih =>
    simp only [terracePops, List.flatMap_cons, List.sum_append, List.map_cons, List.sum_cons,
      List.sum_replicate, smul_eq_mul] at ih ⊢
    rw [ih]


/-- `S_end = S + ∑ L M`. -/
lemma sweepEnd_eq (Lf Mf : ℕ → ℕ) (H : ℕ) :
    ∀ f S, sweepEnd Lf Mf H f S = S + ((sweep Lf Mf H f S).map (fun t => t.2.1 * t.2.2)).sum
  | 0, S => by simp [sweepEnd, sweep]
  | f + 1, S => by
    simp only [sweepEnd, sweep]
    split_ifs with h
    · rw [sweepEnd_eq Lf Mf H f, List.map_cons, List.sum_cons]; ring
    · simp

/-- If the sweep starts inside the room (`S - 1 ≤ H`), it ends inside the room. -/
lemma sweepEnd_le (Lf Mf : ℕ → ℕ) (H : ℕ) :
    ∀ f S, S - 1 ≤ H → sweepEnd Lf Mf H f S - 1 ≤ H
  | 0, S, h => by simpa [sweepEnd] using h
  | f + 1, S, h => by
    simp only [sweepEnd]
    split_ifs with h1
    · exact sweepEnd_le Lf Mf H f _ (by omega)
    · exact h


lemma bandPops_sum (R Leq : ℕ) (h : 1 ≤ Leq) : (bandPops R Leq).sum = R := by
  simp only [bandPops, List.sum_append, List.sum_replicate, smul_eq_mul]
  have h1 := Nat.mod_lt R (by omega : 0 < Leq)
  have h2 := Nat.div_add_mod R Leq
  zify [h1.le] at h2 ⊢
  nlinarith [h2]

lemma bandPops_sum_zero (R : ℕ) : (bandPops R 0).sum = R := by
  simp [bandPops]


/-- **U0(a), count.** If `2 H ≤ N - 2` and the band length is `0` or in `[1, R]`, the populations
sum to `N - 2`. -/
theorem popsOf_sum (Lf Mf : ℕ → ℕ) (H f N Leq : ℕ) (hH : 2 * H ≤ N - 2)
    (hLeq : Leq = 0 ∨ (1 ≤ Leq ∧ Leq ≤ bandR Lf Mf H f N)) :
    (popsOf Lf Mf H f N Leq).sum = N - 2 := by
  have hE := sweepEnd_eq Lf Mf H f 1
  have hle := sweepEnd_le Lf Mf H f 1 (by omega)
  have hband : (bandPops (bandR Lf Mf H f N) Leq).sum = bandR Lf Mf H f N := by
    rcases hLeq with h | ⟨h, _⟩
    · subst h; exact bandPops_sum_zero _
    · exact bandPops_sum _ _ h
  simp only [popsOf, List.sum_append, List.sum_reverse, terracePops_sum, hband]
  unfold bandR
  omega


/-! ## Part B: zonal heights and admissibility -/

open RBUpper

section Zonal

variable {K : ℕ} (m : Fin K → ℕ)

/-- Zonal height `z_k = (S′_k - S_k)/n`, `n = N - 1 = 1 + ∑ m`. -/
def zonalZ (k : Fin K) : ℝ := (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ))

/-- Parity stagger `α_k = (k mod 2)/(2 m_k)`. -/
def stagger (k : Fin K) : ℝ := (((k : ℕ) % 2 : ℕ) : ℝ) / (2 * m k)


end Zonal

/-- Populations of a list as a function on `Fin`. -/
def popFun (l : List ℕ) : Fin l.length → ℕ := fun k => l.get k

lemma popFun_sum (l : List ℕ) : ∑ k, popFun l k = l.sum := by
  rw [← List.sum_ofFn]; exact congrArg List.sum (List.ofFn_get l)


/-! ## Part C: the concrete rule (λ = 1/4)

`s₀ = π√3/2`, `n = N - 1`, `Y_max = √(s₀ N)`, `cbrt y = y^{1/3}`.
`M*(S, a)` is the positive root of `A M² - B M - C = 0`,
`A = n² + s₀ N a²`, `B = 2 s₀ N a (N - 2S)`, `C = s₀ N (2S - 1)(2N - 2S - 1)`;
equivalently `n² M² = s₀ N u (2n - u)` with `u = 2S - 1 + a M` (`mstar_spec`).
`L(S) = max(1, ⌊cbrt(M*(S,1))²/4⌋)` (`= max(1, ⌊λ M*(S,1)^{2/3}⌋)`),
`M(S) = max(1, ⌊M*(S, L(S)) + 1/2⌋)`, `L_cap = ⌊cbrt(Y_max)²/4⌋`,
room `H = ⌊(N - 2 - 2 L_cap Y_max)/2⌋₊` (accept iff `2(S - 1 + L M) ≤ N - 2 - 2 L_cap Y_max`),
fuel `N`, band length `L_eq = min(max(1, ⌊R/Y_max + 1/2⌋), R)`.
-/

/-- `s₀ = π√3/2 = π β₀`. -/
def s0 : ℝ := Real.pi * Real.sqrt 3 / 2

lemma s0_bounds : 2.72 < s0 ∧ s0 < 2.73 := by
  have hp1 := Real.pi_gt_d4
  have hp2 := Real.pi_lt_d4
  have h3a : (1.732 : ℝ) < Real.sqrt 3 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have h3b : Real.sqrt 3 < 1.7321 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  unfold s0
  constructor <;> nlinarith

/-- Real cube root on `[0, ∞)`. -/
def cbrt (y : ℝ) : ℝ := y ^ ((1 : ℝ) / 3)

lemma cbrt_nonneg {y : ℝ} (hy : 0 ≤ y) : 0 ≤ cbrt y := Real.rpow_nonneg hy _

lemma cbrt_cube {y : ℝ} (hy : 0 ≤ y) : cbrt y ^ 3 = y := by
  unfold cbrt
  rw [← Real.rpow_natCast, ← Real.rpow_mul hy]; norm_num

lemma cbrt_mono {y z : ℝ} (hy : 0 ≤ y) (hyz : y ≤ z) : cbrt y ≤ cbrt z :=
  Real.rpow_le_rpow hy hyz (by norm_num)

/-- `Y_max = √(s₀ N)`. -/
def Ymax (N : ℕ) : ℝ := Real.sqrt (s0 * N)

/-- `M*(S, a)`: the population for which the middle ring of a terrace of `a` rings starting with
`S` points above it has intrinsic ideal `Y = M`. -/
def mstar (N S a : ℕ) : ℝ :=
  let n : ℝ := (N : ℝ) - 1
  let A : ℝ := n ^ 2 + s0 * N * (a : ℝ) ^ 2
  let B : ℝ := 2 * s0 * N * a * ((N : ℝ) - 2 * S)
  let C : ℝ := s0 * N * (2 * (S : ℝ) - 1) * (2 * (N : ℝ) - 2 * S - 1)
  (B + Real.sqrt (B ^ 2 + 4 * A * C)) / (2 * A)

/-- Terrace length `L(S) = max(1, ⌊λ M*(S,1)^{2/3}⌋)`, `λ = 1/4`. -/
def Lrule (N S : ℕ) : ℕ := max 1 ⌊cbrt (mstar N S 1) ^ 2 / 4⌋₊

/-- Terrace population `M(S) = max(1, ⌊M*(S, L(S)) + 1/2⌋)`. -/
def Mrule (N S : ℕ) : ℕ := max 1 ⌊mstar N S (Lrule N S) + 1 / 2⌋₊

/-- `L_cap = ⌊λ Y_max^{2/3}⌋`. -/
def Lcap (N : ℕ) : ℕ := ⌊cbrt (Ymax N) ^ 2 / 4⌋₊

/-- Room for the northern sweep: accept iff `S - 1 + L M ≤ H`. -/
def Hroom (N : ℕ) : ℕ := ⌊((N : ℝ) - 2 - 2 * Lcap N * Ymax N) / 2⌋₊

/-- The northern terraces `(S_t, L_t, M_t)`. -/
def north (N : ℕ) : List (ℕ × ℕ × ℕ) := sweep (Lrule N) (Mrule N) (Hroom N) N 1

/-- `S_end`. -/
def Send (N : ℕ) : ℕ := sweepEnd (Lrule N) (Mrule N) (Hroom N) N 1

/-- Band population `R = N - 2 - 2(S_end - 1)`. -/
def Rb (N : ℕ) : ℕ := bandR (Lrule N) (Mrule N) (Hroom N) N N

/-- Band length `L_eq = min(max(1, ⌊R/Y_max + 1/2⌋), R)`. -/
def Leq (N : ℕ) : ℕ := min (max 1 ⌊(Rb N : ℝ) / Ymax N + 1 / 2⌋₊) (Rb N)

/-- **The construction `X_N`**: ring populations, north to south. -/
def pops (N : ℕ) : List ℕ := popsOf (Lrule N) (Mrule N) (Hroom N) N N (Leq N)

lemma Ymax_nonneg (N : ℕ) : 0 ≤ Ymax N := Real.sqrt_nonneg _

lemma Hroom_le (N : ℕ) (hN : 2 ≤ N) : 2 * Hroom N ≤ N - 2 := by
  unfold Hroom
  set X : ℝ := ((N : ℝ) - 2 - 2 * Lcap N * Ymax N) / 2
  have hY := Ymax_nonneg N
  have hX : X ≤ ((N : ℝ) - 2) / 2 := by
    have : (0 : ℝ) ≤ 2 * Lcap N * Ymax N := by positivity
    simp only [X]; linarith
  rcases le_or_gt X 0 with h | h
  · rw [Nat.floor_eq_zero.mpr (by linarith)]; omega
  · have h1 := Nat.floor_le h.le
    have h2 : ((2 * ⌊X⌋₊ : ℕ) : ℝ) ≤ ((N - 2 : ℕ) : ℝ) := by
      rw [Nat.cast_sub hN]; push_cast; linarith
    exact_mod_cast h2

lemma Leq_ok (N : ℕ) : Leq N = 0 ∨ (1 ≤ Leq N ∧ Leq N ≤ Rb N) := by
  unfold Leq; omega

/-- **U0(a), count**: `∑ m_k = N - 2`. -/
theorem pops_sum (N : ℕ) (hN : 2 ≤ N) : (pops N).sum = N - 2 :=
  popsOf_sum _ _ _ _ _ _ (Hroom_le N hN) (Leq_ok N)


/-! ## Part D: the counting bound U6(c) -/

/-- **Key equation of `M*`**: for `1 ≤ S`, `2S ≤ N`, `x = M*(S, a) > 0` and
`n² x² = s₀ N u (2n - u)`, `u = 2S - 1 + a x`. -/
theorem mstar_spec (N S a : ℕ) (hN : 2 ≤ N) (hS : 1 ≤ S) (hSN : 2 * S ≤ N) :
    0 < mstar N S a ∧
      ((N : ℝ) - 1) ^ 2 * mstar N S a ^ 2 =
        s0 * N * (2 * S - 1 + a * mstar N S a) *
          (2 * ((N : ℝ) - 1) - (2 * S - 1 + a * mstar N S a)) := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hNr : (2 : ℝ) ≤ N := by exact_mod_cast hN
  have hSr : (1 : ℝ) ≤ S := by exact_mod_cast hS
  have hSNr : 2 * (S : ℝ) ≤ N := by exact_mod_cast hSN
  have ha0 : (0 : ℝ) ≤ a := Nat.cast_nonneg a
  set A : ℝ := ((N : ℝ) - 1) ^ 2 + s0 * N * (a : ℝ) ^ 2 with hA
  set B : ℝ := 2 * s0 * N * a * ((N : ℝ) - 2 * S) with hB
  set C : ℝ := s0 * N * (2 * (S : ℝ) - 1) * (2 * (N : ℝ) - 2 * S - 1) with hC
  have hx : mstar N S a = (B + Real.sqrt (B ^ 2 + 4 * A * C)) / (2 * A) := rfl
  have hAp : 0 < A := by
    have : (0 : ℝ) ≤ s0 * N * (a : ℝ) ^ 2 := by positivity
    nlinarith
  have hCp : 0 < C := by
    have h1 : (0 : ℝ) < 2 * (S : ℝ) - 1 := by linarith
    have h2 : (0 : ℝ) < 2 * (N : ℝ) - 2 * S - 1 := by linarith
    have : (0 : ℝ) < s0 * N := by positivity
    exact mul_pos (mul_pos this h1) h2
  have hB0 : 0 ≤ B := by
    have : (0 : ℝ) ≤ (N : ℝ) - 2 * S := by linarith
    have : (0 : ℝ) ≤ 2 * s0 * N * a := by positivity
    exact mul_nonneg this (by linarith)
  have hd : 0 < B ^ 2 + 4 * A * C := by positivity
  set q := Real.sqrt (B ^ 2 + 4 * A * C) with hqdef
  have hq0 : 0 < q := Real.sqrt_pos.mpr hd
  have hq2 : q ^ 2 = B ^ 2 + 4 * A * C := Real.sq_sqrt hd.le
  set x := mstar N S a with hxdef
  have hxpos : 0 < x := by rw [hx]; exact div_pos (by linarith) (by linarith)
  have h2A : x * (2 * A) = B + q := by rw [hx]; field_simp
  have hmain : A * (A * x ^ 2 - B * x - C) = 0 := by
    have hq' : q = x * (2 * A) - B := by linarith
    rw [hq'] at hq2
    linear_combination hq2 / 4
  have hq : A * x ^ 2 - B * x - C = 0 := by
    rcases mul_eq_zero.mp hmain with h | h
    · linarith
    · exact h
  refine ⟨hxpos, ?_⟩
  linear_combination hq

lemma sqrt_step {S L M : ℝ} (hS : 1 ≤ S) (hL : 0 ≤ L) (hM : 0 ≤ M)
    (h : (3 / 2) * (S + L * M) ≤ M ^ 2) :
    L * Real.sqrt (3 / 2) ≤ 2 * (Real.sqrt (S + L * M) - Real.sqrt S) := by
  have hLM : 0 ≤ L * M := mul_nonneg hL hM
  set a := Real.sqrt S
  set b := Real.sqrt (S + L * M)
  set r := Real.sqrt (3 / 2)
  have ha2 : a ^ 2 = S := Real.sq_sqrt (by linarith)
  have hb2 : b ^ 2 = S + L * M := Real.sq_sqrt (by linarith)
  have hr2 : r ^ 2 = 3 / 2 := Real.sq_sqrt (by norm_num)
  have ha1 : 1 ≤ a := by rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt hS
  have hab : a ≤ b := Real.sqrt_le_sqrt (by linarith)
  have hr0 : 0 ≤ r := Real.sqrt_nonneg _
  have hb0 : 0 ≤ b := Real.sqrt_nonneg _
  have hrb : r * b ≤ M := by
    have : (r * b) ^ 2 ≤ M ^ 2 := by rw [mul_pow, hr2, hb2]; exact h
    exact (pow_le_pow_iff_left₀ (mul_nonneg hr0 hb0) hM (by norm_num)).mp this
  -- 2 (b - a)(a + b) = 2 L M ≥ 2 L r b ≥ L r (a + b)
  have h1 : 2 * (b - a) * (a + b) = 2 * (L * M) := by nlinarith
  have h2 : L * r * (a + b) ≤ 2 * (L * M) := by
    have : L * (r * b) ≤ L * M := mul_le_mul_of_nonneg_left hrb hL
    nlinarith [mul_nonneg hL hr0]
  have hpos : 0 < a + b := by linarith
  nlinarith

/-- Generic telescoping along the sweep. -/
lemma sweep_telescope (Lf Mf : ℕ → ℕ) (H : ℕ) (g : ℕ × ℕ × ℕ → ℝ) (φ : ℕ → ℝ)
    (hstep : ∀ S, 1 ≤ S → S - 1 + Lf S * Mf S ≤ H →
      g (S, Lf S, Mf S) ≤ φ (S + Lf S * Mf S) - φ S) :
    ∀ f S, 1 ≤ S → ((sweep Lf Mf H f S).map g).sum ≤ φ (sweepEnd Lf Mf H f S) - φ S
  | 0, S, _ => by simp [sweep, sweepEnd]
  | f + 1, S, hS => by
    simp only [sweep, sweepEnd]
    split_ifs with h
    · rw [List.map_cons, List.sum_cons]
      have h1 := hstep S hS h
      have h2 := sweep_telescope Lf Mf H g φ hstep f (S + Lf S * Mf S) (by omega)
      linarith
    · simp

/-! Pure-real steps of the per-terrace analysis (`s = s₀`, `n = N - 1`, `u = 2S - 1 + L x`). -/

lemma tr_north {N n S L M x : ℝ} (hn : n = N - 1) (hS : 1 ≤ S) (hL : 1 ≤ L) (hM : 1 ≤ M)
    (hroom : 2 * S + 2 * (L * M) ≤ N) (hx0 : 0 < x) (hxM : x < M + 1 / 2) :
    0 ≤ 2 * S - 1 + L * x ∧ 2 * S - 1 + L * x ≤ n := by
  have hLx : L * x ≤ L * (M + 1 / 2) := mul_le_mul_of_nonneg_left hxM.le (by linarith)
  have : L * (M + 1 / 2) ≤ 2 * (L * M) := by nlinarith
  constructor <;> nlinarith

lemma tr_sq {s N n u x : ℝ} (hs : 0 < s) (hn : n = N - 1) (hN : 2 ≤ N) (hu0 : 0 ≤ u) (hu : u ≤ n)
    (hxeq : n ^ 2 * x ^ 2 = s * N * u * (2 * n - u)) : s * u ≤ x ^ 2 := by
  have hn1 : 1 ≤ n := by linarith
  have hnn : n * n ≤ N * (2 * n - u) := by nlinarith
  have h1 : s * n ^ 2 * u ≤ s * N * u * (2 * n - u) := by
    have := mul_le_mul_of_nonneg_left hnn (mul_nonneg hs.le hu0)
    nlinarith
  have h2 : n ^ 2 * (s * u) ≤ n ^ 2 * x ^ 2 := by nlinarith
  exact le_of_mul_le_mul_left h2 (by positivity)

lemma tr_big {s S L x : ℝ} (hs : 2.72 < s) (hS : 1 ≤ S) (hL : 1 ≤ L) (hx0 : 0 < x)
    (hx2 : s * (2 * S - 1 + L * x) ≤ x ^ 2) : 3.4 < x := by
  have hxx : x ≤ L * x := le_mul_of_one_le_left hx0.le hL
  have : 2.72 * (1 + x) ≤ x ^ 2 := by nlinarith
  nlinarith

lemma tr_cprime {s S L M x : ℝ} (hs : 2.72 < s) (hS : 1 ≤ S) (hL : 1 ≤ L) (hx : 3.4 < x)
    (hx2 : s * (2 * S - 1 + L * x) ≤ x ^ 2) (hxM : x < M + 1 / 2) (hMx : M ≤ x + 1 / 2) :
    (3 / 2) * (S + L * M) ≤ M ^ 2 := by
  have hS1 : (0 : ℝ) ≤ S - 1 := by linarith
  have hL1' : (0 : ℝ) ≤ L - 1 := by linarith
  have hc : (0 : ℝ) ≤ (s - 3 / 2) * x - 3 / 4 := by nlinarith
  have key : (3 / 2) * (S + L * (x + 1 / 2)) ≤ (x - 1 / 2) ^ 2 := by
    nlinarith [mul_nonneg hS1 (by linarith : (0 : ℝ) ≤ 2 * s - 3 / 2), mul_nonneg hL1' hc,
      mul_nonneg (by linarith : (0 : ℝ) ≤ s - 5 / 2) (by linarith : (0 : ℝ) ≤ x)]
  have hLM : L * M ≤ L * (x + 1 / 2) := mul_le_mul_of_nonneg_left hMx (by linarith)
  have hM2 : (x - 1 / 2) ^ 2 ≤ M ^ 2 := pow_le_pow_left₀ (by linarith) (by linarith) 2
  nlinarith

lemma tr_ymax {s N n S y : ℝ} (hs : 0 < s) (hn : n = N - 1) (hN : 2 ≤ N) (hy0 : 0 < y)
    (hyeq : n ^ 2 * y ^ 2 = s * N * (2 * S - 1 + y) * (2 * n - (2 * S - 1 + y))) :
    y ≤ Real.sqrt (s * N) := by
  have hn1 : 1 ≤ n := by linarith
  rw [Real.le_sqrt hy0.le (by positivity)]
  have h1 : (2 * S - 1 + y) * (2 * n - (2 * S - 1 + y)) ≤ n ^ 2 := by
    nlinarith [sq_nonneg (n - (2 * S - 1 + y))]
  have h2 : n ^ 2 * y ^ 2 ≤ n ^ 2 * (s * N) := by
    rw [hyeq]
    have := mul_le_mul_of_nonneg_left h1 (by positivity : (0 : ℝ) ≤ s * N)
    nlinarith
  exact le_of_mul_le_mul_left h2 (by positivity)

lemma tr_xy {s N n S L x y : ℝ} (hs : 0 < s) (hn : n = N - 1) (hN : 2 ≤ N) (hS : 1 ≤ S)
    (hL : 1 ≤ L) (hx0 : 0 < x) (hy0 : 0 < y) (hu : 2 * S - 1 + L * x ≤ n)
    (hxeq : n ^ 2 * x ^ 2 = s * N * (2 * S - 1 + L * x) * (2 * n - (2 * S - 1 + L * x)))
    (hyeq : n ^ 2 * y ^ 2 = s * N * (2 * S - 1 + y) * (2 * n - (2 * S - 1 + y))) : y ≤ x := by
  by_contra hlt
  rw [not_le] at hlt
  have hsN : 0 < s * N := by positivity
  have hGx : 0 ≤ n ^ 2 * x ^ 2 - s * N * (2 * S - 1 + x) * (2 * n - (2 * S - 1 + x)) := by
    rw [hxeq]
    have hd1 : 0 ≤ L * x - x := by nlinarith
    have hd2 : 0 ≤ 2 * n - (2 * S - 1 + L * x) - (2 * S - 1 + x) := by nlinarith
    have : 0 ≤ s * N * ((L * x - x) * (2 * n - (2 * S - 1 + L * x) - (2 * S - 1 + x))) :=
      mul_nonneg hsN.le (mul_nonneg hd1 hd2)
    nlinarith
  have hP : 0 < s * N * (2 * S - 1) * (2 * n - 2 * S + 1) := by
    have h1 : 0 < 2 * S - 1 := by linarith
    have h2 : 0 < 2 * n - 2 * S + 1 := by nlinarith
    exact mul_pos (mul_pos hsN h1) h2
  have hAy : 0 < (n ^ 2 + s * N) * y - s * N * (2 * n - 4 * S + 2) := by
    have e : y * ((n ^ 2 + s * N) * y - s * N * (2 * n - 4 * S + 2)) =
        s * N * (2 * S - 1) * (2 * n - 2 * S + 1) := by linear_combination hyeq
    rw [← e] at hP
    exact pos_of_mul_pos_right hP hy0.le
  have hneg : 0 < (y - x) * ((n ^ 2 + s * N) * (x + y) - s * N * (2 * n - 4 * S + 2)) := by
    apply mul_pos (by linarith)
    have : 0 ≤ (n ^ 2 + s * N) * x := by positivity
    linarith
  have e2 : n ^ 2 * x ^ 2 - s * N * (2 * S - 1 + x) * (2 * n - (2 * S - 1 + x)) =
      -((y - x) * ((n ^ 2 + s * N) * (x + y) - s * N * (2 * n - 4 * S + 2))) := by
    linear_combination hyeq
  linarith

lemma tr_xy2 {s N n S L x y : ℝ} (hs : 0 < s) (hs3 : s < 2.75) (hn : n = N - 1) (hN : 2 ≤ N)
    (hS : 1 ≤ S) (hL : 1 ≤ L) (hx0 : 0 < x) (hy0 : 0 < y) (hxy : y ≤ x)
    (hxeq : n ^ 2 * x ^ 2 = s * N * (2 * S - 1 + L * x) * (2 * n - (2 * S - 1 + L * x)))
    (hyeq : n ^ 2 * y ^ 2 = s * N * (2 * S - 1 + y) * (2 * n - (2 * S - 1 + y))) :
    x ≤ y + 11 * L := by
  have hn1 : 1 ≤ n := by linarith
  have hsN : 0 < s * N := by positivity
  have hd : n ^ 2 * x ^ 2 - n ^ 2 * y ^ 2 ≤ 2 * s * N * n * (L * x) := by
    rw [hxeq, hyeq]
    have hd1 : 0 ≤ L * x - y := by nlinarith
    have hd2 : 2 * n - (2 * S - 1 + L * x) - (2 * S - 1 + y) ≤ 2 * n := by nlinarith
    have h3 : (L * x - y) * (2 * n - (2 * S - 1 + L * x) - (2 * S - 1 + y)) ≤ (L * x - y) * (2 * n) :=
      mul_le_mul_of_nonneg_left hd2 hd1
    have h4 : (L * x - y) * (2 * n) ≤ (L * x) * (2 * n) := by nlinarith
    have h5 := mul_le_mul_of_nonneg_left (h3.trans h4) hsN.le
    have e : s * N * (2 * S - 1 + L * x) * (2 * n - (2 * S - 1 + L * x)) -
        s * N * (2 * S - 1 + y) * (2 * n - (2 * S - 1 + y)) =
        s * N * ((L * x - y) * (2 * n - (2 * S - 1 + L * x) - (2 * S - 1 + y))) := by ring
    rw [e]
    linarith
  have hd' : n ^ 2 * (x ^ 2 - y ^ 2) ≤ n ^ 2 * (11 * L * x) := by
    have hLx : 0 ≤ L * x := by positivity
    have : 2 * s * N * n * (L * x) ≤ n ^ 2 * (11 * L * x) := by
      have hN2 : N ≤ 2 * n := by linarith
      have h6a : 2 * s * N * n ≤ 2 * s * (2 * n) * n := by
        have : 0 ≤ 2 * s * n := by positivity
        nlinarith
      have h6 : 2 * s * N * n ≤ 11 * n ^ 2 := by nlinarith
      nlinarith
    nlinarith
  have hd'' : x ^ 2 - y ^ 2 ≤ 11 * L * x := le_of_mul_le_mul_left hd' (by positivity)
  by_contra hc
  rw [not_le] at hc
  nlinarith

/-- **Per-terrace bounds** for an accepted northern terrace `(S, L, M)`:
`M² ≥ (3/2)(S + L M)` and `M ≤ L (6 Y_max^{1/3} + 24)`. -/
theorem terrace_bounds (N S : ℕ) (hN : 2 ≤ N) (hS : 1 ≤ S)
    (hacc : S - 1 + Lrule N S * Mrule N S ≤ Hroom N) :
    (3 / 2 : ℝ) * (S + Lrule N S * Mrule N S) ≤ (Mrule N S : ℝ) ^ 2 ∧
      (Mrule N S : ℝ) ≤ Lrule N S * (6 * cbrt (Ymax N) + 24) := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hs0 : 0 < s0 := by linarith
  have hH := Hroom_le N hN
  have hL1 : 1 ≤ Lrule N S := le_max_left _ _
  have hM1 : 1 ≤ Mrule N S := le_max_left _ _
  have hroomN : 2 * S + 2 * (Lrule N S * Mrule N S) ≤ N := by omega
  have hSN : 2 * S ≤ N := by omega
  have hNr : (2 : ℝ) ≤ N := by exact_mod_cast hN
  have hSr : (1 : ℝ) ≤ S := by exact_mod_cast hS
  have hLr : (1 : ℝ) ≤ Lrule N S := by exact_mod_cast hL1
  have hMr : (1 : ℝ) ≤ Mrule N S := by exact_mod_cast hM1
  have hroomr : 2 * (S : ℝ) + 2 * ((Lrule N S : ℝ) * Mrule N S) ≤ N := by exact_mod_cast hroomN
  obtain ⟨hx0, hxeq⟩ := mstar_spec N S (Lrule N S) hN hS hSN
  obtain ⟨hy0, hyeq⟩ := mstar_spec N S 1 hN hS hSN
  have hLdef' : Lrule N S = max 1 ⌊cbrt (mstar N S 1) ^ 2 / 4⌋₊ := rfl
  have hMdef' : Mrule N S = max 1 ⌊mstar N S (Lrule N S) + 1 / 2⌋₊ := rfl
  have hMfl : ⌊mstar N S (Lrule N S) + 1 / 2⌋₊ ≤ Mrule N S := by rw [hMdef']; exact le_max_right _ _
  have hxyL : Lrule N S = 1 → mstar N S (Lrule N S) = mstar N S 1 := fun h => by rw [h]
  generalize mstar N S (Lrule N S) = x at hx0 hxeq hMdef' hMfl hxyL
  generalize mstar N S 1 = y at hy0 hyeq hLdef' hxyL
  generalize Lrule N S = L at hL1 hLr hroomN hroomr hxeq hLdef' hMdef' hxyL ⊢
  generalize Mrule N S = M at hM1 hMr hroomN hroomr hMdef' hMfl ⊢
  simp only [Nat.cast_one, one_mul] at hyeq
  have hxM : x < M + 1 / 2 := by
    have h1 := Nat.lt_floor_add_one (x + 1 / 2)
    have : (⌊x + 1 / 2⌋₊ : ℝ) ≤ M := by exact_mod_cast hMfl
    linarith
  obtain ⟨hu0, hu⟩ := tr_north (n := (N : ℝ) - 1) rfl hSr hLr hMr hroomr hx0 hxM
  have hx2 := tr_sq hs0 rfl hNr hu0 hu hxeq
  have hx34 := tr_big hs1 hSr hLr hx0 hx2
  have hfl3 : 3 ≤ ⌊x + 1 / 2⌋₊ := Nat.le_floor (by push_cast; linarith)
  have hMeq : M = ⌊x + 1 / 2⌋₊ := by rw [hMdef']; exact max_eq_right (by omega)
  have hMx : (M : ℝ) ≤ x + 1 / 2 := by rw [hMeq]; exact Nat.floor_le (by linarith)
  refine ⟨tr_cprime hs1 hSr hLr hx34 hx2 hxM hMx, ?_⟩
  have hyY : y ≤ Ymax N := tr_ymax hs0 rfl hNr hy0 hyeq
  have hxy := tr_xy hs0 rfl hNr hSr hLr hx0 hy0 hu hxeq hyeq
  have hxy2 := tr_xy2 hs0 (by linarith) rfl hNr hSr hLr hx0 hy0 hxy hxeq hyeq
  have hc0 : 0 ≤ cbrt y := cbrt_nonneg hy0.le
  have hcY : cbrt y ≤ cbrt (Ymax N) := cbrt_mono hy0.le hyY
  have hcube : cbrt y ^ 3 = y := cbrt_cube hy0.le
  have hcY0 : 0 ≤ cbrt (Ymax N) := cbrt_nonneg (Ymax_nonneg N)
  by_cases hfl : ⌊cbrt y ^ 2 / 4⌋₊ ≤ 1
  · have hL : L = 1 := by rw [hLdef']; omega
    have hxy1 : x = y := hxyL hL
    have hlt := Nat.lt_floor_add_one (cbrt y ^ 2 / 4)
    have hfl' : (⌊cbrt y ^ 2 / 4⌋₊ : ℝ) ≤ 1 := by exact_mod_cast hfl
    have hc8 : cbrt y ^ 2 < 8 := by linarith
    have hy512 : y ^ 2 < 512 := by
      rw [← hcube]
      have : (cbrt y ^ 2) ^ 3 < 8 ^ 3 := pow_lt_pow_left₀ hc8 (by positivity) (by norm_num)
      calc (cbrt y ^ 3) ^ 2 = (cbrt y ^ 2) ^ 3 := by ring
        _ < 8 ^ 3 := this
        _ = 512 := by norm_num
    have hy23 : y < 23 := by
      by_contra h
      rw [not_lt] at h
      have := mul_le_mul h h (by norm_num) (by linarith)
      linarith
    rw [hL]
    push_cast
    linarith
  · rw [not_le] at hfl
    have hL : L = ⌊cbrt y ^ 2 / 4⌋₊ := by rw [hLdef']; omega
    have hL2 : (2 : ℝ) ≤ L := by rw [hL]; exact_mod_cast hfl
    have hlt := Nat.lt_floor_add_one (cbrt y ^ 2 / 4)
    rw [← hL] at hlt
    have hc6 : cbrt y ^ 2 ≤ 6 * L := by linarith
    have hy6 : y ≤ cbrt (Ymax N) * (6 * L) := by
      rw [← hcube, show cbrt y ^ 3 = cbrt y * cbrt y ^ 2 by ring]
      exact mul_le_mul hcY hc6 (by positivity) hcY0
    linarith

/-- **U6(c), northern sums.** With `A = 6 Y_max^{1/3} + 24`:
`√(3/2) ∑_t L_t ≤ 2(√S_end - 1)` and `√(3/2) ∑_t M_t ≤ 2A(√S_end - 1)`, `S_end ≤ N/2`. -/
theorem north_sums (N : ℕ) (hN : 2 ≤ N) :
    ((north N).map (fun t => (t.2.1 : ℝ))).sum * Real.sqrt (3 / 2) ≤
        2 * (Real.sqrt (Send N) - 1) ∧
      ((north N).map (fun t => (t.2.2 : ℝ))).sum * Real.sqrt (3 / 2) ≤
        2 * (6 * cbrt (Ymax N) + 24) * (Real.sqrt (Send N) - 1) := by
  have hc0 : 0 ≤ cbrt (Ymax N) := cbrt_nonneg (Ymax_nonneg N)
  have hr0 : 0 ≤ Real.sqrt (3 / 2) := Real.sqrt_nonneg _
  constructor
  · have h := sweep_telescope (Lrule N) (Mrule N) (Hroom N)
      (fun t => (t.2.1 : ℝ) * Real.sqrt (3 / 2)) (fun S => 2 * Real.sqrt S)
      (fun S hS hacc => by
        obtain ⟨h1, _⟩ := terrace_bounds N S hN hS hacc
        have := sqrt_step (by exact_mod_cast hS : (1 : ℝ) ≤ S) (Nat.cast_nonneg (Lrule N S))
          (Nat.cast_nonneg (Mrule N S)) h1
        push_cast
        linarith) N 1 le_rfl
    rw [List.sum_map_mul_right] at h
    simp only [Nat.cast_one, Real.sqrt_one] at h
    unfold Send north
    linarith
  · have h := sweep_telescope (Lrule N) (Mrule N) (Hroom N)
      (fun t => (t.2.2 : ℝ) * Real.sqrt (3 / 2))
      (fun S => 2 * (6 * cbrt (Ymax N) + 24) * Real.sqrt S)
      (fun S hS hacc => by
        obtain ⟨h1, h2⟩ := terrace_bounds N S hN hS hacc
        have h3 := sqrt_step (by exact_mod_cast hS : (1 : ℝ) ≤ S) (Nat.cast_nonneg (Lrule N S))
          (Nat.cast_nonneg (Mrule N S)) h1
        have h4 : (Mrule N S : ℝ) * Real.sqrt (3 / 2) ≤
            (Lrule N S * (6 * cbrt (Ymax N) + 24)) * Real.sqrt (3 / 2) :=
          mul_le_mul_of_nonneg_right h2 hr0
        push_cast
        nlinarith) N 1 le_rfl
    rw [List.sum_map_mul_right] at h
    simp only [Nat.cast_one, Real.sqrt_one] at h
    unfold Send north
    linarith

/-! ## Part E: `∑_t M_t ≤ C N^{2/3}` -/

lemma Send_le (N : ℕ) (hN : 2 ≤ N) : 2 * Send N ≤ N := by
  have h1 := sweepEnd_le (Lrule N) (Mrule N) (Hroom N) N 1 (by omega)
  have h2 := Hroom_le N hN
  unfold Send; omega

lemma rpow_six (N : ℕ) (hN : 1 ≤ N) :
    1 ≤ (N : ℝ) ^ ((1 : ℝ) / 6) ∧ Real.sqrt N = ((N : ℝ) ^ ((1 : ℝ) / 6)) ^ 3 ∧
      (N : ℝ) ^ ((2 : ℝ) / 3) = ((N : ℝ) ^ ((1 : ℝ) / 6)) ^ 4 := by
  have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  refine ⟨Real.one_le_rpow hN1 (by norm_num), ?_, ?_⟩
  · rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul hN0]; norm_num
  · rw [← Real.rpow_natCast, ← Real.rpow_mul hN0]; norm_num

lemma cbrt_Ymax_le (N : ℕ) : cbrt (Ymax N) ≤ 5 / 4 * (N : ℝ) ^ ((1 : ℝ) / 6) := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hs0 : (0 : ℝ) ≤ s0 := by linarith
  have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have e : cbrt (Ymax N) = s0 ^ ((1 : ℝ) / 6) * (N : ℝ) ^ ((1 : ℝ) / 6) := by
    unfold cbrt Ymax
    rw [Real.sqrt_eq_rpow, ← Real.rpow_mul (by positivity), Real.mul_rpow hs0 hN0]; norm_num
  have hs6 : s0 ^ ((1 : ℝ) / 6) ≤ 5 / 4 := by
    have h1 : s0 ≤ (5 / 4 : ℝ) ^ ((6 : ℕ) : ℝ) := by
      rw [Real.rpow_natCast]; norm_num; linarith
    calc s0 ^ ((1 : ℝ) / 6) ≤ ((5 / 4 : ℝ) ^ ((6 : ℕ) : ℝ)) ^ ((1 : ℝ) / 6) :=
          Real.rpow_le_rpow hs0 h1 (by norm_num)
      _ = 5 / 4 := by rw [← Real.rpow_mul (by norm_num)]; norm_num
  rw [e]
  exact mul_le_mul_of_nonneg_right hs6 (Real.rpow_nonneg hN0 _)

/-- **U6(c), north.** `K_north = ∑_t L_t ≤ 1.16 √N` and `∑_t M_t ≤ 37 N^{2/3}` over the northern
terraces (the southern ones are the same). -/
theorem north_bounds (N : ℕ) (hN : 2 ≤ N) :
    ((north N).map (fun t => (t.2.1 : ℝ))).sum ≤ 1.16 * Real.sqrt N ∧
      ((north N).map (fun t => (t.2.2 : ℝ))).sum ≤ 37 * (N : ℝ) ^ ((2 : ℝ) / 3) := by
  obtain ⟨hL, hM⟩ := north_sums N hN
  obtain ⟨ht1, hsq, h23⟩ := rpow_six N (by omega)
  have hc := cbrt_Ymax_le N
  have hc0 : 0 ≤ cbrt (Ymax N) := cbrt_nonneg (Ymax_nonneg N)
  set t := (N : ℝ) ^ ((1 : ℝ) / 6)
  have hSe : (2 * Send N : ℝ) ≤ N := by exact_mod_cast Send_le N hN
  have hsqN : 0 ≤ Real.sqrt N := Real.sqrt_nonneg _
  have hSq : Real.sqrt (Send N) ≤ 0.7072 * Real.sqrt N := by
    rw [Real.sqrt_le_left]
    · rw [mul_pow, Real.sq_sqrt (Nat.cast_nonneg N)]; nlinarith
    · positivity
  have hr : (1.22 : ℝ) ≤ Real.sqrt (3 / 2) := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  have hS1 : 0 ≤ ((north N).map (fun t => (t.2.1 : ℝ))).sum :=
    List.sum_nonneg (by intro a ha; obtain ⟨b, _, rfl⟩ := List.mem_map.mp ha; positivity)
  have hS2 : 0 ≤ ((north N).map (fun t => (t.2.2 : ℝ))).sum :=
    List.sum_nonneg (by intro a ha; obtain ⟨b, _, rfl⟩ := List.mem_map.mp ha; positivity)
  have hsqS : 0 ≤ Real.sqrt (Send N) := Real.sqrt_nonneg _
  constructor
  · nlinarith
  · have hA : 6 * cbrt (Ymax N) + 24 ≤ 31.5 * t := by nlinarith
    have h1 : ((north N).map (fun t => (t.2.2 : ℝ))).sum * 1.22 ≤
        2 * (6 * cbrt (Ymax N) + 24) * (0.7072 * Real.sqrt N) := by
      have := mul_le_mul_of_nonneg_left hr hS2
      have h2 : 2 * (6 * cbrt (Ymax N) + 24) * (Real.sqrt (Send N) - 1) ≤
          2 * (6 * cbrt (Ymax N) + 24) * (0.7072 * Real.sqrt N) :=
        mul_le_mul_of_nonneg_left (by linarith) (by positivity)
      linarith
    rw [h23]
    rw [hsq] at h1
    have h3 : 2 * (6 * cbrt (Ymax N) + 24) * (0.7072 * t ^ 3) ≤ 2 * (31.5 * t) * (0.7072 * t ^ 3) :=
      mul_le_mul_of_nonneg_right (by linarith) (by positivity)
    nlinarith

/-- `q = ⌊R / L_eq⌋ ≤ (3/2) Y_max + 1`. -/
lemma band_q_le (N : ℕ) (hN : 2 ≤ N) : ((Rb N / Leq N : ℕ) : ℝ) ≤ 3 / 2 * Ymax N + 1 := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hN2 : (2 : ℝ) ≤ N := by exact_mod_cast hN
  have hY : 0 < Ymax N := Real.sqrt_pos.mpr (mul_pos (by linarith) (by linarith))
  set R := Rb N
  set k := ⌊(R : ℝ) / Ymax N + 1 / 2⌋₊
  have hLeq : Leq N = min (max 1 k) R := rfl
  rcases le_total (max 1 k) R with h | h
  · have hL : Leq N = max 1 k := by rw [hLeq]; exact min_eq_left h
    rw [hL]
    have hL1 : 1 ≤ max 1 k := le_max_left _ _
    have hk := Nat.lt_floor_add_one ((R : ℝ) / Ymax N + 1 / 2)
    have hkL : (k : ℝ) ≤ (max 1 k : ℕ) := by exact_mod_cast le_max_right 1 k
    have hL1r : (1 : ℝ) ≤ (max 1 k : ℕ) := by exact_mod_cast hL1
    have hRY : (R : ℝ) < Ymax N * (3 / 2 * (max 1 k : ℕ)) := by
      have : (R : ℝ) / Ymax N < (max 1 k : ℕ) + 1 / 2 := by linarith
      rw [div_lt_iff₀ hY] at this
      nlinarith
    have hdm : ((R / max 1 k : ℕ) : ℝ) * (max 1 k : ℕ) ≤ R := by
      exact_mod_cast Nat.div_mul_le_self R (max 1 k)
    have : ((R / max 1 k : ℕ) : ℝ) * (max 1 k : ℕ) < (3 / 2 * Ymax N) * (max 1 k : ℕ) := by
      nlinarith
    have := lt_of_mul_lt_mul_right this (by positivity)
    linarith
  · have hL : Leq N = R := by rw [hLeq]; exact min_eq_right h
    rw [hL]
    rcases Nat.eq_zero_or_pos R with h0 | h0
    · rw [h0]; simp; positivity
    · rw [Nat.div_self h0]; push_cast; linarith

/-- `∑` over the blocks of `X_N` (north terraces, the at most two band runs, south terraces)
of the block population, bounded by `2 ∑_north M_t + q + (q + 1)`; every maximal run of equal
populations is a union of consecutive blocks, so `∑_{runs} M ≤ blockSum`. -/
def blockSum (N : ℕ) : ℝ :=
  2 * ((north N).map (fun t => (t.2.2 : ℝ))).sum + 2 * ((Rb N / Leq N : ℕ) : ℝ) + 1

/-- **U6(c).** `∑_t M_t ≤ blockSum N ≤ 83 N^{2/3}` for all `N ≥ 2`. -/
theorem blockSum_le (N : ℕ) (hN : 2 ≤ N) : blockSum N ≤ 83 * (N : ℝ) ^ ((2 : ℝ) / 3) := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  obtain ⟨_, hM⟩ := north_bounds N hN
  have hq := band_q_le N hN
  obtain ⟨ht1, hsq, h23⟩ := rpow_six N (by omega)
  set t := (N : ℝ) ^ ((1 : ℝ) / 6)
  have hY : Ymax N ≤ 1.75 * Real.sqrt N := by
    unfold Ymax
    rw [Real.sqrt_le_left]
    · rw [mul_pow, Real.sq_sqrt (Nat.cast_nonneg N)]
      have : (0 : ℝ) ≤ N := Nat.cast_nonneg N
      nlinarith
    · positivity
  rw [hsq] at hY
  rw [h23] at hM ⊢
  have ht3 : t ^ 3 ≤ t ^ 4 := pow_le_pow_right₀ ht1 (by norm_num)
  have ht4 : 1 ≤ t ^ 4 := one_le_pow₀ ht1
  unfold blockSum
  nlinarith

/-! ## Part F: U0(c) (terrace envelope) and U0(b) on the northern terraces

For an accepted terrace `(S, L, M)` and its ring `j < L`, `u_j = 2S - 1 + (2j+1)M`,
`Y_j² = F(u_j) = s₀ N u_j (2n - u_j)/n²`. -/

/-- Pure-real envelope: `|n²M² - s₀N u_j(2n-u_j)| ≤ n²(M + ½) + 2 s₀ N n M (L - 1)`. -/
lemma env_real {s0 N n S L M x j ub ux uj : ℝ} (hn : n = N - 1) (hN : 2 ≤ N) (hs0 : 0 < s0)
    (hS : 1 ≤ S) (hL : 1 ≤ L) (hM : 1 ≤ M) (hx0 : 0 < x) (hxM : x < M + 1 / 2)
    (hMx : M ≤ x + 1 / 2) (hroom : 2 * S + 2 * (L * M) ≤ N) (hj0 : 0 ≤ j) (hjL : j ≤ L - 1)
    (hsL : s0 * N * L ≤ n * (M + 1 / 2))
    (hub : ub = 2 * S - 1 + L * M) (hux : ux = 2 * S - 1 + L * x)
    (huj : uj = 2 * S - 1 + (2 * j + 1) * M)
    (hxeq : n ^ 2 * x ^ 2 = s0 * N * ux * (2 * n - ux)) :
    |n ^ 2 * M ^ 2 - s0 * N * uj * (2 * n - uj)| ≤ n ^ 2 * (M + 1 / 2) + 2 * s0 * N * n * M * (L - 1) := by
  have hn1 : 1 ≤ n := by linarith
  have hsN : 0 < s0 * N := by positivity
  have hLx : L * x ≤ L * (M + 1 / 2) := mul_le_mul_of_nonneg_left hxM.le (by linarith)
  have hLM1 : L * (M + 1 / 2) ≤ 2 * (L * M) := by nlinarith
  have hLM0 : 0 ≤ L * M := by positivity
  have hLx0 : 0 ≤ L * x := by positivity
  have hub0 : 0 ≤ ub := by rw [hub]; linarith
  have hubn : ub ≤ n := by rw [hub]; linarith
  have hux0 : 0 ≤ ux := by rw [hux]; linarith
  have huxn : ux ≤ n := by rw [hux]; linarith
  have hj2 : (2 * j + 1) * M ≤ (2 * L - 1) * M := mul_le_mul_of_nonneg_right (by linarith) (by linarith)
  have hj3 : 0 ≤ (2 * j + 1) * M := by positivity
  have huj0 : 0 ≤ uj := by rw [huj]; linarith
  have hujn : uj ≤ n := by rw [huj]; linarith
  -- part (i)
  have e1 : n ^ 2 * M ^ 2 - s0 * N * ub * (2 * n - ub) =
      (M - x) * (n ^ 2 * (M + x) - s0 * N * L * (2 * n - ub - ux)) := by
    rw [hub, hux]; rw [hux] at hxeq; linear_combination hxeq
  have hW0 : 0 ≤ 2 * n - ub - ux := by linarith
  have hW1 : 2 * n - ub - ux ≤ 2 * n := by linarith
  have hT0 : 0 ≤ s0 * N * L * (2 * n - ub - ux) := mul_nonneg (by positivity) hW0
  have hT1 : s0 * N * L * (2 * n - ub - ux) ≤ n * (M + 1 / 2) * (2 * n) := by
    have h1 : s0 * N * L * (2 * n - ub - ux) ≤ s0 * N * L * (2 * n) :=
      mul_le_mul_of_nonneg_left hW1 (by positivity)
    have h2 : s0 * N * L * (2 * n) ≤ n * (M + 1 / 2) * (2 * n) :=
      mul_le_mul_of_nonneg_right hsL (by linarith)
    linarith
  have hP0 : 0 ≤ n ^ 2 * (M + x) := by positivity
  have hP1 : n ^ 2 * (M + x) ≤ n ^ 2 * (2 * M + 1) :=
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  have hDabs : |n ^ 2 * (M + x) - s0 * N * L * (2 * n - ub - ux)| ≤ n ^ 2 * (2 * M + 1) := by
    rw [abs_le]; constructor <;> nlinarith
  have hA1 : |n ^ 2 * M ^ 2 - s0 * N * ub * (2 * n - ub)| ≤ n ^ 2 * (M + 1 / 2) := by
    rw [e1, abs_mul]
    have h1 : |M - x| ≤ 1 / 2 := abs_le.mpr ⟨by linarith, by linarith⟩
    calc |M - x| * |n ^ 2 * (M + x) - s0 * N * L * (2 * n - ub - ux)|
        ≤ 1 / 2 * (n ^ 2 * (2 * M + 1)) := mul_le_mul h1 hDabs (abs_nonneg _) (by norm_num)
      _ = n ^ 2 * (M + 1 / 2) := by ring
  -- part (ii)
  have e2 : s0 * N * ub * (2 * n - ub) - s0 * N * uj * (2 * n - uj) =
      s0 * N * ((ub - uj) * (2 * n - ub - uj)) := by ring
  have e3 : ub - uj = M * (L - 1 - 2 * j) := by rw [hub, huj]; ring
  have hd : |ub - uj| ≤ M * (L - 1) := by
    rw [e3, abs_le]
    have h1 : 0 ≤ M * j := mul_nonneg (by linarith) hj0
    have h2 : 0 ≤ M * (L - 1 - j) := mul_nonneg (by linarith) (by linarith)
    constructor <;> linarith
  have hV : |2 * n - ub - uj| ≤ 2 * n := abs_le.mpr ⟨by linarith, by linarith⟩
  have hA2 : |s0 * N * ub * (2 * n - ub) - s0 * N * uj * (2 * n - uj)| ≤
      2 * s0 * N * n * M * (L - 1) := by
    rw [e2, abs_mul, abs_of_pos hsN, abs_mul]
    have h0 : 0 ≤ M * (L - 1) := mul_nonneg (by linarith) (by linarith)
    have := mul_le_mul hd hV (abs_nonneg _) h0
    have h3 : s0 * N * (|ub - uj| * |2 * n - ub - uj|) ≤ s0 * N * (M * (L - 1) * (2 * n)) :=
      mul_le_mul_of_nonneg_left this hsN.le
    linarith
  have e4 : n ^ 2 * M ^ 2 - s0 * N * uj * (2 * n - uj) =
      (n ^ 2 * M ^ 2 - s0 * N * ub * (2 * n - ub)) +
        (s0 * N * ub * (2 * n - ub) - s0 * N * uj * (2 * n - uj)) := by ring
  rw [e4]
  exact (abs_add_le _ _).trans (by linarith)

/-- `x ≥ 3.5` on every accepted terrace for `N ≥ 200` (from `x² ≥ F(1 + x)`). -/
lemma tr_big2 {s0 N n S L x : ℝ} (hs : 2.72 < s0) (hn : n = N - 1) (hN : 200 ≤ N) (hS : 1 ≤ S)
    (hL : 1 ≤ L) (hx0 : 0 < x) (hu : 2 * S - 1 + L * x ≤ n)
    (hxeq : n ^ 2 * x ^ 2 = s0 * N * (2 * S - 1 + L * x) * (2 * n - (2 * S - 1 + L * x))) :
    3.5 ≤ x := by
  by_contra hlt
  rw [not_le] at hlt
  have hn1 : 199 ≤ n := by linarith
  have hxx : x ≤ L * x := le_mul_of_one_le_left hx0.le hL
  have h1 : 0 ≤ (2 * S - 1 + L * x) - (1 + x) := by linarith
  have h2 : 0 ≤ 2 * n - (2 * S - 1 + L * x) - (1 + x) := by linarith
  have hsN : 0 ≤ s0 * N := by positivity
  have hF : s0 * N * ((1 + x) * (2 * n - (1 + x))) ≤ n ^ 2 * x ^ 2 := by
    rw [hxeq]
    have := mul_nonneg hsN (mul_nonneg h1 h2)
    nlinarith
  have hNn : n ≤ N := by linarith
  have h3 : 2.72 * n * ((1 + x) * (2 * n - 4.5)) ≤ s0 * N * ((1 + x) * (2 * n - (1 + x))) := by
    have ha : 0 ≤ (1 + x) * (2 * n - 4.5) := by nlinarith
    have hb : (1 + x) * (2 * n - 4.5) ≤ (1 + x) * (2 * n - (1 + x)) :=
      mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    have hc : 2.72 * n ≤ s0 * N := by nlinarith
    calc 2.72 * n * ((1 + x) * (2 * n - 4.5)) ≤ s0 * N * ((1 + x) * (2 * n - 4.5)) :=
          mul_le_mul_of_nonneg_right hc ha
      _ ≤ s0 * N * ((1 + x) * (2 * n - (1 + x))) := mul_le_mul_of_nonneg_left hb hsN
  have h4 : 2.72 * ((1 + x) * (2 * n - 4.5)) ≤ n * x ^ 2 := by
    have : n * (2.72 * ((1 + x) * (2 * n - 4.5))) ≤ n * (n * x ^ 2) := by nlinarith
    exact le_of_mul_le_mul_left this (by linarith)
  nlinarith [mul_pos hx0 (by linarith : (0 : ℝ) < 3.5 - x)]

/-- The `L ≥ 2` branch: `M ≥ 23` and `L ≤ cbrt(M + ½)²/4`. -/
lemma tr_Lbig {x y : ℝ} {L M : ℕ} (hy0 : 0 < y) (hxy : y ≤ x) (hxM : x < M + 1 / 2)
    (hL : L = ⌊cbrt y ^ 2 / 4⌋₊) (hL2 : 2 ≤ L) :
    (23 : ℝ) ≤ M ∧ (L : ℝ) ≤ cbrt (M + 1 / 2) ^ 2 / 4 := by
  have hc0 : 0 ≤ cbrt y := cbrt_nonneg hy0.le
  have hcube : cbrt y ^ 3 = y := cbrt_cube hy0.le
  have hL2r : (2 : ℝ) ≤ L := by exact_mod_cast hL2
  have hLle : (L : ℝ) ≤ cbrt y ^ 2 / 4 := by rw [hL]; exact Nat.floor_le (by positivity)
  have hc2 : 8 ≤ cbrt y ^ 2 := by linarith
  have hy2 : 512 ≤ y ^ 2 := by
    rw [← hcube]
    have : (8 : ℝ) ^ 3 ≤ (cbrt y ^ 2) ^ 3 := pow_le_pow_left₀ (by norm_num) hc2 3
    calc (512 : ℝ) = 8 ^ 3 := by norm_num
      _ ≤ (cbrt y ^ 2) ^ 3 := this
      _ = (cbrt y ^ 3) ^ 2 := by ring
  have hy22 : 22.6 ≤ y := by nlinarith
  have hM23 : (23 : ℝ) ≤ M := by
    have h1 : (22 : ℝ) < M := by linarith
    have h2 : (22 : ℕ) < M := by exact_mod_cast h1
    exact_mod_cast h2
  have hcM : cbrt y ≤ cbrt (M + 1 / 2) := cbrt_mono hy0.le (by linarith)
  have hcM2 : cbrt y ^ 2 ≤ cbrt (M + 1 / 2) ^ 2 := pow_le_pow_left₀ hc0 hcM 2
  exact ⟨hM23, by linarith⟩

/-- `s₀ N L ≤ n (M + ½)` when `L ≤ w²/4`, `w³ = M + ½ ≥ 1`, `s₀ N ≤ 2.75 n`. -/
lemma tr_sL {s0N n L M w : ℝ} (hn : 0 < n) (hsn : s0N ≤ 2.75 * n) (_hs0 : 0 ≤ s0N) (hL0 : 0 ≤ L)
    (hLw : L ≤ w ^ 2 / 4) (hw0 : 0 ≤ w) (hw3 : w ^ 3 = M + 1 / 2) (hM : 1 ≤ M) :
    s0N * L ≤ n * (M + 1 / 2) := by
  have hw1 : 1 ≤ w := by
    by_contra h; rw [not_le] at h
    have : w ^ 3 < 1 ^ 3 := pow_lt_pow_left₀ h hw0 (by norm_num)
    linarith
  have h1 : s0N * L ≤ 2.75 * n * (w ^ 2 / 4) := mul_le_mul hsn hLw hL0 (by positivity)
  have h2 : 2.75 * (w ^ 2 / 4) ≤ w ^ 3 := by nlinarith
  rw [← hw3]; nlinarith

/-- The cubic inequality behind `δ ≤ 5/16` (notes Lemma 6):
for `w³ ≥ 23.5` and `0 ≤ s ≤ 2.75`, `2s(w²/4 - 1) + 1 + 1/46 ≤ (5/16)(w³ - 1/2)`. -/
lemma cubic_delta {w s : ℝ} (hw : 23.5 ≤ w ^ 3) (hw0 : 0 ≤ w) (_hs : 0 ≤ s) (hs2 : s ≤ 2.75) :
    2 * s * (w ^ 2 / 4 - 1) + 1 + 1 / 46 ≤ 5 / 16 * (w ^ 3 - 1 / 2) := by
  have hw2 : 2.86 ≤ w := by
    by_contra h
    rw [not_le] at h
    have : w ^ 3 < 2.86 ^ 3 := pow_lt_pow_left₀ h hw0 (by norm_num)
    norm_num at this; linarith
  have hw8 : 4 ≤ w ^ 2 := by nlinarith
  have h1 : 2 * s * (w ^ 2 / 4 - 1) ≤ 2 * 2.75 * (w ^ 2 / 4 - 1) :=
    mul_le_mul_of_nonneg_right (by linarith) (by linarith)
  nlinarith [sq_nonneg (w - 2.93), mul_nonneg (sq_nonneg (w - 2.93)) (by linarith : (0 : ℝ) ≤ w - 2.86)]

/-- `δ ≤ 5/16` in the `L ≥ 2` case: `n²(M + ½) + 2 s₀N n M (L - 1) ≤ n² (5/16) M²`. -/
lemma tr_delta {s0N n L M w : ℝ} (hn : 0 < n) (hsn : s0N ≤ 2.75 * n) (hs0 : 0 ≤ s0N)
    (hM : 23 ≤ M) (_hL : 2 ≤ L) (hLw : L ≤ w ^ 2 / 4) (hw0 : 0 ≤ w) (hw3 : w ^ 3 = M + 1 / 2) :
    n ^ 2 * (M + 1 / 2) + 2 * s0N * n * M * (L - 1) ≤ n ^ 2 * (5 / 16 * M ^ 2) := by
  set s := s0N / n with hs
  have hs' : s0N = s * n := by rw [hs]; field_simp
  have hsle : s ≤ 2.75 := by rw [hs, div_le_iff₀ hn]; linarith
  have hs0' : 0 ≤ s := by rw [hs]; positivity
  have hcub := cubic_delta (w := w) (s := s) (by rw [hw3]; linarith) hw0 hs0' hsle
  have hstep : 2 * s * (L - 1) + 1 + 1 / (2 * M) ≤ 5 / 16 * M := by
    have hLm : 2 * s * (L - 1) ≤ 2 * s * (w ^ 2 / 4 - 1) :=
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have hM46 : 1 / (2 * M) ≤ 1 / 46 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
    have : 5 / 16 * (w ^ 3 - 1 / 2) = 5 / 16 * M := by rw [hw3]; ring
    linarith
  rw [hs']
  have hMpos : 0 < M := by linarith
  have e : n ^ 2 * (M + 1 / 2) + 2 * (s * n) * n * M * (L - 1) =
      n ^ 2 * M * (2 * s * (L - 1) + 1 + 1 / (2 * M)) := by field_simp; ring
  rw [e]
  have := mul_le_mul_of_nonneg_left hstep (by positivity : (0 : ℝ) ≤ n ^ 2 * M)
  nlinarith

/-- **U0(c) and U0(b) on the northern terraces** (`N ≥ 200`): for an accepted terrace `(S, L, M)`
and its ring `j < L`, with `n = N - 1`, `u = 2S - 1 + (2j+1)M`, `n²Y² = s₀ N u (2n - u)`:
`|n²M² - n²Y²| ≤ n²(M + ½) + 2 s₀ N n M (L - 1)` (the envelope `|M² - Y²| ≤ 2sM(L-1) + M + ½`,
`s = s₀N/n`) and `|n²M² - n²Y²| ≤ n² (5/16) M²` (so `11/16 ≤ Y²/M² ≤ 21/16`,
`σ ∈ [-0.1271, 0.2061]`, `β = β₀ M²/Y² ∈ [16β₀/21, 16β₀/11] ⊂ [0.487, 1.354]`). -/
theorem terrace_envelope (N S : ℕ) (hN : 200 ≤ N) (hS : 1 ≤ S)
    (hacc : S - 1 + Lrule N S * Mrule N S ≤ Hroom N) (j : ℕ) (hj : j < Lrule N S) :
    |((N : ℝ) - 1) ^ 2 * (Mrule N S : ℝ) ^ 2 -
        s0 * N * (2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ)) *
          (2 * ((N : ℝ) - 1) - (2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ)))| ≤
      ((N : ℝ) - 1) ^ 2 * ((Mrule N S : ℝ) + 1 / 2) +
        2 * s0 * N * ((N : ℝ) - 1) * (Mrule N S : ℝ) * ((Lrule N S : ℝ) - 1) ∧
    |((N : ℝ) - 1) ^ 2 * (Mrule N S : ℝ) ^ 2 -
        s0 * N * (2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ)) *
          (2 * ((N : ℝ) - 1) - (2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ)))| ≤
      ((N : ℝ) - 1) ^ 2 * (5 / 16 * (Mrule N S : ℝ) ^ 2) := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hs0 : 0 < s0 := by linarith
  have hN2 : 2 ≤ N := by omega
  have hH := Hroom_le N hN2
  have hL1 : 1 ≤ Lrule N S := le_max_left _ _
  have hM1 : 1 ≤ Mrule N S := le_max_left _ _
  have hroomN : 2 * S + 2 * (Lrule N S * Mrule N S) ≤ N := by omega
  have hSN : 2 * S ≤ N := by omega
  have hNr : (200 : ℝ) ≤ N := by exact_mod_cast hN
  have hSr : (1 : ℝ) ≤ S := by exact_mod_cast hS
  have hLr : (1 : ℝ) ≤ Lrule N S := by exact_mod_cast hL1
  have hMr : (1 : ℝ) ≤ Mrule N S := by exact_mod_cast hM1
  have hjr : (j : ℝ) ≤ (Lrule N S : ℝ) - 1 := by
    have : ((j + 1 : ℕ) : ℝ) ≤ Lrule N S := by exact_mod_cast hj
    push_cast at this; linarith
  have hroomr : 2 * (S : ℝ) + 2 * ((Lrule N S : ℝ) * Mrule N S) ≤ N := by exact_mod_cast hroomN
  obtain ⟨hx0, hxeq⟩ := mstar_spec N S (Lrule N S) hN2 hS hSN
  obtain ⟨hy0, hyeq⟩ := mstar_spec N S 1 hN2 hS hSN
  have hLdef' : Lrule N S = max 1 ⌊cbrt (mstar N S 1) ^ 2 / 4⌋₊ := rfl
  have hMdef' : Mrule N S = max 1 ⌊mstar N S (Lrule N S) + 1 / 2⌋₊ := rfl
  have hMfl : ⌊mstar N S (Lrule N S) + 1 / 2⌋₊ ≤ Mrule N S := by rw [hMdef']; exact le_max_right _ _
  generalize mstar N S (Lrule N S) = x at hx0 hxeq hMdef' hMfl
  generalize mstar N S 1 = y at hy0 hyeq hLdef'
  generalize Lrule N S = L at hL1 hLr hroomN hroomr hxeq hLdef' hMdef' hj hjr ⊢
  generalize Mrule N S = M at hM1 hMr hroomN hroomr hMdef' hMfl ⊢
  simp only [Nat.cast_one, one_mul] at hyeq
  have hxM : x < M + 1 / 2 := by
    have h1 := Nat.lt_floor_add_one (x + 1 / 2)
    have : (⌊x + 1 / 2⌋₊ : ℝ) ≤ M := by exact_mod_cast hMfl
    linarith
  obtain ⟨hu0, hu⟩ := tr_north (n := (N : ℝ) - 1) rfl hSr hLr hMr hroomr hx0 hxM
  have hx35 := tr_big2 hs1 rfl hNr hSr hLr hx0 hu hxeq
  have hfl4 : 4 ≤ ⌊x + 1 / 2⌋₊ := Nat.le_floor (by push_cast; linarith)
  have hMeq : M = ⌊x + 1 / 2⌋₊ := by rw [hMdef']; exact max_eq_right (by omega)
  have hMx : (M : ℝ) ≤ x + 1 / 2 := by rw [hMeq]; exact Nat.floor_le (by linarith)
  have hM4 : (4 : ℝ) ≤ M := by
    have : (4 : ℝ) ≤ (⌊x + 1 / 2⌋₊ : ℝ) := by exact_mod_cast hfl4
    rw [hMeq]; exact this
  have hxy := tr_xy hs0 rfl (by linarith) hSr hLr hx0 hy0 hu hxeq hyeq
  have hn : (0 : ℝ) < (N : ℝ) - 1 := by linarith
  have hsn : s0 * N ≤ 2.75 * ((N : ℝ) - 1) := by nlinarith
  have hsN0 : 0 ≤ s0 * N := by positivity
  by_cases hfl : ⌊cbrt y ^ 2 / 4⌋₊ ≤ 1
  · have hL : L = 1 := by rw [hLdef']; omega
    subst hL
    have hsL : s0 * N * ((1 : ℕ) : ℝ) ≤ ((N : ℝ) - 1) * (M + 1 / 2) := by push_cast; nlinarith
    have henv := env_real (j := (j : ℝ)) rfl (by linarith) hs0 hSr hLr hMr hx0 hxM hMx hroomr
      (Nat.cast_nonneg j) hjr hsL rfl rfl rfl hxeq
    refine ⟨henv, henv.trans ?_⟩
    have hq : (M : ℝ) + 1 / 2 ≤ 5 / 16 * (M : ℝ) ^ 2 := by nlinarith
    have h1 := mul_le_mul_of_nonneg_left hq (sq_nonneg ((N : ℝ) - 1))
    have h0 : 2 * s0 * N * ((N : ℝ) - 1) * M * (((1 : ℕ) : ℝ) - 1) = 0 := by push_cast; ring
    linarith
  · rw [not_le] at hfl
    have hL : L = ⌊cbrt y ^ 2 / 4⌋₊ := by rw [hLdef']; omega
    have hL2 : 2 ≤ L := by rw [hL]; exact hfl
    obtain ⟨hM23, hLw⟩ := tr_Lbig hy0 hxy hxM hL hL2
    have hw0 : 0 ≤ cbrt ((M : ℝ) + 1 / 2) := cbrt_nonneg (by linarith)
    have hw3 : cbrt ((M : ℝ) + 1 / 2) ^ 3 = M + 1 / 2 := cbrt_cube (by linarith)
    have hsL := tr_sL hn hsn hsN0 (Nat.cast_nonneg L) hLw hw0 hw3 hMr
    have henv := env_real (j := (j : ℝ)) rfl (by linarith) hs0 hSr hLr hMr hx0 hxM hMx hroomr
      (Nat.cast_nonneg j) hjr hsL rfl rfl rfl hxeq
    refine ⟨henv, henv.trans ?_⟩
    have hL2r : (2 : ℝ) ≤ L := by exact_mod_cast hL2
    have := tr_delta hn hsn hsN0 hM23 hL2r hLw hw0 hw3
    linarith

/-- Pure-real consumer facts from the `5/16` envelope (used for U3 `TerraceHyp`, U4 (H2), ledger). -/
lemma tr_consumer {N n M u : ℝ} (hn : n = N - 1) (hN : 200 ≤ N) (hM : 1 ≤ M) (hu0 : 0 < u)
    (hun : u < n) (henv : |n ^ 2 * M ^ 2 - s0 * N * u * (2 * n - u)| ≤ n ^ 2 * (5 / 16 * M ^ 2)) :
    4 * M ≤ n ∧ 0 < 2 * n - u ∧
      487 / 1000 ≤ M ^ 2 * n ^ 2 / (Real.pi * N * u * (2 * n - u)) ∧
      M ^ 2 * n ^ 2 / (Real.pi * N * u * (2 * n - u)) ≤ 1354 / 1000 ∧
      9 * (s0 * N * u * (2 * n - u)) ≤ 16 * (n ^ 2 * M ^ 2) ∧
      16 * (n ^ 2 * M ^ 2) ≤ 25 * (s0 * N * u * (2 * n - u)) := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have h3a : (1.732 : ℝ) < Real.sqrt 3 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have h3b : Real.sqrt 3 < 1.7321 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hn0 : 0 < n := by linarith
  have hv : 0 < 2 * n - u := by linarith
  set v := 2 * n - u with hvdef
  set P := s0 * N * u * v with hP
  set Q := Real.pi * N * u * v with hQ
  have hQ0 : 0 < Q := by rw [hQ]; have := Real.pi_pos; have : (0 : ℝ) < N := by linarith
                         positivity
  have hPQ : 2 * P = Real.sqrt 3 * Q := by rw [hP, hQ]; unfold s0; ring
  obtain ⟨hlo, hhi⟩ := abs_le.mp henv
  have hPle : P ≤ 21 / 16 * (n ^ 2 * M ^ 2) := by linarith
  have hPge : 11 / 16 * (n ^ 2 * M ^ 2) ≤ P := by linarith
  have hnM : 0 ≤ n ^ 2 * M ^ 2 := by positivity
  refine ⟨?_, hv, ?_, ?_, by linarith, by linarith⟩
  · have huv : u * v ≤ n ^ 2 := by rw [hvdef]; nlinarith [sq_nonneg (n - u)]
    have hsN : s0 * N ≤ 2.73 * (n + 1) := by
      have : (0 : ℝ) ≤ N := by linarith
      rw [hn] at *; nlinarith
    have hPn : P ≤ 2.73 * (n + 1) * n ^ 2 := by
      have h1 : P = s0 * N * (u * v) := by rw [hP]; ring
      rw [h1]
      calc s0 * N * (u * v) ≤ s0 * N * n ^ 2 :=
            mul_le_mul_of_nonneg_left huv (by have : (0 : ℝ) ≤ N := by linarith
                                              positivity)
        _ ≤ 2.73 * (n + 1) * n ^ 2 := mul_le_mul_of_nonneg_right hsN (by positivity)
    have hM2 : 11 / 16 * M ^ 2 ≤ 2.73 * (n + 1) := by
      have : n ^ 2 * (11 / 16 * M ^ 2) ≤ n ^ 2 * (2.73 * (n + 1)) := by nlinarith
      exact le_of_mul_le_mul_left this (by positivity)
    by_contra hc
    rw [not_le] at hc
    have : n ^ 2 < (4 * M) ^ 2 := pow_lt_pow_left₀ hc hn0.le (by norm_num)
    have hn199 : 199 ≤ n := by linarith
    nlinarith
  · rw [le_div_iff₀ hQ0]
    have h1 : 1.732 * Q ≤ Real.sqrt 3 * Q := mul_le_mul_of_nonneg_right h3a.le hQ0.le
    nlinarith
  · rw [div_le_iff₀ hQ0]
    have h1 : Real.sqrt 3 * Q ≤ 1.7321 * Q := mul_le_mul_of_nonneg_right h3b.le hQ0.le
    nlinarith

/-- **U0 facts in the exact form consumed downstream** (`N ≥ 200`, accepted northern terrace
`(S, L, M)`, ring `j < L`; `n = N - 1`, `u₀ = 2S - 1 + M`, `u_j = u₀ + 2Mj`, `v_j = 2n - u_j`):
the fields of `RBTerrace.TerraceHyp M n N u₀ L` (`0 < M`, `4M ≤ n`, `0 < u_j`, `0 < v_j`,
`β_j = M²n²/(πN u_j v_j) ∈ [0.487, 1.354]`), and U4 (H2) in squared form
`(9/16) Y_j² ≤ M² ≤ (25/16) Y_j²`, `Y_j² = s₀N u_j v_j/n²`, i.e. `|σ_j| ≤ 1/4`. -/
theorem terrace_consumer (N S : ℕ) (hN : 200 ≤ N) (hS : 1 ≤ S)
    (hacc : S - 1 + Lrule N S * Mrule N S ≤ Hroom N) (j : ℕ) (hj : j < Lrule N S) :
    let n : ℝ := (N : ℝ) - 1
    let M : ℝ := Mrule N S
    let u : ℝ := (2 * S - 1 + M) + 2 * M * j
    0 < M ∧ 4 * M ≤ n ∧ 0 < u ∧ 0 < 2 * n - u ∧
      487 / 1000 ≤ M ^ 2 * n ^ 2 / (Real.pi * N * u * (2 * n - u)) ∧
      M ^ 2 * n ^ 2 / (Real.pi * N * u * (2 * n - u)) ≤ 1354 / 1000 ∧
      9 * (s0 * N * u * (2 * n - u)) ≤ 16 * (n ^ 2 * M ^ 2) ∧
      16 * (n ^ 2 * M ^ 2) ≤ 25 * (s0 * N * u * (2 * n - u)) := by
  intro n M u
  have henv := (terrace_envelope N S hN hS hacc j hj).2
  have hu : u = 2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ) := by simp only [u, M]; ring
  rw [← hu] at henv
  have hN2 : 2 ≤ N := by omega
  have hH := Hroom_le N hN2
  have hroomN : 2 * S + 2 * (Lrule N S * Mrule N S) ≤ N := by omega
  have hroomr : 2 * (S : ℝ) + 2 * ((Lrule N S : ℝ) * Mrule N S) ≤ N := by exact_mod_cast hroomN
  have hMr : (1 : ℝ) ≤ M := by simp only [M]; exact_mod_cast (le_max_left _ _ : 1 ≤ Mrule N S)
  have hSr : (1 : ℝ) ≤ S := by exact_mod_cast hS
  have hjr : (j : ℝ) + 1 ≤ Lrule N S := by exact_mod_cast hj
  have hNr : (200 : ℝ) ≤ N := by exact_mod_cast hN
  have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
  have hu0 : 0 < u := by rw [hu]; nlinarith
  have hun : u < n := by
    have h1 : (2 * (j : ℝ) + 1) * M ≤ (2 * (Lrule N S : ℝ) - 1) * M :=
      mul_le_mul_of_nonneg_right (by linarith) (by linarith)
    simp only [n]; rw [hu]; simp only [M] at h1 hMr; nlinarith
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := tr_consumer rfl hNr hMr hu0 hun henv
  exact ⟨by linarith, h1, hu0, h2, h3, h4, h5, h6⟩

/-! ## Part G: a per-ring predicate along a population list

`AllRings G T l`: every ring of `l` satisfies `G (points above it, pole included) (population)`,
the first ring having `T` points above it.  `GoodU N u m`: the ring with `u = 2T + m - 1`
(so `1 - z = u/n`) satisfies `(9/16) Y² ≤ m² ≤ (25/16) Y²`, `n² Y² = s₀ N u (2n - u)`,
i.e. `|σ| ≤ 1/4`; it is symmetric under `u ↔ 2n - u` (the mirror). -/

/-- Every ring of the list satisfies `G T m`, `T` = points above (pole included). -/
def AllRings (G : ℕ → ℕ → Prop) : ℕ → List ℕ → Prop
  | _, [] => True
  | T, m :: l => G T m ∧ AllRings G (T + m) l

lemma allRings_append (G : ℕ → ℕ → Prop) : ∀ (T : ℕ) (l₁ l₂ : List ℕ),
    AllRings G T (l₁ ++ l₂) ↔ AllRings G T l₁ ∧ AllRings G (T + l₁.sum) l₂
  | T, [], l₂ => by simp [AllRings]
  | T, a :: l₁, l₂ => by
    simp only [List.cons_append, AllRings, List.sum_cons]
    rw [allRings_append G (T + a) l₁ l₂, ← add_assoc, and_assoc]

lemma allRings_reverse (G : ℕ → ℕ → Prop) (N : ℕ)
    (hG : ∀ T m, T + m ≤ N → G T m → G (N - T - m) m) :
    ∀ (T : ℕ) (l : List ℕ), T + l.sum ≤ N → AllRings G T l →
      AllRings G (N - T - l.sum) l.reverse
  | T, [], _, _ => by simp [AllRings]
  | T, a :: l, hle, h => by
    simp only [List.sum_cons] at hle
    simp only [AllRings] at h
    rw [List.reverse_cons, allRings_append]
    have ih := allRings_reverse G N hG (T + a) l (by omega) h.2
    refine ⟨?_, ?_⟩
    · have e : N - T - (a :: l).sum = N - (T + a) - l.sum := by simp only [List.sum_cons]; omega
      rw [e]; exact ih
    · have e : N - T - (a :: l).sum + l.reverse.sum = N - T - a := by
        simp only [List.sum_cons, List.sum_reverse]; omega
      simp only [AllRings, and_true]
      rw [e]; exact hG T a (by omega) h.1

lemma allRings_getD (G : ℕ → ℕ → Prop) : ∀ (T : ℕ) (l : List ℕ), AllRings G T l →
    ∀ k < l.length, G (T + ∑ j ∈ range k, l.getD j 0) (l.getD k 0)
  | T, [], _, k, hk => by simp at hk
  | T, a :: l, h, 0, _ => by simpa [AllRings] using h.1
  | T, a :: l, h, k + 1, hk => by
    have := allRings_getD G (T + a) l h.2 k (by simpa using hk)
    rw [Finset.sum_range_succ']
    simp only [List.getD_cons_succ, List.getD_cons_zero]
    rw [show T + (∑ j ∈ range k, l.getD j 0 + a) = T + a + ∑ j ∈ range k, l.getD j 0 by ring]
    exact this

lemma allRings_replicate (G : ℕ → ℕ → Prop) (M : ℕ) : ∀ (L T : ℕ),
    (∀ j < L, G (T + j * M) M) → AllRings G T (List.replicate L M)
  | 0, T, _ => by simp [AllRings]
  | L + 1, T, h => by
    simp only [List.replicate_succ, AllRings]
    refine ⟨by simpa using h 0 (by omega), allRings_replicate G M L (T + M) (fun j hj => ?_)⟩
    have := h (j + 1) (by omega)
    rwa [show T + (j + 1) * M = T + M + j * M by ring] at this

lemma allRings_sweep (G : ℕ → ℕ → Prop) (Lf Mf : ℕ → ℕ) (H : ℕ)
    (hstep : ∀ S, 1 ≤ S → S - 1 + Lf S * Mf S ≤ H → ∀ j < Lf S, G (S + j * Mf S) (Mf S)) :
    ∀ f S, 1 ≤ S → AllRings G S (terracePops (sweep Lf Mf H f S))
  | 0, S, _ => by simp [sweep, terracePops, AllRings]
  | f + 1, S, hS => by
    simp only [sweep]
    split_ifs with h
    · have e : terracePops ((S, Lf S, Mf S) :: sweep Lf Mf H f (S + Lf S * Mf S)) =
          List.replicate (Lf S) (Mf S) ++ terracePops (sweep Lf Mf H f (S + Lf S * Mf S)) := by
        simp [terracePops]
      rw [e, allRings_append, List.sum_replicate, smul_eq_mul]
      exact ⟨allRings_replicate G _ _ _ (hstep S hS h),
        allRings_sweep G Lf Mf H hstep f (S + Lf S * Mf S) (by omega)⟩
    · simp [terracePops, AllRings]

lemma allRings_window (G : ℕ → ℕ → Prop) (P : ℕ → Prop) (A B : ℕ)
    (hG : ∀ T m, A ≤ T → T + m ≤ B → P m → G T m) :
    ∀ (T : ℕ) (l : List ℕ), A ≤ T → T + l.sum ≤ B → (∀ x ∈ l, P x) → AllRings G T l
  | T, [], _, _, _ => trivial
  | T, a :: l, hA, hB, hP => by
    simp only [List.sum_cons] at hB
    exact ⟨hG T a hA (by omega) (hP a (by simp)),
      allRings_window G P A B hG (T + a) l (by omega) (by omega) (fun x hx => hP x (by simp [hx]))⟩

/-- `|σ| ≤ 1/4` for the ring with `u = n(1 - z)`, population `m`, `n = N - 1`, in squared form
(plus `u, v > 0`). -/
def GoodU (N : ℕ) (u m : ℝ) : Prop :=
  0 < u ∧ 0 < 2 * ((N : ℝ) - 1) - u ∧
    9 * (s0 * N * u * (2 * ((N : ℝ) - 1) - u)) ≤ 16 * (((N : ℝ) - 1) ^ 2 * m ^ 2) ∧
    16 * (((N : ℝ) - 1) ^ 2 * m ^ 2) ≤ 25 * (s0 * N * u * (2 * ((N : ℝ) - 1) - u))

/-- The ring with `T` points above it and population `m` (`u = 2T + m - 1`). -/
def GoodRing (N T m : ℕ) : Prop := GoodU N (2 * (T : ℝ) + m - 1) m

lemma goodU_mirror {N : ℕ} {u m : ℝ} (h : GoodU N u m) : GoodU N (2 * ((N : ℝ) - 1) - u) m := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨h2, by linarith, ?_, ?_⟩
  · have e : s0 * N * (2 * ((N : ℝ) - 1) - u) * (2 * ((N : ℝ) - 1) - (2 * ((N : ℝ) - 1) - u)) =
        s0 * N * u * (2 * ((N : ℝ) - 1) - u) := by ring
    rw [e]; exact h3
  · have e : s0 * N * (2 * ((N : ℝ) - 1) - u) * (2 * ((N : ℝ) - 1) - (2 * ((N : ℝ) - 1) - u)) =
        s0 * N * u * (2 * ((N : ℝ) - 1) - u) := by ring
    rw [e]; exact h4

lemma goodRing_mirror (N : ℕ) : ∀ T m, T + m ≤ N → GoodRing N T m → GoodRing N (N - T - m) m := by
  intro T m hle h
  unfold GoodRing
  have e : 2 * ((N - T - m : ℕ) : ℝ) + m - 1 = 2 * ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1) := by
    rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; ring
  rw [e]; exact goodU_mirror h


/-! ## Part H: `GoodRing` on every ring of `X_N`

North (`N ≥ 200`) from `terrace_consumer`; the stop property of the sweep; the band (`N ≥ 10⁴`);
the south by mirror symmetry. -/

/-- Northern terrace rings are good (`N ≥ 200`). -/
lemma north_step_good (N : ℕ) (hN : 200 ≤ N) (S : ℕ) (hS : 1 ≤ S)
    (hacc : S - 1 + Lrule N S * Mrule N S ≤ Hroom N) (j : ℕ) (hj : j < Lrule N S) :
    GoodRing N (S + j * Mrule N S) (Mrule N S) := by
  obtain ⟨_, _, hu, hv, _, _, h5, h6⟩ := terrace_consumer N S hN hS hacc j hj
  unfold GoodRing GoodU
  have e : 2 * ((S + j * Mrule N S : ℕ) : ℝ) + (Mrule N S : ℝ) - 1 =
      (2 * S - 1 + (Mrule N S : ℝ)) + 2 * (Mrule N S : ℝ) * j := by push_cast; ring
  rw [e]
  exact ⟨hu, hv, h5, h6⟩

theorem north_good (N : ℕ) (hN : 200 ≤ N) : AllRings (GoodRing N) 1 (terracePops (north N)) :=
  allRings_sweep (GoodRing N) (Lrule N) (Mrule N) (Hroom N)
    (fun S hS hacc j hj => north_step_good N hN S hS hacc j hj) N 1 le_rfl

/-- Either the sweep stopped by rejection, or it used all its fuel. -/
lemma sweepEnd_stop (Lf Mf : ℕ → ℕ) (H : ℕ) (hLM : ∀ S, 1 ≤ Lf S * Mf S) :
    ∀ f S, ¬ (sweepEnd Lf Mf H f S - 1 + Lf (sweepEnd Lf Mf H f S) * Mf (sweepEnd Lf Mf H f S) ≤ H)
      ∨ S + f ≤ sweepEnd Lf Mf H f S
  | 0, S => Or.inr (by simp [sweepEnd])
  | f + 1, S => by
    simp only [sweepEnd]
    split_ifs with h
    · rcases sweepEnd_stop Lf Mf H hLM f (S + Lf S * Mf S) with h1 | h1
      · exact Or.inl h1
      · exact Or.inr (by have := hLM S; omega)
    · exact Or.inl h

lemma sweepEnd_ge (Lf Mf : ℕ → ℕ) (H f S : ℕ) : S ≤ sweepEnd Lf Mf H f S := by
  rw [sweepEnd_eq]; omega

lemma LM_pos (N S : ℕ) : 1 ≤ Lrule N S * Mrule N S := by
  have h1 : 1 ≤ Lrule N S := le_max_left _ _
  have h2 : 1 ≤ Mrule N S := le_max_left _ _
  simpa using Nat.mul_le_mul h1 h2

/-- `n² x² = s₀N u(2n - u)` forces `x ≤ Y_max`. -/
lemma le_Ymax_of_eq {N n u x Y : ℝ} (hn : n = N - 1) (hN : 2 ≤ N) (hsN : 0 < s0 * N)
    (hY2 : Y ^ 2 = s0 * N) (hY0 : 0 < Y) (hx0 : 0 < x)
    (hxeq : n ^ 2 * x ^ 2 = s0 * N * u * (2 * n - u)) : x ≤ Y := by
  have hn1 : 1 ≤ n := by linarith
  have huv : u * (2 * n - u) ≤ n ^ 2 := by nlinarith [sq_nonneg (n - u)]
  have h1 : n ^ 2 * x ^ 2 ≤ n ^ 2 * Y ^ 2 := by
    have := mul_le_mul_of_nonneg_left huv hsN.le
    rw [hxeq, hY2]; linarith [mul_comm (s0 * N) (n ^ 2)]
  have h2 : x ^ 2 ≤ Y ^ 2 := le_of_mul_le_mul_left h1 (by positivity)
  exact (pow_le_pow_iff_left₀ hx0.le hY0.le (by norm_num)).mp h2

/-- **Stop property**: the terrace proposed at `S_end` is rejected. -/
theorem Send_stop (N : ℕ) (hN : 2 ≤ N) :
    Hroom N < Send N - 1 + Lrule N (Send N) * Mrule N (Send N) := by
  rcases sweepEnd_stop (Lrule N) (Mrule N) (Hroom N) (LM_pos N) N 1 with h | h
  · unfold Send; omega
  · have := Send_le N hN; unfold Send at this; omega

lemma north_sum (N : ℕ) : (terracePops (north N)).sum = Send N - 1 := by
  have := sweepEnd_eq (Lrule N) (Mrule N) (Hroom N) N 1
  rw [terracePops_sum]; unfold Send north; omega

lemma Rb_eq (N : ℕ) (hN : 2 ≤ N) : Rb N + 2 * Send N = N := by
  have h1 := sweepEnd_le (Lrule N) (Mrule N) (Hroom N) N 1 (by omega)
  have h2 := Hroom_le N hN
  have h3 := sweepEnd_ge (Lrule N) (Mrule N) (Hroom N) N 1
  unfold Rb bandR Send at *; omega

lemma band_Rn {N t Y Lc R : ℝ} (ht54 : 5.4 ≤ t) (ht3 : t ^ 3 = Y) (ht6 : t ^ 6 ≤ 2.73 * N)
    (hLcle : Lc ≤ t ^ 2 / 4) (hR : R < Lc * (4 * Y + 1)) (hY : 157 ≤ Y) : R ≤ 0.52 * (N - 1) := by
  have ht0 : 0 ≤ t := by linarith
  have ht5 : t ^ 5 = t ^ 2 * Y := by rw [← ht3]; ring
  have h1 : Lc * (4 * Y + 1) ≤ t ^ 2 / 4 * (4 * Y + 1) :=
    mul_le_mul_of_nonneg_right hLcle (by linarith)
  have h2 : t ^ 2 / 4 * (4 * Y + 1) = t ^ 5 + t ^ 2 / 4 := by rw [ht5]; ring
  have ht2 : 29 ≤ t ^ 2 := by nlinarith
  have h5 : 157 * t ^ 2 ≤ t ^ 5 := by rw [ht5]; nlinarith
  have h6 : t ^ 6 = t * t ^ 5 := by ring
  have h7 : 0.078 * t ^ 5 ≤ 0.52 * t ^ 6 - 2.73 * t ^ 5 := by
    rw [h6]
    have : 0 ≤ t ^ 5 := by positivity
    nlinarith
  nlinarith

/-- Pure-real core of the band estimate. -/
lemma band_core {n Y R k m d : ℝ} (hY157 : 157 ≤ Y) (hR14 : 14 * Y ≤ R)
    (hRn : R ≤ 0.52 * n) (hk1 : k * Y ≤ R + Y / 2) (hk2 : R - Y / 2 < k * Y) (hk0 : 0 < k)
    (hm0 : 0 ≤ m) (hmlo : R < (m + 1) * k) (hmhi : (m - 1) * k ≤ R) (hd : d ^ 2 ≤ R ^ 2) :
    9 * (Y ^ 2 * (n ^ 2 - d ^ 2)) ≤ 16 * (n ^ 2 * m ^ 2) ∧
      16 * (n ^ 2 * m ^ 2) ≤ 25 * (Y ^ 2 * (n ^ 2 - d ^ 2)) := by
  have hY0 : 0 < Y := by linarith
  have hR0 : 0 < R := by linarith
  have hn0 : 0 < n := by linarith
  -- lower: Y < (m + 1)·29/28
  have hlo : Y * 28 < (m + 1) * 29 := by
    have h1 : R * Y < (m + 1) * k * Y := mul_lt_mul_of_pos_right hmlo hY0
    have h2 : (m + 1) * (k * Y) ≤ (m + 1) * (R + Y / 2) :=
      mul_le_mul_of_nonneg_left hk1 (by linarith)
    have h3 : (m + 1) * (R + Y / 2) ≤ (m + 1) * (R * 29 / 28) :=
      mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    have h4 : R * Y < R * ((m + 1) * 29 / 28) := by nlinarith
    have := lt_of_mul_lt_mul_left h4 hR0.le
    linarith
  have hm34 : 3 / 4 * Y ≤ m := by linarith
  -- upper: m ≤ 1.0435 Y
  have hhi : m ≤ 1.0435 * Y := by
    rcases le_or_gt 1 m with h1m | h1m
    · have h1 : (m - 1) * (R - Y / 2) ≤ (m - 1) * (k * Y) :=
        mul_le_mul_of_nonneg_left hk2.le (by linarith)
      have h2 : (m - 1) * (k * Y) ≤ R * Y := by nlinarith
      have h3 : (m - 1) * (R * 27 / 28) ≤ (m - 1) * (R - Y / 2) :=
        mul_le_mul_of_nonneg_left (by linarith) (by linarith)
      have h4 : R * ((m - 1) * 27 / 28) ≤ R * Y := by nlinarith
      have := le_of_mul_le_mul_left h4 hR0
      linarith
    · linarith
  have hd2 : d ^ 2 ≤ 0.2704 * n ^ 2 := by nlinarith
  have hY2 : 0 ≤ Y ^ 2 := sq_nonneg Y
  constructor
  · have h1 : 9 * (Y ^ 2 * (n ^ 2 - d ^ 2)) ≤ 9 * (Y ^ 2 * n ^ 2) := by
      have : 0 ≤ Y ^ 2 * d ^ 2 := by positivity
      nlinarith
    have h2 : 9 * Y ^ 2 ≤ 16 * m ^ 2 := by nlinarith
    have h3 : n ^ 2 * (9 * Y ^ 2) ≤ n ^ 2 * (16 * m ^ 2) := mul_le_mul_of_nonneg_left h2 (by positivity)
    nlinarith
  · have h1 : 0.7296 * n ^ 2 ≤ n ^ 2 - d ^ 2 := by linarith
    have h2 : Y ^ 2 * (0.7296 * n ^ 2) ≤ Y ^ 2 * (n ^ 2 - d ^ 2) := mul_le_mul_of_nonneg_left h1 hY2
    have h3 : m ^ 2 ≤ (1.0435 * Y) ^ 2 := pow_le_pow_left₀ hm0 hhi 2
    have h4 : n ^ 2 * m ^ 2 ≤ n ^ 2 * (1.0435 * Y) ^ 2 := mul_le_mul_of_nonneg_left h3 (by positivity)
    have h5 : 0 ≤ n ^ 2 * Y ^ 2 := by positivity
    nlinarith

set_option maxHeartbeats 1000000 in
/-- **U0(d), band data** (`N ≥ 10⁴`), with `Y = Y_max`, `t = Y^{1/3}`, `R = R_band`,
`L_eq = ⌊R/Y + ½⌋`: the facts used by `band_good`, `band_strain` and `rings_le`. -/
theorem band_facts (N : ℕ) (hN : 10000 ≤ N) :
    157 ≤ Ymax N ∧ Ymax N ^ 2 = s0 * N ∧ 14 * Ymax N ≤ (Rb N : ℝ) ∧
      (Rb N : ℝ) ≤ 0.52 * ((N : ℝ) - 1) ∧
      (Rb N : ℝ) < cbrt (Ymax N) ^ 2 / 4 * (4 * Ymax N + 1) ∧ 1 ≤ Leq N ∧
      (Leq N : ℝ) * Ymax N ≤ Rb N + Ymax N / 2 ∧ (Rb N : ℝ) - Ymax N / 2 < Leq N * Ymax N ∧
      (Rb N : ℝ) = N - 2 * Send N ∧ 5.4 ≤ cbrt (Ymax N) ∧ cbrt (Ymax N) ^ 3 = Ymax N ∧
      cbrt (Ymax N) ^ 6 = s0 * N ∧ (cbrt (Ymax N) ^ 2 / 2 - 2) * Ymax N ≤ Rb N := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hN2 : 2 ≤ N := by omega
  have hNr : (10000 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith only [hNr]
  -- the sweep end and the rejected terrace (before abstracting)
  have hSend1 : 1 ≤ Send N := sweepEnd_ge _ _ _ _ _
  have hSH : Send N - 1 ≤ Hroom N := sweepEnd_le _ _ _ _ _ (by omega)
  have hReq := Rb_eq N hN2
  have hRr : (Rb N : ℝ) = N - 2 * Send N := by
    have : ((Rb N + 2 * Send N : ℕ) : ℝ) = N := by rw [hReq]
    push_cast at this; linarith only [this]
  have hstop := Send_stop N hN2
  have hSN : 2 * Send N ≤ N := Send_le N hN2
  obtain ⟨hy0, hyeq⟩ := mstar_spec N (Send N) 1 hN2 hSend1 hSN
  simp only [Nat.cast_one, one_mul] at hyeq
  have hyY : mstar N (Send N) 1 ≤ Ymax N :=
    tr_ymax (by linarith only [hs1]) rfl (by linarith only [hNr]) hy0 hyeq
  obtain ⟨hx0, hxeq⟩ := mstar_spec N (Send N) (Lrule N (Send N)) hN2 hSend1 hSN
  have hsN : 0 < s0 * N := mul_pos (by linarith only [hs1]) hN0
  have hY0 : 0 < Ymax N := Real.sqrt_pos.mpr hsN
  have hY2 : Ymax N ^ 2 = s0 * N := Real.sq_sqrt hsN.le
  have hxY : mstar N (Send N) (Lrule N (Send N)) ≤ Ymax N :=
    le_Ymax_of_eq rfl (by linarith only [hNr]) hsN hY2 hY0 hx0 hxeq
  have hLD : Lrule N (Send N) = max 1 ⌊cbrt (mstar N (Send N) 1) ^ 2 / 4⌋₊ := rfl
  have hMD : Mrule N (Send N) = max 1 ⌊mstar N (Send N) (Lrule N (Send N)) + 1 / 2⌋₊ := rfl
  have hLc : Lcap N = ⌊cbrt (Ymax N) ^ 2 / 4⌋₊ := rfl
  have hH : Hroom N = ⌊((N : ℝ) - 2 - 2 * Lcap N * Ymax N) / 2⌋₊ := rfl
  have hLeqD : Leq N = min (max 1 ⌊(Rb N : ℝ) / Ymax N + 1 / 2⌋₊) (Rb N) := rfl
  have hY1 : 1 ≤ Ymax N := by
    have : 2.72 * (N : ℝ) < s0 * N := mul_lt_mul_of_pos_right hs1 hN0
    unfold Ymax; rw [show (1 : ℝ) = Real.sqrt 1 by simp]
    exact Real.sqrt_le_sqrt (by linarith only [this, hNr])
  have hMrho : (Mrule N (Send N) : ℝ) ≤ Ymax N + 1 / 2 := by
    rw [hMD, Nat.cast_max, Nat.cast_one]
    have h2 : (⌊mstar N (Send N) (Lrule N (Send N)) + 1 / 2⌋₊ : ℝ) ≤
        mstar N (Send N) (Lrule N (Send N)) + 1 / 2 :=
      Nat.floor_le (add_nonneg hx0.le (by norm_num))
    exact max_le (by linarith only [hY1]) (by linarith only [h2, hxY])
  have hcy : cbrt (mstar N (Send N) 1) ^ 2 ≤ cbrt (Ymax N) ^ 2 :=
    pow_le_pow_left₀ (cbrt_nonneg hy0.le) (cbrt_mono hy0.le hyY) 2
  -- abstract everything
  generalize Lrule N (Send N) = Lr at hLD hstop hxY hMrho hMD hx0 hxeq
  generalize Mrule N (Send N) = Mr at hMD hstop hMrho
  generalize mstar N (Send N) 1 = y at hy0 hyeq hyY hcy hLD
  clear hxeq hyeq hMD hx0 hxY
  generalize Send N = S at hSend1 hSH hReq hRr hstop hSN ⊢
  generalize hRg : Rb N = R at hReq hRr hLeqD ⊢
  generalize hYg : Ymax N = Y at hY0 hY1 hY2 hyY hLc hH hLeqD hMrho hcy ⊢
  generalize Lcap N = Lc at hLc hH
  generalize Leq N = Le at hLeqD ⊢
  -- cube root of Y_max
  have ht0 : 0 ≤ cbrt Y := cbrt_nonneg hY0.le
  have ht3 : cbrt Y ^ 3 = Y := cbrt_cube hY0.le
  generalize cbrt Y = t at ht0 ht3 hLc hcy ⊢
  have ht6 : t ^ 6 = s0 * N := by rw [← hY2, ← ht3]; ring
  have hsN2 : 2.72 * (N : ℝ) < s0 * N := mul_lt_mul_of_pos_right hs1 hN0
  have hsN3 : s0 * (N : ℝ) ≤ 2.73 * N := mul_le_mul_of_nonneg_right hs2.le hN0.le
  have ht54 : 5.4 ≤ t := by
    by_contra h
    rw [not_le] at h
    have : t ^ 6 < 5.4 ^ 6 := pow_lt_pow_left₀ h ht0 (by norm_num)
    norm_num at this
    linarith only [this, ht6, hsN2, hNr]
  have hY157 : 157 ≤ Y := by
    have : (5.4 : ℝ) ^ 3 ≤ t ^ 3 := pow_le_pow_left₀ (by norm_num) ht54 3
    norm_num at this; linarith only [this, ht3]
  have ht2 : 29.16 ≤ t ^ 2 := by
    have : (5.4 : ℝ) ^ 2 ≤ t ^ 2 := pow_le_pow_left₀ (by norm_num) ht54 2
    norm_num at this; linarith only [this]
  -- L_cap
  have hLcle : (Lc : ℝ) ≤ t ^ 2 / 4 := by rw [hLc]; exact Nat.floor_le (by positivity)
  have hLcge : t ^ 2 / 4 < (Lc : ℝ) + 1 := by rw [hLc]; exact Nat.lt_floor_add_one _
  have hLc7 : (7 : ℝ) ≤ Lc := by
    have h6 : (6 : ℝ) < Lc := by linarith only [hLcge, ht2]
    have : 6 < Lc := by exact_mod_cast h6
    exact_mod_cast this
  have hLc0 : (0 : ℝ) ≤ Lc := Nat.cast_nonneg _
  -- R ≥ 2 L_cap Y_max
  have ht5 : t ^ 5 = t ^ 2 * Y := by rw [← ht3]; ring
  have hNt : t ^ 6 ≤ 2.73 * N := by rw [ht6]; exact hsN3
  have hLcY : 2 * Lc * Y ≤ t ^ 5 / 2 := by
    have := mul_le_mul_of_nonneg_right hLcle hY0.le
    rw [ht5]; linarith only [this]
  have ht6b : t ^ 6 = t * t ^ 5 := by ring
  have ht5p : 0 ≤ t ^ 5 := by positivity
  have hX0 : 0 ≤ ((N : ℝ) - 2 - 2 * Lc * Y) / 2 := by
    have : 5.4 * t ^ 5 ≤ t ^ 6 := by rw [ht6b]; exact mul_le_mul_of_nonneg_right ht54 ht5p
    have h2 : 0 ≤ (N : ℝ) - 2 - 2 * Lc * Y := by linarith only [this, hNt, hLcY, hNr]
    positivity
  have hSr1 : (1 : ℝ) ≤ S := by exact_mod_cast hSend1
  have hRlo : 2 * Lc * Y ≤ (R : ℝ) := by
    have h1 : (Hroom N : ℝ) ≤ ((N : ℝ) - 2 - 2 * Lc * Y) / 2 := by rw [hH]; exact Nat.floor_le hX0
    have h2 : ((S - 1 : ℕ) : ℝ) ≤ Hroom N := by exact_mod_cast hSH
    rw [Nat.cast_sub hSend1] at h2
    push_cast at h2
    rw [hRr]; linarith only [h1, h2]
  -- R < L_cap (4 Y_max + 1)
  have hLrho : Lr ≤ Lc := by
    have hfl : ⌊cbrt y ^ 2 / 4⌋₊ ≤ Lc := by
      rw [hLc]; exact Nat.floor_le_floor (by linarith only [hcy])
    have h1 : 1 ≤ Lc := by exact_mod_cast (by linarith only [hLc7] : (1 : ℝ) ≤ Lc)
    rw [hLD]; exact max_le h1 hfl
  have hRhi : (R : ℝ) < Lc * (4 * Y + 1) := by
    have h1 : ((N : ℝ) - 2 - 2 * Lc * Y) / 2 < (Hroom N : ℝ) + 1 := by
      rw [hH]; exact Nat.lt_floor_add_one _
    have h2n : Hroom N + 2 ≤ S + Lr * Mr := by omega
    have h2 : (Hroom N : ℝ) + 2 ≤ S + (Lr : ℝ) * Mr := by exact_mod_cast h2n
    have h3 : (Lr : ℝ) * Mr ≤ Lc * (Y + 1 / 2) := by
      have : (Lr : ℝ) ≤ Lc := by exact_mod_cast hLrho
      exact mul_le_mul this hMrho (Nat.cast_nonneg _) hLc0
    rw [hRr]; linarith only [h1, h2, h3]
  have hRn : (R : ℝ) ≤ 0.52 * ((N : ℝ) - 1) := band_Rn ht54 ht3 hNt hLcle hRhi hY157
  -- L_eq
  have hRY : 14 * Y ≤ (R : ℝ) := by
    have := mul_le_mul_of_nonneg_right hLc7 hY0.le
    linarith only [this, hRlo]
  have hR1 : (1 : ℝ) ≤ R := by linarith only [hRY, hY157]
  have hRYd : (R : ℝ) / Y * Y = R := div_mul_cancel₀ _ hY0.ne'
  have hRY14 : (14 : ℝ) ≤ R / Y := by rw [le_div_iff₀ hY0]; linarith only [hRY]
  generalize hkg : ⌊(R : ℝ) / Y + 1 / 2⌋₊ = k at hLeqD
  have hk1 : (k : ℝ) ≤ R / Y + 1 / 2 := by rw [← hkg]; exact Nat.floor_le (by positivity)
  have hk2 : (R : ℝ) / Y + 1 / 2 < k + 1 := by rw [← hkg]; exact Nat.lt_floor_add_one _
  have hkge : 1 ≤ k := by
    rw [← hkg]; exact Nat.le_floor (by push_cast; linarith only [hRY14])
  have hkR : k ≤ R := by
    have : (k : ℝ) ≤ R := by
      have : (R : ℝ) / Y ≤ R / 157 :=
        div_le_div_of_nonneg_left (by linarith only [hR1]) (by norm_num) hY157
      linarith only [this, hk1, hR1]
    exact_mod_cast this
  have hLeqk : Le = k := by rw [hLeqD]; omega
  rw [hLeqk]
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hkge
  have hkY1 : (k : ℝ) * Y ≤ R + Y / 2 := by
    have := mul_le_mul_of_nonneg_right hk1 hY0.le
    rw [add_mul, hRYd] at this; linarith only [this]
  have hkY2 : (R : ℝ) - Y / 2 < k * Y := by
    have h := mul_lt_mul_of_pos_right (show (R : ℝ) / Y - 1 / 2 < k by linarith only [hk2]) hY0
    rw [sub_mul, hRYd] at h; linarith only [h]
  have hRt : (R : ℝ) < t ^ 2 / 4 * (4 * Y + 1) :=
    lt_of_lt_of_le hRhi (mul_le_mul_of_nonneg_right hLcle (by linarith only [hY0]))
  have hRlo2 : (t ^ 2 / 2 - 2) * Y ≤ R := by
    have := mul_le_mul_of_nonneg_right hLcge.le hY0.le
    linarith only [this, hRlo]
  exact ⟨hY157, hY2, hRY, hRn, hRt, hkge, hkY1, hkY2, hRr, ht54, ht3, ht6, hRlo2⟩

/-- **U0(d) (band), `N ≥ 10⁴`**: every band ring (population `q` or `q + 1`, lying between
`S_end` and `S_end + R`) is good. -/
theorem band_good (N : ℕ) (hN : 10000 ≤ N) (T m : ℕ) (hT : Send N ≤ T) (hTm : T + m ≤ Send N + Rb N)
    (hm : m = Rb N / Leq N ∨ m = Rb N / Leq N + 1) : GoodRing N T m := by
  have hNr : (10000 : ℝ) ≤ N := by exact_mod_cast hN
  obtain ⟨hY157, hY2, hRY, hRn, -, hkge, hkY1, hkY2, hRr, -, -, -, -⟩ := band_facts N hN
  generalize Ymax N = Y at hY157 hY2 hRY hRn hkY1 hkY2
  generalize Leq N = k at hm hkge hkY1 hkY2
  generalize Rb N = R at hTm hm hRY hRn hkY1 hkY2 hRr
  generalize Send N = S at hT hTm hRr
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hkge
  -- m bounds
  have hdm := Nat.div_add_mod R k
  have hmod := Nat.mod_lt R (by omega : 0 < k)
  have hqk : ((R / k : ℕ) : ℝ) * k ≤ R ∧ (R : ℝ) < ((R / k : ℕ) + 1) * k := by
    have e : ((k * (R / k) + R % k : ℕ) : ℝ) = R := by rw [hdm]
    push_cast at e
    have h1 : ((R % k : ℕ) : ℝ) < k := by exact_mod_cast hmod
    have h0 : (0 : ℝ) ≤ ((R % k : ℕ) : ℝ) := Nat.cast_nonneg _
    constructor
    · linarith only [e, h0]
    · linarith only [e, h1]
  have hmlo : (R : ℝ) < ((m : ℝ) + 1) * k := by
    rcases hm with rfl | rfl
    · exact hqk.2
    · push_cast; linarith only [hqk.2, hk0]
  have hmhi : ((m : ℝ) - 1) * k ≤ R := by
    rcases hm with rfl | rfl
    · linarith only [hqk.1, hk0]
    · push_cast; linarith only [hqk.1]
  -- d bounds
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hTr : (S : ℝ) ≤ T := by exact_mod_cast hT
  have hTmr : (T : ℝ) + m ≤ S + R := by exact_mod_cast hTm
  have hd1 : ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1) ≤ R := by linarith only [hRr, hTr, hm0]
  have hd2 : -(R : ℝ) ≤ ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1) := by
    linarith only [hRr, hTmr, hm0]
  have hdR := sq_le_sq' hd2 hd1
  obtain ⟨c1, c2⟩ := band_core hY157 hRY hRn hkY1 hkY2 hk0 hm0 hmlo hmhi hdR
  have huv : s0 * N * (2 * (T : ℝ) + m - 1) * (2 * ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1)) =
      Y ^ 2 * (((N : ℝ) - 1) ^ 2 - (((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1)) ^ 2) := by
    rw [hY2]; ring
  unfold GoodRing GoodU
  rw [huv]
  refine ⟨?_, ?_, c1, c2⟩
  · linarith only [hd1, hRn, hNr]
  · linarith only [hd2, hRn, hNr]

/-- `pops N = north ++ band ++ reverse north`. -/
lemma pops_eq (N : ℕ) : pops N = terracePops (north N) ++ bandPops (Rb N) (Leq N) ++
    (terracePops (north N)).reverse := rfl

lemma bandPops_sum' (R Leq : ℕ) : (bandPops R Leq).sum = R := by
  rcases Nat.eq_zero_or_pos Leq with h | h
  · subst h; exact bandPops_sum_zero R
  · exact bandPops_sum R Leq h

/-- **U0(b) for every ring of `X_N`** (`N ≥ 10⁴`), north to south. -/
theorem pops_good (N : ℕ) (hN : 10000 ≤ N) : AllRings (GoodRing N) 1 (pops N) := by
  have hN2 : 2 ≤ N := by omega
  have hns := north_sum N
  have hReq := Rb_eq N hN2
  have hS1 : 1 ≤ Send N := sweepEnd_ge _ _ _ _ _
  rw [pops_eq, allRings_append, allRings_append]
  refine ⟨⟨north_good N (by omega), ?_⟩, ?_⟩
  · apply allRings_window (GoodRing N) (fun m => m = Rb N / Leq N ∨ m = Rb N / Leq N + 1)
      (Send N) (Send N + Rb N) (fun T m h1 h2 h3 => band_good N hN T m h1 h2 h3)
    · omega
    · rw [bandPops_sum']; omega
    · intro x hx
      simp only [bandPops, List.mem_append, List.mem_replicate] at hx
      omega
  · have h := allRings_reverse (GoodRing N) N (goodRing_mirror N) 1 _ (by omega)
      (north_good N (by omega))
    rw [List.sum_append, bandPops_sum']
    have e : 1 + ((terracePops (north N)).sum + Rb N) = N - 1 - (terracePops (north N)).sum := by
      omega
    rw [e]; exact h


/-! ## Part I: bridges to the consumers (`RBLedger`, `RBTerrace`, `RBCross`) -/

lemma sum_range_getD : ∀ l : List ℕ, ∑ k ∈ range l.length, l.getD k 0 = l.sum
  | [] => by simp
  | a :: l => by
    rw [List.length_cons, Finset.sum_range_succ', List.sum_cons]
    simp only [List.getD_cons_succ, List.getD_cons_zero]
    rw [sum_range_getD l]; ring


/-- `S_k` of `RBUpper` for `popFun l` is the prefix sum. -/
lemma Sabove_popFun (l : List ℕ) (k : Fin l.length) :
    Sabove (popFun l) k = 1 + ∑ j ∈ range k, (l.getD j 0 : ℝ) := by
  unfold Sabove
  congr 1
  rw [Finset.sum_filter]
  have h : ∀ i : Fin l.length, (if i < k then (popFun l i : ℝ) else 0) =
      (fun j : ℕ => if j < (k : ℕ) then (l.getD j 0 : ℝ) else 0) i := by
    intro i
    simp only [Fin.lt_def]
    split_ifs
    · simp only [popFun, List.getD_eq_getElem _ _ i.2]; rfl
    · rfl
  rw [Finset.sum_congr rfl (fun i _ => h i), Fin.sum_univ_eq_sum_range
    (fun j : ℕ => if j < (k : ℕ) then (l.getD j 0 : ℝ) else 0) l.length, ← Finset.sum_filter]
  congr 1
  ext j
  simp only [mem_filter, mem_range]
  have := k.2
  omega

/-- `GoodU` gives U4's (H2) `(3/4) Y ≤ m ≤ (5/4) Y`, `Y = √(s₀ N u v)/n`. -/
lemma goodU_sigma {N : ℕ} {u m : ℝ} (hN : 2 ≤ N) (hm : 0 ≤ m) (h : GoodU N u m) :
    3 / 4 * (Real.sqrt (s0 * N * u * (2 * ((N : ℝ) - 1) - u)) / ((N : ℝ) - 1)) ≤ m ∧
      m ≤ 5 / 4 * (Real.sqrt (s0 * N * u * (2 * ((N : ℝ) - 1) - u)) / ((N : ℝ) - 1)) := by
  obtain ⟨hu, hv, h3, h4⟩ := h
  have hNr : (2 : ℝ) ≤ N := by exact_mod_cast hN
  have hn : (0 : ℝ) < (N : ℝ) - 1 := by linarith
  obtain ⟨hs1, _⟩ := s0_bounds
  have hP : 0 ≤ s0 * N * u * (2 * ((N : ℝ) - 1) - u) := by
    have : 0 ≤ s0 * N := by positivity
    positivity
  set P := s0 * N * u * (2 * ((N : ℝ) - 1) - u)
  set n := (N : ℝ) - 1
  have hnm : 0 ≤ n * m := by positivity
  constructor
  · have hs : Real.sqrt P ≤ 4 / 3 * (n * m) := by
      rw [Real.sqrt_le_left (by positivity)]; nlinarith
    rw [show 3 / 4 * (Real.sqrt P / n) = (3 / 4 * Real.sqrt P) / n by ring, div_le_iff₀ hn]
    nlinarith
  · have hs : 4 / 5 * (n * m) ≤ Real.sqrt P := by
      rw [Real.le_sqrt (by positivity) hP]; nlinarith
    rw [show 5 / 4 * (Real.sqrt P / n) = (5 / 4 * Real.sqrt P) / n by ring, le_div_iff₀ hn]
    nlinarith

/-- **Bridge to `RBCross` (U4)** (`N ≥ 10⁴`): for every ring `k` of `X_N` (north to south, zonal
heights `z = zonalZ`), with `u = n(1 - z_k)`, `v = n(1 + z_k) = 2n - u`, `Y_k = √(s₀N u v)/n`:
`GoodU` (so `u, v > 0`) and (H2) `(3/4) Y_k ≤ m_k ≤ (5/4) Y_k`. -/
theorem cross_hyps (N : ℕ) (hN : 10000 ≤ N) (k : Fin (pops N).length) :
    GoodU N (((N : ℝ) - 1) * (1 - zonalZ (popFun (pops N)) k)) (popFun (pops N) k) ∧
      3 / 4 * (Real.sqrt (s0 * N * (((N : ℝ) - 1) * (1 - zonalZ (popFun (pops N)) k)) *
          (2 * ((N : ℝ) - 1) - ((N : ℝ) - 1) * (1 - zonalZ (popFun (pops N)) k))) /
            ((N : ℝ) - 1)) ≤ popFun (pops N) k ∧
      (popFun (pops N) k : ℝ) ≤ 5 / 4 * (Real.sqrt (s0 * N *
          (((N : ℝ) - 1) * (1 - zonalZ (popFun (pops N)) k)) *
          (2 * ((N : ℝ) - 1) - ((N : ℝ) - 1) * (1 - zonalZ (popFun (pops N)) k))) /
            ((N : ℝ) - 1)) := by
  have hN2 : 2 ≤ N := by omega
  have hNr : (2 : ℝ) ≤ N := by exact_mod_cast hN2
  have hsum : (∑ i, (popFun (pops N) i : ℝ)) = (N : ℝ) - 2 := by
    have h1 : ((∑ i, popFun (pops N) i : ℕ) : ℝ) = ((N - 2 : ℕ) : ℝ) := by
      rw [popFun_sum, pops_sum N hN2]
    push_cast at h1
    rw [h1, Nat.cast_sub hN2]; push_cast; ring
  have hab := Sabove_add_Sbelow (popFun (pops N)) k
  have hn : (0 : ℝ) < (N : ℝ) - 1 := by linarith
  have hu : ((N : ℝ) - 1) * (1 - zonalZ (popFun (pops N)) k) =
      2 * Sabove (popFun (pops N)) k + popFun (pops N) k - 1 := by
    unfold zonalZ
    rw [hsum]
    have : (1 : ℝ) + ((N : ℝ) - 2) = (N : ℝ) - 1 := by ring
    rw [this]
    field_simp
    rw [hsum] at hab
    linarith
  have hg := allRings_getD (GoodRing N) 1 (pops N) (pops_good N hN) k k.2
  unfold GoodRing at hg
  have hmk : ((pops N).getD k 0 : ℝ) = popFun (pops N) k := by
    simp only [popFun, List.getD_eq_getElem _ _ k.2]; rfl
  have hS : (((1 + ∑ j ∈ range k, (pops N).getD j 0 : ℕ) : ℝ)) = Sabove (popFun (pops N)) k := by
    rw [Sabove_popFun]; push_cast; ring
  rw [hS, hmk] at hg
  rw [hu]
  exact ⟨hg, goodU_sigma hN2 (Nat.cast_nonneg _) hg⟩

/-- `n z_j = N - m_j - 2 S_j` for every ring of `pops N` (`S_j` = prefix sum + 1). -/
lemma pops_nz (N : ℕ) (hN : 2 ≤ N) (j : ℕ) (hj : j < (pops N).length) :
    ((N : ℝ) - 1) * zonalZ (popFun (pops N)) ⟨j, hj⟩ =
      N - ((pops N).getD j 0 : ℝ) - 2 * (1 + ∑ i ∈ range j, ((pops N).getD i 0 : ℝ)) := by
  have hNr : (2 : ℝ) ≤ N := by exact_mod_cast hN
  have hsum : (∑ i, (popFun (pops N) i : ℝ)) = (N : ℝ) - 2 := by
    have h1 : ((∑ i, popFun (pops N) i : ℕ) : ℝ) = ((N - 2 : ℕ) : ℝ) := by
      rw [popFun_sum, pops_sum N hN]
    push_cast at h1
    rw [h1, Nat.cast_sub hN]; push_cast; ring
  have hab := Sabove_add_Sbelow (popFun (pops N)) ⟨j, hj⟩
  have hS := Sabove_popFun (pops N) ⟨j, hj⟩
  have hm : (popFun (pops N) ⟨j, hj⟩ : ℝ) = ((pops N).getD j 0 : ℝ) := by
    simp only [popFun, List.getD_eq_getElem _ _ hj]; rfl
  simp only at hS
  unfold zonalZ
  rw [hsum]
  have e : (1 : ℝ) + ((N : ℝ) - 2) = (N : ℝ) - 1 := by ring
  rw [e, mul_div_cancel₀ _ (by linarith : (N : ℝ) - 1 ≠ 0)]
  rw [hsum] at hab
  rw [← hm, ← hS]
  linarith

/-- **Instance for `RBCrossGlue` (G8)**: `X_N` (`N ≥ 10⁴`) satisfies `ZonalRings K N m' z'` with
`K = (pops N).length`, `m' j = m ⟨j, _⟩`, `z' j = zonalZ m ⟨j, _⟩` (`0` outside `[0, K)`). -/
theorem pops_zonalRings (N : ℕ) (hN : 10000 ≤ N) :
    RBCrossGlue.ZonalRings (pops N).length (N : ℝ)
      (fun j => if h : j < (pops N).length then popFun (pops N) ⟨j, h⟩ else 0)
      (fun j => if h : j < (pops N).length then zonalZ (popFun (pops N)) ⟨j, h⟩ else 0) := by
  have hN2 : 2 ≤ N := by omega
  have hNr : (10000 : ℝ) ≤ N := by exact_mod_cast hN
  have hn : (0 : ℝ) < (N : ℝ) - 1 := by linarith
  have hm : ∀ j (hj : j < (pops N).length),
      (popFun (pops N) ⟨j, hj⟩ : ℝ) = ((pops N).getD j 0 : ℝ) := by
    intro j hj; simp only [popFun, List.getD_eq_getElem _ _ hj]; rfl
  have htot : ∑ i ∈ range (pops N).length, ((pops N).getD i 0 : ℝ) = (N : ℝ) - 2 := by
    have h1 := sum_range_getD (pops N)
    rw [pops_sum N hN2] at h1
    have h2 : ((∑ i ∈ range (pops N).length, (pops N).getD i 0 : ℕ) : ℝ) =
        ((N - 2 : ℕ) : ℝ) := by rw [h1]
    push_cast at h2; rw [h2, Nat.cast_sub hN2]; push_cast; ring
  have hs0 : RBCrossGlue.s0 = s0 := rfl
  refine ⟨by linarith, fun hK0 => ?_, fun hK0 => ?_, fun k hk => ?_, fun k hk => ?_,
    fun k hk => ?_⟩
  · rw [dif_pos hK0, dif_pos hK0]
    have := pops_nz N hN2 0 hK0
    rw [hm 0 hK0]
    simp only [Finset.range_zero, Finset.sum_empty] at this
    linarith
  · have hK1 : (pops N).length - 1 < (pops N).length := by omega
    rw [dif_pos hK1, dif_pos hK1]
    have := pops_nz N hN2 ((pops N).length - 1) hK1
    rw [hm _ hK1]
    have hsplit : ∑ i ∈ range (pops N).length, ((pops N).getD i 0 : ℝ) =
        ∑ i ∈ range ((pops N).length - 1), ((pops N).getD i 0 : ℝ) +
          ((pops N).getD ((pops N).length - 1) 0 : ℝ) := by
      conv_lhs => rw [show (pops N).length = ((pops N).length - 1) + 1 by omega]
      rw [Finset.sum_range_succ]
    linarith
  · have hk1 : k < (pops N).length := by omega
    rw [dif_pos hk, dif_pos hk, dif_pos hk1, dif_pos hk1]
    have h1 := pops_nz N hN2 k hk1
    have h2 := pops_nz N hN2 (k + 1) hk
    rw [hm k hk1, hm (k + 1) hk]
    rw [Finset.sum_range_succ] at h2
    have e : ((N : ℝ) - 1) * (zonalZ (popFun (pops N)) ⟨k, hk1⟩ -
        zonalZ (popFun (pops N)) ⟨k + 1, hk⟩) =
        ((N : ℝ) - 1) * zonalZ (popFun (pops N)) ⟨k, hk1⟩ -
          ((N : ℝ) - 1) * zonalZ (popFun (pops N)) ⟨k + 1, hk⟩ := by ring
    rw [e, h1, h2]; ring
  · rw [dif_pos hk, dif_pos hk]
    obtain ⟨hg, _⟩ := cross_hyps N hN ⟨k, hk⟩
    rw [hs0]
    exact RBCrossGlue.strain_lo_of_u hn rfl hg.2.2.1
  · rw [dif_pos hk, dif_pos hk]
    obtain ⟨hg, _⟩ := cross_hyps N hN ⟨k, hk⟩
    rw [hs0]
    exact RBCrossGlue.strain_hi_of_u hn rfl hg.2.2.2

/-! ## Part J: ring count (G10), strain sums (G9a, G9b) -/

lemma terracePops_length (ts : List (ℕ × ℕ × ℕ)) :
    ((terracePops ts).length : ℝ) = (ts.map (fun t => (t.2.1 : ℝ))).sum := by
  induction ts with
  | nil => simp [terracePops]
  | cons t ts ih =>
    simp only [terracePops, List.flatMap_cons, List.length_append, List.length_replicate,
      List.map_cons, List.sum_cons] at ih ⊢
    push_cast; rw [ih]

lemma bandPops_length (R k : ℕ) (hk : 1 ≤ k) : (bandPops R k).length = k := by
  simp only [bandPops, List.length_append, List.length_replicate]
  have := Nat.mod_lt R (by omega : 0 < k)
  omega

/-- **G10 (ring count)**: `K = (pops N).length ≤ 2.7 √N` for `N ≥ 10⁴`. -/
theorem rings_le (N : ℕ) (hN : 10000 ≤ N) : ((pops N).length : ℝ) ≤ 2.7 * Real.sqrt N := by
  have hN2 : 2 ≤ N := by omega
  obtain ⟨hY157, -, -, -, hRt, hk1, hkY1, -, -, -, -, -, -⟩ := band_facts N hN
  obtain ⟨hL, -⟩ := north_bounds N hN2
  obtain ⟨hp1, hsq, -⟩ := rpow_six N (by omega)
  have hc := cbrt_Ymax_le N
  have hlen : ((pops N).length : ℝ) =
      2 * ((north N).map (fun t => (t.2.1 : ℝ))).sum + (Leq N : ℝ) := by
    rw [pops_eq]
    simp only [List.length_append, List.length_reverse, bandPops_length _ _ hk1]
    push_cast
    rw [terracePops_length]; ring
  rw [hlen]
  generalize (N : ℝ) ^ ((1 : ℝ) / 6) = p at hp1 hsq hc
  rw [hsq] at hL ⊢
  have hNr : (10000 : ℝ) ≤ N := by exact_mod_cast hN
  have hp6 : (N : ℝ) = p ^ 6 := by
    have h1 : Real.sqrt N ^ 2 = N := Real.sq_sqrt (Nat.cast_nonneg N)
    rw [hsq] at h1; rw [← h1]; ring
  have hp46 : 4.6 ≤ p := by
    by_contra h
    rw [not_le] at h
    have : p ^ 6 < 4.6 ^ 6 := pow_lt_pow_left₀ h (by linarith) (by norm_num)
    norm_num at this; linarith only [this, hp6, hNr]
  have htn : 0 ≤ cbrt (Ymax N) := cbrt_nonneg (Ymax_nonneg N)
  generalize cbrt (Ymax N) = t at hRt hc htn
  generalize Ymax N = Y at hY157 hRt hkY1
  generalize (Rb N : ℝ) = R at hRt hkY1
  have hY0 : 0 < Y := by linarith only [hY157]
  -- L_eq ≤ R/Y + 1/2 < t²(1 + 1/(4Y)) + 1/2
  have hk : (Leq N : ℝ) * Y ≤ (t ^ 2 / 4 * (4 * Y + 1)) + Y / 2 := by linarith only [hkY1, hRt]
  have hk2 : (Leq N : ℝ) ≤ 1.002 * t ^ 2 + 1 / 2 := by
    have ht2 : 0 ≤ t ^ 2 := sq_nonneg t
    have h1 : (t ^ 2 / 4 * (4 * Y + 1)) + Y / 2 ≤ (1.002 * t ^ 2 + 1 / 2) * Y := by
      nlinarith only [ht2, hY157]
    exact le_of_mul_le_mul_right (by linarith only [hk, h1]) hY0
  have ht0 : 0 ≤ t ^ 2 := sq_nonneg t
  have htp : t ^ 2 ≤ (5 / 4 * p) ^ 2 := pow_le_pow_left₀ htn hc 2
  have hp3 : 1.5625 * p ^ 2 ≤ 0.34 * p ^ 3 := by nlinarith only [hp46]
  have hp3b : 0.5 ≤ 0.006 * p ^ 3 := by
    have : (4.6 : ℝ) ^ 3 ≤ p ^ 3 := pow_le_pow_left₀ (by norm_num) hp46 3
    norm_num at this; linarith only [this]
  nlinarith only [hL, hk2, htp, hp3, hp3b]

/-- `β = m² n²/(π N u v)` for the ring with `u = n(1 - z)`, `v = 2n - u` (`= RBTerrace.betaT`,
`= RBLedger.betaR`). -/
def betaU (N : ℕ) (u m : ℝ) : ℝ :=
  m ^ 2 * ((N : ℝ) - 1) ^ 2 / (Real.pi * N * u * (2 * ((N : ℝ) - 1) - u))

/-- The strain cost `m (β - β₀)²` of the ring with `T` points above it and population `m`
(the right side of `RBStrainE2.strain_bound0`). -/
def strainRing (N T m : ℕ) : ℝ :=
  (m : ℝ) * (betaU N (2 * (T : ℝ) + m - 1) m - RouteB.Strain.beta0) ^ 2

/-- Sum of a per-ring quantity `f T m` along a list (`T` = points above). -/
def ringSum (f : ℕ → ℕ → ℝ) : ℕ → List ℕ → ℝ
  | _, [] => 0
  | T, m :: l => f T m + ringSum f (T + m) l

lemma ringSum_append (f : ℕ → ℕ → ℝ) : ∀ (T : ℕ) (l₁ l₂ : List ℕ),
    ringSum f T (l₁ ++ l₂) = ringSum f T l₁ + ringSum f (T + l₁.sum) l₂
  | T, [], l₂ => by simp [ringSum]
  | T, a :: l₁, l₂ => by
    simp only [List.cons_append, ringSum, List.sum_cons]
    rw [ringSum_append f (T + a) l₁ l₂, ← add_assoc T a, add_assoc (f T a)]

lemma ringSum_reverse (f : ℕ → ℕ → ℝ) (N : ℕ) (hf : ∀ T m, T + m ≤ N → f (N - T - m) m = f T m) :
    ∀ (T : ℕ) (l : List ℕ), T + l.sum ≤ N → ringSum f (N - T - l.sum) l.reverse = ringSum f T l
  | T, [], _ => by simp [ringSum]
  | T, a :: l, hle => by
    simp only [List.sum_cons] at hle
    rw [List.reverse_cons, ringSum_append]
    have ih := ringSum_reverse f N hf (T + a) l (by omega)
    have e1 : N - T - (a :: l).sum = N - (T + a) - l.sum := by simp only [List.sum_cons]; omega
    have e2 : N - T - (a :: l).sum + l.reverse.sum = N - T - a := by
      simp only [List.sum_cons, List.sum_reverse]; omega
    rw [e1, ih, ← e1, e2]
    simp only [ringSum, add_zero]
    rw [hf T a (by omega)]; ring

lemma ringSum_getD (f : ℕ → ℕ → ℝ) : ∀ (T : ℕ) (l : List ℕ),
    ringSum f T l = ∑ k ∈ range l.length, f (T + ∑ j ∈ range k, l.getD j 0) (l.getD k 0)
  | T, [] => by simp [ringSum]
  | T, a :: l => by
    rw [List.length_cons, Finset.sum_range_succ', ringSum, ringSum_getD f (T + a) l]
    simp only [List.getD_cons_succ, List.getD_cons_zero, Finset.sum_range_succ',
      Finset.range_zero, Finset.sum_empty, add_zero]
    rw [add_comm (f T a)]
    congr 1
    refine Finset.sum_congr rfl (fun k _ => ?_)
    congr 1; ring

lemma ringSum_replicate (f : ℕ → ℕ → ℝ) (M : ℕ) : ∀ (L T : ℕ),
    ringSum f T (List.replicate L M) = ∑ j ∈ range L, f (T + j * M) M
  | 0, T => by simp [ringSum]
  | L + 1, T => by
    rw [List.replicate_succ, ringSum, ringSum_replicate f M L (T + M), Finset.sum_range_succ']
    simp only [zero_mul, add_zero]
    rw [add_comm]
    congr 1
    refine Finset.sum_congr rfl (fun j _ => ?_)
    congr 1; ring

lemma ringSum_sweep (f : ℕ → ℕ → ℝ) (Lf Mf : ℕ → ℕ) (H : ℕ) (c : ℝ)
    (hstep : ∀ S, 1 ≤ S → S - 1 + Lf S * Mf S ≤ H →
      ∑ j ∈ range (Lf S), f (S + j * Mf S) (Mf S) ≤ c * Mf S) :
    ∀ fu S, 1 ≤ S → ringSum f S (terracePops (sweep Lf Mf H fu S)) ≤
      c * ((sweep Lf Mf H fu S).map (fun t => (t.2.2 : ℝ))).sum
  | 0, S, _ => by simp [sweep, terracePops, ringSum]
  | fu + 1, S, hS => by
    simp only [sweep]
    split_ifs with h
    · have e : terracePops ((S, Lf S, Mf S) :: sweep Lf Mf H fu (S + Lf S * Mf S)) =
          List.replicate (Lf S) (Mf S) ++ terracePops (sweep Lf Mf H fu (S + Lf S * Mf S)) := by
        simp [terracePops]
      rw [e, ringSum_append, List.sum_replicate, smul_eq_mul, ringSum_replicate,
        List.map_cons, List.sum_cons, mul_add]
      have := ringSum_sweep f Lf Mf H c hstep fu (S + Lf S * Mf S) (by omega)
      linarith [hstep S hS h]
    · simp [terracePops, ringSum]

lemma ringSum_window (f : ℕ → ℕ → ℝ) (P : ℕ → Prop) (A B : ℕ) (c : ℝ)
    (hf : ∀ T m, A ≤ T → T + m ≤ B → P m → f T m ≤ c * m) :
    ∀ (T : ℕ) (l : List ℕ), A ≤ T → T + l.sum ≤ B → (∀ x ∈ l, P x) →
      ringSum f T l ≤ c * l.sum
  | T, [], _, _, _ => by simp [ringSum]
  | T, a :: l, hA, hB, hP => by
    simp only [List.sum_cons] at hB
    have h1 := hf T a hA (by omega) (hP a (by simp))
    have h2 := ringSum_window f P A B c hf (T + a) l (by omega) (by omega)
      (fun x hx => hP x (by simp [hx]))
    simp only [ringSum, List.sum_cons, Nat.cast_add]; linarith

lemma strainRing_mirror (N : ℕ) (T m : ℕ) (h : T + m ≤ N) :
    strainRing N (N - T - m) m = strainRing N T m := by
  unfold strainRing betaU
  have e : 2 * ((N - T - m : ℕ) : ℝ) + m - 1 = 2 * ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1) := by
    rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; ring
  rw [e]
  congr 3
  ring

/-- `β - β₀ = β₀ (n² m² - P)/P`, `P = s₀ N u v`. -/
lemma betaU_sub (N : ℕ) (u m : ℝ) (hP : 0 < s0 * N * u * (2 * ((N : ℝ) - 1) - u)) :
    betaU N u m - RouteB.Strain.beta0 = RouteB.Strain.beta0 *
      ((((N : ℝ) - 1) ^ 2 * m ^ 2 - s0 * N * u * (2 * ((N : ℝ) - 1) - u)) /
        (s0 * N * u * (2 * ((N : ℝ) - 1) - u))) := by
  unfold betaU RouteB.Strain.beta0
  have hs : s0 * N * u * (2 * ((N : ℝ) - 1) - u) =
      Real.sqrt 3 / 2 * (Real.pi * N * u * (2 * ((N : ℝ) - 1) - u)) := by unfold s0; ring
  rw [hs] at hP ⊢
  have h3 : (0 : ℝ) < Real.sqrt 3 / 2 := by positivity
  have hQ : 0 < Real.pi * N * u * (2 * ((N : ℝ) - 1) - u) := by
    by_contra h; rw [not_lt] at h; nlinarith
  generalize Real.pi * N * u * (2 * ((N : ℝ) - 1) - u) = Q at hQ ⊢
  have h3' : Real.sqrt 3 ≠ 0 := by positivity
  field_simp

/-- `(β - β₀)² ≤ (3/4) c²` if `|n²m² - P| ≤ c P`. -/
lemma betaU_dev_sq {N : ℕ} {u m c : ℝ} (hP : 0 < s0 * N * u * (2 * ((N : ℝ) - 1) - u))
    (h : |((N : ℝ) - 1) ^ 2 * m ^ 2 - s0 * N * u * (2 * ((N : ℝ) - 1) - u)| ≤
      c * (s0 * N * u * (2 * ((N : ℝ) - 1) - u))) :
    (betaU N u m - RouteB.Strain.beta0) ^ 2 ≤ 3 / 4 * c ^ 2 := by
  rw [betaU_sub N u m hP, mul_pow]
  have hb : RouteB.Strain.beta0 ^ 2 = 3 / 4 := by
    unfold RouteB.Strain.beta0; rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  rw [hb]
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  set P := s0 * N * u * (2 * ((N : ℝ) - 1) - u)
  have h1 : |(((N : ℝ) - 1) ^ 2 * m ^ 2 - P) / P| ≤ c := by
    rw [abs_div, abs_of_pos hP, div_le_iff₀ hP]; exact h
  have h2 := sq_abs ((((N : ℝ) - 1) ^ 2 * m ^ 2 - P) / P)
  rw [← h2]
  exact pow_le_pow_left₀ (abs_nonneg _) h1 2

/-- Pure-real bound behind G9a: `L ((M + ½)/M² + 2s(L - 1)/M)² ≤ 121/192` on an accepted
terrace (`s ≤ 2.75`; `M ≥ 4` if `L = 1`; `M ≥ 23`, `L ≤ w²/4`, `w³ = M + ½` if `L ≥ 2`). -/
lemma terrace_delta_sq {s L M w : ℝ} (hs0 : 0 ≤ s) (hs : s ≤ 2.75) (hL : 1 ≤ L)
    (hcase : (L = 1 ∧ 4 ≤ M) ∨ (23 ≤ M ∧ L ≤ w ^ 2 / 4 ∧ 0 ≤ w ∧ w ^ 3 = M + 1 / 2)) :
    L * ((M + 1 / 2) / M ^ 2 + 2 * s * (L - 1) / M) ^ 2 ≤ 121 / 192 := by
  rcases hcase with ⟨rfl, hM⟩ | ⟨hM, hLw, hw0, hw3⟩
  · have hM0 : 0 < M := by linarith
    have h1 : (M + 1 / 2) / M ^ 2 ≤ 9 / 32 := by
      rw [div_le_iff₀ (by positivity)]; nlinarith
    have h0 : 0 ≤ (M + 1 / 2) / M ^ 2 := by positivity
    simp only [sub_self, mul_zero, zero_div, add_zero, one_mul]
    nlinarith
  · have hM0 : 0 < M := by linarith
    have hw2 : 2.86 ≤ w := by
      by_contra h
      rw [not_le] at h
      have : w ^ 3 < 2.86 ^ 3 := pow_lt_pow_left₀ h hw0 (by norm_num)
      norm_num at this; linarith
    -- δ M ≤ w³/M + s (w²/2 - 2)
    set δ := (M + 1 / 2) / M ^ 2 + 2 * s * (L - 1) / M with hδ
    have hδM : δ * M = (M + 1 / 2) / M + 2 * s * (L - 1) := by
      rw [hδ]; field_simp
    have hA : (M + 1 / 2) / M ≤ 1 + 1 / 46 := by
      rw [div_le_iff₀ hM0]; linarith
    have hB : 2 * s * (L - 1) ≤ 2.75 * (w ^ 2 / 2 - 2) := by
      have h1 : 2 * s * (L - 1) ≤ 2 * s * (w ^ 2 / 4 - 1) :=
        mul_le_mul_of_nonneg_left (by linarith) (by linarith)
      have h2 : 0 ≤ w ^ 2 / 4 - 1 := by nlinarith
      have h3 : 2 * s * (w ^ 2 / 4 - 1) ≤ 2 * 2.75 * (w ^ 2 / 4 - 1) :=
        mul_le_mul_of_nonneg_right (by linarith) h2
      linarith
    have hδ0 : 0 ≤ δ := by rw [hδ]; have : 0 ≤ L - 1 := by linarith
                           positivity
    have hD : δ * M ≤ 1.375 * w ^ 2 - 4.478 := by
      rw [hδM]; nlinarith
    have hD0 : 0 ≤ δ * M := by positivity
    -- L δ² M² ≤ (w²/4)(1.375 w² - 4.478)² ≤ (121/192) M²
    have h1 : L * (δ * M) ^ 2 ≤ w ^ 2 / 4 * (1.375 * w ^ 2 - 4.478) ^ 2 := by
      have := pow_le_pow_left₀ hD0 hD 2
      have hp : 0 ≤ (δ * M) ^ 2 := sq_nonneg _
      calc L * (δ * M) ^ 2 ≤ w ^ 2 / 4 * (δ * M) ^ 2 := mul_le_mul_of_nonneg_right hLw hp
        _ ≤ w ^ 2 / 4 * (1.375 * w ^ 2 - 4.478) ^ 2 :=
          mul_le_mul_of_nonneg_left this (by positivity)
    have hMw : M = w ^ 3 - 1 / 2 := by linarith
    have h2 : w ^ 2 / 4 * (1.375 * w ^ 2 - 4.478) ^ 2 ≤ 121 / 192 * M ^ 2 := by
      rw [hMw]
      have hw4 : 0 ≤ w - 2.86 := by linarith
      nlinarith [pow_le_pow_left₀ (by norm_num) hw2 2, pow_le_pow_left₀ (by norm_num) hw2 3,
        pow_le_pow_left₀ (by norm_num) hw2 4, mul_nonneg hw4 (sq_nonneg w),
        mul_nonneg hw4 (pow_nonneg hw0 3), mul_nonneg hw4 (pow_nonneg hw0 4),
        mul_nonneg hw4 (pow_nonneg hw0 5)]
    have h3 : L * δ ^ 2 * M ^ 2 ≤ 121 / 192 * M ^ 2 := by
      have : L * (δ * M) ^ 2 = L * δ ^ 2 * M ^ 2 := by ring
      linarith
    exact le_of_mul_le_mul_right h3 (by positivity)

/-- The two cases of an accepted terrace (`N ≥ 200`): `L = 1, M ≥ 4`, or `M ≥ 23` and
`L ≤ cbrt(M + ½)²/4`. -/
lemma terrace_case (N S : ℕ) (hN : 200 ≤ N) (hS : 1 ≤ S)
    (hacc : S - 1 + Lrule N S * Mrule N S ≤ Hroom N) :
    ((Lrule N S : ℝ) = 1 ∧ (4 : ℝ) ≤ Mrule N S) ∨
      ((23 : ℝ) ≤ Mrule N S ∧ (Lrule N S : ℝ) ≤ cbrt ((Mrule N S : ℝ) + 1 / 2) ^ 2 / 4) := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hs0 : 0 < s0 := by linarith
  have hN2 : 2 ≤ N := by omega
  have hH := Hroom_le N hN2
  have hL1 : 1 ≤ Lrule N S := le_max_left _ _
  have hM1 : 1 ≤ Mrule N S := le_max_left _ _
  have hroomN : 2 * S + 2 * (Lrule N S * Mrule N S) ≤ N := by omega
  have hSN : 2 * S ≤ N := by omega
  have hNr : (200 : ℝ) ≤ N := by exact_mod_cast hN
  have hSr : (1 : ℝ) ≤ S := by exact_mod_cast hS
  have hLr : (1 : ℝ) ≤ Lrule N S := by exact_mod_cast hL1
  have hMr : (1 : ℝ) ≤ Mrule N S := by exact_mod_cast hM1
  have hroomr : 2 * (S : ℝ) + 2 * ((Lrule N S : ℝ) * Mrule N S) ≤ N := by exact_mod_cast hroomN
  obtain ⟨hx0, hxeq⟩ := mstar_spec N S (Lrule N S) hN2 hS hSN
  obtain ⟨hy0, hyeq⟩ := mstar_spec N S 1 hN2 hS hSN
  have hLdef' : Lrule N S = max 1 ⌊cbrt (mstar N S 1) ^ 2 / 4⌋₊ := rfl
  have hMdef' : Mrule N S = max 1 ⌊mstar N S (Lrule N S) + 1 / 2⌋₊ := rfl
  have hMfl : ⌊mstar N S (Lrule N S) + 1 / 2⌋₊ ≤ Mrule N S := by rw [hMdef']; exact le_max_right _ _
  generalize mstar N S (Lrule N S) = x at hx0 hxeq hMdef' hMfl
  generalize mstar N S 1 = y at hy0 hyeq hLdef'
  generalize Lrule N S = L at hL1 hLr hroomN hroomr hxeq hLdef' hMdef' ⊢
  generalize Mrule N S = M at hM1 hMr hroomN hroomr hMdef' hMfl ⊢
  simp only [Nat.cast_one, one_mul] at hyeq
  have hxM : x < M + 1 / 2 := by
    have h1 := Nat.lt_floor_add_one (x + 1 / 2)
    have : (⌊x + 1 / 2⌋₊ : ℝ) ≤ M := by exact_mod_cast hMfl
    linarith
  obtain ⟨hu0, hu⟩ := tr_north (n := (N : ℝ) - 1) rfl hSr hLr hMr hroomr hx0 hxM
  have hx35 := tr_big2 hs1 rfl hNr hSr hLr hx0 hu hxeq
  have hfl4 : 4 ≤ ⌊x + 1 / 2⌋₊ := Nat.le_floor (by push_cast; linarith)
  have hMeq : M = ⌊x + 1 / 2⌋₊ := by rw [hMdef']; exact max_eq_right (by omega)
  have hM4 : (4 : ℝ) ≤ M := by
    have : (4 : ℝ) ≤ (⌊x + 1 / 2⌋₊ : ℝ) := by exact_mod_cast hfl4
    rw [hMeq]; exact this
  have hxy := tr_xy hs0 rfl (by linarith) hSr hLr hx0 hy0 hu hxeq hyeq
  by_cases hfl : ⌊cbrt y ^ 2 / 4⌋₊ ≤ 1
  · have hL : L = 1 := by rw [hLdef']; omega
    left; exact ⟨by rw [hL]; norm_num, hM4⟩
  · rw [not_le] at hfl
    have hL : L = ⌊cbrt y ^ 2 / 4⌋₊ := by rw [hLdef']; omega
    have hL2 : 2 ≤ L := by rw [hL]; exact hfl
    exact Or.inr (tr_Lbig hy0 hxy hxM hL hL2)

/-- **G9a (U6(a), terraces)**: on an accepted northern terrace (`N ≥ 200`),
`Σ_{j<L} m_j (β_j - β₀)² ≤ M`. -/
theorem terrace_strain (N S : ℕ) (hN : 200 ≤ N) (hS : 1 ≤ S)
    (hacc : S - 1 + Lrule N S * Mrule N S ≤ Hroom N) :
    ∑ j ∈ range (Lrule N S), strainRing N (S + j * Mrule N S) (Mrule N S) ≤ Mrule N S := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hNr : (200 : ℝ) ≤ N := by exact_mod_cast hN
  have hn : (0 : ℝ) < (N : ℝ) - 1 := by linarith
  have hsn : s0 * N ≤ 2.75 * ((N : ℝ) - 1) := by nlinarith
  have hM1 : (1 : ℝ) ≤ Mrule N S := by exact_mod_cast (le_max_left _ _ : 1 ≤ Mrule N S)
  have hL1 : (1 : ℝ) ≤ Lrule N S := by exact_mod_cast (le_max_left _ _ : 1 ≤ Lrule N S)
  set n : ℝ := (N : ℝ) - 1 with hndef
  set M : ℝ := (Mrule N S : ℝ) with hMdef
  set L : ℝ := (Lrule N S : ℝ) with hLdef
  set s : ℝ := s0 * N / n with hsdef
  have hs0 : 0 ≤ s := by rw [hsdef]; have : 0 < s0 := by linarith
                         positivity
  have hs275 : s ≤ 2.75 := by rw [hsdef, div_le_iff₀ hn]; linarith
  set δ : ℝ := (M + 1 / 2) / M ^ 2 + 2 * s * (L - 1) / M with hδ
  have hδ0 : 0 ≤ δ := by
    rw [hδ]; have : 0 ≤ L - 1 := by linarith
    have : 0 < M := by linarith
    positivity
  have hLδ : L * δ ^ 2 ≤ 121 / 192 := by
    apply terrace_delta_sq hs0 hs275 hL1
    rcases terrace_case N S hN hS hacc with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Or.inl ⟨h1, h2⟩
    · exact Or.inr ⟨h1, h2, cbrt_nonneg (by linarith), cbrt_cube (by linarith)⟩
  have hring : ∀ j < Lrule N S, strainRing N (S + j * Mrule N S) (Mrule N S) ≤
      M * (192 / 121 * δ ^ 2) := by
    intro j hj
    obtain ⟨e1, e2⟩ := terrace_envelope N S hN hS hacc j hj
    have hu : 2 * ((S + j * Mrule N S : ℕ) : ℝ) + (Mrule N S : ℝ) - 1 =
        2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ) := by push_cast; ring
    unfold strainRing
    rw [hu]
    set P := s0 * N * (2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ)) *
      (2 * ((N : ℝ) - 1) - (2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ))) with hP
    have hnM : 0 < n ^ 2 * M ^ 2 := by have : 0 < M := by linarith
                                       positivity
    obtain ⟨_, e2b⟩ := abs_le.mp e2
    have hPlo : 11 / 16 * (n ^ 2 * M ^ 2) ≤ P := by linarith
    have hP0 : 0 < P := by linarith
    have hE : ((N : ℝ) - 1) ^ 2 * ((Mrule N S : ℝ) + 1 / 2) +
        2 * s0 * N * ((N : ℝ) - 1) * (Mrule N S : ℝ) * ((Lrule N S : ℝ) - 1) =
        δ * (n ^ 2 * M ^ 2) := by
      rw [hδ, hsdef]
      have : 0 < M := by linarith
      field_simp
      ring
    rw [hE] at e1
    have hc : |n ^ 2 * M ^ 2 - P| ≤ (16 / 11 * δ) * P := by
      refine e1.trans ?_
      have := mul_le_mul_of_nonneg_left hPlo hδ0
      nlinarith
    have hdev := betaU_dev_sq (N := N) (u := 2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ))
      (m := (Mrule N S : ℝ)) (c := 16 / 11 * δ) hP0 hc
    have : 3 / 4 * (16 / 11 * δ) ^ 2 = 192 / 121 * δ ^ 2 := by ring
    rw [this] at hdev
    exact mul_le_mul_of_nonneg_left hdev (by linarith)
  calc ∑ j ∈ range (Lrule N S), strainRing N (S + j * Mrule N S) (Mrule N S)
      ≤ ∑ j ∈ range (Lrule N S), M * (192 / 121 * δ ^ 2) :=
        Finset.sum_le_sum (fun j hj => hring j (Finset.mem_range.mp hj))
    _ = M * (192 / 121 * (L * δ ^ 2)) := by rw [Finset.sum_const, Finset.card_range]; simp; ring
    _ ≤ M * 1 := by
        apply mul_le_mul_of_nonneg_left _ (by linarith)
        linarith
    _ = Mrule N S := by ring

/-- **G9a, all northern terraces**: `Σ_{north rings} m(β - β₀)² ≤ Σ_t M_t` (`N ≥ 200`). -/
theorem north_strain (N : ℕ) (hN : 200 ≤ N) :
    ringSum (strainRing N) 1 (terracePops (north N)) ≤
      ((north N).map (fun t => (t.2.2 : ℝ))).sum := by
  have := ringSum_sweep (strainRing N) (Lrule N) (Mrule N) (Hroom N) 1
    (fun S hS hacc => by rw [one_mul]; exact terrace_strain N S hN hS hacc) N 1 le_rfl
  rw [one_mul] at this
  exact this

lemma band_m_bounds (R k m : ℕ) (hk : 1 ≤ k) (hm : m = R / k ∨ m = R / k + 1) :
    (R : ℝ) < ((m : ℝ) + 1) * k ∧ ((m : ℝ) - 1) * k ≤ R := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hdm := Nat.div_add_mod R k
  have hmod := Nat.mod_lt R (by omega : 0 < k)
  have e : ((k * (R / k) + R % k : ℕ) : ℝ) = R := by rw [hdm]
  push_cast at e
  have h1 : ((R % k : ℕ) : ℝ) < k := by exact_mod_cast hmod
  have h0 : (0 : ℝ) ≤ ((R % k : ℕ) : ℝ) := Nat.cast_nonneg _
  rcases hm with rfl | rfl
  · constructor
    · linarith only [e, h1]
    · linarith only [e, h0, hk0]
  · push_cast
    constructor
    · linarith only [e, h1, hk0]
    · linarith only [e, h0]

/-- Sharp band populations: `|m - Y_max| ≤ 2 Y_max^{1/3}`. -/
lemma band_dev {t Y R k m : ℝ} (ht : 5.4 ≤ t) (hY : Y = t ^ 3) (hRlo : (t ^ 2 / 2 - 2) * Y ≤ R)
    (hk1 : k * Y ≤ R + Y / 2) (hk2 : R - Y / 2 < k * Y) (_hk0 : 0 < k) (hm0 : 0 ≤ m)
    (hmlo : R < (m + 1) * k) (hmhi : (m - 1) * k ≤ R) : Y - 2 * t ≤ m ∧ m ≤ Y + 2 * t := by
  have ht0 : 0 < t := by linarith
  have ht2 : 29.16 ≤ t ^ 2 := by nlinarith
  have hY157 : 157 ≤ Y := by
    have : (5.4 : ℝ) ^ 3 ≤ t ^ 3 := pow_le_pow_left₀ (by norm_num) ht 3
    norm_num at this; linarith
  have hY0 : 0 < Y := by linarith
  have hA : 12.5 ≤ t ^ 2 / 2 - 2 := by linarith
  have hR0 : 12.5 * Y ≤ R := le_trans (mul_le_mul_of_nonneg_right hA hY0.le) hRlo
  have hRA : (t ^ 2 / 2 - 2) * Y * (2 * t - 1) ≤ R * (2 * t - 1) :=
    mul_le_mul_of_nonneg_right hRlo (by linarith)
  have htt : 11.88 ≤ t * (t - 1) / 2 := by nlinarith
  constructor
  · by_contra h
    rw [not_le] at h
    have h1 : R * Y < (m + 1) * k * Y := mul_lt_mul_of_pos_right hmlo hY0
    have h2 : (m + 1) * (k * Y) ≤ (m + 1) * (R + Y / 2) := mul_le_mul_of_nonneg_left hk1 (by linarith)
    have h3 : (m + 1) * (R + Y / 2) < (Y - 2 * t + 1) * (R + Y / 2) :=
      mul_lt_mul_of_pos_right (by linarith) (by linarith)
    have h4 : R * (2 * t - 1) < (Y - 2 * t + 1) * Y / 2 := by nlinarith
    have h5 : (t ^ 2 / 2 - 2) * (2 * t - 1) * Y < (Y + 1) / 2 * Y := by nlinarith
    have h6 : (t ^ 2 / 2 - 2) * (2 * t - 1) < (Y + 1) / 2 := lt_of_mul_lt_mul_right h5 hY0.le
    rw [hY] at h6
    nlinarith
  · by_contra h
    rw [not_le] at h
    have hm1 : 0 < m - 1 := by linarith
    have h1 : (m - 1) * (R - Y / 2) < (m - 1) * (k * Y) := mul_lt_mul_of_pos_left hk2 hm1
    have h2 : (m - 1) * k * Y ≤ R * Y := mul_le_mul_of_nonneg_right hmhi hY0.le
    have h3 : (Y + 2 * t - 1) * (R - Y / 2) < (m - 1) * (R - Y / 2) :=
      mul_lt_mul_of_pos_right (by linarith) (by linarith)
    have h4 : R * (2 * t - 1) < (Y + 2 * t - 1) * Y / 2 := by nlinarith
    have h5 : (t ^ 2 / 2 - 2) * (2 * t - 1) * Y < (Y + 2 * t) / 2 * Y := by nlinarith
    have h6 : (t ^ 2 / 2 - 2) * (2 * t - 1) < (Y + 2 * t) / 2 := lt_of_mul_lt_mul_right h5 hY0.le
    rw [hY] at h6
    nlinarith

/-- Sharp band strain: `t² |n²m² - Y²(n² - d²)| ≤ 16 Y²(n² - d²)`, i.e. `|σ| = O(N^{-1/3})`. -/
lemma band_ratio {t Y n m d R : ℝ} (ht : 5.4 ≤ t) (hY : Y = t ^ 3)
    (hm : Y - 2 * t ≤ m ∧ m ≤ Y + 2 * t) (hRn : R * t ≤ 2.735 * n) (hd : d ^ 2 ≤ R ^ 2)
    (hn : 0 < n) (hR0 : 0 ≤ R) :
    t ^ 2 * |n ^ 2 * m ^ 2 - Y ^ 2 * (n ^ 2 - d ^ 2)| ≤ 16 * (Y ^ 2 * (n ^ 2 - d ^ 2)) := by
  have ht0 : 0 < t := by linarith
  have ht2 : 29.16 ≤ t ^ 2 := by nlinarith
  have hY0 : 0 < Y := by rw [hY]; positivity
  have hYt : 2 * t ≤ Y := by rw [hY]; nlinarith
  -- d² t² ≤ 7.4803 n²
  have hdt : d ^ 2 * t ^ 2 ≤ 7.4803 * n ^ 2 := by
    have h1 : d ^ 2 * t ^ 2 ≤ R ^ 2 * t ^ 2 := mul_le_mul_of_nonneg_right hd (sq_nonneg t)
    have h2 : (R * t) ^ 2 ≤ (2.735 * n) ^ 2 := pow_le_pow_left₀ (by positivity) hRn 2
    nlinarith
  have hd2 : d ^ 2 ≤ 0.2566 * n ^ 2 := by
    have : 0.2566 * n ^ 2 * t ^ 2 ≥ 7.4803 * n ^ 2 := by nlinarith [sq_nonneg n]
    by_contra h; rw [not_le] at h
    have : 0.2566 * n ^ 2 * t ^ 2 < d ^ 2 * t ^ 2 := mul_lt_mul_of_pos_right h (by positivity)
    linarith
  -- m² vs Y²
  have hm2u : t ^ 2 * (m ^ 2 - Y ^ 2) ≤ 4.14 * Y ^ 2 := by
    have hmY : m ^ 2 ≤ (Y + 2 * t) ^ 2 := pow_le_pow_left₀ (by linarith) hm.2 2
    have e : t ^ 2 * ((Y + 2 * t) ^ 2 - Y ^ 2) = 4 * Y ^ 2 + 4 * t ^ 4 := by rw [hY]; ring
    have h4 : 4 * t ^ 4 ≤ 0.14 * Y ^ 2 := by
      rw [hY]; have : 0 ≤ t ^ 4 := by positivity
      nlinarith [pow_le_pow_left₀ (by norm_num) ht 2]
    nlinarith [mul_le_mul_of_nonneg_left (sub_le_sub_right hmY (Y ^ 2)) (sq_nonneg t)]
  have hm2l : t ^ 2 * (Y ^ 2 - m ^ 2) ≤ 4 * Y ^ 2 := by
    have hmY : (Y - 2 * t) ^ 2 ≤ m ^ 2 := pow_le_pow_left₀ (by linarith) hm.1 2
    have e : t ^ 2 * (Y ^ 2 - (Y - 2 * t) ^ 2) = 4 * Y ^ 2 - 4 * t ^ 4 := by rw [hY]; ring
    have : 0 ≤ t ^ 4 := by positivity
    nlinarith [mul_le_mul_of_nonneg_left (sub_le_sub_left hmY (Y ^ 2)) (sq_nonneg t)]
  have hY2 : 0 ≤ Y ^ 2 := sq_nonneg Y
  have hn2 : 0 ≤ n ^ 2 := sq_nonneg n
  have p1 := mul_le_mul_of_nonneg_left hm2u hn2
  have p2 := mul_le_mul_of_nonneg_left hdt hY2
  have p3 := mul_le_mul_of_nonneg_left hd2 hY2
  have p4 := mul_le_mul_of_nonneg_left hm2l hn2
  have p5 : 0 ≤ Y ^ 2 * d ^ 2 * t ^ 2 := by positivity
  have p6 : 0 ≤ n ^ 2 * Y ^ 2 := by positivity
  have ht2p : 0 < t ^ 2 := by positivity
  have hX : |t ^ 2 * (n ^ 2 * m ^ 2 - Y ^ 2 * (n ^ 2 - d ^ 2))| ≤ 16 * (Y ^ 2 * (n ^ 2 - d ^ 2)) := by
    rw [abs_le]; constructor <;> nlinarith
  rwa [abs_mul, abs_of_pos ht2p] at hX

set_option maxHeartbeats 1000000 in
/-- **G9b, per band ring** (`N ≥ 10⁴`): `m(β - β₀)² ≤ (192/t⁴) m`, `t = Y_max^{1/3}`. -/
theorem band_strain_ring (N : ℕ) (hN : 10000 ≤ N) (T m : ℕ) (hT : Send N ≤ T)
    (hTm : T + m ≤ Send N + Rb N) (hm : m = Rb N / Leq N ∨ m = Rb N / Leq N + 1) :
    strainRing N T m ≤ 192 / cbrt (Ymax N) ^ 4 * m := by
  have hNr : (10000 : ℝ) ≤ N := by exact_mod_cast hN
  obtain ⟨hY157, hY2, hRY, hRn, hRt, hkge, hkY1, hkY2, hRr, ht54, ht3, ht6, hRlo2⟩ :=
    band_facts N hN
  obtain ⟨hmlo, hmhi⟩ := band_m_bounds (Rb N) (Leq N) m hkge hm
  generalize cbrt (Ymax N) = t at hRt ht54 ht3 ht6 hRlo2 ⊢
  generalize Ymax N = Y at hY157 hY2 hRY hRn hkY1 hkY2 hRt ht3 hRlo2
  generalize Leq N = k at hkge hkY1 hkY2 hmlo hmhi
  generalize Rb N = R at hTm hRY hRn hkY1 hkY2 hRr hRt hRlo2 hmlo hmhi
  generalize Send N = S at hT hTm hRr
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hkge
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hmb := band_dev ht54 ht3.symm hRlo2 hkY1 hkY2 hk0 hm0 hmlo hmhi
  have hTr : (S : ℝ) ≤ T := by exact_mod_cast hT
  have hTmr : (T : ℝ) + m ≤ S + R := by exact_mod_cast hTm
  have hd1 : ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1) ≤ R := by linarith only [hRr, hTr, hm0]
  have hd2 : -(R : ℝ) ≤ ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1) := by
    linarith only [hRr, hTmr, hm0]
  have hdR := sq_le_sq' hd2 hd1
  have ht0 : 0 < t := by linarith only [ht54]
  have ht3p : 157 ≤ t ^ 3 := by rw [ht3]; exact hY157
  have hRtn : (R : ℝ) * t ≤ 2.735 * ((N : ℝ) - 1) := by
    obtain ⟨hs1, hs2⟩ := s0_bounds
    have h6 : t ^ 6 ≤ 2.73 * N := by rw [ht6]; nlinarith only [hs2, hNr]
    have h1 : (R : ℝ) * t ≤ t ^ 2 / 4 * (4 * Y + 1) * t := mul_le_mul_of_nonneg_right hRt.le ht0.le
    have e : t ^ 2 / 4 * (4 * Y + 1) * t = t ^ 6 + t ^ 3 / 4 := by rw [← ht3]; ring
    have h7 : 0.287 * t ^ 3 ≤ 0.00183 * t ^ 6 := by
      have : t ^ 6 = t ^ 3 * t ^ 3 := by ring
      rw [this]; nlinarith only [ht3p]
    nlinarith only [h1, e, h6, h7, ht3p]
  have hR0 : (0 : ℝ) ≤ R := Nat.cast_nonneg R
  have hrat := band_ratio ht54 ht3.symm hmb hRtn hdR (by linarith only [hNr]) hR0
  have huv : s0 * N * (2 * (T : ℝ) + m - 1) * (2 * ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1)) =
      Y ^ 2 * (((N : ℝ) - 1) ^ 2 - (((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1)) ^ 2) := by
    rw [hY2]; ring
  have hRn2 : (R : ℝ) < (N : ℝ) - 1 := by linarith only [hRn, hNr]
  have hP0 : 0 < s0 * N * (2 * (T : ℝ) + m - 1) * (2 * ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1)) := by
    rw [huv]
    have : 0 < Y ^ 2 := by positivity
    have hn1 : 0 < (N : ℝ) - 1 := by linarith only [hNr]
    have : 0 < ((N : ℝ) - 1) ^ 2 - (((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1)) ^ 2 := by
      have h1 : (((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1)) ^ 2 ≤ (R : ℝ) ^ 2 := hdR
      have h2 : (R : ℝ) ^ 2 < ((N : ℝ) - 1) ^ 2 := by nlinarith only [hR0, hRn2]
      linarith only [h1, h2]
    positivity
  have ht2 : 0 < t ^ 2 := by positivity
  have hc : |((N : ℝ) - 1) ^ 2 * (m : ℝ) ^ 2 -
      s0 * N * (2 * (T : ℝ) + m - 1) * (2 * ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1))| ≤
      (16 / t ^ 2) * (s0 * N * (2 * (T : ℝ) + m - 1) *
        (2 * ((N : ℝ) - 1) - (2 * (T : ℝ) + m - 1))) := by
    rw [huv, div_mul_eq_mul_div, le_div_iff₀ ht2, mul_comm]
    exact hrat
  have hdev := betaU_dev_sq hP0 hc
  unfold strainRing
  have e : 3 / 4 * (16 / t ^ 2) ^ 2 = 192 / t ^ 4 := by field_simp; ring
  rw [e] at hdev
  rw [mul_comm (192 / t ^ 4)]
  exact mul_le_mul_of_nonneg_left hdev hm0

/-- **G9b (U6(a), band)** (`N ≥ 10⁴`): `Σ_band m(β - β₀)² ≤ 243 N^{1/6}`. -/
theorem band_strain (N : ℕ) (hN : 10000 ≤ N) :
    ringSum (strainRing N) (Send N) (bandPops (Rb N) (Leq N)) ≤ 243 * (N : ℝ) ^ ((1 : ℝ) / 6) := by
  have h := ringSum_window (strainRing N) (fun m => m = Rb N / Leq N ∨ m = Rb N / Leq N + 1)
    (Send N) (Send N + Rb N) (192 / cbrt (Ymax N) ^ 4)
    (fun T m h1 h2 h3 => band_strain_ring N hN T m h1 h2 h3) (Send N) (bandPops (Rb N) (Leq N))
    le_rfl
    (by rw [bandPops_sum']) (by
      intro x hx
      simp only [bandPops, List.mem_append, List.mem_replicate] at hx
      omega)
  rw [bandPops_sum'] at h
  obtain ⟨hY157, -, -, -, hRt, -, -, -, -, ht54, ht3, -, -⟩ := band_facts N hN
  have hc := cbrt_Ymax_le N
  generalize cbrt (Ymax N) = t at h hRt ht54 ht3 hc
  generalize Ymax N = Y at hRt ht3 hY157
  have ht0 : 0 < t := by linarith only [ht54]
  have ht4 : 0 < t ^ 4 := by positivity
  have hR : 192 / t ^ 4 * (Rb N : ℝ) ≤ 194 * t := by
    rw [div_mul_eq_mul_div, div_le_iff₀ ht4]
    have e : t ^ 2 / 4 * (4 * Y + 1) = t ^ 5 + t ^ 2 / 4 := by rw [← ht3]; ring
    have h5 : t ^ 2 / 4 * 192 ≤ 2 * t ^ 5 := by
      have : t ^ 5 = t ^ 2 * t ^ 3 := by ring
      rw [this]; nlinarith only [ht3, hY157, sq_nonneg t]
    nlinarith only [hRt, e, h5]
  have hp : 0 ≤ (N : ℝ) ^ ((1 : ℝ) / 6) := Real.rpow_nonneg (Nat.cast_nonneg N) _
  linarith only [h, hR, hc, hp]

/-- **G9 total** (`N ≥ 10⁴`): `Σ_{all rings} m_k(β_k - β₀)² ≤ 2 Σ_t M_t + 243 N^{1/6}`, the sum
over the rings of `pops N` (north to south; index form via `ringSum_getD`). -/
theorem strain_total (N : ℕ) (hN : 10000 ≤ N) :
    ringSum (strainRing N) 1 (pops N) ≤
      2 * ((north N).map (fun t => (t.2.2 : ℝ))).sum + 243 * (N : ℝ) ^ ((1 : ℝ) / 6) := by
  have hN2 : 2 ≤ N := by omega
  have hns := north_sum N
  have hReq := Rb_eq N hN2
  have hS1 : 1 ≤ Send N := sweepEnd_ge _ _ _ _ _
  have hn := north_strain N (by omega)
  rw [pops_eq, ringSum_append, ringSum_append]
  have hb := band_strain N hN
  have e1 : 1 + (terracePops (north N)).sum = Send N := by omega
  rw [e1]
  have hs := ringSum_reverse (strainRing N) N (strainRing_mirror N) 1 (terracePops (north N))
    (by omega)
  have e2 : 1 + ((terracePops (north N) ++ bandPops (Rb N) (Leq N)).sum) =
      N - 1 - (terracePops (north N)).sum := by
    rw [List.sum_append, bandPops_sum']; omega
  rw [e2, hs]
  linarith

/-! ## Part K: the block structure of `X_N` (G5) -/

/-- Expand a list of blocks `(L, M)` into ring populations. -/
def expand (bl : List (ℕ × ℕ)) : List ℕ := bl.flatMap (fun b => List.replicate b.1 b.2)

/-- The blocks `(L, M)` of `X_N`, north to south: the sweep terraces, the two band runs
(`L_eq - r` rings of `q`, `r` rings of `q + 1`), the mirrored terraces. -/
def blocksLM (N : ℕ) : List (ℕ × ℕ) :=
  (north N).map (fun t => (t.2.1, t.2.2)) ++
    [(Leq N - Rb N % Leq N, Rb N / Leq N), (Rb N % Leq N, Rb N / Leq N + 1)] ++
    ((north N).map (fun t => (t.2.1, t.2.2))).reverse

lemma expand_append (a b : List (ℕ × ℕ)) : expand (a ++ b) = expand a ++ expand b := by
  simp [expand]

lemma expand_reverse : ∀ bl : List (ℕ × ℕ), expand bl.reverse = (expand bl).reverse
  | [] => by simp [expand]
  | b :: bl => by
    rw [List.reverse_cons, expand_append, expand_reverse bl]
    simp [expand, List.reverse_append, List.reverse_replicate]

/-- **G5, partition**: `pops N` is the concatenation of its blocks. -/
theorem pops_eq_expand (N : ℕ) : pops N = expand (blocksLM N) := by
  have hn : terracePops (north N) = expand ((north N).map (fun t => (t.2.1, t.2.2))) := by
    simp [terracePops, expand, List.flatMap_map]
  rw [pops_eq, blocksLM, expand_append, expand_append, expand_reverse, ← hn]
  simp [expand, bandPops]

/-- **G5, block sum**: `Σ_blocks M = blockSum N` (`= 2 Σ_t M_t + q + (q + 1)`). -/
theorem blocks_M_sum (N : ℕ) :
    ((blocksLM N).map (fun b => (b.2 : ℝ))).sum = blockSum N := by
  unfold blocksLM blockSum
  simp only [List.map_append, List.map_reverse, List.sum_append, List.sum_reverse, List.map_map,
    List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  have : ((fun b : ℕ × ℕ => (b.2 : ℝ)) ∘ fun t : ℕ × ℕ × ℕ => (t.2.1, t.2.2)) =
      fun t => (t.2.2 : ℝ) := rfl
  rw [this]; push_cast; ring


lemma getD_replicate_append (L M x : ℕ) (r : List ℕ) (hx : x < L) :
    (List.replicate L M ++ r).getD x 0 = M := by
  rw [List.getD_eq_getElem _ _ (by simp; omega), List.getElem_append_left (by simp; omega)]
  simp

lemma getD_replicate_append_right (L M x : ℕ) (r : List ℕ) :
    (List.replicate L M ++ r).getD (L + x) 0 = r.getD x 0 := by
  simp only [List.getD_eq_getElem?_getD, List.getElem?_append_right (by simp : (List.replicate L M).length ≤ L + x),
    List.length_replicate, Nat.add_sub_cancel_left]


end RBConstruct
end ErrorControl
end Smale7
