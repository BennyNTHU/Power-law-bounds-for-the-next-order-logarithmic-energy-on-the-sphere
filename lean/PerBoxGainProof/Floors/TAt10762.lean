import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10762
namespace BoxTrial.TAt10762
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10762` (q1) -/
def floorAt : ℚ := 43/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10762.target floorAt :=
  taylorMarginAt BoxTrial.T10762.vb BoxTrial.P10762c.valid (s := BoxTrial.T10762.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10762.target (floorOfK 4000 10762 BoxTrial.T10762.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10762
