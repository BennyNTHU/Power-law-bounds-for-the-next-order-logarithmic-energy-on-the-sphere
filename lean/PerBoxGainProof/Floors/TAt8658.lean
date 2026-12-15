import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8658
namespace BoxTrial.TAt8658
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8658` (q1) -/
def floorAt : ℚ := 3/12500
theorem marginAt : BoxMarginAt BoxTrial.T8658.target floorAt :=
  taylorMarginAt BoxTrial.T8658.vb BoxTrial.P8658c.valid (s := BoxTrial.T8658.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8658.target (floorOfK 4000 8658 BoxTrial.T8658.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8658
