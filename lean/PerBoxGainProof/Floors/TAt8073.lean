import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8073
namespace BoxTrial.TAt8073
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8073` (q1) -/
def floorAt : ℚ := 1/6250
theorem marginAt : BoxMarginAt BoxTrial.T8073.target floorAt :=
  taylorMarginAt BoxTrial.T8073.vb BoxTrial.P8073c.valid (s := BoxTrial.T8073.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8073.target (floorOfK 4000 8073 BoxTrial.T8073.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8073
