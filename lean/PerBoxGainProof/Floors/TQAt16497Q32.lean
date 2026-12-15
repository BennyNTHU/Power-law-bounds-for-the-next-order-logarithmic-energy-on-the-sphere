import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ16497Q32
namespace BoxTrial.TQAt16497Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ16497Q32` (staged quad 129011571493e-15) -/
def floorAt : ℚ := 3/25000
theorem marginAt : BoxMarginAt BoxTrial.TQ16497Q32.target floorAt :=
  taylorMarginAt BoxTrial.P16497Q32b.valid BoxTrial.P16497Q32c.valid (s := BoxTrial.TQ16497Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ16497Q32.target (floorOfK 4000 16497 BoxTrial.TQ16497Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt16497Q32
