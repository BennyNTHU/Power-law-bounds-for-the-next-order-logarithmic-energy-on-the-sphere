import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ16093Q32
namespace BoxTrial.TQAt16093Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ16093Q32` (staged quad 58366917599e-15) -/
def floorAt : ℚ := 29/500000
theorem marginAt : BoxMarginAt BoxTrial.TQ16093Q32.target floorAt :=
  taylorMarginAt BoxTrial.P16093Q32b.valid BoxTrial.P16093Q32c.valid (s := BoxTrial.TQ16093Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ16093Q32.target (floorOfK 4000 16093 BoxTrial.TQ16093Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt16093Q32
