import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7757
namespace BoxTrial.TAt7757
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7757` (q1) -/
def floorAt : ℚ := 7/50000
theorem marginAt : BoxMarginAt BoxTrial.T7757.target floorAt :=
  taylorMarginAt BoxTrial.T7757.vb BoxTrial.P7757c.valid (s := BoxTrial.T7757.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7757.target (floorOfK 4000 7757 BoxTrial.T7757.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7757
