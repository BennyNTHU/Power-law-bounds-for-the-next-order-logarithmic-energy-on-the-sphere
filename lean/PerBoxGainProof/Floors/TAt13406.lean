import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13406
namespace BoxTrial.TAt13406
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13406` (q1) -/
def floorAt : ℚ := 51/100000
theorem marginAt : BoxMarginAt BoxTrial.T13406.target floorAt :=
  taylorMarginAt BoxTrial.T13406.vb BoxTrial.P13406c.valid (s := BoxTrial.T13406.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13406.target (floorOfK 4000 13406 BoxTrial.T13406.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13406
