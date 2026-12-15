import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ16001Q32
namespace BoxTrial.TQAt16001Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ16001Q32` (staged quad 61339065679e-15) -/
def floorAt : ℚ := 61/1000000
theorem marginAt : BoxMarginAt BoxTrial.TQ16001Q32.target floorAt :=
  taylorMarginAt BoxTrial.P16001Q32b.valid BoxTrial.P16001Q32c.valid (s := BoxTrial.TQ16001Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ16001Q32.target (floorOfK 4000 16001 BoxTrial.TQ16001Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt16001Q32
