import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ15129Q32
namespace BoxTrial.TQAt15129Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ15129Q32` (staged quad 26416267859e-15) -/
def floorAt : ℚ := 13/500000
theorem marginAt : BoxMarginAt BoxTrial.TQ15129Q32.target floorAt :=
  taylorMarginAt BoxTrial.P15129Q32b.valid BoxTrial.P15129Q32c.valid (s := BoxTrial.TQ15129Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ15129Q32.target (floorOfK 4000 15129 BoxTrial.TQ15129Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt15129Q32
