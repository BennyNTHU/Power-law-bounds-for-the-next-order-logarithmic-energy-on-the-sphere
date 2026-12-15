import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8750
namespace BoxTrial.TAt8750
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8750` (q1) -/
def floorAt : ℚ := 23/100000
theorem marginAt : BoxMarginAt BoxTrial.T8750.target floorAt :=
  taylorMarginAt BoxTrial.T8750.vb BoxTrial.P8750c.valid (s := BoxTrial.T8750.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8750.target (floorOfK 4000 8750 BoxTrial.T8750.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8750
