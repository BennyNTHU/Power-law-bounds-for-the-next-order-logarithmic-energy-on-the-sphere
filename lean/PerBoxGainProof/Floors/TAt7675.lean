import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7675
namespace BoxTrial.TAt7675
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7675` (q1) -/
def floorAt : ℚ := 27/100000
theorem marginAt : BoxMarginAt BoxTrial.T7675.target floorAt :=
  taylorMarginAt BoxTrial.T7675.vb BoxTrial.P7675c.valid (s := BoxTrial.T7675.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7675.target (floorOfK 4000 7675 BoxTrial.T7675.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7675
