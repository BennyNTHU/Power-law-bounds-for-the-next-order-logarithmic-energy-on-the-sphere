import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7912
namespace BoxTrial.TAt7912
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7912` (q1) -/
def floorAt : ℚ := 21/100000
theorem marginAt : BoxMarginAt BoxTrial.T7912.target floorAt :=
  taylorMarginAt BoxTrial.T7912.vb BoxTrial.P7912c.valid (s := BoxTrial.T7912.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7912.target (floorOfK 4000 7912 BoxTrial.T7912.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7912
