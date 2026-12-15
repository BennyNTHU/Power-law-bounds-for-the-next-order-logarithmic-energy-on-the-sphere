import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8038
namespace BoxTrial.TAt8038
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8038` (q1) -/
def floorAt : ℚ := 19/100000
theorem marginAt : BoxMarginAt BoxTrial.T8038.target floorAt :=
  taylorMarginAt BoxTrial.T8038.vb BoxTrial.P8038c.valid (s := BoxTrial.T8038.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8038.target (floorOfK 4000 8038 BoxTrial.T8038.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8038
