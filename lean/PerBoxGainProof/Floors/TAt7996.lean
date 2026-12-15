import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7996
namespace BoxTrial.TAt7996
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7996` (q1) -/
def floorAt : ℚ := 27/100000
theorem marginAt : BoxMarginAt BoxTrial.T7996.target floorAt :=
  taylorMarginAt BoxTrial.T7996.vb BoxTrial.P7996c.valid (s := BoxTrial.T7996.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7996.target (floorOfK 4000 7996 BoxTrial.T7996.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7996
