import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8129
namespace BoxTrial.TAt8129
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8129` (q1) -/
def floorAt : ℚ := 9/50000
theorem marginAt : BoxMarginAt BoxTrial.T8129.target floorAt :=
  taylorMarginAt BoxTrial.T8129.vb BoxTrial.P8129c.valid (s := BoxTrial.T8129.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8129.target (floorOfK 4000 8129 BoxTrial.T8129.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8129
