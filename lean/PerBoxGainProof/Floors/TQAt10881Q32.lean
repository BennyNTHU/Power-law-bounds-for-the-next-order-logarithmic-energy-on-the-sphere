import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ10881Q32
namespace BoxTrial.TQAt10881Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ10881Q32` (staged quad 61343599246e-15) -/
def floorAt : ℚ := 61/1000000
theorem marginAt : BoxMarginAt BoxTrial.TQ10881Q32.target floorAt :=
  taylorMarginAt BoxTrial.P10881Q32b.valid BoxTrial.P10881Q32c.valid (s := BoxTrial.TQ10881Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ10881Q32.target (floorOfK 4000 10881 BoxTrial.TQ10881Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt10881Q32
