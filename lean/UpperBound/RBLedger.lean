import Mathlib

/-!
# Route B, node U2(a): the global ledger `G(N)`

Notes: `tasks/active/RB-U2a-notes.md`.  Blueprint: `tasks/active/RB-U-blueprint.md`, U1–U2.
Numerics: `Python/rb_u2a_ledger.py`.

Index picture: `n = N − 1`, `ẑ_i = −1 + 2i/n`.  With `φ(z) = (1+z)log(1+z) + (1−z)log(1−z)` and
`g(z) = log(1 − z²)`,

  `G(N) = −(n/4) Σ_{i=1}^{n−1} φ(ẑ_i) − ¼(N−2) log N − ¼ Σ_{i=1}^{n−1} g(ẑ_i) − n log 2`.

Main results:

1. `sum_phi_closed`, `sum_g_closed`, `ledgerG_closed`: closed forms through
   `logH n = Σ_{j ≤ n} j log j` (log of the hyperfactorial) and `log n!`.
2. `ledgerG_sub_exact`: the exact decomposition
   `G − A₂ − (1/6) log N = log 2 − ½ + ⅓ log(1 + 1/n) − (F n − ¼) − η n / 2`,
   with `F n = logH n − (n²/2 + n/2 + 1/12) log n + n²/4` and `η n = log n! − (n+½) log n + n`.
