import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ171Q32
namespace BoxTrial.TQAt171Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ171Q32` (staged quad 18610814956625e-15) -/
def floorAt : ℚ := 9/500
theorem marginAt : BoxMarginAt BoxTrial.TQ171Q32.target floorAt :=
  taylorMarginAt BoxTrial.P171Q32b.valid BoxTrial.P171Q32c.valid (s := BoxTrial.TQ171Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ171Q32.target (floorOfK 4000 171 BoxTrial.TQ171Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt171Q32
