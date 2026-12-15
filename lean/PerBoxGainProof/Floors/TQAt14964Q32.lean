import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ14964Q32
namespace BoxTrial.TQAt14964Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ14964Q32` (staged quad 117674965176e-15) -/
def floorAt : ℚ := 11/100000
theorem marginAt : BoxMarginAt BoxTrial.TQ14964Q32.target floorAt :=
  taylorMarginAt BoxTrial.P14964Q32b.valid BoxTrial.P14964Q32c.valid (s := BoxTrial.TQ14964Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ14964Q32.target (floorOfK 4000 14964 BoxTrial.TQ14964Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt14964Q32
