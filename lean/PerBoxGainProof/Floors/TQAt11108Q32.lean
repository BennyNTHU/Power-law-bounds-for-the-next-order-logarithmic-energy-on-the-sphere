import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ11108Q32
namespace BoxTrial.TQAt11108Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ11108Q32` (staged quad 12220963200e-15) -/
def floorAt : ℚ := 3/250000
theorem marginAt : BoxMarginAt BoxTrial.TQ11108Q32.target floorAt :=
  taylorMarginAt BoxTrial.P11108Q32b.valid BoxTrial.P11108Q32c.valid (s := BoxTrial.TQ11108Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ11108Q32.target (floorOfK 4000 11108 BoxTrial.TQ11108Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt11108Q32
