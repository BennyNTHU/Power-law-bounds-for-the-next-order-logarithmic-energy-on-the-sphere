import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ14773Q32
namespace BoxTrial.TQAt14773Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ14773Q32` (staged quad 62089092427e-15) -/
def floorAt : ℚ := 31/500000
theorem marginAt : BoxMarginAt BoxTrial.TQ14773Q32.target floorAt :=
  taylorMarginAt BoxTrial.P14773Q32b.valid BoxTrial.P14773Q32c.valid (s := BoxTrial.TQ14773Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ14773Q32.target (floorOfK 4000 14773 BoxTrial.TQ14773Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt14773Q32
