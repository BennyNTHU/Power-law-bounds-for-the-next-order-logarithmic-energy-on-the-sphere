import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10129
namespace BoxTrial.TAt10129
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10129` (q1) -/
def floorAt : ℚ := 1/3125
theorem marginAt : BoxMarginAt BoxTrial.T10129.target floorAt :=
  taylorMarginAt BoxTrial.T10129.vb BoxTrial.P10129c.valid (s := BoxTrial.T10129.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10129.target (floorOfK 4000 10129 BoxTrial.T10129.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10129
