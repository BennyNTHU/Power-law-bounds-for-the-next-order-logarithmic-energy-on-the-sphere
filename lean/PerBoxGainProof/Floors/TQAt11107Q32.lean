import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ11107Q32
namespace BoxTrial.TQAt11107Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ11107Q32` (staged quad 21981267728e-15) -/
def floorAt : ℚ := 21/1000000
theorem marginAt : BoxMarginAt BoxTrial.TQ11107Q32.target floorAt :=
  taylorMarginAt BoxTrial.P11107Q32b.valid BoxTrial.P11107Q32c.valid (s := BoxTrial.TQ11107Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ11107Q32.target (floorOfK 4000 11107 BoxTrial.TQ11107Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt11107Q32
