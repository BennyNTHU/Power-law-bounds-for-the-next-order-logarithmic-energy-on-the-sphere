import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ10882Q32
namespace BoxTrial.TQAt10882Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ10882Q32` (staged quad 63549652700e-15) -/
def floorAt : ℚ := 63/1000000
theorem marginAt : BoxMarginAt BoxTrial.TQ10882Q32.target floorAt :=
  taylorMarginAt BoxTrial.P10882Q32b.valid BoxTrial.P10882Q32c.valid (s := BoxTrial.TQ10882Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ10882Q32.target (floorOfK 4000 10882 BoxTrial.TQ10882Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt10882Q32
