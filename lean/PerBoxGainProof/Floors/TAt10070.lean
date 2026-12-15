import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10070
namespace BoxTrial.TAt10070
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10070` (q1) -/
def floorAt : ℚ := 33/100000
theorem marginAt : BoxMarginAt BoxTrial.T10070.target floorAt :=
  taylorMarginAt BoxTrial.T10070.vb BoxTrial.P10070c.valid (s := BoxTrial.T10070.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10070.target (floorOfK 4000 10070 BoxTrial.T10070.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10070
