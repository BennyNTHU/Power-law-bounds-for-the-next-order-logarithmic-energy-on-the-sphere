import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7748
namespace BoxTrial.TAt7748
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7748` (q1) -/
def floorAt : ℚ := 19/100000
theorem marginAt : BoxMarginAt BoxTrial.T7748.target floorAt :=
  taylorMarginAt BoxTrial.T7748.vb BoxTrial.P7748c.valid (s := BoxTrial.T7748.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7748.target (floorOfK 4000 7748 BoxTrial.T7748.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7748
