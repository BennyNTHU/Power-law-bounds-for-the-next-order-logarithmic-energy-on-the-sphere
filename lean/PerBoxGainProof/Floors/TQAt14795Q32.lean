import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ14795Q32
namespace BoxTrial.TQAt14795Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ14795Q32` (staged quad 106178924161e-15) -/
def floorAt : ℚ := 1/10000
theorem marginAt : BoxMarginAt BoxTrial.TQ14795Q32.target floorAt :=
  taylorMarginAt BoxTrial.P14795Q32b.valid BoxTrial.P14795Q32c.valid (s := BoxTrial.TQ14795Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ14795Q32.target (floorOfK 4000 14795 BoxTrial.TQ14795Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt14795Q32
