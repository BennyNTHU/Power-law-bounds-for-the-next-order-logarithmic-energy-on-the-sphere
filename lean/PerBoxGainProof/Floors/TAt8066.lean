import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8066
namespace BoxTrial.TAt8066
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8066` (q1) -/
def floorAt : ℚ := 11/50000
theorem marginAt : BoxMarginAt BoxTrial.T8066.target floorAt :=
  taylorMarginAt BoxTrial.T8066.vb BoxTrial.P8066c.valid (s := BoxTrial.T8066.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8066.target (floorOfK 4000 8066 BoxTrial.T8066.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8066
