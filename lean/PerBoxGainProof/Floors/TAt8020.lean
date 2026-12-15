import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8020
namespace BoxTrial.TAt8020
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8020` (q1) -/
def floorAt : ℚ := 1/5000
theorem marginAt : BoxMarginAt BoxTrial.T8020.target floorAt :=
  taylorMarginAt BoxTrial.T8020.vb BoxTrial.P8020c.valid (s := BoxTrial.T8020.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8020.target (floorOfK 4000 8020 BoxTrial.T8020.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8020
