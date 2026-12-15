import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8655
namespace BoxTrial.TAt8655
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8655` (q1) -/
def floorAt : ℚ := 21/100000
theorem marginAt : BoxMarginAt BoxTrial.T8655.target floorAt :=
  taylorMarginAt BoxTrial.T8655.vb BoxTrial.P8655c.valid (s := BoxTrial.T8655.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8655.target (floorOfK 4000 8655 BoxTrial.T8655.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8655
