import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8021
namespace BoxTrial.TAt8021
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8021` (q1) -/
def floorAt : ℚ := 19/100000
theorem marginAt : BoxMarginAt BoxTrial.T8021.target floorAt :=
  taylorMarginAt BoxTrial.T8021.vb BoxTrial.P8021c.valid (s := BoxTrial.T8021.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8021.target (floorOfK 4000 8021 BoxTrial.T8021.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8021
