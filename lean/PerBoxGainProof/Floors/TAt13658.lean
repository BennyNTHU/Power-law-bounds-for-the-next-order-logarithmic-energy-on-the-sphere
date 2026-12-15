import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13658
namespace BoxTrial.TAt13658
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13658` (q1) -/
def floorAt : ℚ := 23/100000
theorem marginAt : BoxMarginAt BoxTrial.T13658.target floorAt :=
  taylorMarginAt BoxTrial.T13658.vb BoxTrial.P13658c.valid (s := BoxTrial.T13658.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13658.target (floorOfK 4000 13658 BoxTrial.T13658.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13658
