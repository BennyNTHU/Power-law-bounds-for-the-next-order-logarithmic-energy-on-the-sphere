import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10794
namespace BoxTrial.TAt10794
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10794` (q1) -/
def floorAt : ℚ := 21/100000
theorem marginAt : BoxMarginAt BoxTrial.T10794.target floorAt :=
  taylorMarginAt BoxTrial.T10794.vb BoxTrial.P10794c.valid (s := BoxTrial.T10794.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10794.target (floorOfK 4000 10794 BoxTrial.T10794.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10794
