import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ186Q32
namespace BoxTrial.TQAt186Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ186Q32` (staged quad 14517434140200e-15) -/
def floorAt : ℚ := 7/500
theorem marginAt : BoxMarginAt BoxTrial.TQ186Q32.target floorAt :=
  taylorMarginAt BoxTrial.P186Q32b.valid BoxTrial.P186Q32c.valid (s := BoxTrial.TQ186Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ186Q32.target (floorOfK 4000 186 BoxTrial.TQ186Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt186Q32
