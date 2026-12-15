import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8032
namespace BoxTrial.TAt8032
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8032` (q1) -/
def floorAt : ℚ := 9/50000
theorem marginAt : BoxMarginAt BoxTrial.T8032.target floorAt :=
  taylorMarginAt BoxTrial.T8032.vb BoxTrial.P8032c.valid (s := BoxTrial.T8032.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8032.target (floorOfK 4000 8032 BoxTrial.T8032.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8032
