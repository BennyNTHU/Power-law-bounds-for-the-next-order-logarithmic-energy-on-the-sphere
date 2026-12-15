import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ102Q32
namespace BoxTrial.TQAt102Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ102Q32` (staged quad 936728908828e-15) -/
def floorAt : ℚ := 93/100000
theorem marginAt : BoxMarginAt BoxTrial.TQ102Q32.target floorAt :=
  taylorMarginAt BoxTrial.P102Q32b.valid BoxTrial.P102Q32c.valid (s := BoxTrial.TQ102Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ102Q32.target (floorOfK 4000 102 BoxTrial.TQ102Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt102Q32
