import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8733
namespace BoxTrial.TAt8733
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8733` (q1) -/
def floorAt : ℚ := 27/100000
theorem marginAt : BoxMarginAt BoxTrial.T8733.target floorAt :=
  taylorMarginAt BoxTrial.T8733.vb BoxTrial.P8733c.valid (s := BoxTrial.T8733.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8733.target (floorOfK 4000 8733 BoxTrial.T8733.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8733
