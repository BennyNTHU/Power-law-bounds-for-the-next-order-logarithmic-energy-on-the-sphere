import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8054
namespace BoxTrial.TAt8054
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8054` (q1) -/
def floorAt : ℚ := 13/100000
theorem marginAt : BoxMarginAt BoxTrial.T8054.target floorAt :=
  taylorMarginAt BoxTrial.T8054.vb BoxTrial.P8054c.valid (s := BoxTrial.T8054.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8054.target (floorOfK 4000 8054 BoxTrial.T8054.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8054
