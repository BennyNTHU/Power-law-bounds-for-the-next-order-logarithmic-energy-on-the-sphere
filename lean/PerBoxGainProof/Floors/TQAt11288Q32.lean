import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ11288Q32
namespace BoxTrial.TQAt11288Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ11288Q32` (staged quad 32654865714e-15) -/
def floorAt : ℚ := 1/31250
theorem marginAt : BoxMarginAt BoxTrial.TQ11288Q32.target floorAt :=
  taylorMarginAt BoxTrial.P11288Q32b.valid BoxTrial.P11288Q32c.valid (s := BoxTrial.TQ11288Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ11288Q32.target (floorOfK 4000 11288 BoxTrial.TQ11288Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt11288Q32
