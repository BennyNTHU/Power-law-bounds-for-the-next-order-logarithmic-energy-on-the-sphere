import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10693
namespace BoxTrial.TAt10693
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10693` (q1) -/
def floorAt : ℚ := 11/100000
theorem marginAt : BoxMarginAt BoxTrial.T10693.target floorAt :=
  taylorMarginAt BoxTrial.T10693.vb BoxTrial.P10693c.valid (s := BoxTrial.T10693.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10693.target (floorOfK 4000 10693 BoxTrial.T10693.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10693
