import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8694
namespace BoxTrial.TAt8694
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8694` (q1) -/
def floorAt : ℚ := 7/25000
theorem marginAt : BoxMarginAt BoxTrial.T8694.target floorAt :=
  taylorMarginAt BoxTrial.T8694.vb BoxTrial.P8694c.valid (s := BoxTrial.T8694.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8694.target (floorOfK 4000 8694 BoxTrial.T8694.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8694
