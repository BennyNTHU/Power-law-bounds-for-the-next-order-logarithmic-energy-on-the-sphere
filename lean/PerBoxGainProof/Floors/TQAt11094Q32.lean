import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ11094Q32
namespace BoxTrial.TQAt11094Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ11094Q32` (staged quad 28595940210e-15) -/
def floorAt : ℚ := 7/250000
theorem marginAt : BoxMarginAt BoxTrial.TQ11094Q32.target floorAt :=
  taylorMarginAt BoxTrial.P11094Q32b.valid BoxTrial.P11094Q32c.valid (s := BoxTrial.TQ11094Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ11094Q32.target (floorOfK 4000 11094 BoxTrial.TQ11094Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt11094Q32
