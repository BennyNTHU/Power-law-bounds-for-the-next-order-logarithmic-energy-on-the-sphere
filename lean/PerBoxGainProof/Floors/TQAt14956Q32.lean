import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ14956Q32
namespace BoxTrial.TQAt14956Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ14956Q32` (staged quad 95175982058e-15) -/
def floorAt : ℚ := 19/200000
theorem marginAt : BoxMarginAt BoxTrial.TQ14956Q32.target floorAt :=
  taylorMarginAt BoxTrial.P14956Q32b.valid BoxTrial.P14956Q32c.valid (s := BoxTrial.TQ14956Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ14956Q32.target (floorOfK 4000 14956 BoxTrial.TQ14956Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt14956Q32
