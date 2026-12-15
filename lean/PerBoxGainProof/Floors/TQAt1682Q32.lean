import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ1682Q32
namespace BoxTrial.TQAt1682Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ1682Q32` (staged quad 8723026050058e-15) -/
def floorAt : ℚ := 87/10000
theorem marginAt : BoxMarginAt BoxTrial.TQ1682Q32.target floorAt :=
  taylorMarginAt BoxTrial.P1682Q32b.valid BoxTrial.P1682Q32c.valid (s := BoxTrial.TQ1682Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ1682Q32.target (floorOfK 4000 1682 BoxTrial.TQ1682Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt1682Q32
