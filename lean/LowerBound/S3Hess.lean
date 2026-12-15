import Mathlib
import LowerBound.S3Statements

/-!
# S3Hess: the triangular lattice, Lemma 4.2 of L-Eg (rhombus second difference), the cut-off, counts

Tree L3-lean, wave 1, node N8 (`tasks/E-in/S3-lean-blueprint.md` §2 N8; paper `tasks/E-in/L-Eg.md`
Lemma 4.2 and the counts of Theorem 4.4; notes `tasks/E-in/W1-hess-lean.md`). Pure lattice algebra and
one-variable calculus; no configuration, no H1. Namespace `SphericalLogEnergy.Strain.Lattice`.

Encoding. Lattice points `Pt = ℤ × ℤ`, `(a, b) ↦ latC = a + bω` (`ω = e^{iπ/3}`; `latC` is the
wave-0 `latPt`), physical point `lpos ρ ξ = ρ·latC ξ`; six unit steps `dir` (= wave-0 `latDir`).
Triangles `LTri = Pt × Fin 2` (`0` up `{ξ, ξ+1, ξ+ω}`, `1` down `{ξ+1, ξ+ω, ξ+1+ω}`), vertices
`triV τ j`, edges `triE τ j` (edge `j` of `τ` is opposite vertex `j` and has type `j`); edges
`LEdge = Pt × Fin 3` with endpoints `edgeU/edgeW`, apexes `edgeP/edgeP'`, rhombus `rhV`; the two
triangles of an edge `triOf e s`; incidence equivalence `inc`.

Main results.
* `linSum_eq`, `coef_add_coef`, **`rhombus_identity`** (Lemma 4.2, exact, Finset form):
  `Σ_{τ∈TS} Σ_{ξ∈τ} ψ_ξ A_ξ(ε_τ) = Σ_{e∈ES} ε_e (Hψ)_e`, `H ψ e = (2/√3)(ψ_p + ψ_p′ − ψ_u − ψ_w)`.
* `SecondDiffBound`, `second_diff_1d(')`, `secondDiffBound_of_fderiv` (`C^{1,1}`), `four_point`,
  **`H_le`**: `|(Hψ)_e| ≤ (2/√3)ρ²K` for samples of `Ψ` with `SecondDiffBound Ψ K`.
* Cut-off `psi r x = (1 − |x|²/r²)₊³`: `psi_secondDiff` (`K = 6/r²`), `psi_lipschitz` (`1.72/r`),
  `psi_nonneg`, `psi_le_one`, `psi_eq_zero` (`|x| ≥ r`), `psi_ge` (`≥ 0.42` on `|x| ≤ r/2`).
* First differences: `norm_lpos_triV_sub_le`, `osc_tri_le`, `coef_abs_le` (`≤ (2/√3)Lρ`).
* Counts: `card_mul_le_area` (area count by parallelogram cells), `card_pts_mul_le`,
  `card_edges_mul_le` (`#S·(√3/2)ρ² ≤ 3π(r + √3ρ)²`), **`card_edges_le`** (`≤ 11.7 r²/ρ²` for
  `r ≥ 50ρ`), **`card_hex`** (`3j² + 3j + 1`), `norm_latC_le_of_mem_hex`, `norm_lpos_le_of_mem_hex`,
  `card_hexTris_ge` (`≥ 2(3j²+3j+1)` triangles touch `hex j`), `triV_mem_hex_succ`.
* Stars (for `S3Lift`): `starTri`, `triVs_starTri`, `latTrisAt`, `card_latTrisAt`, `mem_latTrisAt`.
* Wave-0 interfaces: **`rhombusIdentity : RhombusIdentityStatement`**,
  **`cutoffBounds : CutoffStatement`** (bridges `hessLat_eq`, `upLin_eq`, `downLin_eq`).

Standard axioms only.
-/

noncomputable section

open Real Finset

namespace SphericalLogEnergy.Strain.Lattice

/-! ## The lattice `Λ = ρ(ℤ + ℤω)` -/

/-- Lattice points, coordinates `(a, b)` for `a + bω`. -/
abbrev Pt := ℤ × ℤ

/-- `ω = e^{iπ/3} = 1/2 + i√3/2`. -/
def omega : ℂ := ⟨1 / 2, √3 / 2⟩

/-- The unit-scale embedding `(a, b) ↦ a + bω`. -/
def latC (ξ : Pt) : ℂ := (ξ.1 : ℂ) + (ξ.2 : ℂ) * omega

/-- The lattice point `ρ(a + bω)` (lattice side `ρ`). -/
def lpos (ρ : ℝ) (ξ : Pt) : ℂ := (ρ : ℂ) * latC ξ

@[simp] lemma latC_re (ξ : Pt) : (latC ξ).re = ξ.1 + ξ.2 / 2 := by
  simp [latC, omega, div_eq_mul_inv]

@[simp] lemma latC_im (ξ : Pt) : (latC ξ).im = ξ.2 * (√3 / 2) := by
  simp [latC, omega]

lemma latC_add (ξ η : Pt) : latC (ξ + η) = latC ξ + latC η := by
  simp only [latC, Prod.fst_add, Prod.snd_add, Int.cast_add]; ring

lemma latC_sub (ξ η : Pt) : latC (ξ - η) = latC ξ - latC η := by
  simp only [latC, Prod.fst_sub, Prod.snd_sub, Int.cast_sub]; ring


/-- The norm form: `|a + bω|² = a² + ab + b²`. -/
lemma normSq_latC (ξ : Pt) :
    ‖latC ξ‖ ^ 2 = (ξ.1 : ℝ) ^ 2 + ξ.1 * ξ.2 + (ξ.2 : ℝ) ^ 2 := by
  rw [Complex.sq_norm, Complex.normSq_apply, latC_re, latC_im]
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  nlinarith [h3]

@[simp] lemma lpos_re (ρ : ℝ) (ξ : Pt) : (lpos ρ ξ).re = ρ * (ξ.1 + ξ.2 / 2) := by
  simp [lpos]

@[simp] lemma lpos_im (ρ : ℝ) (ξ : Pt) : (lpos ρ ξ).im = ρ * (ξ.2 * (√3 / 2)) := by
  simp [lpos]

lemma lpos_add (ρ : ℝ) (ξ η : Pt) : lpos ρ (ξ + η) = lpos ρ ξ + lpos ρ η := by
  simp only [lpos, latC_add]; ring

lemma lpos_sub (ρ : ℝ) (ξ η : Pt) : lpos ρ (ξ - η) = lpos ρ ξ - lpos ρ η := by
  simp only [lpos, latC_sub]; ring

lemma norm_lpos (ρ : ℝ) (hρ : 0 ≤ ρ) (ξ : Pt) : ‖lpos ρ ξ‖ = ρ * ‖latC ξ‖ := by
  simp [lpos, abs_of_nonneg hρ]

