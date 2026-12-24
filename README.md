# Power-law bounds for the next-order term of the logarithmic energy on the sphere

## Result

Let `V*_N` be the minimal logarithmic energy of `N` points on the unit sphere `S² ⊂ ℝ³`, the
quantity in Smale's seventh problem [4], and let `A_N = (κ/2) N² − ¼ N log N + (C_BHS/2) N` be
the three-term Brauchart–Hardin–Saff expression [3]. We prove that `D_N = V*_N − A_N` satisfies

```
5.21·10⁻⁹ · N^{1/3} − 124 ≤ D_N   for every N ≥ 3.1·10¹⁵,
D_N ≤ 70 · N^{2/3}                for every N ≥ 2.
```

In particular `D_N` grows at least like `N^{1/3}` and at most like `N^{2/3}`. This sharpens the
disproof of the Rakhmanov–Saff–Zhou conjecture [2], which showed `D_N / log N → ∞` [5].

The upper bound is an explicit construction of rings of points in terraces. For the lower bound,
the curvature of the sphere forces the Delaunay triangulation of every minimiser to carry strain
of order at least `N^{1/3}`, and Chandler's decomposition of the energy into Voronoi sector
contributions [1] turns strain into energy. The only numerical input is a per-box gain inequality
for Chandler's sector margin on each of the 6,886 numerical boxes of his archive. The proof is
formalised in Lean 4 and has no hypothesis; the per-box inequality is proved box by box in Lean,
from generated source, with no precomputed certificate.

## Building

`VERIFY.md` records our build from source: the environment, a summary of the build log, and the
output of `Proof/Axioms.lean`.

Requirements: Lean `v4.32.0` (pinned in `lean/lean-toolchain`, installed by `elan`) and Mathlib
at commit `81a5d257c8e410db227a6665ed08f64fea08e997` (pinned in `lean/lake-manifest.json`).
There are no other dependencies.

```sh
cd lean
lake exe cache get              # download the compiled Mathlib
lake build                      # compile the project
lake env lean Proof/Axioms.lean # print the axioms of the main theorem
```

`lake build` compiles everything except Mathlib from source: 17,957 modules, namely 14,131
modules of the per-box proof (most of them generated), 3,751 modules of Chandler's development,
and 75 modules of the rest of the proof. The per-box modules are checked by the Lean kernel
(`decide`), so the build is long, on the order of several hundred CPU-hours, and a single
per-box module needs up to about 10 GB of memory. Lake compiles independent modules in
parallel; `LEAN_NUM_THREADS=k lake build` keeps at most about `k` of them running at once. Choose
`k` so that `10 GB · k` fits in memory. Interrupting the build is safe: `lake build` resumes
where it stopped.

Each module is compiled on one core. Typical costs of the per-box proofs, measured during the
production run: a box by the value route takes 48–73 CPU-seconds; a box by the Taylor route takes
about 1,250 CPU-seconds, mostly for its two packets (the centre of the box and the whole box);
and each interval-table cell finer than `den = 16` takes about 50–80 CPU-seconds.

The main theorem is

```lean
theorem Paper2.theorem_1_1 : Theorem_1_1
```

in `lean/Proof/Main.lean`. It combines the lower bound
`SphericalLogEnergy.Strain.dN_lower_K6_K40`, applied to the per-box gain inequality
`SphericalLogEnergy.QuadGain.perBoxGain_40`, with the upper bound `Paper2.upper_all_70`.
`lake env lean Proof/Axioms.lean` prints the axioms of these four theorems. Each of them depends only on
the three standard axioms `propext`, `Classical.choice` and `Quot.sound`. No file uses `sorry`,
`native_decide` or a new `axiom`.

## Sources

- `lean/problem.lean`: the statement. It defines `V*_N` and `A_N` and states `Theorem_1_1`. It
  imports only Mathlib.
- `lean/Proof/`: the proof of `Theorem_1_1` (`Main.lean`) and the axiom check (`Axioms.lean`).
- `lean/LowerBound/`: the lower bound. The curvature of the sphere forces the Delaunay
  triangulation of every minimiser to carry strain of order at least `N^{1/3}` (`S3*.lean`). The
  per-box gain and the Dirichlet metric-transfer budget turn strain into energy,
  `D_N ≥ c·strain − 124` (`KeptMargin*.lean`, `MetricBudget*.lean`, `B3cEdge.lean`).
  `S3MainK40.lean` combines the two halves.
