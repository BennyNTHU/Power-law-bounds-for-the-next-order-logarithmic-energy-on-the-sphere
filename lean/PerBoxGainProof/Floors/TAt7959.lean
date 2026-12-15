import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7959
namespace BoxTrial.TAt7959
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7959` (q1) -/
def floorAt : ℚ := 13/50000
theorem marginAt : BoxMarginAt BoxTrial.T7959.target floorAt :=
  taylorMarginAt BoxTrial.T7959.vb BoxTrial.P7959c.valid (s := BoxTrial.T7959.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7959.target (floorOfK 4000 7959 BoxTrial.T7959.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7959
