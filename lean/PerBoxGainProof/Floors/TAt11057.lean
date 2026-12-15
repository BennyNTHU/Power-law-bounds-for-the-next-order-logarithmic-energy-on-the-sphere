import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11057
namespace BoxTrial.TAt11057
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11057` (q1) -/
def floorAt : ℚ := 3/125000
theorem marginAt : BoxMarginAt BoxTrial.T11057.target floorAt :=
  taylorMarginAt BoxTrial.T11057.vb BoxTrial.P11057c.valid (s := BoxTrial.T11057.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11057.target (floorOfK 4000 11057 BoxTrial.T11057.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11057
