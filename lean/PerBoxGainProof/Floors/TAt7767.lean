import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7767
namespace BoxTrial.TAt7767
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7767` (q1) -/
def floorAt : ℚ := 7/50000
theorem marginAt : BoxMarginAt BoxTrial.T7767.target floorAt :=
  taylorMarginAt BoxTrial.T7767.vb BoxTrial.P7767c.valid (s := BoxTrial.T7767.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7767.target (floorOfK 4000 7767 BoxTrial.T7767.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7767
