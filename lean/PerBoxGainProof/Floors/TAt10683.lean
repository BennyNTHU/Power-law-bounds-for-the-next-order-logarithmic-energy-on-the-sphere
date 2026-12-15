import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10683
namespace BoxTrial.TAt10683
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10683` (q1) -/
def floorAt : ℚ := 9/500000
theorem marginAt : BoxMarginAt BoxTrial.T10683.target floorAt :=
  taylorMarginAt BoxTrial.T10683.vb BoxTrial.P10683c.valid (s := BoxTrial.T10683.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10683.target (floorOfK 4000 10683 BoxTrial.T10683.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10683
