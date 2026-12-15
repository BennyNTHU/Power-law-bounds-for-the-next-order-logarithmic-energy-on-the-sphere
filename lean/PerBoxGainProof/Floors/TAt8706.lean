import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8706
namespace BoxTrial.TAt8706
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8706` (q1) -/
def floorAt : ℚ := 3/12500
theorem marginAt : BoxMarginAt BoxTrial.T8706.target floorAt :=
  taylorMarginAt BoxTrial.T8706.vb BoxTrial.P8706c.valid (s := BoxTrial.T8706.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8706.target (floorOfK 4000 8706 BoxTrial.T8706.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8706
