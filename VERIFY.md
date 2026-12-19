# Build record

This is the record of our full build of the Lean proof from source. Times are UTC+8.

## What was built

- Commit `efe0a34aae5ad899df7564a76cfbb67b58c3e031`. The commit that adds this file changes no
  file under `lean/`.
- Tree hash of `lean/` (`git rev-parse HEAD:lean`): `06e0525f252d664f2ff29bc1c1a276b64bc60a9a`.
- SHA-256 of `lean/problem.lean`, the statement:
  `7a1ee748dbc00ed063d9dcd570c0dd4cf50fea690b3d8349e8bda1f358e68b92`.

## Environment

- Lean `v4.32.0` (`lean/lean-toolchain`), Mathlib at commit
  `81a5d257c8e410db227a6665ed08f64fea08e997` (`lean/lake-manifest.json`). The compiled Mathlib
  came from `lake exe cache get`; everything else was compiled from source.
- Intel Core i7-14700 (28 threads), 64 GB of memory, Ubuntu 24.04.4 LTS.

## Build

- `lake build` ran from 2026-12-14 21:35 to 2026-12-18 12:29 with `LEAN_NUM_THREADS` between 8
  and 16. It ended with `Build completed successfully (26612 jobs)`; the 26,612 jobs include the
  Mathlib modules, which were replayed from the cache.
- All 17,957 modules of the project were compiled. 3,836 of them, mostly from
  `ChandlerLibrary/`, had been compiled in the same directory by earlier builds of identical
  sources, and Lake reused them because their traces matched. The build was therefore not started
  from an empty `.lake/`; the check below shows that every compiled module matches its source.
- The build was interrupted three times when the machine ran out of memory, and was stopped and
  restarted twice more to change the number of threads. Each time `lake build` resumed where it
  stopped. No module failed.
- The per-module times that Lake reports add up to about 980 hours.
- The log has no error and no `sorry`. Its warnings are linter messages (unused variables, unused
  `simp` arguments, style). Of the 517 distinct warnings, 507 come from the verbatim copy of
  Chandler's library in `lean/ChandlerLibrary/`, which we do not modify. The other ten are unused
  variables (`HullGeometry/`, `LowerBound/`, `PerBoxGainProof/Enclosures/Library/Assemble.lean`).
- SHA-256 of the build log: `36707394777779dbb0354167da3db536040ee5338a7e8a2d8e6f515ba7b6d757`.
  The log (1.8 MB) is not in this repository; we can provide it on request.

## Check after the build

On 2026-12-19, `lake build` was run again in the same directory. It compiled no module and
ended with `Build completed successfully (26612 jobs)`. `git status` showed no change to any
tracked file.

## Axioms

`lake env lean Proof/Axioms.lean`, run on 2026-12-18 12:30, printed

```
'Paper2.theorem_1_1' depends on axioms: [propext, Classical.choice, Quot.sound]
'SphericalLogEnergy.Strain.dN_lower_K6_K40' depends on axioms: [propext, Classical.choice, Quot.sound]
'SphericalLogEnergy.QuadGain.perBoxGain_40' depends on axioms: [propext, Classical.choice, Quot.sound]
'Paper2.upper_all_70' depends on axioms: [propext, Classical.choice, Quot.sound]
```
