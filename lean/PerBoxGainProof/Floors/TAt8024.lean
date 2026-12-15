import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8024
namespace BoxTrial.TAt8024
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8024` (q1) -/
def floorAt : ℚ := 3/20000
theorem marginAt : BoxMarginAt BoxTrial.T8024.target floorAt :=
  taylorMarginAt BoxTrial.T8024.vb BoxTrial.P8024c.valid (s := BoxTrial.T8024.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8024.target (floorOfK 4000 8024 BoxTrial.T8024.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8024
