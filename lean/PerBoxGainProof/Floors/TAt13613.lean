import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13613
namespace BoxTrial.TAt13613
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13613` (q1) -/
def floorAt : ℚ := 43/100000
theorem marginAt : BoxMarginAt BoxTrial.T13613.target floorAt :=
  taylorMarginAt BoxTrial.T13613.vb BoxTrial.P13613c.valid (s := BoxTrial.T13613.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13613.target (floorOfK 4000 13613 BoxTrial.T13613.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13613
