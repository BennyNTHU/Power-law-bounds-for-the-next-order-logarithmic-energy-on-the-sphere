import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8943
namespace BoxTrial.TAt8943
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8943` (q1) -/
def floorAt : ℚ := 13/50000
theorem marginAt : BoxMarginAt BoxTrial.T8943.target floorAt :=
  taylorMarginAt BoxTrial.T8943.vb BoxTrial.P8943c.valid (s := BoxTrial.T8943.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8943.target (floorOfK 4000 8943 BoxTrial.T8943.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8943
