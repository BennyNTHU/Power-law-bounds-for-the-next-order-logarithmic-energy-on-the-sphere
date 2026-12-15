import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7933
namespace BoxTrial.TAt7933
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7933` (q1) -/
def floorAt : ℚ := 13/50000
theorem marginAt : BoxMarginAt BoxTrial.T7933.target floorAt :=
  taylorMarginAt BoxTrial.T7933.vb BoxTrial.P7933c.valid (s := BoxTrial.T7933.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7933.target (floorOfK 4000 7933 BoxTrial.T7933.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7933
