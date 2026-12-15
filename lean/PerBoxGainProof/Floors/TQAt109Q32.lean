import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ109Q32
namespace BoxTrial.TQAt109Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ109Q32` (staged quad 19509388727838e-15) -/
def floorAt : ℚ := 19/1000
theorem marginAt : BoxMarginAt BoxTrial.TQ109Q32.target floorAt :=
  taylorMarginAt BoxTrial.P109Q32b.valid BoxTrial.P109Q32c.valid (s := BoxTrial.TQ109Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ109Q32.target (floorOfK 4000 109 BoxTrial.TQ109Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt109Q32
