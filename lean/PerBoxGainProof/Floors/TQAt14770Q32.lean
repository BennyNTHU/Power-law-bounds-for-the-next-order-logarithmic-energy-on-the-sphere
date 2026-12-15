import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ14770Q32
namespace BoxTrial.TQAt14770Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ14770Q32` (staged quad 59797481700e-15) -/
def floorAt : ℚ := 59/1000000
theorem marginAt : BoxMarginAt BoxTrial.TQ14770Q32.target floorAt :=
  taylorMarginAt BoxTrial.P14770Q32b.valid BoxTrial.P14770Q32c.valid (s := BoxTrial.TQ14770Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ14770Q32.target (floorOfK 4000 14770 BoxTrial.TQ14770Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt14770Q32
