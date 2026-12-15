import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7937
namespace BoxTrial.TAt7937
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7937` (q1) -/
def floorAt : ℚ := 1/5000
theorem marginAt : BoxMarginAt BoxTrial.T7937.target floorAt :=
  taylorMarginAt BoxTrial.T7937.vb BoxTrial.P7937c.valid (s := BoxTrial.T7937.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7937.target (floorOfK 4000 7937 BoxTrial.T7937.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7937
