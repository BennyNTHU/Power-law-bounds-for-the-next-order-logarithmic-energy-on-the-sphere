import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R04.T4128
namespace BoxTrial.TAt4128
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T4128` (q1) -/
def floorAt : ℚ := 1/3125
theorem marginAt : BoxMarginAt BoxTrial.T4128.target floorAt :=
  taylorMarginAt BoxTrial.T4128.vb BoxTrial.P4128c.valid (s := BoxTrial.T4128.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T4128.target (floorOfK 4000 4128 BoxTrial.T4128.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt4128
