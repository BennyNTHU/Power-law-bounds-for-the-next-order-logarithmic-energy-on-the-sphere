import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ14988Q32
namespace BoxTrial.TQAt14988Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ14988Q32` (staged quad 135330353023e-15) -/
def floorAt : ℚ := 13/100000
theorem marginAt : BoxMarginAt BoxTrial.TQ14988Q32.target floorAt :=
  taylorMarginAt BoxTrial.P14988Q32b.valid BoxTrial.P14988Q32c.valid (s := BoxTrial.TQ14988Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ14988Q32.target (floorOfK 4000 14988 BoxTrial.TQ14988Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt14988Q32
