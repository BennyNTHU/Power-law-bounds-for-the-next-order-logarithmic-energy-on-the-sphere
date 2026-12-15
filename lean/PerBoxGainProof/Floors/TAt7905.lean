import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7905
namespace BoxTrial.TAt7905
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7905` (q1) -/
def floorAt : ℚ := 3/12500
theorem marginAt : BoxMarginAt BoxTrial.T7905.target floorAt :=
  taylorMarginAt BoxTrial.T7905.vb BoxTrial.P7905c.valid (s := BoxTrial.T7905.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7905.target (floorOfK 4000 7905 BoxTrial.T7905.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7905
