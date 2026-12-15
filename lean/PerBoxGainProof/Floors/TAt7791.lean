import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7791
namespace BoxTrial.TAt7791
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7791` (q1) -/
def floorAt : ℚ := 13/100000
theorem marginAt : BoxMarginAt BoxTrial.T7791.target floorAt :=
  taylorMarginAt BoxTrial.T7791.vb BoxTrial.P7791c.valid (s := BoxTrial.T7791.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7791.target (floorOfK 4000 7791 BoxTrial.T7791.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7791