- `lean/UpperBound/`: the upper bound `D_N ≤ 70 N^{2/3}`, by an explicit construction
  (`Upper70*.lean`, `RB*.lean`), with the Chowla–Selberg value of the hexagonal constant
  (`ChowlaSelberg.lean`).
- `lean/HullGeometry/`: the geometry of the convex hull and the Delaunay triangulation of a
  configuration (from the first paper [5]): covering radius, strict and weak exposure, degrees,
  and metric comparison on hull triangles.
- `lean/Foundations/`: the definitions of `V*_N` used inside the proof (an excerpt of the Smale7
  specification), verbatim copies of Chandler's definitions used by our statements
  (`ChandlerBridge.lean`), and basic facts about the sphere and minimisers.
- `lean/PerBoxGainProof/`: the per-box gain inequality with `K = 40`: on every numerical leaf of
  Chandler's archive, `min(4√3 (d − d_*)², 1/400) ≤ 40 · (finiteAction − 1.9·10⁻¹³)`.
  - `Statement/` states it (`PerBoxGainStatement`) and proves the quadratic bound near the
    hexagonal point from Chandler's own certificate.
  - `Enclosures/` proves lower bounds for the finite action on boxes, grouped by method.
    `ValueBoxes/` uses the interval value; the others use the second-order Taylor bound:
    `TaylorBoxes/` on whole boxes, `TBoxLeaves/` and `SplitBoxes/` on subdivided boxes, and
    `QMBoxes/` with the centre packet computed from finer cells. The interval tables are in
    `Cells/` and the general theorems in `Library/`.
  - `Floors/` turns these bounds into a floor for the margin on each box, and `Gains/` proves the
    gain inequality on each box, from a floor or from a quadratic lower bound around the
    hexagonal point (interval tables in `Cells/`, general theorems in `Library/`).
  - `Assembly/` joins the per-box statements over Chandler's tree by kernel computation
    (`FinalK6.lean`), and `Final.lean` gives `perBoxGain_40`.
- `lean/ChandlerLibrary/`: the files of Chandler's Lean development [1] that the proof imports,
  directly or indirectly, copied verbatim (Apache License 2.0; see `lean/ChandlerLibrary/LICENSE`
  and `lean/ChandlerLibrary/CITATION.cff`). They include part of his `sector-replay` library, with
  the LeanCert license in `lean/ChandlerLibrary/sector-replay/LEAN_CERT_LICENSE`.
- Our original work: everything outside `lean/ChandlerLibrary/`.

The per-box modules are generated by programs that are not part of this repository. They are
ordinary Lean files and are checked by Lean like any other source file. Nothing is trusted from
the programs that generated them.

## Notes and references

- In Lean, `V*_N` counts each unordered pair once; Chandler's energy counts ordered pairs and
  equals `2 V*_N`.
- Theorem 1.1 does not assume Chandler's numerical certificate, which his C++ interval checker
  verifies. Every numerical fact about his boxes that the proof uses is checked in Lean.
- The gain constant `K = 40` was chosen by cost. Before the production run, about 90, 187, 389
  and 842 leaves were estimated to need more than a floor of order `10⁻¹⁰` for `K = 1000`, 100,
  40 and 20, at a cost of about 27–36, 54–71, 119–158 and 324–430 CPU-hours.

1. J. Chandler, *Spherical logarithmic energy is at least the Brauchart–Hardin–Saff prediction
   minus a constant*, preprint with Lean formalisation, 2026.
   doi:[10.5281/zenodo.24700039](https://doi.org/10.5281/zenodo.24700039),
   <https://github.com/xttglobal/spherical-log-energy>.
2. E. A. Rakhmanov, E. B. Saff and Y. M. Zhou, Minimal discrete energy on the sphere,
   *Math. Res. Lett.* 1 (1994), 647–662.
3. J. S. Brauchart, D. P. Hardin and E. B. Saff, The next-order term for optimal Riesz and
   logarithmic energy asymptotics on the sphere, *Contemp. Math.* 578 (2012), 31–61.
4. S. Smale, Mathematical problems for the next century, *Math. Intelligencer* 20 (1998), 7–15.
5. C.-E. Lee, On the Rakhmanov–Saff–Zhou conjecture for the logarithmic energy on the sphere,
   preprint with Lean formalisation, 2026. <https://github.com/BennyNTHU/On-the-Rakhmanov-Saff-Zhou-conjecture-for-the-logarithmic-energy-on-the-sphere>.
