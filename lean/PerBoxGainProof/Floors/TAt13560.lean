import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13560
namespace BoxTrial.TAt13560
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13560` (q1) -/
def floorAt : ℚ := 9/20000
theorem marginAt : BoxMarginAt BoxTrial.T13560.target floorAt :=
  taylorMarginAt BoxTrial.T13560.vb BoxTrial.P13560c.valid (s := BoxTrial.T13560.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13560.target (floorOfK 4000 13560 BoxTrial.T13560.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13560
