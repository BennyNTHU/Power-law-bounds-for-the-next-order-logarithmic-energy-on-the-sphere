import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13563
namespace BoxTrial.TAt13563
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13563` (q1) -/
def floorAt : ℚ := 9/25000
theorem marginAt : BoxMarginAt BoxTrial.T13563.target floorAt :=
  taylorMarginAt BoxTrial.T13563.vb BoxTrial.P13563c.valid (s := BoxTrial.T13563.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13563.target (floorOfK 4000 13563 BoxTrial.T13563.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13563
