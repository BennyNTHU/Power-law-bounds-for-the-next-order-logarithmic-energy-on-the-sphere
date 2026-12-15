import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8123
namespace BoxTrial.TAt8123
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8123` (q1) -/
def floorAt : ℚ := 11/50000
theorem marginAt : BoxMarginAt BoxTrial.T8123.target floorAt :=
  taylorMarginAt BoxTrial.T8123.vb BoxTrial.P8123c.valid (s := BoxTrial.T8123.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8123.target (floorOfK 4000 8123 BoxTrial.T8123.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8123
