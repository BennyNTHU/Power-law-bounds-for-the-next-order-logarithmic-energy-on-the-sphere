import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ14758Q32
namespace BoxTrial.TQAt14758Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ14758Q32` (staged quad 106055469629e-15) -/
def floorAt : ℚ := 1/10000
theorem marginAt : BoxMarginAt BoxTrial.TQ14758Q32.target floorAt :=
  taylorMarginAt BoxTrial.P14758Q32b.valid BoxTrial.P14758Q32c.valid (s := BoxTrial.TQ14758Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ14758Q32.target (floorOfK 4000 14758 BoxTrial.TQ14758Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt14758Q32
