import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13648
namespace BoxTrial.TAt13648
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13648` (q1) -/
def floorAt : ℚ := 31/100000
theorem marginAt : BoxMarginAt BoxTrial.T13648.target floorAt :=
  taylorMarginAt BoxTrial.T13648.vb BoxTrial.P13648c.valid (s := BoxTrial.T13648.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13648.target (floorOfK 4000 13648 BoxTrial.T13648.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13648
