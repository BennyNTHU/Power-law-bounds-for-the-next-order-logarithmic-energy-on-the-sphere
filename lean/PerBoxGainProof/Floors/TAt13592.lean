import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13592
namespace BoxTrial.TAt13592
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13592` (q1) -/
def floorAt : ℚ := 27/50000
theorem marginAt : BoxMarginAt BoxTrial.T13592.target floorAt :=
  taylorMarginAt BoxTrial.T13592.vb BoxTrial.P13592c.valid (s := BoxTrial.T13592.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13592.target (floorOfK 4000 13592 BoxTrial.T13592.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13592
