import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ14879Q32
namespace BoxTrial.TQAt14879Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ14879Q32` (staged quad 113914694481e-15) -/
def floorAt : ℚ := 11/100000
theorem marginAt : BoxMarginAt BoxTrial.TQ14879Q32.target floorAt :=
  taylorMarginAt BoxTrial.P14879Q32b.valid BoxTrial.P14879Q32c.valid (s := BoxTrial.TQ14879Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ14879Q32.target (floorOfK 4000 14879 BoxTrial.TQ14879Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt14879Q32
