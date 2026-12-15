import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ10926Q32
namespace BoxTrial.TQAt10926Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ10926Q32` (staged quad 63642868090e-15) -/
def floorAt : ℚ := 63/1000000
theorem marginAt : BoxMarginAt BoxTrial.TQ10926Q32.target floorAt :=
  taylorMarginAt BoxTrial.P10926Q32b.valid BoxTrial.P10926Q32c.valid (s := BoxTrial.TQ10926Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ10926Q32.target (floorOfK 4000 10926 BoxTrial.TQ10926Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt10926Q32
