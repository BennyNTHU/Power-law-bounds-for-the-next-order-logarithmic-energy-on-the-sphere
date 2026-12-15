import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ11149Q32
namespace BoxTrial.TQAt11149Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ11149Q32` (staged quad 36057556436e-15) -/
def floorAt : ℚ := 9/250000
theorem marginAt : BoxMarginAt BoxTrial.TQ11149Q32.target floorAt :=
  taylorMarginAt BoxTrial.P11149Q32b.valid BoxTrial.P11149Q32c.valid (s := BoxTrial.TQ11149Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ11149Q32.target (floorOfK 4000 11149 BoxTrial.TQ11149Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt11149Q32
