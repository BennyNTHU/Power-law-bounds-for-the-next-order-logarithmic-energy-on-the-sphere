import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ10918Q32
namespace BoxTrial.TQAt10918Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ10918Q32` (staged quad 85541113673e-15) -/
def floorAt : ℚ := 17/200000
theorem marginAt : BoxMarginAt BoxTrial.TQ10918Q32.target floorAt :=
  taylorMarginAt BoxTrial.P10918Q32b.valid BoxTrial.P10918Q32c.valid (s := BoxTrial.TQ10918Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ10918Q32.target (floorOfK 4000 10918 BoxTrial.TQ10918Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt10918Q32
