import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ130Q32
namespace BoxTrial.TQAt130Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ130Q32` (staged quad 14861256988066e-15) -/
def floorAt : ℚ := 7/500
theorem marginAt : BoxMarginAt BoxTrial.TQ130Q32.target floorAt :=
  taylorMarginAt BoxTrial.P130Q32b.valid BoxTrial.P130Q32c.valid (s := BoxTrial.TQ130Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ130Q32.target (floorOfK 4000 130 BoxTrial.TQ130Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt130Q32
