import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8761
namespace BoxTrial.TAt8761
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8761` (q1) -/
def floorAt : ℚ := 7/25000
theorem marginAt : BoxMarginAt BoxTrial.T8761.target floorAt :=
  taylorMarginAt BoxTrial.T8761.vb BoxTrial.P8761c.valid (s := BoxTrial.T8761.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8761.target (floorOfK 4000 8761 BoxTrial.T8761.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8761
