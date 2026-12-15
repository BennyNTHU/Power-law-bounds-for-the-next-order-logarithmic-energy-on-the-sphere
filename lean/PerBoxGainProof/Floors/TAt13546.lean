import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13546
namespace BoxTrial.TAt13546
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13546` (q1) -/
def floorAt : ℚ := 37/100000
theorem marginAt : BoxMarginAt BoxTrial.T13546.target floorAt :=
  taylorMarginAt BoxTrial.T13546.vb BoxTrial.P13546c.valid (s := BoxTrial.T13546.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13546.target (floorOfK 4000 13546 BoxTrial.T13546.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13546
