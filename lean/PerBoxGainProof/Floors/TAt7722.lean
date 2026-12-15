import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7722
namespace BoxTrial.TAt7722
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7722` (q1) -/
def floorAt : ℚ := 3/10000
theorem marginAt : BoxMarginAt BoxTrial.T7722.target floorAt :=
  taylorMarginAt BoxTrial.T7722.vb BoxTrial.P7722c.valid (s := BoxTrial.T7722.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7722.target (floorOfK 4000 7722 BoxTrial.T7722.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7722
