import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8050
namespace BoxTrial.TAt8050
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8050` (q1) -/
def floorAt : ℚ := 1/6250
theorem marginAt : BoxMarginAt BoxTrial.T8050.target floorAt :=
  taylorMarginAt BoxTrial.T8050.vb BoxTrial.P8050c.valid (s := BoxTrial.T8050.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8050.target (floorOfK 4000 8050 BoxTrial.T8050.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8050
