import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7843
namespace BoxTrial.TAt7843
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7843` (q1) -/
def floorAt : ℚ := 1/10000
theorem marginAt : BoxMarginAt BoxTrial.T7843.target floorAt :=
  taylorMarginAt BoxTrial.T7843.vb BoxTrial.P7843c.valid (s := BoxTrial.T7843.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7843.target (floorOfK 4000 7843 BoxTrial.T7843.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7843
