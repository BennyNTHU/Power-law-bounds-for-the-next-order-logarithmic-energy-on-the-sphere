import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13624
namespace BoxTrial.TAt13624
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13624` (q1) -/
def floorAt : ℚ := 17/50000
theorem marginAt : BoxMarginAt BoxTrial.T13624.target floorAt :=
  taylorMarginAt BoxTrial.T13624.vb BoxTrial.P13624c.valid (s := BoxTrial.T13624.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13624.target (floorOfK 4000 13624 BoxTrial.T13624.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13624
