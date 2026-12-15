import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10674
namespace BoxTrial.TAt10674
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10674` (q1) -/
def floorAt : ℚ := 7/50000
theorem marginAt : BoxMarginAt BoxTrial.T10674.target floorAt :=
  taylorMarginAt BoxTrial.T10674.vb BoxTrial.P10674c.valid (s := BoxTrial.T10674.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10674.target (floorOfK 4000 10674 BoxTrial.T10674.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10674
