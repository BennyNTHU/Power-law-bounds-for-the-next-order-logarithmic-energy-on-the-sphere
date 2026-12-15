import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7113
namespace BoxTrial.TAt7113
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7113` (q1) -/
def floorAt : ℚ := 13/20000
theorem marginAt : BoxMarginAt BoxTrial.T7113.target floorAt :=
  taylorMarginAt BoxTrial.T7113.vb BoxTrial.P7113c.valid (s := BoxTrial.T7113.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7113.target (floorOfK 4000 7113 BoxTrial.T7113.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7113
