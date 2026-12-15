import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ14985Q32
namespace BoxTrial.TQAt14985Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ14985Q32` (staged quad 119351849331e-15) -/
def floorAt : ℚ := 11/100000
theorem marginAt : BoxMarginAt BoxTrial.TQ14985Q32.target floorAt :=
  taylorMarginAt BoxTrial.P14985Q32b.valid BoxTrial.P14985Q32c.valid (s := BoxTrial.TQ14985Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ14985Q32.target (floorOfK 4000 14985 BoxTrial.TQ14985Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt14985Q32
