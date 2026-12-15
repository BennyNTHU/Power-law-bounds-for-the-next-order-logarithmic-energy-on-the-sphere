import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8075
namespace BoxTrial.TAt8075
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8075` (q1) -/
def floorAt : ℚ := 11/50000
theorem marginAt : BoxMarginAt BoxTrial.T8075.target floorAt :=
  taylorMarginAt BoxTrial.T8075.vb BoxTrial.P8075c.valid (s := BoxTrial.T8075.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8075.target (floorOfK 4000 8075 BoxTrial.T8075.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8075
