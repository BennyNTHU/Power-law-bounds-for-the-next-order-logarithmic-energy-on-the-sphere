import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8155
namespace BoxTrial.TAt8155
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8155` (q1) -/
def floorAt : ℚ := 19/100000
theorem marginAt : BoxMarginAt BoxTrial.T8155.target floorAt :=
  taylorMarginAt BoxTrial.T8155.vb BoxTrial.P8155c.valid (s := BoxTrial.T8155.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8155.target (floorOfK 4000 8155 BoxTrial.T8155.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8155
