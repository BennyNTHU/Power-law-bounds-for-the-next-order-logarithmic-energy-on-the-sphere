import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R04.T4120
namespace BoxTrial.TAt4120
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T4120` (q1) -/
def floorAt : ℚ := 41/100000
theorem marginAt : BoxMarginAt BoxTrial.T4120.target floorAt :=
  taylorMarginAt BoxTrial.T4120.vb BoxTrial.P4120c.valid (s := BoxTrial.T4120.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T4120.target (floorOfK 4000 4120 BoxTrial.T4120.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt4120
