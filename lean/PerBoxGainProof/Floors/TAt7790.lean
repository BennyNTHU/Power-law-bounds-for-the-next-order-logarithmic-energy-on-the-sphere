import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7790
namespace BoxTrial.TAt7790
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7790` (q1) -/
def floorAt : ℚ := 13/100000
theorem marginAt : BoxMarginAt BoxTrial.T7790.target floorAt :=
  taylorMarginAt BoxTrial.T7790.vb BoxTrial.P7790c.valid (s := BoxTrial.T7790.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7790.target (floorOfK 4000 7790 BoxTrial.T7790.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7790
