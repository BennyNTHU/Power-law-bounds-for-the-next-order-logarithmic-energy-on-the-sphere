import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8119
namespace BoxTrial.TAt8119
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8119` (q1) -/
def floorAt : ℚ := 1/4000
theorem marginAt : BoxMarginAt BoxTrial.T8119.target floorAt :=
  taylorMarginAt BoxTrial.T8119.vb BoxTrial.P8119c.valid (s := BoxTrial.T8119.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8119.target (floorOfK 4000 8119 BoxTrial.T8119.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8119
