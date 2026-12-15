import problem
import LowerBound.S3MainK40
import UpperBound.Upper70
import PerBoxGainProof.Final

/-!
# Theorem 1.1: the proof

`Paper2.theorem_1_1` proves the statement `Theorem_1_1` of `problem.lean`, with no hypothesis.

* Lower bound: `SphericalLogEnergy.Strain.dN_lower_K6_K40` (`LowerBound/S3MainK40.lean`), from the
  per-box gain statement `PerBoxGainStatement 40` (`PerBoxGainProof/Statement/QuadGain.lean`), which is
  proved box by box in `PerBoxGainProof/` (`perBoxGain_40`, `PerBoxGainProof/Final.lean`).
* Upper bound: `Paper2.upper_all_70` (`UpperBound/Upper70.lean`).

The statement of `problem.lean` uses its own copies of `V*_N` and `A_N`; they are definitionally
equal to the definitions used in the proof (`vstar_eq`, `an_eq`).
-/

namespace Paper2

theorem vstar_eq (N : ℕ) : Vstar N = Smale7.Vstar N := rfl

theorem an_eq (N : ℕ) : AN N = Smale7.ErrorControl.RouteA.AN N := rfl

/-- **Theorem 1.1.** -/
theorem theorem_1_1 : Theorem_1_1 :=
  ⟨SphericalLogEnergy.Strain.dN_lower_K6_K40 SphericalLogEnergy.QuadGain.perBoxGain_40,
    upper_all_70⟩

end Paper2
