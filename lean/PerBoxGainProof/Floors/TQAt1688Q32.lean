import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ1688Q32
namespace BoxTrial.TQAt1688Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ1688Q32` (staged quad 30876697450660e-15) -/
def floorAt : ℚ := 3/100
theorem marginAt : BoxMarginAt BoxTrial.TQ1688Q32.target floorAt :=
  taylorMarginAt BoxTrial.P1688Q32b.valid BoxTrial.P1688Q32c.valid (s := BoxTrial.TQ1688Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ1688Q32.target (floorOfK 4000 1688 BoxTrial.TQ1688Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt1688Q32