/-- The six unit steps `1, ω, ω², −1, −ω, −ω²` (counter-clockwise). -/
def dir : Fin 6 → Pt := ![(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]

lemma norm_latC_dir (k : Fin 6) : ‖latC (dir k)‖ = 1 := by
  have h := normSq_latC (dir k)
  have h1 : ‖latC (dir k)‖ ^ 2 = 1 := by
    rw [h]; fin_cases k <;> simp [dir]
  have h0 : 0 ≤ ‖latC (dir k)‖ := norm_nonneg _
  nlinarith

/-! ## Triangles and edges

A triangle is `(ξ, c)`: `c = 0` the up-triangle `{ξ, ξ+(1,0), ξ+(0,1)}`, `c = 1` the down-triangle
`{ξ+(1,0), ξ+(0,1), ξ+(1,1)}`. An edge is `(ξ, k)`: type `k = 0` is `ξ — ξ+(1,0)`, `k = 1` is `ξ — ξ+(0,1)`,
`k = 2` is `ξ+(1,0) — ξ+(0,1)`. Vertices of a triangle are numbered so that **vertex `j` is opposite to
the edge `triE τ j`, which has type `j`**. -/

abbrev LTri := Pt × Fin 2
abbrev LEdge := Pt × Fin 3

/-- Vertex offsets: `triV (ξ, c) j = ξ + off c j`. -/
def off : Fin 2 → Fin 3 → Pt := ![![(0, 1), (1, 0), (0, 0)], ![(1, 0), (0, 1), (1, 1)]]

/-- Edge offsets: `triE (ξ, c) j = (ξ + eoff c j, j)`. -/
def eoff : Fin 2 → Fin 3 → Pt := ![![(0, 0), (0, 0), (0, 0)], ![(0, 1), (1, 0), (0, 0)]]

/-- Vertex `j` of the lattice triangle `τ`. -/
def triV (τ : LTri) (j : Fin 3) : Pt := τ.1 + off τ.2 j

/-- Edge `j` of `τ` (opposite to vertex `j`; it has type `j`). -/
def triE (τ : LTri) (j : Fin 3) : LEdge := (τ.1 + eoff τ.2 j, j)

/-- The triangle on side `s` of the edge `e` (`s = 0`: up-triangle, `s = 1`: down-triangle);
`e` is its edge number `e.2` (`triE_triOf`). -/
def triOf (e : LEdge) (s : Fin 2) : LTri := (e.1 - eoff s e.2, s)

/-- Endpoints `u, w` and apexes `p` (up side), `p′` (down side) of the edge `e`. -/
def eu : Fin 3 → Pt := ![(0, 0), (0, 0), (1, 0)]
def ew : Fin 3 → Pt := ![(1, 0), (0, 1), (0, 1)]
def ep : Fin 3 → Pt := ![(0, 1), (1, 0), (0, 0)]
def ep' : Fin 3 → Pt := ![(1, -1), (-1, 1), (1, 1)]

def edgeU (e : LEdge) : Pt := e.1 + eu e.2
def edgeW (e : LEdge) : Pt := e.1 + ew e.2
def edgeP (e : LEdge) : Pt := e.1 + ep e.2
def edgeP' (e : LEdge) : Pt := e.1 + ep' e.2

/-- The four vertices `u, w, p, p′` of the rhombus of `e`. -/
def rhV (e : LEdge) : Fin 4 → Pt := ![edgeU e, edgeW e, edgeP e, edgeP' e]

@[simp] lemma triE_triOf (e : LEdge) (s : Fin 2) : triE (triOf e s) e.2 = e := by
  simp [triE, triOf]

@[simp] lemma triOf_triE (τ : LTri) (j : Fin 3) : triOf (triE τ j) τ.2 = τ := by
  simp [triE, triOf]

/-- Incidences (triangle, edge number) ↔ (edge, side). -/
def inc : LTri × Fin 3 ≃ LEdge × Fin 2 where
  toFun p := (triE p.1 p.2, p.1.2)
  invFun q := (triOf q.1 q.2, q.1.2)
  left_inv p := by
    obtain ⟨τ, j⟩ := p
    simp only [triOf_triE]
    simp [triE]
  right_inv q := by
    obtain ⟨e, s⟩ := q
    simp only [triE_triOf]
    simp [triOf]

/-! ## Linearised angles and the rhombus second difference (L-Eg (1.1), Lemma 4.2) -/

/-- Linearised angle deviation at vertex `j` of `τ` for an edge strain `ε`:
`A_j = (2ε_{opp} − ε_{adj} − ε_{adj′})/√3` (`= StrainDefs.linA`). -/
def linAt (ε : LEdge → ℝ) (τ : LTri) (j : Fin 3) : ℝ :=
  (2 * ε (triE τ j) - ε (triE τ (j + 1)) - ε (triE τ (j + 2))) / √3

/-- `Σ_{ξ∈τ} ψ_ξ A_ξ(ε_τ)`. -/
def linSum (ψ : Pt → ℝ) (ε : LEdge → ℝ) (τ : LTri) : ℝ :=
  ∑ j, ψ (triV τ j) * linAt ε τ j

/-- Coefficient of `ε` on edge `j` of `τ`: `(2ψ_apex − ψ_u − ψ_w)/√3`. -/
def coef (ψ : Pt → ℝ) (τ : LTri) (j : Fin 3) : ℝ :=
  (2 * ψ (triV τ j) - ψ (triV τ (j + 1)) - ψ (triV τ (j + 2))) / √3

/-- The rhombus second difference `(Hψ)_e = (2/√3)(ψ_p + ψ_{p′} − ψ_u − ψ_w)`. -/
def H (ψ : Pt → ℝ) (e : LEdge) : ℝ :=
  2 / √3 * (ψ (edgeP e) + ψ (edgeP' e) - ψ (edgeU e) - ψ (edgeW e))

/-- Per triangle: `Σ_ξ ψ_ξ A_ξ(ε) = Σ_j ε(e_j)·coef_j`. -/
lemma linSum_eq (ψ : Pt → ℝ) (ε : LEdge → ℝ) (τ : LTri) :
    linSum ψ ε τ = ∑ j, ε (triE τ j) * coef ψ τ j := by
  simp only [linSum, linAt, coef, Fin.sum_univ_three]
  have h01 : (0 : Fin 3) + 1 = 1 := rfl
  have h02 : (0 : Fin 3) + 2 = 2 := rfl
  have h11 : (1 : Fin 3) + 1 = 2 := rfl
  have h12 : (1 : Fin 3) + 2 = 0 := rfl
  have h21 : (2 : Fin 3) + 1 = 0 := rfl
  have h22 : (2 : Fin 3) + 2 = 1 := rfl
  rw [h01, h02, h11, h12, h21, h22]
  ring

lemma coef_tri0 (ψ : Pt → ℝ) (e : LEdge) :
    coef ψ (triOf e 0) e.2 = (2 * ψ (edgeP e) - ψ (edgeU e) - ψ (edgeW e)) / √3 := by
  obtain ⟨⟨a, b⟩, k⟩ := e
  fin_cases k <;>
    simp [coef, triV, triOf, off, eoff, edgeP, edgeU, edgeW, ep, eu, ew] <;> ring_nf

lemma coef_tri1 (ψ : Pt → ℝ) (e : LEdge) :
    coef ψ (triOf e 1) e.2 = (2 * ψ (edgeP' e) - ψ (edgeU e) - ψ (edgeW e)) / √3 := by
  obtain ⟨⟨a, b⟩, k⟩ := e
  fin_cases k <;>
    simp [coef, triV, triOf, off, eoff, edgeP', edgeU, edgeW, ep', eu, ew] <;> ring_nf

/-- The two triangles of `e` add up to the rhombus second difference. -/
lemma coef_add_coef (ψ : Pt → ℝ) (e : LEdge) :
    coef ψ (triOf e 0) e.2 + coef ψ (triOf e 1) e.2 = H ψ e := by
  rw [coef_tri0, coef_tri1, H]; ring

lemma coef_eq_zero (ψ : Pt → ℝ) (τ : LTri) (j : Fin 3) (h : ∀ i, ψ (triV τ i) = 0) :
    coef ψ τ j = 0 := by
  simp [coef, h]

/-- A triangle of `e` has all its vertices among the rhombus vertices of `e`. -/
lemma coef_triOf_eq_zero (ψ : Pt → ℝ) (e : LEdge) (s : Fin 2) (h : ∀ i, ψ (rhV e i) = 0) :
    coef ψ (triOf e s) e.2 = 0 := by
  have hU := h 0
  have hW := h 1
  have hP := h 2
  have hP' := h 3
  simp only [rhV, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at hU hW hP hP'
  fin_cases s
  · simp [coef_tri0, hU, hW, hP]
  · simp [coef_tri1, hU, hW, hP']

/-- **Lemma 4.2 (identity).** For a cut-off `ψ` on the lattice and any edge strain `ε`, if the finite set
`TS` contains every lattice triangle with a vertex in `supp ψ` and `ES` every lattice edge with a rhombus
vertex in `supp ψ`, then `Σ_{τ∈TS} Σ_{ξ∈τ} ψ_ξ A_ξ(ε_τ) = Σ_{e∈ES} ε_e (Hψ)_e` (exact). -/
theorem rhombus_identity (ψ : Pt → ℝ) (ε : LEdge → ℝ) (TS : Finset LTri) (ES : Finset LEdge)
    (hTS : ∀ τ j, ψ (triV τ j) ≠ 0 → τ ∈ TS) (hES : ∀ e i, ψ (rhV e i) ≠ 0 → e ∈ ES) :
    ∑ τ ∈ TS, linSum ψ ε τ = ∑ e ∈ ES, ε e * H ψ e := by
  classical
  set F : LTri × Fin 3 → ℝ := fun p => ε (triE p.1 p.2) * coef ψ p.1 p.2 with hFdef
  set G : LEdge × Fin 2 → ℝ := fun q => ε q.1 * coef ψ (triOf q.1 q.2) q.1.2 with hGdef
  have hFG : ∀ p, F p = G (inc p) := by
    rintro ⟨τ, j⟩
    simp only [hFdef, hGdef, inc, Equiv.coe_fn_mk, triOf_triE]
    rfl
  have hL : ∑ τ ∈ TS, linSum ψ ε τ = ∑ p ∈ TS ×ˢ (univ : Finset (Fin 3)), F p := by
    rw [Finset.sum_product]
    simp [linSum_eq, hFdef]
  have hR : ∑ e ∈ ES, ε e * H ψ e = ∑ q ∈ ES ×ˢ (univ : Finset (Fin 2)), G q := by
    rw [Finset.sum_product]
    refine Finset.sum_congr rfl fun e _ => ?_
    simp only [hGdef, Fin.sum_univ_two, ← coef_add_coef]
    ring
  set A := (TS ×ˢ (univ : Finset (Fin 3))).map inc.toEmbedding with hAdef
  have hmemA : ∀ q, q ∈ A ↔ triOf q.1 q.2 ∈ TS := by
    intro q
    rw [hAdef, Finset.mem_map_equiv]
    simp [inc]
  have hA : ∑ p ∈ TS ×ˢ (univ : Finset (Fin 3)), F p = ∑ q ∈ A, G q := by
    rw [hAdef, Finset.sum_map]
    exact Finset.sum_congr rfl fun p _ => hFG p
  rw [hL, hR, hA]
  have h1 : ∑ q ∈ A, G q = ∑ q ∈ A ∪ ES ×ˢ (univ : Finset (Fin 2)), G q := by
    refine Finset.sum_subset subset_union_left fun q _ hqA => ?_
    rw [hmemA] at hqA
    have hz : coef ψ (triOf q.1 q.2) q.1.2 = 0 :=
      coef_eq_zero _ _ _ fun i => by
        by_contra hne
        exact hqA (hTS _ i hne)
    simp [hGdef, hz]
  have h2 : ∑ q ∈ ES ×ˢ (univ : Finset (Fin 2)), G q =
      ∑ q ∈ A ∪ ES ×ˢ (univ : Finset (Fin 2)), G q := by
    refine Finset.sum_subset subset_union_right fun q _ hqE => ?_
    have hq1 : q.1 ∉ ES := by
      intro h
      exact hqE (Finset.mem_product.2 ⟨h, Finset.mem_univ _⟩)
    have hz : coef ψ (triOf q.1 q.2) q.1.2 = 0 :=
      coef_triOf_eq_zero _ _ _ fun i => by
        by_contra hne
        exact hq1 (hES _ i hne)
    simp [hGdef, hz]
  rw [h1, h2]

/-! ## Second differences of functions on `ℂ` (the bound of Lemma 4.2) -/

/-- `|Ψ(m+a) + Ψ(m−a) − 2Ψ(m)| ≤ K‖a‖²` for all `m, a`: the conclusion of the one-dimensional Taylor
bound along lines for `Ψ ∈ W^{2,∞}` with `‖∇²Ψ‖_∞ ≤ K`. -/
def SecondDiffBound (Ψ : ℂ → ℝ) (K : ℝ) : Prop :=
  ∀ m a : ℂ, |Ψ (m + a) + Ψ (m - a) - 2 * Ψ m| ≤ K * ‖a‖ ^ 2

/-- Mean value theorem on `ℝ`, absolute-value form. -/
lemma mvt_abs {f f' : ℝ → ℝ} {C : ℝ} (hf : ∀ t, HasDerivAt f (f' t) t) (hb : ∀ t, |f' t| ≤ C)
    (x y : ℝ) : |f y - f x| ≤ C * |y - x| := by
  have := convex_univ.norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun t _ => (hf t).hasDerivWithinAt) (fun t _ => by simpa [Real.norm_eq_abs] using hb t)
    (Set.mem_univ x) (Set.mem_univ y)
  simpa [Real.norm_eq_abs] using this

/-- One-dimensional core: if `|g′(t) − g′(−t)| ≤ 2Mt` for `t ≥ 0` then `|g(1) + g(−1) − 2g(0)| ≤ M`. -/
lemma second_diff_1d {g g' : ℝ → ℝ} {M : ℝ} (hg : ∀ t, HasDerivAt g (g' t) t)
    (hg' : ∀ t, 0 ≤ t → |g' t - g' (-t)| ≤ 2 * M * t) :
    |g 1 + g (-1) - 2 * g 0| ≤ M := by
  have hh : ∀ t, HasDerivAt (fun t => g t + g (-t) - 2 * g 0) (g' t - g' (-t)) t := by
    intro t
    have h2 : HasDerivAt (fun t => g (-t)) (g' (-t) * (-1)) t :=
      (hg (-t)).comp t (hasDerivAt_neg t)
    exact (((hg t).add h2).sub_const (2 * g 0)).congr_deriv (by ring)
  have hsq : ∀ t, HasDerivAt (fun t : ℝ => M * t ^ 2) (M * (2 * t)) t := by
    intro t
    exact ((hasDerivAt_pow 2 t).const_mul M).congr_deriv (by norm_num)
  have hD : interior (Set.Ici (0 : ℝ)) = Set.Ioi 0 := interior_Ici
  have hφ1 : ∀ t, HasDerivAt (fun t => g t + g (-t) - 2 * g 0 - M * t ^ 2)
      (g' t - g' (-t) - M * (2 * t)) t := fun t => (hh t).sub (hsq t)
  have hφ2 : ∀ t, HasDerivAt (fun t => g t + g (-t) - 2 * g 0 + M * t ^ 2)
      (g' t - g' (-t) + M * (2 * t)) t := fun t => (hh t).add (hsq t)
  -- upper bound: `t ↦ h(t) − Mt²` is antitone on `[0, ∞)`
  have hup : AntitoneOn (fun t => g t + g (-t) - 2 * g 0 - M * t ^ 2) (Set.Ici 0) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici 0)
    · exact fun t _ => (hφ1 t).continuousAt.continuousWithinAt
    · exact fun t _ => (hφ1 t).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [hD] at ht
      rw [(hφ1 t).deriv]
      have := (abs_le.1 (hg' t (le_of_lt ht))).2
      nlinarith
  have hlo : MonotoneOn (fun t => g t + g (-t) - 2 * g 0 + M * t ^ 2) (Set.Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · exact fun t _ => (hφ2 t).continuousAt.continuousWithinAt
    · exact fun t _ => (hφ2 t).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [hD] at ht
      rw [(hφ2 t).deriv]
      have := (abs_le.1 (hg' t (le_of_lt ht))).1
      nlinarith
  have h1 := hup (Set.mem_Ici.2 (le_refl 0)) (Set.mem_Ici.2 zero_le_one) zero_le_one
  have h2 := hlo (Set.mem_Ici.2 (le_refl 0)) (Set.mem_Ici.2 zero_le_one) zero_le_one
  simp only [neg_zero] at h1 h2
  rw [abs_le]
  constructor <;> nlinarith

/-- One-dimensional core, `C²`-type hypothesis: `|g″| ≤ M` gives `|g(1) + g(−1) − 2g(0)| ≤ M`. -/
lemma second_diff_1d' {g g' g'' : ℝ → ℝ} {M : ℝ} (hg : ∀ t, HasDerivAt g (g' t) t)
    (hg2 : ∀ t, HasDerivAt g' (g'' t) t) (hb : ∀ t, |g'' t| ≤ M) :
    |g 1 + g (-1) - 2 * g 0| ≤ M := by
  refine second_diff_1d hg fun t ht => ?_
  have := mvt_abs hg2 hb (-t) t
  rw [show t - -t = 2 * t by ring, abs_of_nonneg (by linarith : (0 : ℝ) ≤ 2 * t)] at this
  linarith


/-- Four-point form: if `P + P′ = U + W` then
`|Ψ P + Ψ P′ − Ψ U − Ψ W| ≤ (K/4)(‖P − P′‖² + ‖U − W‖²)`. -/
lemma four_point {Ψ : ℂ → ℝ} {K : ℝ} (hK : SecondDiffBound Ψ K) (P P' U W : ℂ)
    (h : P + P' = U + W) :
    |Ψ P + Ψ P' - Ψ U - Ψ W| ≤ K / 4 * (‖P - P'‖ ^ 2 + ‖U - W‖ ^ 2) := by
  set m := (P + P') / 2
  have ha := hK m ((P - P') / 2)
  have hb := hK m ((U - W) / 2)
  have e1 : m + (P - P') / 2 = P := by simp only [m]; ring
  have e2 : m - (P - P') / 2 = P' := by simp only [m]; ring
  have e3 : m + (U - W) / 2 = U := by simp only [m]; rw [h]; ring
  have e4 : m - (U - W) / 2 = W := by simp only [m]; rw [h]; ring
  rw [e1, e2] at ha
  rw [e3, e4] at hb
  have n1 : ‖(P - P') / 2‖ ^ 2 = ‖P - P'‖ ^ 2 / 4 := by
    rw [norm_div]; simp; ring
  have n2 : ‖(U - W) / 2‖ ^ 2 = ‖U - W‖ ^ 2 / 4 := by
    rw [norm_div]; simp; ring
  rw [n1] at ha
  rw [n2] at hb
  have : Ψ P + Ψ P' - Ψ U - Ψ W = (Ψ P + Ψ P' - 2 * Ψ m) - (Ψ U + Ψ W - 2 * Ψ m) := by ring
  rw [this]
  calc _ ≤ |Ψ P + Ψ P' - 2 * Ψ m| + |Ψ U + Ψ W - 2 * Ψ m| := abs_sub _ _
    _ ≤ _ := by linarith

/-- The rhombus of an edge: `p + p′ = u + w`, `|p − p′|² = 3`, `|u − w|² = 1` (unit lattice). -/
lemma rhombus_shape (e : LEdge) :
    edgeP e + edgeP' e = edgeU e + edgeW e ∧
      ‖latC (edgeP e - edgeP' e)‖ ^ 2 = 3 ∧ ‖latC (edgeU e - edgeW e)‖ ^ 2 = 1 := by
  obtain ⟨⟨a, b⟩, k⟩ := e
  refine ⟨?_, ?_, ?_⟩
  · fin_cases k <;> simp [edgeP, edgeP', edgeU, edgeW, ep, ep', eu, ew] <;> ring_nf
  · rw [normSq_latC]; fin_cases k <;> simp [edgeP, edgeP', ep, ep'] <;> norm_num
  · rw [normSq_latC]; fin_cases k <;> simp [edgeU, edgeW, eu, ew]

/-- **Lemma 4.2 (bound).** `|(Hψ)_e| ≤ (2/√3) ρ² K` for the lattice samples `ψ_ξ = Ψ(ρ(a + bω))` of
any `Ψ` with `SecondDiffBound Ψ K`. -/
theorem H_le {Ψ : ℂ → ℝ} {K : ℝ} (hK : SecondDiffBound Ψ K) (ρ : ℝ) (e : LEdge) :
    |H (fun ξ => Ψ (lpos ρ ξ)) e| ≤ 2 / √3 * ρ ^ 2 * K := by
  obtain ⟨hsum, h3, h1⟩ := rhombus_shape e
  have hsum' : lpos ρ (edgeP e) + lpos ρ (edgeP' e) = lpos ρ (edgeU e) + lpos ρ (edgeW e) := by
    rw [← lpos_add, ← lpos_add, hsum]
  have := four_point hK _ _ _ _ hsum'
  have n3 : ‖lpos ρ (edgeP e) - lpos ρ (edgeP' e)‖ ^ 2 = 3 * ρ ^ 2 := by
    rw [← lpos_sub, lpos, norm_mul, mul_pow, h3]; simp [mul_comm]
  have n1 : ‖lpos ρ (edgeU e) - lpos ρ (edgeW e)‖ ^ 2 = ρ ^ 2 := by
    rw [← lpos_sub, lpos, norm_mul, mul_pow, h1]; simp
  rw [n3, n1] at this
  have hs : (0 : ℝ) < 2 / √3 := by positivity
  rw [H, abs_mul, abs_of_pos hs]
  calc 2 / √3 * |_| ≤ 2 / √3 * (K / 4 * (3 * ρ ^ 2 + ρ ^ 2)) := by gcongr
    _ = 2 / √3 * ρ ^ 2 * K := by ring

/-! ## The cut-off `ψ_r(x) = (1 − |x|²/r²)₊³` (blueprint S-D) -/

/-- The polynomial cut-off of Theorem 4.4 (blueprint S-D): `ψ_r(x) = (max 0 (1 − |x|²/r²))³`. -/
def psi (r : ℝ) (x : ℂ) : ℝ := (max 0 (1 - ‖x‖ ^ 2 / r ^ 2)) ^ 3

/-- `y ↦ (y₊)^{n+2}` is differentiable with derivative `(n+2)(y₊)^{n+1}` (also at `0`). -/
lemma hasDerivAt_posPart_pow (n : ℕ) (x : ℝ) :
    HasDerivAt (fun y : ℝ => (max 0 y) ^ (n + 2)) ((n + 2) * (max 0 x) ^ (n + 1)) x := by
  rcases lt_trichotomy x 0 with hx | rfl | hx
  · have hev : (fun y : ℝ => (max 0 y) ^ (n + 2)) =ᶠ[nhds x] fun _ => (0 : ℝ) := by
      filter_upwards [Iio_mem_nhds hx] with y hy
      rw [max_eq_left (le_of_lt hy)]; simp
    rw [max_eq_left hx.le, zero_pow (by omega), mul_zero]
    exact (hasDerivAt_const x (0 : ℝ)).congr_of_eventuallyEq hev
  · rw [max_self, zero_pow (by omega), mul_zero, hasDerivAt_iff_isLittleO_nhds_zero]
    have hO : (fun h : ℝ => (max 0 h) ^ (n + 2)) =O[nhds 0] fun h => h ^ (n + 2) :=
      Asymptotics.IsBigO.of_bound 1 (Filter.Eventually.of_forall fun h => by
        rw [one_mul, norm_pow, norm_pow]
        refine pow_le_pow_left₀ (norm_nonneg _) ?_ _
        rcases le_total h 0 with hh | hh
        · simp [max_eq_left hh]
        · simp [max_eq_right hh])
    refine (hO.trans_isLittleO (Asymptotics.isLittleO_pow_id (by omega))).congr_left ?_
    intro h
    simp
  · have hev : (fun y : ℝ => (max 0 y) ^ (n + 2)) =ᶠ[nhds x] fun y => y ^ (n + 2) := by
      filter_upwards [Ioi_mem_nhds hx] with y hy
      rw [max_eq_right (le_of_lt hy)]
    rw [max_eq_right hx.le]
    exact ((hasDerivAt_pow (n + 2) x).congr_deriv (by push_cast; ring_nf)).congr_of_eventuallyEq hev

/-- `|m + ta|²` as a polynomial in `t`. -/
lemma norm_line_sq (m a : ℂ) (t : ℝ) :
    ‖m + t • a‖ ^ 2 = ‖m‖ ^ 2 + 2 * (m.re * a.re + m.im * a.im) * t + ‖a‖ ^ 2 * t ^ 2 := by
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.add_re, Complex.add_im,
    Complex.real_smul, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
  ring

/-- Cauchy–Schwarz in coordinates. -/
lemma inner_sq_le (m a : ℂ) : (m.re * a.re + m.im * a.im) ^ 2 ≤ ‖m‖ ^ 2 * ‖a‖ ^ 2 := by
  simp only [Complex.sq_norm, Complex.normSq_apply]
  nlinarith [sq_nonneg (m.re * a.im - m.im * a.re)]

/-- Derivatives of `t ↦ ψ_r(m + ta)`. With `S(t) = |m + ta|²`, `X(t) = ⟨m + ta, a⟩`, `c = 1/r²`,
`u = 1 − cS`, `p = u₊`: `g′ = −6cp²X`, `g″ = 24c²pX² − 6cp²|a|²`. -/
lemma psi_line_hasDeriv (r : ℝ) (m a : ℂ) :
    let c := 1 / r ^ 2
    let B := m.re * a.re + m.im * a.im
    let u := fun t : ℝ => 1 - c * (‖m‖ ^ 2 + 2 * B * t + ‖a‖ ^ 2 * t ^ 2)
    (∀ t, psi r (m + t • a) = (max 0 (u t)) ^ 3) ∧
    (∀ t, HasDerivAt (fun t => psi r (m + t • a))
      (-6 * c * (max 0 (u t)) ^ 2 * (B + ‖a‖ ^ 2 * t)) t) ∧
    (∀ t, HasDerivAt (fun t => -6 * c * (max 0 (u t)) ^ 2 * (B + ‖a‖ ^ 2 * t))
      (24 * c ^ 2 * max 0 (u t) * (B + ‖a‖ ^ 2 * t) ^ 2 - 6 * c * (max 0 (u t)) ^ 2 * ‖a‖ ^ 2) t) := by
  intro c B u
  have hpsi : ∀ t, psi r (m + t • a) = (max 0 (u t)) ^ 3 := by
    intro t
    simp only [psi, u, norm_line_sq, c]
    congr 3
    ring
  have hu : ∀ t, HasDerivAt u (-c * (2 * B + 2 * ‖a‖ ^ 2 * t)) t := by
    intro t
    have h1 : HasDerivAt (fun t : ℝ => ‖m‖ ^ 2 + 2 * B * t + ‖a‖ ^ 2 * t ^ 2)
        (2 * B * 1 + ‖a‖ ^ 2 * (↑2 * t ^ (2 - 1))) t :=
      (((hasDerivAt_id t).const_mul (2 * B)).const_add (‖m‖ ^ 2)).add
        ((hasDerivAt_pow 2 t).const_mul (‖a‖ ^ 2))
    exact ((h1.const_mul c).const_sub 1).congr_deriv
      (by simp only [show (2 : ℕ) - 1 = 1 from rfl, pow_one, mul_one]; ring)
  refine ⟨hpsi, ?_, ?_⟩
  · intro t
    have h3 := (hasDerivAt_posPart_pow 1 (u t)).comp t (hu t)
    have hfun : (fun t => psi r (m + t • a)) = (fun y : ℝ => (max 0 y) ^ (1 + 2)) ∘ u := by
      funext s; exact hpsi s
    rw [hfun]
    exact h3.congr_deriv (by push_cast; ring)
  · intro t
    have h2 := (hasDerivAt_posPart_pow 0 (u t)).comp t (hu t)
    have hX : HasDerivAt (fun t : ℝ => B + ‖a‖ ^ 2 * t) (‖a‖ ^ 2) t := by
      simpa using ((hasDerivAt_id t).const_mul (‖a‖ ^ 2)).const_add B
    have := (h2.const_mul (-6 * c)).mul hX
    have hfun : (fun t => -6 * c * (max 0 (u t)) ^ 2 * (B + ‖a‖ ^ 2 * t)) =
        fun t => (-6 * c * ((fun y : ℝ => (max 0 y) ^ (0 + 2)) ∘ u) t) * (B + ‖a‖ ^ 2 * t) := by
      funext s; simp
    rw [hfun]
    refine this.congr_deriv ?_
    simp only [Function.comp_apply]
    push_cast
    ring

/-- Elementary bounds on `p = u₊` with `u = 1 − q`, `q ≥ 0`. -/
lemma posPart_bounds (u : ℝ) (hu : u ≤ 1) :
    0 ≤ max 0 u ∧ max 0 u ≤ 1 ∧ max 0 u * (1 - u) ≤ 1 / 4 ∧
      (max 0 u) ^ 4 * (1 - u) ≤ 0.08192 := by
  rcases le_total u 0 with h | h
  · rw [max_eq_left h]; norm_num
  · rw [max_eq_right h]
    refine ⟨h, hu, by nlinarith [sq_nonneg (u - 1 / 2)], ?_⟩
    have hc : 0 ≤ u ^ 3 + 0.6 * u ^ 2 + 0.32 * u + 0.128 := by positivity
    nlinarith [mul_nonneg (sq_nonneg (u - 0.8)) hc]

/-- **Second differences of the cut-off**: `|ψ_r(m+a) + ψ_r(m−a) − 2ψ_r(m)| ≤ (6/r²)|a|²`
(the radial profile has `|∂²_{aa}ψ| ≤ 6|a|²/r²`). -/
theorem psi_secondDiff {r : ℝ} (hr : 0 < r) : SecondDiffBound (psi r) (6 / r ^ 2) := by
  intro m a
  obtain ⟨_, hg, hg2⟩ := psi_line_hasDeriv r m a
  set c := 1 / r ^ 2 with hc
  set B := m.re * a.re + m.im * a.im with hB
  have hc0 : 0 < c := by positivity
  have hb : ∀ t : ℝ, |24 * c ^ 2 * max 0 (1 - c * (‖m‖ ^ 2 + 2 * B * t + ‖a‖ ^ 2 * t ^ 2)) *
      (B + ‖a‖ ^ 2 * t) ^ 2 - 6 * c * (max 0 (1 - c * (‖m‖ ^ 2 + 2 * B * t + ‖a‖ ^ 2 * t ^ 2))) ^ 2 *
      ‖a‖ ^ 2| ≤ 6 / r ^ 2 * ‖a‖ ^ 2 := by
    intro t
    set S := ‖m‖ ^ 2 + 2 * B * t + ‖a‖ ^ 2 * t ^ 2 with hS
    set X := B + ‖a‖ ^ 2 * t with hX
    set A := ‖a‖ ^ 2 with hA
    have hS0 : 0 ≤ S := by rw [hS, ← norm_line_sq]; positivity
    have hA0 : 0 ≤ A := by positivity
    have hXS : X ^ 2 ≤ S * A := by
      have := inner_sq_le m a
      rw [hX, hS]; nlinarith
    obtain ⟨p0, p1, pq, -⟩ := posPart_bounds (1 - c * S) (by nlinarith)
    set p := max 0 (1 - c * S)
    have h6 : 6 / r ^ 2 = 6 * c := by rw [hc]; ring
    rw [h6, abs_le]
    have e1 : 24 * c ^ 2 * p * X ^ 2 ≤ 6 * c * A := by
      have : 24 * c ^ 2 * p * X ^ 2 ≤ 24 * c ^ 2 * p * (S * A) := by
        apply mul_le_mul_of_nonneg_left hXS; positivity
      have h2 : 24 * c ^ 2 * p * (S * A) = 24 * c * A * (p * (1 - (1 - c * S))) := by ring
      have h3 : 24 * c * A * (p * (1 - (1 - c * S))) ≤ 24 * c * A * (1 / 4) := by
        apply mul_le_mul_of_nonneg_left pq; positivity
      linarith
    have e2 : 0 ≤ 24 * c ^ 2 * p * X ^ 2 := by positivity
    have e3 : 6 * c * p ^ 2 * A ≤ 6 * c * A := by
      have : p ^ 2 ≤ 1 := by nlinarith
      have := mul_le_mul_of_nonneg_left this (by positivity : (0 : ℝ) ≤ 6 * c * A)
      nlinarith
    have e4 : 0 ≤ 6 * c * p ^ 2 * A := by positivity
    constructor <;> nlinarith
  have := second_diff_1d' hg hg2 hb
  simpa [sub_eq_add_neg] using this

/-- **Gradient bound of the cut-off**: `ψ_r` is `(1.72/r)`-Lipschitz (sharp constant
`6·sup_s s(1−s²)² = 1.7173`). -/
theorem psi_lipschitz {r : ℝ} (hr : 0 < r) (x y : ℂ) :
    |psi r x - psi r y| ≤ 1.72 / r * ‖x - y‖ := by
  set a := x - y
  obtain ⟨_, hg, -⟩ := psi_line_hasDeriv r y a
  set c := 1 / r ^ 2 with hc
  set B := y.re * a.re + y.im * a.im with hB
  have hc0 : 0 < c := by positivity
  have hb : ∀ t : ℝ, |-6 * c * (max 0 (1 - c * (‖y‖ ^ 2 + 2 * B * t + ‖a‖ ^ 2 * t ^ 2))) ^ 2 *
      (B + ‖a‖ ^ 2 * t)| ≤ 1.72 / r * ‖a‖ := by
    intro t
    set S := ‖y‖ ^ 2 + 2 * B * t + ‖a‖ ^ 2 * t ^ 2 with hS
    set X := B + ‖a‖ ^ 2 * t with hX
    have hS0 : 0 ≤ S := by rw [hS, ← norm_line_sq]; positivity
    have hA0 : 0 ≤ ‖a‖ ^ 2 := by positivity
    have hXS : X ^ 2 ≤ S * ‖a‖ ^ 2 := by
      have := inner_sq_le y a
      rw [hX, hS]; nlinarith
    obtain ⟨p0, p1, -, p4⟩ := posPart_bounds (1 - c * S) (by nlinarith)
    set p := max 0 (1 - c * S)
    apply abs_le_of_sq_le_sq _ (by positivity)
    have hr2 : (1.72 / r * ‖a‖) ^ 2 = 1.72 ^ 2 * c * ‖a‖ ^ 2 := by rw [hc]; field_simp
    rw [hr2]
    have : (-6 * c * p ^ 2 * X) ^ 2 = 36 * c ^ 2 * p ^ 4 * X ^ 2 := by ring
    rw [this]
    have h1 : 36 * c ^ 2 * p ^ 4 * X ^ 2 ≤ 36 * c ^ 2 * p ^ 4 * (S * ‖a‖ ^ 2) := by
      apply mul_le_mul_of_nonneg_left hXS; positivity
    have h2 : 36 * c ^ 2 * p ^ 4 * (S * ‖a‖ ^ 2) =
        36 * c * ‖a‖ ^ 2 * (p ^ 4 * (1 - (1 - c * S))) := by ring
    have h3 : 36 * c * ‖a‖ ^ 2 * (p ^ 4 * (1 - (1 - c * S))) ≤ 36 * c * ‖a‖ ^ 2 * 0.08192 := by
      apply mul_le_mul_of_nonneg_left p4; positivity
    have h4 : 36 * c * ‖a‖ ^ 2 * 0.08192 ≤ 1.72 ^ 2 * c * ‖a‖ ^ 2 := by
      have : 0 ≤ c * ‖a‖ ^ 2 := by positivity
      nlinarith
    linarith
  have := mvt_abs hg hb 0 1
  simp only [zero_smul, add_zero, one_smul, sub_zero, abs_one, mul_one] at this
  simpa [a] using this

lemma psi_nonneg (r : ℝ) (x : ℂ) : 0 ≤ psi r x := by
  unfold psi; positivity

lemma psi_le_one (r : ℝ) (x : ℂ) : psi r x ≤ 1 := by
  unfold psi
  have h1 : max 0 (1 - ‖x‖ ^ 2 / r ^ 2) ≤ 1 := by
    apply max_le zero_le_one
    have : 0 ≤ ‖x‖ ^ 2 / r ^ 2 := by positivity
    linarith
  have h0 : 0 ≤ max 0 (1 - ‖x‖ ^ 2 / r ^ 2) := le_max_left _ _
  calc _ ≤ (1 : ℝ) ^ 3 := by gcongr
    _ = 1 := one_pow _

/-- `ψ_r = 0` outside the open disk of radius `r`. -/
lemma psi_eq_zero {r : ℝ} (hr : 0 < r) {x : ℂ} (hx : r ≤ ‖x‖) : psi r x = 0 := by
  unfold psi
  have : 1 ≤ ‖x‖ ^ 2 / r ^ 2 := by
    rw [le_div_iff₀ (by positivity)]; nlinarith
  rw [max_eq_left (by linarith)]; norm_num


/-! ## Counting lattice points by area -/

section Area

open MeasureTheory

/-- The open parallelogram cell `{c + s + tω : |s|, |t| < ρ/2}` (area `(√3/2)ρ²`, radius `(√3/2)ρ`). -/
def cell (ρ : ℝ) (c : ℂ) : Set ℂ :=
  {w | |(w.im - c.im) * (2 / √3)| < ρ / 2 ∧ |(w.re - c.re) - (w.im - c.im) / √3| < ρ / 2}

lemma sqrt3_pos : (0 : ℝ) < √3 := by positivity

lemma sqrt3_sq : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)

lemma sqrt3_bounds : (1.732 : ℝ) < √3 ∧ √3 < 1.7321 := by
  constructor
  · rw [show (1.732 : ℝ) = √(1.732 ^ 2) by rw [Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  · rw [show (1.7321 : ℝ) = √(1.7321 ^ 2) by rw [Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

lemma isOpen_cell (ρ : ℝ) (c : ℂ) : IsOpen (cell ρ c) := by
  have h1 : Continuous fun w : ℂ => |(w.im - c.im) * (2 / √3)| := by fun_prop
  have h2 : Continuous fun w : ℂ => |(w.re - c.re) - (w.im - c.im) / √3| := by fun_prop
  exact (isOpen_lt h1 continuous_const).inter (isOpen_lt h2 continuous_const)

lemma norm_sub_lt_of_mem_cell {ρ : ℝ} {c w : ℂ} (hw : w ∈ cell ρ c) :
    ‖w - c‖ < √3 / 2 * ρ := by
  obtain ⟨h1, h2⟩ := hw
  have hs := sqrt3_pos
  have h3 := sqrt3_sq
  set t := (w.im - c.im) * (2 / √3) with ht
  set u := (w.re - c.re) - (w.im - c.im) / √3 with hu
  have him : w.im - c.im = t * (√3 / 2) := by rw [ht]; field_simp
  have hre : w.re - c.re = u + t / 2 := by
    rw [hu, him]; field_simp; ring
  have hρ : 0 < ρ := by linarith [abs_nonneg t]
  have hsq : ‖w - c‖ ^ 2 = u ^ 2 + u * t + t ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im, hre, him]
    nlinarith [h3]
  have hb : u ^ 2 + u * t + t ^ 2 < (√3 / 2 * ρ) ^ 2 := by
    rw [abs_lt] at h1 h2
    have : (√3 / 2 * ρ) ^ 2 = 3 / 4 * ρ ^ 2 := by rw [mul_pow, div_pow, h3]; ring
    rw [this]
    nlinarith [mul_pos (by linarith : 0 < ρ / 2 - u) (by linarith : 0 < ρ / 2 - t),
      mul_pos (by linarith : 0 < ρ / 2 + u) (by linarith : 0 < ρ / 2 + t),
      mul_pos (by linarith : 0 < ρ / 2 - u) (by linarith : 0 < ρ / 2 + u),
      mul_pos (by linarith : 0 < ρ / 2 - t) (by linarith : 0 < ρ / 2 + t)]
  rw [← hsq] at hb
  exact lt_of_pow_lt_pow_left₀ 2 (by positivity) hb

lemma cell_disjoint {ρ : ℝ} (hρ : 0 < ρ) (w₀ : ℂ) {ξ η : Pt} (hne : ξ ≠ η) :
    Disjoint (cell ρ (w₀ + lpos ρ ξ)) (cell ρ (w₀ + lpos ρ η)) := by
  rw [Set.disjoint_left]
  rintro w ⟨h1, h2⟩ ⟨h3, h4⟩
  have hs := sqrt3_pos
  simp only [Complex.add_re, Complex.add_im, lpos_re, lpos_im] at h1 h2 h3 h4
  -- second coordinate
  have hb : |((ξ.2 - η.2 : ℤ) : ℝ)| < 1 := by
    have : ((ξ.2 - η.2 : ℤ) : ℝ) * ρ =
        (w.im - (w₀.im + ρ * (η.2 * (√3 / 2)))) * (2 / √3) -
          (w.im - (w₀.im + ρ * (ξ.2 * (√3 / 2)))) * (2 / √3) := by
      push_cast; field_simp; ring
    have h := abs_sub (( w.im - (w₀.im + ρ * (η.2 * (√3 / 2)))) * (2 / √3))
      ((w.im - (w₀.im + ρ * (ξ.2 * (√3 / 2)))) * (2 / √3))
    rw [← this, abs_mul, abs_of_pos hρ] at h
    nlinarith
  have hb' : ξ.2 = η.2 := by
    rw [← Int.cast_abs, show (1 : ℝ) = ((1 : ℤ) : ℝ) by simp, Int.cast_lt,
      Int.abs_lt_one_iff, sub_eq_zero] at hb
    exact hb
  have ha : |((ξ.1 - η.1 : ℤ) : ℝ)| < 1 := by
    have : ((ξ.1 - η.1 : ℤ) : ℝ) * ρ =
        ((w.re - (w₀.re + ρ * (η.1 + η.2 / 2))) - (w.im - (w₀.im + ρ * (η.2 * (√3 / 2)))) / √3) -
        ((w.re - (w₀.re + ρ * (ξ.1 + ξ.2 / 2))) - (w.im - (w₀.im + ρ * (ξ.2 * (√3 / 2)))) / √3) := by
      rw [hb']; push_cast; field_simp; ring
    have h := abs_sub
      ((w.re - (w₀.re + ρ * (η.1 + η.2 / 2))) - (w.im - (w₀.im + ρ * (η.2 * (√3 / 2)))) / √3)
      ((w.re - (w₀.re + ρ * (ξ.1 + ξ.2 / 2))) - (w.im - (w₀.im + ρ * (ξ.2 * (√3 / 2)))) / √3)
    rw [← this, abs_mul, abs_of_pos hρ] at h
    nlinarith
  have ha' : ξ.1 = η.1 := by
    rw [← Int.cast_abs, show (1 : ℝ) = ((1 : ℤ) : ℝ) by simp, Int.cast_lt,
      Int.abs_lt_one_iff, sub_eq_zero] at ha
    exact ha
  exact hne (Prod.ext ha' hb')

lemma volume_cell {ρ : ℝ} (hρ : 0 < ρ) (c : ℂ) :
    volume (cell ρ c) = ENNReal.ofReal (√3 / 2 * ρ ^ 2) := by
  have hs := sqrt3_pos
  set f : ℝ → ℝ := fun y => c.re + (y - c.im) / √3 - ρ / 2 with hf
  set g : ℝ → ℝ := fun y => c.re + (y - c.im) / √3 + ρ / 2 with hg
  set I : Set ℝ := Set.Ioo (c.im - √3 / 4 * ρ) (c.im + √3 / 4 * ρ) with hI
  have hφ : MeasurePreserving (fun z : ℂ => (z.im, z.re)) volume volume :=
    (Measure.measurePreserving_swap (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))).comp
      Complex.volume_preserving_equiv_real_prod
  have hpre : cell ρ c = (fun z : ℂ => (z.im, z.re)) ⁻¹' regionBetween f g I := by
    ext w
    simp only [cell, Set.mem_setOf_eq, Set.mem_preimage, regionBetween, Set.mem_Ioo, hI, hf, hg]
    rw [abs_lt, abs_lt]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3, h4⟩
      refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
      · have : -(ρ / 2) * (√3 / 2) < (w.im - c.im) * (2 / √3) * (√3 / 2) :=
          mul_lt_mul_of_pos_right h1 (by positivity)
        have e : (w.im - c.im) * (2 / √3) * (√3 / 2) = w.im - c.im := by field_simp
        rw [e] at this; linarith
      · have : (w.im - c.im) * (2 / √3) * (√3 / 2) < ρ / 2 * (√3 / 2) :=
          mul_lt_mul_of_pos_right h2 (by positivity)
        have e : (w.im - c.im) * (2 / √3) * (√3 / 2) = w.im - c.im := by field_simp
        rw [e] at this; linarith
      · linarith
      · linarith
    · rintro ⟨⟨h1, h2⟩, h3, h4⟩
      refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
      · have : (-(√3 / 4 * ρ)) * (2 / √3) < (w.im - c.im) * (2 / √3) :=
          mul_lt_mul_of_pos_right (by linarith) (by positivity)
        have e : (-(√3 / 4 * ρ)) * (2 / √3) = -(ρ / 2) := by field_simp; ring
        rw [e] at this; exact this
      · have : (w.im - c.im) * (2 / √3) < (√3 / 4 * ρ) * (2 / √3) :=
          mul_lt_mul_of_pos_right (by linarith) (by positivity)
        have e : (√3 / 4 * ρ) * (2 / √3) = ρ / 2 := by field_simp; ring
        rw [e] at this; exact this
      · linarith
      · linarith
  have hfm : Measurable f := by fun_prop
  have hgm : Measurable g := by fun_prop
  have hmeas : MeasurableSet (regionBetween f g I) :=
    measurableSet_regionBetween hfm hgm measurableSet_Ioo
  rw [hpre, hφ.measure_preimage hmeas.nullMeasurableSet]
  have hfi : IntegrableOn f I volume :=
    (Continuous.integrableOn_Icc (by fun_prop)).mono_set Set.Ioo_subset_Icc_self
  have hgi : IntegrableOn g I volume :=
    (Continuous.integrableOn_Icc (by fun_prop)).mono_set Set.Ioo_subset_Icc_self
  have := volume_regionBetween_eq_integral hfi hgi measurableSet_Ioo
    (fun y _ => by simp only [hf, hg]; linarith)
  rw [show (volume : Measure (ℝ × ℝ)) = (volume : Measure ℝ).prod volume from rfl, this]
  congr 1
  have hgf : (g - f) = fun _ => ρ := by
    funext y; simp only [Pi.sub_apply, hf, hg]; ring
  rw [hgf, setIntegral_const, hI, Real.volume_real_Ioo_of_le (by nlinarith), smul_eq_mul]
  ring

/-- **Area count.** Points `w₀ + ρ(a + bω)` (distinct lattice indices) in the closed disk of radius `R`:
`#F · (√3/2)ρ² ≤ π(R + (√3/2)ρ)²`. -/
theorem card_mul_le_area {ρ R : ℝ} (hρ : 0 < ρ) (w₀ : ℂ) (F : Finset Pt)
    (hF : ∀ ξ ∈ F, ‖w₀ + lpos ρ ξ‖ ≤ R) :
    (F.card : ℝ) * (√3 / 2 * ρ ^ 2) ≤ π * (R + √3 / 2 * ρ) ^ 2 := by
  rcases F.eq_empty_or_nonempty with hFe | ⟨ξ₀, hξ₀⟩
  · subst hFe; simp; positivity
  have hs := sqrt3_pos
  have hsub : (⋃ ξ ∈ F, cell ρ (w₀ + lpos ρ ξ)) ⊆ Metric.ball 0 (R + √3 / 2 * ρ) := by
    intro w hw
    simp only [Set.mem_iUnion] at hw
    obtain ⟨ξ, hξ, hw⟩ := hw
    have h1 := norm_sub_lt_of_mem_cell hw
    have h2 := hF ξ hξ
    rw [Metric.mem_ball, dist_zero_right]
    calc ‖w‖ ≤ ‖w - (w₀ + lpos ρ ξ)‖ + ‖w₀ + lpos ρ ξ‖ := norm_le_norm_sub_add _ _
      _ < _ := by linarith
  have hdisj : (F : Set Pt).PairwiseDisjoint fun ξ => cell ρ (w₀ + lpos ρ ξ) :=
    fun ξ _ η _ hne => cell_disjoint hρ w₀ hne
  have hm := measure_biUnion_finset (μ := (volume : Measure ℂ)) hdisj
    (fun ξ _ => (isOpen_cell ρ _).measurableSet)
  have hle := measure_mono (μ := (volume : Measure ℂ)) hsub
  rw [hm, Complex.volume_ball] at hle
  simp only [volume_cell hρ, Finset.sum_const, nsmul_eq_mul] at hle
  have hR : 0 ≤ R + √3 / 2 * ρ := by
    have := hF ξ₀ hξ₀
    have : (0 : ℝ) ≤ √3 / 2 * ρ := by positivity
    linarith [norm_nonneg (w₀ + lpos ρ ξ₀)]
  rw [← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_pow hR,
    ← ENNReal.ofReal_coe_nnreal, NNReal.coe_real_pi, ← ENNReal.ofReal_mul (by positivity),
    ENNReal.ofReal_le_ofReal_iff (by positivity)] at hle
  linarith

end Area

/-! ## Edge counts (Theorem 4.4: `#E* ≤ 11.7 r²/ρ²`) -/

/-- Offset of the midpoint of an edge of type `k` (unit lattice): `(u + w)/2 − ξ`. -/
def midOff (k : Fin 3) : ℂ := (latC (eu k) + latC (ew k)) / 2

/-- Midpoint of the edge `e` at lattice side `ρ`. -/
def mid (ρ : ℝ) (e : LEdge) : ℂ := (ρ : ℂ) * midOff e.2 + lpos ρ e.1

lemma mid_eq (ρ : ℝ) (e : LEdge) : mid ρ e = (lpos ρ (edgeU e) + lpos ρ (edgeW e)) / 2 := by
  simp only [mid, midOff, edgeU, edgeW, lpos_add]
  simp only [lpos]; ring

lemma norm_latC_PP' (e : LEdge) : ‖latC (edgeP e - edgeP' e)‖ = √3 := by
  rw [← Real.sqrt_sq (norm_nonneg _), (rhombus_shape e).2.1]

lemma norm_latC_UW (e : LEdge) : ‖latC (edgeU e - edgeW e)‖ = 1 := by
  rw [← Real.sqrt_sq (norm_nonneg _), (rhombus_shape e).2.2, Real.sqrt_one]

/-- Every rhombus vertex of `e` is within `(√3/2)ρ` of the midpoint of `e`. -/
lemma norm_mid_sub_le {ρ : ℝ} (hρ : 0 ≤ ρ) (e : LEdge) (i : Fin 4) :
    ‖lpos ρ (rhV e i) - mid ρ e‖ ≤ √3 / 2 * ρ := by
  have hsum : lpos ρ (edgeP e) + lpos ρ (edgeP' e) = lpos ρ (edgeU e) + lpos ρ (edgeW e) := by
    rw [← lpos_add, ← lpos_add, (rhombus_shape e).1]
  have hUW : ‖lpos ρ (edgeU e) - lpos ρ (edgeW e)‖ = ρ := by
    rw [← lpos_sub, norm_lpos ρ hρ, norm_latC_UW, mul_one]
  have hPP : ‖lpos ρ (edgeP e) - lpos ρ (edgeP' e)‖ = √3 * ρ := by
    rw [← lpos_sub, norm_lpos ρ hρ, norm_latC_PP', mul_comm]
  have h1 : (1 : ℝ) ≤ √3 := by
    rw [show (1 : ℝ) = √1 by simp]; exact Real.sqrt_le_sqrt (by norm_num)
  have two : ‖(2 : ℂ)‖ = 2 := by simp
  rw [mid_eq]
  fin_cases i <;> simp only [rhV, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Fin.zero_eta, Fin.mk_one,
    Fin.reduceFinMk]
  · rw [show lpos ρ (edgeU e) - (lpos ρ (edgeU e) + lpos ρ (edgeW e)) / 2 =
        (lpos ρ (edgeU e) - lpos ρ (edgeW e)) / 2 by ring, norm_div, hUW, two]
    nlinarith
  · rw [show lpos ρ (edgeW e) - (lpos ρ (edgeU e) + lpos ρ (edgeW e)) / 2 =
        -((lpos ρ (edgeU e) - lpos ρ (edgeW e)) / 2) by ring, norm_neg, norm_div, hUW, two]
    nlinarith
  · rw [← hsum, show lpos ρ (edgeP e) - (lpos ρ (edgeP e) + lpos ρ (edgeP' e)) / 2 =
        (lpos ρ (edgeP e) - lpos ρ (edgeP' e)) / 2 by ring, norm_div, hPP, two]
    linarith
  · rw [← hsum, show lpos ρ (edgeP' e) - (lpos ρ (edgeP e) + lpos ρ (edgeP' e)) / 2 =
        -((lpos ρ (edgeP e) - lpos ρ (edgeP' e)) / 2) by ring, norm_neg, norm_div, hPP, two]
    linarith

/-- **Edge count, explicit form.** Edges with a rhombus vertex in the closed disk of radius `r`:
`#S · (√3/2)ρ² ≤ 3π(r + √3ρ)²` (three cosets of midpoints, area count). -/
theorem card_edges_mul_le {ρ r : ℝ} (hρ : 0 < ρ) (S : Finset LEdge)
    (hS : ∀ e ∈ S, ∃ i, ‖lpos ρ (rhV e i)‖ ≤ r) :
    (S.card : ℝ) * (√3 / 2 * ρ ^ 2) ≤ 3 * (π * (r + √3 * ρ) ^ 2) := by
  classical
  have hcard : S.card = ∑ k : Fin 3, (S.filter fun e => e.2 = k).card :=
    Finset.card_eq_sum_card_fiberwise (fun e _ => Finset.mem_univ e.2)
  have hk : ∀ k : Fin 3, ((S.filter fun e => e.2 = k).card : ℝ) * (√3 / 2 * ρ ^ 2) ≤
      π * (r + √3 * ρ) ^ 2 := by
    intro k
    have hinj : Set.InjOn Prod.fst (S.filter fun e => e.2 = k : Set LEdge) := by
      intro e he f hf hef
      simp only [Finset.coe_filter, Set.mem_setOf_eq] at he hf
      exact Prod.ext hef (he.2.trans hf.2.symm)
    rw [← Finset.card_image_of_injOn hinj]
    have := card_mul_le_area (R := r + √3 / 2 * ρ) hρ ((ρ : ℂ) * midOff k)
      ((S.filter fun e => e.2 = k).image Prod.fst) (by
        intro ξ hξ
        simp only [Finset.mem_image, Finset.mem_filter] at hξ
        obtain ⟨e, ⟨heS, hek⟩, rfl⟩ := hξ
        obtain ⟨i, hi⟩ := hS e heS
        have h1 := norm_mid_sub_le hρ.le e i
        have hm : (ρ : ℂ) * midOff k + lpos ρ e.1 = mid ρ e := by rw [mid, hek]
        rw [hm]
        calc ‖mid ρ e‖ ≤ ‖lpos ρ (rhV e i)‖ + ‖lpos ρ (rhV e i) - mid ρ e‖ := by
              have := norm_sub_le (lpos ρ (rhV e i)) (lpos ρ (rhV e i) - mid ρ e)
              simpa using this
          _ ≤ _ := by linarith)
    have e2 : r + √3 / 2 * ρ + √3 / 2 * ρ = r + √3 * ρ := by ring
    rwa [e2] at this
  rw [hcard]
  push_cast
  rw [Finset.sum_mul]
  calc ∑ k : Fin 3, ((S.filter fun e => e.2 = k).card : ℝ) * (√3 / 2 * ρ ^ 2)
      ≤ ∑ _k : Fin 3, π * (r + √3 * ρ) ^ 2 := Finset.sum_le_sum fun k _ => hk k
    _ = 3 * (π * (r + √3 * ρ) ^ 2) := by simp

/-- **Edge count of Theorem 4.4**: for `r ≥ 50ρ`, at most `11.7 r²/ρ²` lattice edges have a rhombus
vertex in the closed disk of radius `r` (asymptotic constant `2√3π = 10.88`; the paper's `r ≥ 47ρ`
is too tight for the crude `π < 3.1416`, `√3 < 1.7321`). -/
theorem card_edges_le {ρ r : ℝ} (hρ : 0 < ρ) (hr : 50 * ρ ≤ r) (S : Finset LEdge)
    (hS : ∀ e ∈ S, ∃ i, ‖lpos ρ (rhV e i)‖ ≤ r) :
    (S.card : ℝ) ≤ 11.7 * r ^ 2 / ρ ^ 2 := by
  have h := card_edges_mul_le hρ S hS
  obtain ⟨s1, s2⟩ := sqrt3_bounds
  have hpi := Real.pi_lt_d4
  have hc : (0 : ℝ) < √3 / 2 * ρ ^ 2 := by positivity
  rw [le_div_iff₀ (by positivity)]
  have hr0 : 0 ≤ r := by linarith
  have hx : r + √3 * ρ ≤ 1.034642 * r := by nlinarith
  have hx2 : (r + √3 * ρ) ^ 2 ≤ (1.034642 * r) ^ 2 := by
    have : 0 ≤ r + √3 * ρ := by positivity
    gcongr
  have key : 3 * (π * (r + √3 * ρ) ^ 2) ≤ 11.7 * r ^ 2 * (√3 / 2) := by
    have h1 : 3 * (π * (r + √3 * ρ) ^ 2) ≤ 3 * (3.1416 * (1.034642 * r) ^ 2) := by
      have : 0 ≤ (r + √3 * ρ) ^ 2 := sq_nonneg _
      nlinarith
    have h2 : 3 * (3.1416 * (1.034642 * r) ^ 2) ≤ 11.7 * r ^ 2 * (√3 / 2) := by
      have : 0 ≤ r ^ 2 := sq_nonneg _
      nlinarith
    linarith
  have : (S.card : ℝ) * (√3 / 2 * ρ ^ 2) ≤ 11.7 * r ^ 2 * (√3 / 2) := h.trans key
  nlinarith


/-! ## Triangles: side lengths, first differences -/

lemma triV_sub (τ : LTri) (i j : Fin 3) : triV τ i - triV τ j = off τ.2 i - off τ.2 j := by
  simp [triV]

/-- Two vertices of a lattice triangle are at unit-lattice distance `≤ 1` (`= 1` if distinct). -/
lemma norm_latC_triV_sub_le (τ : LTri) (i j : Fin 3) : ‖latC (triV τ i - triV τ j)‖ ≤ 1 := by
  have h : ‖latC (triV τ i - triV τ j)‖ ^ 2 ≤ 1 := by
    rw [normSq_latC, triV_sub]
    obtain ⟨ξ, c⟩ := τ
    fin_cases c <;> fin_cases i <;> fin_cases j <;> norm_num [off]
  nlinarith [norm_nonneg (latC (triV τ i - triV τ j))]

lemma norm_lpos_triV_sub_le {ρ : ℝ} (hρ : 0 ≤ ρ) (τ : LTri) (i j : Fin 3) :
    ‖lpos ρ (triV τ i) - lpos ρ (triV τ j)‖ ≤ ρ := by
  rw [← lpos_sub, norm_lpos ρ hρ]
  have := norm_latC_triV_sub_le τ i j
  nlinarith

/-- Oscillation of an `L`-Lipschitz `Ψ` on a lattice triangle: `≤ Lρ`. -/
lemma osc_tri_le {Ψ : ℂ → ℝ} {L ρ : ℝ} (hρ : 0 ≤ ρ) (hL0 : 0 ≤ L)
    (hL : ∀ x y, |Ψ x - Ψ y| ≤ L * ‖x - y‖) (τ : LTri) (i j : Fin 3) :
    |Ψ (lpos ρ (triV τ i)) - Ψ (lpos ρ (triV τ j))| ≤ L * ρ :=
  (hL _ _).trans (mul_le_mul_of_nonneg_left (norm_lpos_triV_sub_le hρ τ i j) hL0)


/-! ## The star of a lattice point (for `S3Lift`) -/

/-- Offsets of the six triangles at a point: `starTri ξ k` has vertices `ξ, ξ + dir k, ξ + dir (k+1)`. -/
def sOff : Fin 6 → Pt := ![(0, 0), (-1, 0), (-1, 0), (-1, -1), (0, -1), (0, -1)]
def sCol : Fin 6 → Fin 2 := ![0, 1, 0, 1, 0, 1]

/-- The `k`-th triangle of the star of `ξ` (between the steps `dir k` and `dir (k+1)`). -/
def starTri (ξ : Pt) (k : Fin 6) : LTri := (ξ + sOff k, sCol k)


lemma triV_starTri (ξ : Pt) (k : Fin 6) (j : Fin 3) :
    triV (starTri ξ k) j = ξ + (sOff k + off (sCol k) j) := by
  simp [triV, starTri, add_assoc]


/-- Which star triangle of `ξ` is the triangle `(ξ − off c j, c)`. -/
def kOf : Fin 2 → Fin 3 → Fin 6 := ![![4, 2, 0], ![1, 5, 3]]
/-- Which vertex of `starTri ξ k` is `ξ`. -/
def jOf : Fin 6 → Fin 3 := ![2, 0, 1, 2, 0, 1]

lemma kOf_spec (c : Fin 2) (j : Fin 3) : sOff (kOf c j) = -off c j ∧ sCol (kOf c j) = c := by
  fin_cases c <;> fin_cases j <;> decide

lemma jOf_spec (k : Fin 6) : sOff k + off (sCol k) (jOf k) = 0 := by
  fin_cases k <;> decide


/-! ## Lattice hexagons (Theorem 4.4: `3j² + 3j + 1` points) -/

/-- The lattice hexagon of graph radius `j`: `|a|, |b|, |a + b| ≤ j`. -/
def hex (j : ℕ) : Finset Pt :=
  ((Finset.Icc (-(j : ℤ)) j) ×ˢ (Finset.Icc (-(j : ℤ)) j)).filter fun ξ => |ξ.1 + ξ.2| ≤ j

lemma mem_hex {j : ℕ} {ξ : Pt} : ξ ∈ hex j ↔ |ξ.1| ≤ j ∧ |ξ.2| ≤ j ∧ |ξ.1 + ξ.2| ≤ j := by
  simp only [hex, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc, abs_le]
  tauto

/-- The shell `{(x,y,z) ∈ [0,j]³ : min = 0}` of the cube, of size `(j+1)³ − j³`. -/
def cubeShell (j : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  ((Finset.Icc 0 (j : ℤ)) ×ˢ (Finset.Icc 0 (j : ℤ)) ×ˢ (Finset.Icc 0 (j : ℤ))).filter
    fun p => p.1 = 0 ∨ p.2.1 = 0 ∨ p.2.2 = 0

lemma card_cubeShell (j : ℕ) : (cubeShell j).card + j ^ 3 = (j + 1) ^ 3 := by
  have h := Finset.card_filter_add_card_filter_not
    (s := (Finset.Icc 0 (j : ℤ)) ×ˢ (Finset.Icc 0 (j : ℤ)) ×ˢ (Finset.Icc 0 (j : ℤ)))
    (fun p : ℤ × ℤ × ℤ => p.1 = 0 ∨ p.2.1 = 0 ∨ p.2.2 = 0)
  have hneg : ((Finset.Icc 0 (j : ℤ)) ×ˢ (Finset.Icc 0 (j : ℤ)) ×ˢ (Finset.Icc 0 (j : ℤ))).filter
      (fun p : ℤ × ℤ × ℤ => ¬(p.1 = 0 ∨ p.2.1 = 0 ∨ p.2.2 = 0)) =
      (Finset.Icc 1 (j : ℤ)) ×ˢ (Finset.Icc 1 (j : ℤ)) ×ˢ (Finset.Icc 1 (j : ℤ)) := by
    ext ⟨x, y, z⟩
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
    omega
  rw [hneg] at h
  simp only [Finset.card_product, Int.card_Icc] at h
  have e0 : ((j : ℤ) + 1 - 0).toNat = j + 1 := by omega
  have e1 : ((j : ℤ) + 1 - 1).toNat = j := by omega
  rw [e0, e1] at h
  rw [cubeShell, show j ^ 3 = j * (j * j) by ring, show (j + 1) ^ 3 = (j + 1) * ((j + 1) * (j + 1)) by ring]
  exact h

/-- **Hexagon count**: the lattice hexagon of graph radius `j` has `3j² + 3j + 1` points
(bijection with the cube shell, `(a, b) ↦ (t + a + b, t + b, t)`, `t = max(−a−b, −b, 0)`). -/
theorem card_hex (j : ℕ) : (hex j).card = 3 * j ^ 2 + 3 * j + 1 := by
  have hc : (hex j).card = (cubeShell j).card := by
    apply Finset.card_nbij'
      (fun ξ : Pt => (max (max (-ξ.1 - ξ.2) (-ξ.2)) 0 + ξ.2 + ξ.1,
        max (max (-ξ.1 - ξ.2) (-ξ.2)) 0 + ξ.2, max (max (-ξ.1 - ξ.2) (-ξ.2)) 0))
      (fun p : ℤ × ℤ × ℤ => (p.1 - p.2.1, p.2.1 - p.2.2))
    · rintro ⟨a, b⟩ h
      simp only [Finset.mem_coe, mem_hex, abs_le] at h
      simp only [Finset.mem_coe, cubeShell, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
      omega
    · rintro ⟨x, y, z⟩ h
      simp only [Finset.mem_coe, cubeShell, Finset.mem_filter, Finset.mem_product,
        Finset.mem_Icc] at h
      simp only [Finset.mem_coe, mem_hex, abs_le]
      omega
    · rintro ⟨a, b⟩ _
      simp only [Prod.mk.injEq]
      omega
    · rintro ⟨x, y, z⟩ h
      simp only [Finset.mem_coe, cubeShell, Finset.mem_filter, Finset.mem_product,
        Finset.mem_Icc] at h
      simp only [Prod.mk.injEq]
      omega
  have := card_cubeShell j
  rw [hc]
  have h3 : (j + 1) ^ 3 = j ^ 3 + (3 * j ^ 2 + 3 * j + 1) := by ring
  omega

/-- The hexagon of graph radius `j` lies in the closed disk of radius `j` (unit lattice). -/
lemma norm_latC_le_of_mem_hex {j : ℕ} {ξ : Pt} (h : ξ ∈ hex j) : ‖latC ξ‖ ≤ j := by
  rw [mem_hex, abs_le, abs_le, abs_le] at h
  obtain ⟨⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩⟩ := h
  have key : ξ.1 ^ 2 + ξ.1 * ξ.2 + ξ.2 ^ 2 ≤ (j : ℤ) ^ 2 := by
    rcases le_total 0 ξ.1 with h1 | h1 <;> rcases le_total 0 ξ.2 with h2 | h2 <;>
      rcases le_total 0 (ξ.1 + ξ.2) with h3 | h3 <;> nlinarith
  have hsq : ‖latC ξ‖ ^ 2 ≤ (j : ℝ) ^ 2 := by
    rw [normSq_latC]; exact_mod_cast key
  exact abs_le_of_sq_le_sq' hsq (Nat.cast_nonneg j) |>.2


/-! ## Discharging the wave-0 interfaces `RhombusIdentityStatement`, `CutoffStatement` -/

section Bridge

open SphericalLogEnergy.Strain (latDir latPt latNorm linA)


lemma lpos_one (ξ : Pt) : lpos 1 ξ = latC ξ := by simp [lpos]


/-- Offsets of the rhombus vertices: `rhV (η, k) i = η + rOff k i`. -/
def rOff (k : Fin 3) : Fin 4 → Pt := ![eu k, ew k, ep k, ep' k]

lemma rhV_eq (e : LEdge) (i : Fin 4) : rhV e i = e.1 + rOff e.2 i := by
  fin_cases i <;> rfl


end Bridge

end SphericalLogEnergy.Strain.Lattice
