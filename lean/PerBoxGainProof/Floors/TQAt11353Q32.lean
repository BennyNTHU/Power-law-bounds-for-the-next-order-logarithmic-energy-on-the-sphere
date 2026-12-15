import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ11353Q32
namespace BoxTrial.TQAt11353Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ11353Q32` (staged quad 8260217586e-15) -/
def floorAt : ℚ := 41/5000000
theorem marginAt : BoxMarginAt BoxTrial.TQ11353Q32.target floorAt :=
  taylorMarginAt BoxTrial.P11353Q32b.valid BoxTrial.P11353Q32c.valid (s := BoxTrial.TQ11353Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ11353Q32.target (floorOfK 4000 11353 BoxTrial.TQ11353Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt11353Q32
