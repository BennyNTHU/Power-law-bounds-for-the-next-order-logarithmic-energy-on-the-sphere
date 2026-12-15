import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ15354Q32
namespace BoxTrial.TQAt15354Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ15354Q32` (staged quad 27430837334e-15) -/
def floorAt : ℚ := 27/1000000
theorem marginAt : BoxMarginAt BoxTrial.TQ15354Q32.target floorAt :=
  taylorMarginAt BoxTrial.P15354Q32b.valid BoxTrial.P15354Q32c.valid (s := BoxTrial.TQ15354Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ15354Q32.target (floorOfK 4000 15354 BoxTrial.TQ15354Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt15354Q32
