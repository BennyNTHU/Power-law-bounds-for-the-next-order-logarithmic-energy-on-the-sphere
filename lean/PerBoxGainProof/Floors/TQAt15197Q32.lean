import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ15197Q32
namespace BoxTrial.TQAt15197Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ15197Q32` (staged quad 1109038624e-15) -/
def floorAt : ℚ := 11/10000000
theorem marginAt : BoxMarginAt BoxTrial.TQ15197Q32.target floorAt :=
  taylorMarginAt BoxTrial.P15197Q32b.valid BoxTrial.P15197Q32c.valid (s := BoxTrial.TQ15197Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ15197Q32.target (floorOfK 4000 15197 BoxTrial.TQ15197Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt15197Q32
