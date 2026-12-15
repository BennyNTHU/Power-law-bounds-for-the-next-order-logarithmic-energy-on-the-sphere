import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ110Q32
namespace BoxTrial.TQAt110Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ110Q32` (staged quad 15692338731022e-15) -/
def floorAt : ℚ := 3/200
theorem marginAt : BoxMarginAt BoxTrial.TQ110Q32.target floorAt :=
  taylorMarginAt BoxTrial.P110Q32b.valid BoxTrial.P110Q32c.valid (s := BoxTrial.TQ110Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ110Q32.target (floorOfK 4000 110 BoxTrial.TQ110Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt110Q32