3. `Fsl_step`, `Fsl_bound`: `|F(m+1) − F m| ≤ 1/(m(m+1))` (from the third-order expansion of
   `log(1 − x)`, Mathlib's `Real.abs_log_sub_add_sum_range_le`), hence `|F n − ¼| ≤ 1 − 1/n`.
4. `eta_bounds`: `log(2π)/2 ≤ η n ≤ 1` (Mathlib's `Stirling`).
5. `ledger_bound`: `|G(N) − A₂(N) − (1/6) log N| ≤ 3/2` for all `N ≥ 3`;
   `ledger_bound_weak`: `|G(N) − A₂(N)| ≤ (1/6) log N + 3/2`.
6. `ledger_identity`: the exact identity
   `E_zonal = G(N) + Σ_k [(n/4) J_k + ¼ Jᵍ_k − ¼ m_k log(π β_k)]`
   for every ring configuration, where `E_zonal` is taken in the `ω^±` form of U1
   (the passage from the pair energy of the points to this form, U1 itself, is not formalized here).
   Rings are indexed from the south (`T k` = points strictly below ring `k`, south pole included);
   the identity is a sum over rings, so the order is immaterial.
-/

open Real Finset

open scoped Nat

namespace RouteB.Ledger

/-! ## Definitions -/

/-- `φ(z) = (1+z) log(1+z) + (1−z) log(1−z)` (Mathlib's `log 0 = 0` gives `0 log 0 = 0`). -/
noncomputable def phiZ (z : ℝ) : ℝ := (1 + z) * log (1 + z) + (1 - z) * log (1 - z)

/-- `g(z) = log(1 − z²)`. -/
noncomputable def gZ (z : ℝ) : ℝ := log (1 - z ^ 2)

/-- The index picture `ẑ_i = −1 + 2i/n`. -/
noncomputable def zhat (n i : ℕ) : ℝ := -1 + 2 * (i : ℝ) / n

/-- The global ledger `G(N)` (U2(a)), with `n = N − 1`. -/
noncomputable def ledgerG (N : ℕ) : ℝ :=
  -(((N - 1 : ℕ) : ℝ) / 4) * ∑ i ∈ Ico 1 (N - 1), phiZ (zhat (N - 1) i)
    - ((N : ℝ) - 2) / 4 * log N
    - 1 / 4 * ∑ i ∈ Ico 1 (N - 1), gZ (zhat (N - 1) i)
    - ((N - 1 : ℕ) : ℝ) * log 2

/-- `A₂(N) = ½(½ − log 2) N² − ¼ N log N`. -/
noncomputable def A2 (N : ℕ) : ℝ := 1 / 2 * (1 / 2 - log 2) * (N : ℝ) ^ 2 - 1 / 4 * N * log N

/-- `log H(n) = Σ_{j=1}^n j log j` (the `j = 0` term is `0`). -/
noncomputable def logH (n : ℕ) : ℝ := ∑ j ∈ range (n + 1), (j : ℝ) * log j

/-- `F n = log H(n) − (n²/2 + n/2 + 1/12) log n + n²/4`; `F n → log A` (Glaisher), `F 1 = ¼`. -/
noncomputable def Fsl (n : ℕ) : ℝ :=
  logH n - ((n : ℝ) ^ 2 / 2 + n / 2 + 1 / 12) * log n + (n : ℝ) ^ 2 / 4

/-- `η n = log n! − (n + ½) log n + n`. -/
noncomputable def eta (n : ℕ) : ℝ := log (n ! : ℝ) - ((n : ℝ) + 1 / 2) * log n + n

/-! ## Closed forms -/

lemma sum_range_succ_ends (f : ℕ → ℝ) {n : ℕ} (hn : 1 ≤ n) :
    ∑ i ∈ range (n + 1), f i = f 0 + f n + ∑ i ∈ Ico 1 n, f i := by
  rw [sum_range_succ, sum_range_eq_add_Ico f (by omega)]; ring

lemma sum_range_cast (n : ℕ) : ∑ i ∈ range (n + 1), (i : ℝ) = n * (n + 1) / 2 := by
  induction n with
  | zero => simp
  | succ k ih => rw [sum_range_succ, ih]; push_cast; ring

lemma log_factorial_eq_sum (n : ℕ) : log (n ! : ℝ) = ∑ i ∈ range n, log ((i : ℝ) + 1) := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ, ← ih, Nat.factorial_succ, Nat.cast_mul,
      log_mul (by positivity) (by positivity)]
    push_cast; ring

lemma one_add_zhat {n : ℕ} (_hn : n ≠ 0) (i : ℕ) : 1 + zhat n i = 2 * (i : ℝ) / n := by
  unfold zhat; ring

lemma one_sub_zhat {n : ℕ} (hn : n ≠ 0) {i : ℕ} (hi : i ≤ n) :
    1 - zhat n i = 2 * ((n - i : ℕ) : ℝ) / n := by
  unfold zhat
  have : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  rw [Nat.cast_sub hi]; field_simp; ring

/-- `Σ_{i=1}^{n−1} φ(ẑ_i) = 2(n+1)(log 2 − log n) + (4/n) log H(n) − 4 log 2`. -/
theorem sum_phi_closed {n : ℕ} (hn : 1 ≤ n) :
    ∑ i ∈ Ico 1 n, phiZ (zhat n i)
      = 2 * ((n : ℝ) + 1) * (log 2 - log n) + 4 / n * logH n - 4 * log 2 := by
  have hn0 : n ≠ 0 := by omega
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast hn0
  set a : ℕ → ℝ := fun i => 2 * (i : ℝ) / n * log (2 * (i : ℝ) / n) with ha
  have hphi : ∀ i ∈ range (n + 1), phiZ (zhat n i) = a i + a (n - i) := by
    intro i hi
    have hi' : i ≤ n := by simpa [Nat.lt_succ_iff] using hi
    simp only [phiZ, ha, one_add_zhat hn0, one_sub_zhat hn0 hi']
  have hrefl : ∑ i ∈ range (n + 1), a (n - i) = ∑ i ∈ range (n + 1), a i := by
    rw [← sum_range_reflect a (n + 1)]
    exact sum_congr rfl (fun i _ => by congr 1)
  have hai : ∀ i ∈ range (n + 1), a i = 2 / n * ((i : ℝ) * (log 2 - log n) + (i : ℝ) * log i) := by
    intro i _
    rcases Nat.eq_zero_or_pos i with h | h
    · subst h; simp [ha]
    · have hiR : (i : ℝ) ≠ 0 := by exact_mod_cast h.ne'
      simp only [ha]
      rw [log_div (by positivity) hnR, log_mul (by norm_num) hiR]
      ring
  have hall : ∑ i ∈ range (n + 1), phiZ (zhat n i) = 2 * ∑ i ∈ range (n + 1), a i := by
    rw [sum_congr rfl hphi, sum_add_distrib, hrefl]; ring
  have hsum_a : ∑ i ∈ range (n + 1), a i
      = 2 / n * ((log 2 - log n) * (n * (n + 1) / 2) + logH n) := by
    rw [sum_congr rfl hai, ← mul_sum, sum_add_distrib, ← sum_mul, sum_range_cast]
    unfold logH; ring
  have hend0 : phiZ (zhat n 0) = 2 * log 2 := by
    simp [phiZ, zhat]; norm_num
  have hendn : phiZ (zhat n n) = 2 * log 2 := by
    simp [phiZ, zhat, hnR]; norm_num
  have h := sum_range_succ_ends (fun i => phiZ (zhat n i)) hn
  rw [hall, hsum_a, hend0, hendn] at h
  field_simp at h ⊢
  linarith

/-- `Σ_{i=1}^{n−1} g(ẑ_i) = 2n(log 2 − log n) + 2 log n! − 2 log 2`. -/
theorem sum_g_closed {n : ℕ} (hn : 1 ≤ n) :
    ∑ i ∈ Ico 1 n, gZ (zhat n i)
      = 2 * (n : ℝ) * (log 2 - log n) + 2 * log (n ! : ℝ) - 2 * log 2 := by
  have hn0 : n ≠ 0 := by omega
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast hn0
  set b : ℕ → ℝ := fun i => log (2 * (i : ℝ) / n) with hb
  have hg : ∀ i ∈ Ico 1 n, gZ (zhat n i) = b i + b (n - i) := by
    intro i hi
    rw [mem_Ico] at hi
    have h1 : 1 + zhat n i ≠ 0 := by
      rw [one_add_zhat hn0]
      have : (0 : ℝ) < i := by exact_mod_cast hi.1
      positivity
    have h2 : 1 - zhat n i ≠ 0 := by
      rw [one_sub_zhat hn0 hi.2.le]
      have : (0 : ℝ) < ((n - i : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < n - i)
      have : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
      positivity
    simp only [gZ, hb]
    rw [show 1 - zhat n i ^ 2 = (1 + zhat n i) * (1 - zhat n i) by ring, log_mul h1 h2,
      one_add_zhat hn0, one_sub_zhat hn0 hi.2.le]
  -- full range identity
  have hfull : ∑ i ∈ range (n + 1), (b i + b (n - i)) = 2 * ∑ i ∈ range (n + 1), b i := by
    have hrefl : ∑ i ∈ range (n + 1), b (n - i) = ∑ i ∈ range (n + 1), b i := by
      rw [← sum_range_reflect b (n + 1)]
      exact sum_congr rfl (fun i _ => by congr 1)
    rw [sum_add_distrib, hrefl]; ring
  have hb0 : b 0 = 0 := by simp [hb]
  have hbn : b n = log 2 := by simp [hb, hnR]
  have hsum_b : ∑ i ∈ range (n + 1), b i = (n : ℝ) * (log 2 - log n) + log (n ! : ℝ) := by
    rw [sum_range_succ', hb0, add_zero, log_factorial_eq_sum]
    have : ∀ i ∈ range n, b (i + 1) = (log 2 - log n) + log ((i : ℝ) + 1) := by
      intro i _
      simp only [hb]
      push_cast
      rw [log_div (by positivity) hnR, log_mul (by norm_num) (by positivity)]
      ring
    rw [sum_congr rfl this, sum_add_distrib, sum_const, card_range, nsmul_eq_mul]
  have h := sum_range_succ_ends (fun i => b i + b (n - i)) hn
  simp only [Nat.sub_zero, Nat.sub_self] at h
  rw [hfull, hsum_b, hb0, hbn, ← sum_congr rfl hg] at h
  linarith

/-- Closed form of the ledger: for `n ≥ 2`,
`G(n+1) = ((n²+2n)/2)(log n − log 2) − log H(n) − ((n−1)/4) log(n+1) − ½ log n! + ½ log 2`. -/
theorem ledgerG_closed {n : ℕ} (hn : 2 ≤ n) :
    ledgerG (n + 1) = ((n : ℝ) ^ 2 + 2 * n) / 2 * (log n - log 2) - logH n
      - ((n : ℝ) - 1) / 4 * log ((n : ℝ) + 1) - 1 / 2 * log (n ! : ℝ) + 1 / 2 * log 2 := by
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  unfold ledgerG
  simp only [Nat.add_sub_cancel]
  rw [sum_phi_closed (by omega), sum_g_closed (by omega)]
  push_cast
  field_simp
  ring

/-! ## The exact decomposition of `G − A₂ − (1/6) log N` -/

/-- `G(n+1) − A₂(n+1) − (1/6) log(n+1) = log 2 − ½ + ⅓(log(n+1) − log n) − (F n − ¼) − η n / 2`. -/
theorem ledgerG_sub_exact {n : ℕ} (hn : 2 ≤ n) :
    ledgerG (n + 1) - A2 (n + 1) - 1 / 6 * log ((n + 1 : ℕ) : ℝ)
      = log 2 - 1 / 2 + 1 / 3 * (log ((n : ℝ) + 1) - log n) - (Fsl n - 1 / 4) - eta n / 2 := by
  rw [ledgerG_closed hn]
  unfold A2 Fsl eta
  push_cast
  ring

/-! ## The hyperfactorial remainder `F` -/

lemma logH_succ (m : ℕ) : logH (m + 1) = logH m + ((m : ℝ) + 1) * log ((m : ℝ) + 1) := by
  unfold logH; rw [sum_range_succ]; push_cast; ring

lemma Fsl_one : Fsl 1 = 1 / 4 := by
  unfold Fsl logH; simp [sum_range_succ]

/-- One step of `F`: `|F(m+1) − F(m)| ≤ 1/(m(m+1))` for `m ≥ 1`.
(The true size is `1/(360 m³) + O(m⁻⁴)`; the crude bound suffices.) -/
theorem Fsl_step {m : ℕ} (hm : 1 ≤ m) : |Fsl (m + 1) - Fsl m| ≤ 1 / ((m : ℝ) * (m + 1)) := by
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hm0 : (0 : ℝ) < m := by linarith
  set x : ℝ := 1 / ((m : ℝ) + 1) with hx
  have hx0 : 0 < x := by positivity
  have hx1 : x < 1 := by rw [hx, div_lt_one (by linarith)]; linarith
  have h1x : 1 - x = m / ((m : ℝ) + 1) := by rw [hx]; field_simp; ring
  have hlog : log (m : ℝ) - log ((m : ℝ) + 1) = log (1 - x) := by
    rw [← log_div hm0.ne' (by positivity), h1x]
  have hser := Real.abs_log_sub_add_sum_range_le (x := x) (by rw [abs_of_pos hx0]; exact hx1) 3
  have hE : |log (1 - x) + (x + x ^ 2 / 2 + x ^ 3 / 3)| ≤ 1 / (((m : ℝ) + 1) ^ 3 * m) := by
    have e1 : (∑ i ∈ range 3, x ^ (i + 1) / ((i : ℝ) + 1)) = x + x ^ 2 / 2 + x ^ 3 / 3 := by
      simp [sum_range_succ]; norm_num
    have e2 : |x| ^ (3 + 1) / (1 - |x|) = 1 / (((m : ℝ) + 1) ^ 3 * m) := by
      rw [abs_of_pos hx0, h1x, hx, show (3 : ℕ) + 1 = 4 from rfl]; field_simp
    rw [e1, e2] at hser
    rwa [add_comm] at hser
  set P : ℝ := (m : ℝ) ^ 2 / 2 + m / 2 + 1 / 12 with hP
  have hP0 : 0 ≤ P := by positivity
  have hD : Fsl (m + 1) - Fsl m
      = P * (log (1 - x) + (x + x ^ 2 / 2 + x ^ 3 / 3))
        + (1 / (8 * ((m : ℝ) + 1) ^ 2) - 1 / (36 * ((m : ℝ) + 1) ^ 3)) := by
    rw [← hlog]
    unfold Fsl; rw [logH_succ]; push_cast
    rw [hx, hP]; field_simp; ring
  have hc : |1 / (8 * ((m : ℝ) + 1) ^ 2) - 1 / (36 * ((m : ℝ) + 1) ^ 3)|
      ≤ 1 / (8 * ((m : ℝ) + 1) ^ 2) + 1 / (36 * ((m : ℝ) + 1) ^ 3) := by
    have a : 0 ≤ 1 / (8 * ((m : ℝ) + 1) ^ 2) := by positivity
    have b : 0 ≤ 1 / (36 * ((m : ℝ) + 1) ^ 3) := by positivity
    rw [abs_le]; constructor <;> linarith
  rw [hD]
  calc _ ≤ |P * (log (1 - x) + (x + x ^ 2 / 2 + x ^ 3 / 3))|
          + |1 / (8 * ((m : ℝ) + 1) ^ 2) - 1 / (36 * ((m : ℝ) + 1) ^ 3)| := abs_add_le _ _
    _ ≤ P * (1 / (((m : ℝ) + 1) ^ 3 * m))
          + (1 / (8 * ((m : ℝ) + 1) ^ 2) + 1 / (36 * ((m : ℝ) + 1) ^ 3)) := by
        rw [abs_mul, abs_of_nonneg hP0]; gcongr
    _ = (45 * (m : ℝ) ^ 2 + 47 * m + 6) / (72 * m * ((m : ℝ) + 1) ^ 3) := by
        rw [hP]; field_simp; ring
    _ ≤ (72 * ((m : ℝ) + 1) ^ 2) / (72 * m * ((m : ℝ) + 1) ^ 3) := by
        gcongr; nlinarith
    _ = 1 / ((m : ℝ) * (m + 1)) := by field_simp

/-- `|F n − ¼| ≤ 1 − 1/n` for `n ≥ 1`. -/
theorem Fsl_bound {n : ℕ} (hn : 1 ≤ n) : |Fsl n - 1 / 4| ≤ 1 - 1 / (n : ℝ) := by
  induction n, hn using Nat.le_induction with
  | base => rw [Fsl_one]; norm_num
  | succ m hm ih =>
    have hstep := Fsl_step hm
    have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm
    have htri : |Fsl (m + 1) - 1 / 4| ≤ |Fsl m - 1 / 4| + |Fsl (m + 1) - Fsl m| := by
      calc |Fsl (m + 1) - 1 / 4| = |(Fsl m - 1 / 4) + (Fsl (m + 1) - Fsl m)| := by
            congr 1; ring
        _ ≤ _ := abs_add_le _ _
    have e : 1 - 1 / (m : ℝ) + 1 / ((m : ℝ) * (m + 1)) = 1 - 1 / ((m + 1 : ℕ) : ℝ) := by
      push_cast; field_simp; ring
    linarith

/-! ## Stirling: `η n ∈ [log(2π)/2, 1]` -/

theorem eta_bounds {n : ℕ} (hn : 1 ≤ n) : log (2 * π) / 2 ≤ eta n ∧ eta n ≤ 1 := by
  have hn0 : n ≠ 0 := by omega
  constructor
  · have := Stirling.le_log_factorial_stirling hn0
    unfold eta; linarith
  · obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    have hanti : Stirling.stirlingSeq (k + 1) ≤ Stirling.stirlingSeq 1 := by
      have := Stirling.stirlingSeq'_antitone (Nat.zero_le k)
      simpa using this
    have hpos : 0 < Stirling.stirlingSeq (k + 1) := Stirling.stirlingSeq'_pos k
    have hlog := log_le_log hpos hanti
    rw [Stirling.log_stirlingSeq_formula, Stirling.stirlingSeq_one,
      log_div (exp_pos 1).ne' (by positivity), log_exp, log_sqrt (by norm_num)] at hlog
    have hk : (0 : ℝ) < (k : ℝ) + 1 := by positivity
    rw [log_mul (by norm_num) (by positivity), log_div (by positivity) (exp_pos 1).ne',
      log_exp] at hlog
    unfold eta
    push_cast at hlog ⊢
    nlinarith

/-! ## The explicit bound -/

/-- **U2(a), asymptotics.** For every `N ≥ 3`, `|G(N) − A₂(N) − (1/6) log N| ≤ 3/2`. -/
theorem ledger_bound {N : ℕ} (hN : 3 ≤ N) :
    |ledgerG N - A2 N - 1 / 6 * log (N : ℝ)| ≤ 3 / 2 := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  have hn : 2 ≤ n := by omega
  rw [ledgerG_sub_exact hn]
  have hnR : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hF := Fsl_bound (n := n) (by omega)
  have hF' : |Fsl n - 1 / 4| ≤ 1 := le_trans hF (by
    have : 0 ≤ 1 / (n : ℝ) := by positivity
    linarith)
  obtain ⟨he1, he2⟩ := eta_bounds (n := n) (by omega)
  have hd0 : 0 ≤ log ((n : ℝ) + 1) - log n := by
    have := log_le_log (by positivity) (show (n : ℝ) ≤ n + 1 by linarith); linarith
  have hd1 : log ((n : ℝ) + 1) - log n ≤ 1 / 2 := by
    rw [← log_div (by positivity) (by positivity)]
    have h1 := log_le_sub_one_of_pos (show 0 < ((n : ℝ) + 1) / n by positivity)
    have h2 : ((n : ℝ) + 1) / n - 1 = 1 / n := by field_simp; ring
    have h3 : 1 / (n : ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) hnR
    linarith
  have hl2 := Real.log_two_lt_d9
  have hl2' := Real.log_two_gt_d9
  have h2pi : 0 ≤ log (2 * π) := log_nonneg (by nlinarith [pi_gt_three])
  obtain ⟨hFa, hFb⟩ := abs_le.mp hF'
  rw [abs_le]; constructor <;> norm_num at hl2 hl2' ⊢ <;> linarith


/-! ## Ring configurations and the exact ledger identity

Rings are indexed from the south pole: ring `k < K` has population `m k ≥ 1`;
`Tb m k = 1 + Σ_{j<k} m j` is the number of points strictly below it (south pole included,
`S′_k` of U1) and `N − Tb m k − m k` the number strictly above it (`S_k`).
Its block of indices is `I_k = [Tb m k, Tb m k + m k)`, and its zonal height is
`z_k = −1 + (2 S′_k + m_k − 1)/n = (S′_k − S_k)/n`, the mean of `ẑ_i` over `I_k`.
The south-to-north order only relabels the sum over rings. -/

/-- `S′_k = 1 + Σ_{j<k} m_j`. -/
def Tb (m : ℕ → ℕ) (k : ℕ) : ℕ := 1 + ∑ j ∈ range k, m j

/-- Zonal height `z_k = −1 + (2 S′_k + m_k − 1)/n`, `n = N − 1`. -/
noncomputable def zr (N : ℕ) (m : ℕ → ℕ) (k : ℕ) : ℝ :=
  -1 + (2 * (Tb m k : ℝ) + m k - 1) / ((N - 1 : ℕ) : ℝ)

/-- `S_k = N − S′_k − m_k`, the points strictly above ring `k` (north pole included). -/
noncomputable def Sab (N : ℕ) (m : ℕ → ℕ) (k : ℕ) : ℝ := (N : ℝ) - Tb m k - m k

/-- `ω⁺_k = ½ m_k (S′_k + ½(m_k − 1))` (coefficient of `log(1 + z_k)`). -/
noncomputable def omegaP (m : ℕ → ℕ) (k : ℕ) : ℝ := 1 / 2 * m k * (Tb m k + 1 / 2 * ((m k : ℝ) - 1))

/-- `ω⁻_k = ½ m_k (S_k + ½(m_k − 1))` (coefficient of `log(1 − z_k)`). -/
noncomputable def omegaM (N : ℕ) (m : ℕ → ℕ) (k : ℕ) : ℝ :=
  1 / 2 * m k * (Sab N m k + 1 / 2 * ((m k : ℝ) - 1))

/-- `E_zonal = −Σ_k [ω⁺_k log(1+z_k) + ω⁻_k log(1−z_k)] − ½ Σ_k m_k log m_k − n log 2` (U1). -/
noncomputable def Ezonal (N K : ℕ) (m : ℕ → ℕ) : ℝ :=
  -∑ k ∈ range K, (omegaP m k * log (1 + zr N m k) + omegaM N m k * log (1 - zr N m k))
    - 1 / 2 * ∑ k ∈ range K, (m k : ℝ) * log (m k) - ((N - 1 : ℕ) : ℝ) * log 2

/-- `J_k = Σ_{i∈I_k} φ(ẑ_i) − m_k φ(z_k)`. -/
noncomputable def Jphi (N : ℕ) (m : ℕ → ℕ) (k : ℕ) : ℝ :=
  ∑ i ∈ Ico (Tb m k) (Tb m k + m k), phiZ (zhat (N - 1) i) - m k * phiZ (zr N m k)

/-- `Jᵍ_k = Σ_{i∈I_k} g(ẑ_i) − m_k g(z_k)`. -/
noncomputable def Jg (N : ℕ) (m : ℕ → ℕ) (k : ℕ) : ℝ :=
  ∑ i ∈ Ico (Tb m k) (Tb m k + m k), gZ (zhat (N - 1) i) - m k * gZ (zr N m k)

/-- `β_k = m_k² / (π N (1 − z_k²))`. -/
noncomputable def betaR (N : ℕ) (m : ℕ → ℕ) (k : ℕ) : ℝ :=
  (m k : ℝ) ^ 2 / (π * N * (1 - zr N m k ^ 2))

lemma Tb_succ (m : ℕ → ℕ) (k : ℕ) : Tb m (k + 1) = Tb m k + m k := by
  unfold Tb; rw [sum_range_succ]; ring

lemma Tb_mono (m : ℕ → ℕ) {k l : ℕ} (h : k ≤ l) : Tb m k ≤ Tb m l := by
  unfold Tb
  have := sum_le_sum_of_subset (f := m) (range_subset_range.mpr h)
  omega

lemma sum_range_cast' (m : ℕ) : ∑ i ∈ range m, (i : ℝ) = m * ((m : ℝ) - 1) / 2 := by
  induction m with
  | zero => simp
  | succ k ih => rw [sum_range_succ, ih]; push_cast; ring


/-- The blocks `I_0, …, I_{K−1}` tile `[1, S′_K)`. -/
lemma block_partition (m : ℕ → ℕ) (f : ℕ → ℝ) (K : ℕ) :
    ∑ k ∈ range K, ∑ i ∈ Ico (Tb m k) (Tb m k + m k), f i = ∑ i ∈ Ico 1 (Tb m K), f i := by
  induction K with
  | zero => simp [Tb]
  | succ K ih =>
    rw [sum_range_succ, ih, Tb_succ, sum_Ico_consecutive _ (by unfold Tb; omega) (by omega)]

/-- **U2(a), exact identity.** For every ring configuration (`K` rings, populations `m k ≥ 1`,
`Σ m k = N − 2`) at zonal heights,
`E_zonal = G(N) + Σ_k [(n/4) J_k + ¼ Jᵍ_k − ¼ m_k log(π β_k)]`. -/
theorem ledger_identity (N K : ℕ) (m : ℕ → ℕ) (hpos : ∀ k < K, 1 ≤ m k)
    (hsum : ∑ k ∈ range K, m k + 2 = N) :
    Ezonal N K m = ledgerG N + ∑ k ∈ range K,
      ((((N - 1 : ℕ) : ℝ) / 4) * Jphi N m k + 1 / 4 * Jg N m k
        - 1 / 4 * (m k : ℝ) * log (π * betaR N m k)) := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  have hn1 : 1 ≤ n := by omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn1
  have hTK : Tb m K = n := by unfold Tb; omega
  -- per-ring identity
  have hper : ∀ k ∈ range K,
      -(omegaP m k * log (1 + zr (n + 1) m k) + omegaM (n + 1) m k * log (1 - zr (n + 1) m k))
        - 1 / 2 * ((m k : ℝ) * log (m k))
      = -((n : ℝ) / 4) * ∑ i ∈ Ico (Tb m k) (Tb m k + m k), phiZ (zhat n i)
        - 1 / 4 * ((m k : ℝ) * log ((n : ℝ) + 1))
        - 1 / 4 * ∑ i ∈ Ico (Tb m k) (Tb m k + m k), gZ (zhat n i)
        + ((((n + 1 - 1 : ℕ) : ℝ) / 4) * Jphi (n + 1) m k + 1 / 4 * Jg (n + 1) m k
          - 1 / 4 * (m k : ℝ) * log (π * betaR (n + 1) m k)) := by
    intro k hk
    rw [mem_range] at hk
    have hmk : (1 : ℝ) ≤ m k := by exact_mod_cast hpos k hk
    have hT1 : (1 : ℝ) ≤ Tb m k := by exact_mod_cast (by unfold Tb; omega : 1 ≤ Tb m k)
    have hTm : (Tb m k : ℝ) + m k ≤ n := by
      have := Tb_mono m (show k + 1 ≤ K by omega)
      rw [Tb_succ, hTK] at this
      exact_mod_cast this
    have hz1 : 1 + zr (n + 1) m k = (2 * (Tb m k : ℝ) + m k - 1) / n := by
      unfold zr; simp only [Nat.add_sub_cancel]; ring
    have hz2 : 1 - zr (n + 1) m k = (2 * (n - Tb m k - m k : ℝ) + m k + 1) / n := by
      unfold zr; simp only [Nat.add_sub_cancel]; field_simp; ring
    have hp1 : 0 < 1 + zr (n + 1) m k := by rw [hz1]; apply div_pos _ hnR; linarith
    have hp2 : 0 < 1 - zr (n + 1) m k := by rw [hz2]; apply div_pos _ hnR; linarith
    have hωp : omegaP m k = (n : ℝ) / 4 * m k * (1 + zr (n + 1) m k) := by
      rw [hz1]; unfold omegaP; field_simp; ring
    have hωm : omegaM (n + 1) m k = (n : ℝ) / 4 * m k * (1 - zr (n + 1) m k) := by
      rw [hz2]; unfold omegaM Sab; push_cast; field_simp; ring
    have hβ : log (π * betaR (n + 1) m k)
        = 2 * log (m k : ℝ) - log ((n : ℝ) + 1) - gZ (zr (n + 1) m k) := by
      have h1z : (0 : ℝ) < 1 - zr (n + 1) m k ^ 2 := by nlinarith
      have hpi := pi_pos
      unfold betaR gZ
      rw [show π * ((m k : ℝ) ^ 2 / (π * ((n + 1 : ℕ) : ℝ) * (1 - zr (n + 1) m k ^ 2)))
          = (m k : ℝ) ^ 2 / (((n + 1 : ℕ) : ℝ) * (1 - zr (n + 1) m k ^ 2)) by
            field_simp]
      rw [log_div (by positivity) (by positivity), log_mul (by positivity) h1z.ne', log_pow]
      push_cast; ring
    rw [hβ, hωp, hωm]
    unfold Jphi Jg
    simp only [Nat.add_sub_cancel]
    rw [show phiZ (zr (n + 1) m k) = (1 + zr (n + 1) m k) * log (1 + zr (n + 1) m k)
        + (1 - zr (n + 1) m k) * log (1 - zr (n + 1) m k) from rfl]
    ring
  have hsumR : ∑ k ∈ range K, (m k : ℝ) = (n : ℝ) - 1 := by
    have : ((∑ k ∈ range K, m k : ℕ) : ℝ) + 2 = (n : ℝ) + 1 := by exact_mod_cast hsum
    push_cast at this; linarith
  have htot := sum_congr rfl hper
  rw [sum_sub_distrib, sum_neg_distrib, ← mul_sum] at htot
  simp only [sum_add_distrib, sum_sub_distrib, ← mul_sum, ← sum_mul, hsumR] at htot
  rw [block_partition, block_partition, hTK] at htot
  unfold Ezonal ledgerG
  simp only [Nat.add_sub_cancel] at htot ⊢
  simp only [sum_add_distrib, sum_sub_distrib, ← mul_sum]
  push_cast at htot ⊢
  linarith

/-! ## U2(b), U2(c): the φ-gap and the g-gap (appended 2026-12-07)

Notes: `tasks/active/RB-U2bc-notes.md`.  A block is `I = [T, T + M)` with `1 ≤ T`, `1 ≤ M`,
`T + M ≤ n`; its mean is `zb n T M = −1 + (2T + M − 1)/n` (`= zr (n+1) m k` for ring `k`).
`a = n + 1 − T − M` is the number of points above the block (`S_k`), `T` the number below (`S′_k`),
`u = 2a + M − 1 = n(1 − z)`, `v = 2T + M − 1 = n(1 + z)`.

* `g_gap_block`, `g_gap`: **U2(c)** `Jᵍ_k ≤ 0` (tangent line of `log`; only `m_k ≥ 1` and the block
  lying inside `[1, n−1]` are used).
* `breg_mul_log`: `y log y − x log x − (log x + 1)(y − x) ≤ (y − x)²/(2ℓ)` for `x, y ≥ ℓ > 0`.
* `phi_gap_block`, `phi_gap_pre`: `(n/4) J_k ≤ m(m² − 1)(1/S′ + 1/S)/48` (no hypothesis on `β`).
* `phi_gap_excess`: `(n/4) J_k ≤ mπβ/12 + mπβ/(12n) + (m³(m−1)/48)(1/(S u) + 1/(S′ v))`.
* `phi_gap`: **U2(b)** if `β_k ≤ B` then `(n/4) J_k ≤ m_kπβ_k/12 + πB/12 + K(K+1)²/24`,
  `K = 2πB N/n`.
* `phi_gap_num`, `phi_gap_num_large`: with `β_k ≤ 1.36` (implied by `σ_k ≤ 1/4`, since
  `25√3/32 < 1.36`): `C₂ = 105` for `N ≥ 3`, `C₂ = 34` for `N ≥ 1000`.
* `zonal_upper`: the U2 summary
  `E_zonal ≤ A₂ + (1/6) log N + 3/2 + Σ_k [m_kπβ_k/12 − ¼ m_k log(πβ_k)] + 105 K`.
-/

/-- Mean of the block `[T, T+M)` in the index picture. -/
noncomputable def zb (n T M : ℕ) : ℝ := -1 + (2 * (T : ℝ) + M - 1) / n

lemma zr_eq_zb (n : ℕ) (m : ℕ → ℕ) (k : ℕ) : zr (n + 1) m k = zb n (Tb m k) (m k) := by
  unfold zr zb; simp

lemma sum_range_sq_cast (m : ℕ) :
    ∑ j ∈ range m, (j : ℝ) ^ 2 = m * ((m : ℝ) - 1) * (2 * m - 1) / 6 := by
  induction m with
  | zero => simp
  | succ k ih => rw [sum_range_succ, ih]; push_cast; ring

lemma blk_shift {n : ℕ} (hn : n ≠ 0) (T M j : ℕ) :
    zhat n (T + j) - zb n T M = (2 * (j : ℝ) - ((M : ℝ) - 1)) / n := by
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  unfold zhat zb; push_cast; field_simp; ring

/-- First moment of a block about its mean vanishes. -/
lemma blk_lin {n : ℕ} (hn : n ≠ 0) (T M : ℕ) :
    ∑ i ∈ Ico T (T + M), (zhat n i - zb n T M) = 0 := by
  rw [sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
  rw [sum_congr rfl (fun j _ => blk_shift hn T M j), ← sum_div, sum_sub_distrib, ← mul_sum,
    sum_const, card_range, nsmul_eq_mul, sum_range_cast']
  ring

/-- Second moment: `Σ_{i∈I}(ẑ_i − z)² = M(M² − 1)/(3n²)`. -/
lemma blk_sq {n : ℕ} (hn : n ≠ 0) (T M : ℕ) :
    ∑ i ∈ Ico T (T + M), (zhat n i - zb n T M) ^ 2
      = (M : ℝ) * ((M : ℝ) ^ 2 - 1) / (3 * (n : ℝ) ^ 2) := by
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  rw [sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
  have : ∀ j ∈ range M, (zhat n (T + j) - zb n T M) ^ 2
      = (4 * (j : ℝ) ^ 2 - 4 * ((M : ℝ) - 1) * j + ((M : ℝ) - 1) ^ 2) / (n : ℝ) ^ 2 := by
    intro j _; rw [blk_shift hn]; field_simp; ring
  rw [sum_congr rfl this, ← sum_div, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum,
    sum_const, card_range, nsmul_eq_mul, sum_range_sq_cast, sum_range_cast']
  field_simp; ring

/-- Tangent line of `log`. -/
lemma log_tangent {x y : ℝ} (hx : 0 < x) (hy : 0 < y) : log y ≤ log x + (y - x) / x := by
  have h := log_le_sub_one_of_pos (div_pos hy hx)
  rw [log_div hy.ne' hx.ne'] at h
  have : y / x - 1 = (y - x) / x := by field_simp
  linarith

/-- Bregman divergence of `t log t`: `≤ (y − x)²/(2ℓ)` when `x, y ≥ ℓ > 0`
(second-order Taylor with `(t log t)'' = 1/t ≤ 1/ℓ`). -/
lemma breg_mul_log {ℓ x y : ℝ} (hℓ : 0 < ℓ) (hx : ℓ ≤ x) (hy : ℓ ≤ y) :
    y * log y - x * log x - (log x + 1) * (y - x) ≤ (y - x) ^ 2 / (2 * ℓ) := by
  have hx0 : 0 < x := by linarith
  set q : ℝ → ℝ := fun t =>
    (t - x) ^ 2 / (2 * ℓ) - (t * log t - x * log x - (log x + 1) * (t - x)) with hq
  have hderiv : ∀ t, 0 < t → HasDerivAt q ((t - x) / ℓ - (log t - log x)) t := by
    intro t ht
    have h1 := (((hasDerivAt_id' t).sub_const x).pow 2).div_const (2 * ℓ)
    have h2 := ((Real.hasDerivAt_mul_log ht.ne').sub_const (x * log x)).sub
        (((hasDerivAt_id' t).sub_const x).const_mul (log x + 1))
    refine (h1.sub h2).congr_deriv ?_
    simp only [Nat.cast_ofNat, Nat.add_one_sub_one, pow_one, mul_one]
    field_simp; ring
  have hcont : Continuous q := by
    simp only [hq]
    exact (((continuous_id.sub continuous_const).pow 2).div_const _).sub
      ((Real.continuous_mul_log.sub continuous_const).sub
        (continuous_const.mul (continuous_id.sub continuous_const)))
  have hqx : q x = 0 := by simp [hq]
  suffices 0 ≤ q y by simp only [hq] at this; linarith
  rcases le_total x y with hxy | hyx
  · have hmono : MonotoneOn q (Set.Icc x y) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc x y) hcont.continuousOn
      · intro t ht
        rw [interior_Icc] at ht
        exact (hderiv t (by linarith [ht.1])).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Icc] at ht
        have ht0 : 0 < t := by linarith [ht.1]
        rw [(hderiv t ht0).deriv]
        have h1 := log_tangent hx0 ht0
        have h2 : (t - x) / x ≤ (t - x) / ℓ :=
          div_le_div_of_nonneg_left (by linarith [ht.1]) hℓ hx
        linarith
    have := hmono ⟨le_refl x, hxy⟩ ⟨hxy, le_refl y⟩ hxy
    linarith
  · have hanti : AntitoneOn q (Set.Icc y x) := by
      apply antitoneOn_of_deriv_nonpos (convex_Icc y x) hcont.continuousOn
      · intro t ht
        rw [interior_Icc] at ht
        exact (hderiv t (by linarith [ht.1])).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Icc] at ht
        have ht0 : 0 < t := by linarith [ht.1]
        rw [(hderiv t ht0).deriv]
        have h1 := log_tangent ht0 hx0
        have h2 : (x - t) / t ≤ (x - t) / ℓ :=
          div_le_div_of_nonneg_left (by linarith [ht.2]) hℓ (by linarith [ht.1])
        have h3 : (t - x) / ℓ = -((x - t) / ℓ) := by ring
        linarith
    have := hanti ⟨le_refl y, hyx⟩ ⟨hyx, le_refl x⟩ hyx
    linarith

/-- Positivity data of a block inside `[1, n−1]`. -/
lemma blk_facts {n T M : ℕ} (hT : 1 ≤ T) (hM : 1 ≤ M) (hTM : T + M ≤ n) :
    0 < (n : ℝ) ∧
    1 + zb n T M = (2 * (T : ℝ) + M - 1) / n ∧
    1 - zb n T M = (2 * ((n : ℝ) + 1 - T - M) + M - 1) / n ∧
    2 * (T : ℝ) / n ≤ 1 + zb n T M ∧
    2 * ((n : ℝ) + 1 - T - M) / n ≤ 1 - zb n T M ∧
    (∀ i ∈ Ico T (T + M), 2 * (T : ℝ) / n ≤ 1 + zhat n i) ∧
    (∀ i ∈ Ico T (T + M), 2 * ((n : ℝ) + 1 - T - M) / n ≤ 1 - zhat n i) := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hMR : (1 : ℝ) ≤ M := by exact_mod_cast hM
  have e1 : 1 + zb n T M = (2 * (T : ℝ) + M - 1) / n := by unfold zb; ring
  have e2 : 1 - zb n T M = (2 * ((n : ℝ) + 1 - T - M) + M - 1) / n := by
    unfold zb; field_simp; ring
  refine ⟨hnR, e1, e2, ?_, ?_, ?_, ?_⟩
  · rw [e1]; gcongr; linarith
  · rw [e2]; gcongr; linarith
  · intro i hi
    rw [mem_Ico] at hi
    have : (T : ℝ) ≤ i := by exact_mod_cast hi.1
    unfold zhat
    have : -1 + 2 * (i : ℝ) / n - 2 * T / n + 1 = 2 * ((i : ℝ) - T) / n := by ring
    have : 0 ≤ 2 * ((i : ℝ) - T) / n := by apply div_nonneg <;> linarith
    linarith
  · intro i hi
    rw [mem_Ico] at hi
    have : (i : ℝ) + 1 ≤ T + M := by exact_mod_cast hi.2
    unfold zhat
    have : 1 - (-1 + 2 * (i : ℝ) / n) - 2 * ((n : ℝ) + 1 - T - M) / n
        = 2 * ((T : ℝ) + M - 1 - i) / n := by field_simp; ring
    have : 0 ≤ 2 * ((T : ℝ) + M - 1 - i) / n := by apply div_nonneg <;> linarith
    linarith

lemma log_one_sub_sq {w : ℝ} (h1 : 0 < 1 + w) (h2 : 0 < 1 - w) :
    gZ w = log (1 + w) + log (1 - w) := by
  unfold gZ; rw [← log_mul h1.ne' h2.ne']; ring_nf

/-- **U2(c), block form.** `Σ_{i∈I} g(ẑ_i) ≤ M g(z)` (Jensen for the concave `g`). -/
theorem g_gap_block {n T M : ℕ} (hT : 1 ≤ T) (hM : 1 ≤ M) (hTM : T + M ≤ n) :
    ∑ i ∈ Ico T (T + M), gZ (zhat n i) ≤ M * gZ (zb n T M) := by
  have hn : n ≠ 0 := by omega
  obtain ⟨hnR, -, -, hl1, hl2, hi1, hi2⟩ := blk_facts hT hM hTM
  have hTR : (1 : ℝ) ≤ T := by exact_mod_cast hT
  have ha : (1 : ℝ) ≤ (n : ℝ) + 1 - T - M := by
    have : ((T + M : ℕ) : ℝ) ≤ n := by exact_mod_cast hTM
    push_cast at this; linarith
  set z := zb n T M with hz
  have hz1 : 0 < 1 + z := lt_of_lt_of_le (by positivity) hl1
  have hz2 : 0 < 1 - z := lt_of_lt_of_le (by apply div_pos <;> linarith) hl2
  have hpt : ∀ i ∈ Ico T (T + M),
      gZ (zhat n i) ≤ gZ z + (1 / (1 + z) - 1 / (1 - z)) * (zhat n i - z) := by
    intro i hi
    have ht1 : 0 < 1 + zhat n i := lt_of_lt_of_le (by positivity) (hi1 i hi)
    have ht2 : 0 < 1 - zhat n i := lt_of_lt_of_le (by apply div_pos <;> linarith) (hi2 i hi)
    rw [log_one_sub_sq ht1 ht2, log_one_sub_sq hz1 hz2]
    have l1 := log_tangent hz1 ht1
    have l2 := log_tangent hz2 ht2
    have e : (1 + zhat n i - (1 + z)) / (1 + z) + (1 - zhat n i - (1 - z)) / (1 - z)
        = (1 / (1 + z) - 1 / (1 - z)) * (zhat n i - z) := by
      field_simp; ring
    linarith
  calc ∑ i ∈ Ico T (T + M), gZ (zhat n i)
      ≤ ∑ i ∈ Ico T (T + M), (gZ z + (1 / (1 + z) - 1 / (1 - z)) * (zhat n i - z)) :=
        sum_le_sum hpt
    _ = M * gZ z := by
        rw [sum_add_distrib, ← mul_sum, hz, blk_lin hn, sum_const, Nat.card_Ico,
          Nat.add_sub_cancel_left, nsmul_eq_mul]; ring

/-- **U2(b), block form.**
`Σ_{i∈I} φ(ẑ_i) − Mφ(z) ≤ M(M² − 1)/(3n²) · (n/(4T) + n/(4a))`, `a = n + 1 − T − M`. -/
theorem phi_gap_block {n T M : ℕ} (hT : 1 ≤ T) (hM : 1 ≤ M) (hTM : T + M ≤ n) :
    ∑ i ∈ Ico T (T + M), phiZ (zhat n i) - M * phiZ (zb n T M)
      ≤ (M : ℝ) * ((M : ℝ) ^ 2 - 1) / (3 * (n : ℝ) ^ 2)
        * ((n : ℝ) / (4 * T) + (n : ℝ) / (4 * ((n : ℝ) + 1 - T - M))) := by
  have hn : n ≠ 0 := by omega
  obtain ⟨hnR, -, -, hl1, hl2, hi1, hi2⟩ := blk_facts hT hM hTM
  have hTR : (1 : ℝ) ≤ T := by exact_mod_cast hT
  set a : ℝ := (n : ℝ) + 1 - T - M with ha_def
  have ha : (1 : ℝ) ≤ a := by
    have : ((T + M : ℕ) : ℝ) ≤ n := by exact_mod_cast hTM
    push_cast at this; linarith
  set z := zb n T M with hz
  have hℓp : 0 < 2 * (T : ℝ) / n := by positivity
  have hℓm : 0 < 2 * a / n := by apply div_pos <;> linarith
  set c : ℝ := (n : ℝ) / (4 * T) + (n : ℝ) / (4 * a) with hc
  have hpt : ∀ i ∈ Ico T (T + M), phiZ (zhat n i)
      ≤ phiZ z + (log (1 + z) - log (1 - z)) * (zhat n i - z) + c * (zhat n i - z) ^ 2 := by
    intro i hi
    have b1 := breg_mul_log hℓp hl1 (hi1 i hi)
    have b2 := breg_mul_log hℓm hl2 (hi2 i hi)
    have e1 : (1 + zhat n i - (1 + z)) ^ 2 / (2 * (2 * (T : ℝ) / n))
        = (n : ℝ) / (4 * T) * (zhat n i - z) ^ 2 := by field_simp; ring
    have e2 : (1 - zhat n i - (1 - z)) ^ 2 / (2 * (2 * a / n))
        = (n : ℝ) / (4 * a) * (zhat n i - z) ^ 2 := by
      have : a ≠ 0 := by linarith
      field_simp; ring
    rw [e1] at b1; rw [e2] at b2
    unfold phiZ
    rw [hc]
    nlinarith [b1, b2]
  have hsum := sum_le_sum hpt
  rw [sum_add_distrib, sum_add_distrib, sum_const, Nat.card_Ico, Nat.add_sub_cancel_left,
    nsmul_eq_mul, ← mul_sum, ← mul_sum, hz, blk_lin hn, blk_sq hn] at hsum
  rw [← hz] at hsum
  have : c * ((M : ℝ) * ((M : ℝ) ^ 2 - 1) / (3 * (n : ℝ) ^ 2))
      = (M : ℝ) * ((M : ℝ) ^ 2 - 1) / (3 * (n : ℝ) ^ 2) * c := by ring
  rw [hc] at this ⊢
  linarith

/-- Per-ring hypotheses from a ring configuration. -/
lemma ring_block_of_config {N K : ℕ} {m : ℕ → ℕ} (hpos : ∀ k < K, 1 ≤ m k)
    (hsum : ∑ k ∈ range K, m k + 2 = N) {k : ℕ} (hk : k < K) :
    1 ≤ m k ∧ Tb m k + m k ≤ N - 1 := by
  refine ⟨hpos k hk, ?_⟩
  have h1 := Tb_mono m (show k + 1 ≤ K by omega)
  rw [Tb_succ] at h1
  have hTK : Tb m K = N - 1 := by unfold Tb; omega
  omega

lemma Tb_pos (m : ℕ → ℕ) (k : ℕ) : 1 ≤ Tb m k := by unfold Tb; omega

/-- **U2(c).** `Jᵍ_k ≤ 0` for every ring with `m_k ≥ 1` whose block lies in `[1, n−1]`. -/
theorem g_gap (N : ℕ) (m : ℕ → ℕ) (k : ℕ) (hm : 1 ≤ m k) (hblk : Tb m k + m k ≤ N - 1) :
    Jg N m k ≤ 0 := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by have := Tb_pos m k; omega⟩
  simp only [Nat.add_sub_cancel] at hblk
  have := g_gap_block (Tb_pos m k) hm hblk
  unfold Jg; simp only [Nat.add_sub_cancel]; rw [zr_eq_zb]
  linarith

/-- **U2(b), first form** (no hypothesis on `β`):
`(n/4) J_k ≤ m(m² − 1)(1/S′_k + 1/S_k)/48`, with `S′_k = Tb m k`, `S_k = Sab N m k`. -/
theorem phi_gap_pre (N : ℕ) (m : ℕ → ℕ) (k : ℕ) (hm : 1 ≤ m k) (hblk : Tb m k + m k ≤ N - 1) :
    ((N - 1 : ℕ) : ℝ) / 4 * Jphi N m k
      ≤ (m k : ℝ) * ((m k : ℝ) ^ 2 - 1) / 48 * (1 / (Tb m k : ℝ) + 1 / Sab N m k) := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by have := Tb_pos m k; omega⟩
  simp only [Nat.add_sub_cancel] at hblk ⊢
  have hb := phi_gap_block (Tb_pos m k) hm hblk
  obtain ⟨hnR, -⟩ := blk_facts (Tb_pos m k) hm hblk
  have hTR : (1 : ℝ) ≤ Tb m k := by exact_mod_cast Tb_pos m k
  have ha : (1 : ℝ) ≤ (n : ℝ) + 1 - Tb m k - m k := by
    have : ((Tb m k + m k : ℕ) : ℝ) ≤ n := by exact_mod_cast hblk
    push_cast at this; linarith
  have hJ : Jphi (n + 1) m k = ∑ i ∈ Ico (Tb m k) (Tb m k + m k), phiZ (zhat n i)
      - m k * phiZ (zb n (Tb m k) (m k)) := by
    unfold Jphi; simp only [Nat.add_sub_cancel]; rw [zr_eq_zb]
  have hS : Sab (n + 1) m k = (n : ℝ) + 1 - Tb m k - m k := by unfold Sab; push_cast; ring
  rw [hJ, hS]
  calc (n : ℝ) / 4 * (∑ i ∈ Ico (Tb m k) (Tb m k + m k), phiZ (zhat n i)
        - m k * phiZ (zb n (Tb m k) (m k)))
      ≤ (n : ℝ) / 4 * ((m k : ℝ) * ((m k : ℝ) ^ 2 - 1) / (3 * (n : ℝ) ^ 2)
        * ((n : ℝ) / (4 * Tb m k) + (n : ℝ) / (4 * ((n : ℝ) + 1 - Tb m k - m k)))) :=
        mul_le_mul_of_nonneg_left hb (by positivity)
    _ = _ := by
        have : (n : ℝ) + 1 - Tb m k - m k ≠ 0 := by linarith
        have : (Tb m k : ℝ) ≠ 0 := by linarith
        field_simp; ring

/-- `1 − z_k² = u v / n²` with `u = 2S_k + m_k − 1`, `v = 2S′_k + m_k − 1`. -/
lemma one_sub_zr_sq (n : ℕ) (hn : n ≠ 0) (m : ℕ → ℕ) (k : ℕ) :
    1 - zr (n + 1) m k ^ 2
      = (2 * ((n : ℝ) + 1 - Tb m k - m k) + m k - 1) * (2 * (Tb m k : ℝ) + m k - 1)
        / (n : ℝ) ^ 2 := by
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  rw [zr_eq_zb]; unfold zb; field_simp; ring

/-- **U2(b), exact excess form** (no hypothesis on `β`):
`(n/4) J_k ≤ mπβ/12 + mπβ/(12n) + (m³(m−1)/48)(1/(S u) + 1/(S′ v))`. -/
theorem phi_gap_excess (n : ℕ) (m : ℕ → ℕ) (k : ℕ) (hm : 1 ≤ m k)
    (hblk : Tb m k + m k ≤ n) :
    (n : ℝ) / 4 * Jphi (n + 1) m k
      ≤ (m k : ℝ) * π * betaR (n + 1) m k / 12 + (m k : ℝ) * π * betaR (n + 1) m k / (12 * n)
        + (m k : ℝ) ^ 3 * ((m k : ℝ) - 1) / 48
          * (1 / (((n : ℝ) + 1 - Tb m k - m k) * (2 * ((n : ℝ) + 1 - Tb m k - m k) + m k - 1))
            + 1 / ((Tb m k : ℝ) * (2 * (Tb m k : ℝ) + m k - 1))) := by
  have hpre := phi_gap_pre (n + 1) m k hm (by simpa using hblk)
  simp only [Nat.add_sub_cancel] at hpre
  have hn : n ≠ 0 := by have := Tb_pos m k; omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hS : Sab (n + 1) m k = (n : ℝ) + 1 - Tb m k - m k := by unfold Sab; push_cast; ring
  rw [hS] at hpre
  set M : ℝ := (m k : ℝ) with hM
  set T : ℝ := (Tb m k : ℝ) with hT
  have hMR : 1 ≤ M := by rw [hM]; exact_mod_cast hm
  have hTR : 1 ≤ T := by rw [hT]; exact_mod_cast Tb_pos m k
  set a : ℝ := (n : ℝ) + 1 - T - M with ha_def
  have ha : 1 ≤ a := by
    have : ((Tb m k + m k : ℕ) : ℝ) ≤ n := by exact_mod_cast hblk
    push_cast at this; rw [ha_def, hT, hM]; linarith
  have hu : 0 < 2 * a + M - 1 := by linarith
  have hv : 0 < 2 * T + M - 1 := by linarith
  have hβ : M * π * betaR (n + 1) m k / 12 + M * π * betaR (n + 1) m k / (12 * n)
      = M ^ 3 * n / (12 * ((2 * a + M - 1) * (2 * T + M - 1))) := by
    unfold betaR
    rw [one_sub_zr_sq n hn, ← hM, ← hT, ← ha_def]
    have hpi := pi_pos
    have hu' := hu.ne'
    have hv' := hv.ne'
    have hn' := hnR.ne'
    field_simp
    push_cast
    ring
  have hid : M ^ 3 / 48 * (1 / T + 1 / a)
      = M ^ 3 * n / (12 * ((2 * a + M - 1) * (2 * T + M - 1)))
        + M ^ 3 * (M - 1) / 48 * (1 / (a * (2 * a + M - 1)) + 1 / (T * (2 * T + M - 1))) := by
    have ha0 : a ≠ 0 := by linarith
    have hT0 : T ≠ 0 := by linarith
    have hu' := hu.ne'
    have hv' := hv.ne'
    have i1 : 1 / a = 2 / (2 * a + M - 1) + (M - 1) / (a * (2 * a + M - 1)) := by
      rw [div_add_div _ _ hu' (mul_ne_zero ha0 hu'), eq_div_iff (mul_ne_zero hu' (mul_ne_zero ha0 hu'))]
      field_simp; ring
    have i2 : 1 / T = 2 / (2 * T + M - 1) + (M - 1) / (T * (2 * T + M - 1)) := by
      rw [div_add_div _ _ hv' (mul_ne_zero hT0 hv'), eq_div_iff (mul_ne_zero hv' (mul_ne_zero hT0 hv'))]
      field_simp; ring
    have i3 : 2 / (2 * a + M - 1) + 2 / (2 * T + M - 1)
        = 4 * n / ((2 * a + M - 1) * (2 * T + M - 1)) := by
      rw [div_add_div _ _ hu' hv', div_left_inj' (mul_ne_zero hu' hv'), ha_def]; ring
    rw [i1, i2]
    clear_value a M T
    generalize 2 * a + M - 1 = U at i3 ⊢
    generalize 2 * T + M - 1 = V at i3 ⊢
    linear_combination (M ^ 3 / 48) * i3
  have hle : M * (M ^ 2 - 1) / 48 * (1 / T + 1 / a) ≤ M ^ 3 / 48 * (1 / T + 1 / a) := by
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    nlinarith
  rw [hβ]
  linarith

/-- Elementary cap: if `M² ≤ K(2a + M − 1)` with `a, M ≥ 1`, then `M(M−1) ≤ (K+1)² a`. -/
lemma quad_cap {K a M : ℝ} (hK : 0 ≤ K) (ha : 1 ≤ a) (hM : 1 ≤ M)
    (h : M ^ 2 ≤ K * (2 * a + M - 1)) : M * (M - 1) ≤ (K + 1) ^ 2 * a := by
  have h1 : M - 1 ≤ (K + 1) * a := by
    by_contra hc
    replace hc := lt_of_not_ge hc
    have hKa : K ≤ K * a := by nlinarith
    have hMK : a + 1 < M - K := by nlinarith
    have hprod : ((K + 1) * a + 1) * (a + 1) < M * (M - K) :=
      mul_lt_mul'' (by linarith) hMK (by positivity) (by positivity)
    have haa : a ≤ a * a := by nlinarith
    nlinarith
  rcases le_total K 1 with hK1 | hK1
  · nlinarith [mul_nonneg (sub_nonneg.2 hK1) (sub_nonneg.2 hM)]
  · nlinarith [mul_le_mul_of_nonneg_left h1 (sub_nonneg.2 hK1)]

/-- `K = 2πB N/n`. -/
noncomputable def Kc (B : ℝ) (N : ℕ) : ℝ := 2 * π * B * N / ((N - 1 : ℕ) : ℝ)

/-- **U2(b).** If `β_k ≤ B` then `(n/4) J_k ≤ m_kπβ_k/12 + πB/12 + K(K+1)²/24`, `K = 2πBN/n`.
Uniform up to the poles: only `m_k ≥ 1`, the block inside `[1, n−1]` and `β_k ≤ B` are used. -/
theorem phi_gap (N : ℕ) (m : ℕ → ℕ) (k : ℕ) (hm : 1 ≤ m k) (hblk : Tb m k + m k ≤ N - 1)
    {B : ℝ} (hB0 : 0 ≤ B) (hB : betaR N m k ≤ B) :
    ((N - 1 : ℕ) : ℝ) / 4 * Jphi N m k
      ≤ (m k : ℝ) * π * betaR N m k / 12 + π * B / 12 + Kc B N * (Kc B N + 1) ^ 2 / 24 := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by have := Tb_pos m k; omega⟩
  simp only [Nat.add_sub_cancel] at hblk ⊢
  have hex := phi_gap_excess n m k hm hblk
  have hn : n ≠ 0 := by have := Tb_pos m k; omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hKc : Kc B (n + 1) = 2 * π * B * ((n : ℝ) + 1) / n := by
    unfold Kc; rw [Nat.add_sub_cancel]; push_cast; ring
  rw [hKc]
  set Kv : ℝ := 2 * π * B * ((n : ℝ) + 1) / n with hKv
  have hK0 : 0 ≤ Kv := by positivity
  set M : ℝ := (m k : ℝ) with hM
  set T : ℝ := (Tb m k : ℝ) with hT
  have hMR : 1 ≤ M := by rw [hM]; exact_mod_cast hm
  have hTR : 1 ≤ T := by rw [hT]; exact_mod_cast Tb_pos m k
  set a : ℝ := (n : ℝ) + 1 - T - M with ha_def
  have hMn : M + T ≤ n := by
    have : ((Tb m k + m k : ℕ) : ℝ) ≤ n := by exact_mod_cast hblk
    push_cast at this; rw [hM, hT]; linarith
  have ha : 1 ≤ a := by rw [ha_def]; linarith
  set u : ℝ := 2 * a + M - 1 with hu_def
  set v : ℝ := 2 * T + M - 1 with hv_def
  have hu : 0 < u := by rw [hu_def]; linarith
  have hv : 0 < v := by rw [hv_def]; linarith
  have huv : u + v = 2 * n := by rw [hu_def, hv_def, ha_def]; ring
  have hβval : betaR (n + 1) m k = M ^ 2 * (n : ℝ) ^ 2 / (π * ((n : ℝ) + 1) * (u * v)) := by
    unfold betaR
    rw [one_sub_zr_sq n hn, ← hM, ← hT, ← ha_def, ← hu_def, ← hv_def]
    have hpi := pi_pos
    have hu' := hu.ne'
    have hv' := hv.ne'
    have hn' := hnR.ne'
    field_simp
    push_cast
    ring
  -- from β ≤ B : M² ≤ (πB(n+1)/n²) u v ≤ K u and ≤ K v
  have hM2 : M ^ 2 * (n : ℝ) ^ 2 ≤ π * B * ((n : ℝ) + 1) * (u * v) := by
    rw [hβval, div_le_iff₀ (by positivity)] at hB
    linarith
  have hpiB : 0 ≤ π * B * ((n : ℝ) + 1) := by have := pi_pos; positivity
  have hMu : M ^ 2 ≤ Kv * u := by
    have hv2 : v ≤ 2 * n := by linarith
    have h3 : π * B * ((n : ℝ) + 1) * (u * v) ≤ π * B * ((n : ℝ) + 1) * (u * (2 * n)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hv2 hu.le) hpiB
    have e1 : M ^ 2 * (n : ℝ) ^ 2 = (M ^ 2 * n) * n := by ring
    have e2 : π * B * ((n : ℝ) + 1) * (u * (2 * n)) = (2 * π * B * ((n : ℝ) + 1) * u) * n := by ring
    have key : M ^ 2 * n ≤ 2 * π * B * ((n : ℝ) + 1) * u :=
      le_of_mul_le_mul_right (by linarith) hnR
    rw [hKv, div_mul_eq_mul_div, le_div_iff₀ hnR]
    linarith
  have hMv : M ^ 2 ≤ Kv * v := by
    have hu2 : u ≤ 2 * n := by linarith
    have h3 : π * B * ((n : ℝ) + 1) * (u * v) ≤ π * B * ((n : ℝ) + 1) * ((2 * n) * v) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hu2 hv.le) hpiB
    have e1 : M ^ 2 * (n : ℝ) ^ 2 = (M ^ 2 * n) * n := by ring
    have e2 : π * B * ((n : ℝ) + 1) * ((2 * n) * v) = (2 * π * B * ((n : ℝ) + 1) * v) * n := by ring
    have key : M ^ 2 * n ≤ 2 * π * B * ((n : ℝ) + 1) * v :=
      le_of_mul_le_mul_right (by linarith) hnR
    rw [hKv, div_mul_eq_mul_div, le_div_iff₀ hnR]
    linarith
  have hqa := quad_cap hK0 ha hMR (by rw [hu_def] at hMu; linarith)
  have hqT := quad_cap hK0 hTR hMR (by rw [hv_def] at hMv; linarith)
  -- the two remainder terms
  have hR1 : M * π * betaR (n + 1) m k / (12 * n) ≤ π * B / 12 := by
    have hβ0 : 0 ≤ betaR (n + 1) m k := by rw [hβval]; positivity
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    have hpi := pi_pos
    have : M * betaR (n + 1) m k ≤ n * B :=
      mul_le_mul (by linarith) hB hβ0 (by positivity)
    nlinarith
  have hR2a : M ^ 3 * (M - 1) / (a * u) ≤ Kv * (Kv + 1) ^ 2 := by
    rw [div_le_iff₀ (by positivity)]
    have : M ^ 3 * (M - 1) = M ^ 2 * (M * (M - 1)) := by ring
    rw [this]
    calc M ^ 2 * (M * (M - 1)) ≤ (Kv * u) * ((Kv + 1) ^ 2 * a) :=
          mul_le_mul hMu hqa (mul_nonneg (by linarith) (by linarith)) (mul_nonneg hK0 hu.le)
      _ = Kv * (Kv + 1) ^ 2 * (a * u) := by ring
  have hR2T : M ^ 3 * (M - 1) / (T * v) ≤ Kv * (Kv + 1) ^ 2 := by
    rw [div_le_iff₀ (by positivity)]
    have : M ^ 3 * (M - 1) = M ^ 2 * (M * (M - 1)) := by ring
    rw [this]
    calc M ^ 2 * (M * (M - 1)) ≤ (Kv * v) * ((Kv + 1) ^ 2 * T) :=
          mul_le_mul hMv hqT (mul_nonneg (by linarith) (by linarith)) (mul_nonneg hK0 hv.le)
      _ = Kv * (Kv + 1) ^ 2 * (T * v) := by ring
  have hR2 : M ^ 3 * (M - 1) / 48 * (1 / (a * u) + 1 / (T * v)) ≤ Kv * (Kv + 1) ^ 2 / 24 := by
    have e : M ^ 3 * (M - 1) / 48 * (1 / (a * u) + 1 / (T * v))
        = (M ^ 3 * (M - 1) / (a * u) + M ^ 3 * (M - 1) / (T * v)) / 48 := by
      field_simp
    rw [e]; linarith
  linarith

/-- **U2(b), numerical form, `N ≥ 3`.** If `β_k ≤ 1.36` (implied by `σ_k ≤ 1/4`), then
`(n/4) J_k ≤ m_kπβ_k/12 + 105`. -/
theorem phi_gap_num (N : ℕ) (hN : 3 ≤ N) (m : ℕ → ℕ) (k : ℕ) (hm : 1 ≤ m k)
    (hblk : Tb m k + m k ≤ N - 1) (hB : betaR N m k ≤ 1.36) :
    ((N - 1 : ℕ) : ℝ) / 4 * Jphi N m k ≤ (m k : ℝ) * π * betaR N m k / 12 + 105 := by
  have h := phi_gap N m k hm hblk (by norm_num) hB
  have hpi := pi_lt_d2
  have hpi0 := pi_pos
  have hn : (2 : ℝ) ≤ ((N - 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 2 ≤ N - 1)
  have hNn : (N : ℝ) = ((N - 1 : ℕ) : ℝ) + 1 := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  have hK0 : 0 ≤ Kc 1.36 N := by unfold Kc; positivity
  have hK : Kc 1.36 N ≤ 12.86 := by
    unfold Kc
    rw [div_le_iff₀ (by linarith), hNn]
    nlinarith
  have hK2 : Kc 1.36 N * (Kc 1.36 N + 1) ^ 2 ≤ 12.86 * (12.86 + 1) ^ 2 := by
    apply mul_le_mul hK _ (by positivity) (by norm_num)
    exact pow_le_pow_left₀ (by linarith) (by linarith) 2
  norm_num at hK2
  nlinarith

/-- **U2(b), numerical form, `N ≥ 1000`:** `C₂ = 34`. -/
theorem phi_gap_num_large (N : ℕ) (hN : 1000 ≤ N) (m : ℕ → ℕ) (k : ℕ) (hm : 1 ≤ m k)
    (hblk : Tb m k + m k ≤ N - 1) (hB : betaR N m k ≤ 1.36) :
    ((N - 1 : ℕ) : ℝ) / 4 * Jphi N m k ≤ (m k : ℝ) * π * betaR N m k / 12 + 34 := by
  have h := phi_gap N m k hm hblk (by norm_num) hB
  have hpi := pi_lt_d2
  have hpi0 := pi_pos
  have hn : (999 : ℝ) ≤ ((N - 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 999 ≤ N - 1)
  have hNn : (N : ℝ) = ((N - 1 : ℕ) : ℝ) + 1 := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  have hK0 : 0 ≤ Kc 1.36 N := by unfold Kc; positivity
  have hK : Kc 1.36 N ≤ 8.58 := by
    unfold Kc
    rw [div_le_iff₀ (by linarith), hNn]
    nlinarith
  have hK2 : Kc 1.36 N * (Kc 1.36 N + 1) ^ 2 ≤ 8.58 * (8.58 + 1) ^ 2 := by
    apply mul_le_mul hK _ (by positivity) (by norm_num)
    exact pow_le_pow_left₀ (by linarith) (by linarith) 2
  norm_num at hK2
  nlinarith

/-- **U2 summary (zonal upper bound).** For a ring configuration with `N ≥ 3` and every
`β_k ≤ 1.36` (implied by `σ_k ≤ 1/4`):
`E_zonal ≤ A₂(N) + (1/6) log N + 3/2 + Σ_k [m_kπβ_k/12 − ¼ m_k log(πβ_k)] + 105 K`. -/
theorem zonal_upper (N K : ℕ) (m : ℕ → ℕ) (hN : 3 ≤ N) (hpos : ∀ k < K, 1 ≤ m k)
    (hsum : ∑ k ∈ range K, m k + 2 = N) (hβ : ∀ k < K, betaR N m k ≤ 1.36) :
    Ezonal N K m ≤ A2 N + 1 / 6 * log (N : ℝ) + 3 / 2
      + ∑ k ∈ range K,
          ((m k : ℝ) * π * betaR N m k / 12 - 1 / 4 * (m k : ℝ) * log (π * betaR N m k))
      + 105 * K := by
  rw [ledger_identity N K m hpos hsum]
  have hG := (abs_le.mp (ledger_bound hN)).2
  have hk : ∀ k ∈ range K, ((((N - 1 : ℕ) : ℝ) / 4) * Jphi N m k + 1 / 4 * Jg N m k
        - 1 / 4 * (m k : ℝ) * log (π * betaR N m k))
      ≤ ((m k : ℝ) * π * betaR N m k / 12 - 1 / 4 * (m k : ℝ) * log (π * betaR N m k)) + 105 := by
    intro k hk
    rw [mem_range] at hk
    obtain ⟨hm, hblk⟩ := ring_block_of_config hpos hsum hk
    have h1 := phi_gap_num N hN m k hm hblk (hβ k hk)
    have h2 := g_gap N m k hm hblk
    linarith
  have hs := sum_le_sum hk
  rw [sum_add_distrib, sum_const, card_range, nsmul_eq_mul] at hs
  linarith

end RouteB.Ledger
