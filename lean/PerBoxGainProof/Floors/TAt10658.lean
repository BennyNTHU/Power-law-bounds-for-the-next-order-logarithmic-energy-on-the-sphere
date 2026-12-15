import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10658
namespace BoxTrial.TAt10658
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10658` (q1) -/
def floorAt : ℚ := 11/100000
theorem marginAt : BoxMarginAt BoxTrial.T10658.target floorAt :=
  taylorMarginAt BoxTrial.T10658.vb BoxTrial.P10658c.valid (s := BoxTrial.T10658.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10658.target (floorOfK 4000 10658 BoxTrial.T10658.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10658
