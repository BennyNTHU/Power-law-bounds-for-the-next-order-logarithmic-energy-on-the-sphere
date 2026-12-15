import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7772
namespace BoxTrial.TAt7772
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7772` (q1) -/
def floorAt : ℚ := 9/50000
theorem marginAt : BoxMarginAt BoxTrial.T7772.target floorAt :=
  taylorMarginAt BoxTrial.T7772.vb BoxTrial.P7772c.valid (s := BoxTrial.T7772.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7772.target (floorOfK 4000 7772 BoxTrial.T7772.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7772
