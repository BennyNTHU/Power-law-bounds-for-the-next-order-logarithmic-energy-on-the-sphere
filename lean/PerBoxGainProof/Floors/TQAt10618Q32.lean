import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ10618Q32
namespace BoxTrial.TQAt10618Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ10618Q32` (staged quad 84906810376e-15) -/
def floorAt : ℚ := 21/250000
theorem marginAt : BoxMarginAt BoxTrial.TQ10618Q32.target floorAt :=
  taylorMarginAt BoxTrial.P10618Q32b.valid BoxTrial.P10618Q32c.valid (s := BoxTrial.TQ10618Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ10618Q32.target (floorOfK 4000 10618 BoxTrial.TQ10618Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt10618Q32
