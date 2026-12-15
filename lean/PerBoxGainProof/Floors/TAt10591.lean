import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10591
namespace BoxTrial.TAt10591
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10591` (q1) -/
def floorAt : ℚ := 3/20000
theorem marginAt : BoxMarginAt BoxTrial.T10591.target floorAt :=
  taylorMarginAt BoxTrial.T10591.vb BoxTrial.P10591c.valid (s := BoxTrial.T10591.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10591.target (floorOfK 4000 10591 BoxTrial.T10591.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10591
