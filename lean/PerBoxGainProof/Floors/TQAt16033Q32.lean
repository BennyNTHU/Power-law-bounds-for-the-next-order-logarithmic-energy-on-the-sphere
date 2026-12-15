import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ16033Q32
namespace BoxTrial.TQAt16033Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ16033Q32` (staged quad 34004375223e-15) -/
def floorAt : ℚ := 17/500000
theorem marginAt : BoxMarginAt BoxTrial.TQ16033Q32.target floorAt :=
  taylorMarginAt BoxTrial.P16033Q32b.valid BoxTrial.P16033Q32c.valid (s := BoxTrial.TQ16033Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ16033Q32.target (floorOfK 4000 16033 BoxTrial.TQ16033Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt16033Q32
