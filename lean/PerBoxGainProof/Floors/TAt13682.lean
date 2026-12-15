import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13682
namespace BoxTrial.TAt13682
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13682` (q1) -/
def floorAt : ℚ := 7/50000
theorem marginAt : BoxMarginAt BoxTrial.T13682.target floorAt :=
  taylorMarginAt BoxTrial.T13682.vb BoxTrial.P13682c.valid (s := BoxTrial.T13682.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13682.target (floorOfK 4000 13682 BoxTrial.T13682.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13682
