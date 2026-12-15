import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ16074Q32
namespace BoxTrial.TQAt16074Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ16074Q32` (staged quad 99615645685e-15) -/
def floorAt : ℚ := 99/1000000
theorem marginAt : BoxMarginAt BoxTrial.TQ16074Q32.target floorAt :=
  taylorMarginAt BoxTrial.P16074Q32b.valid BoxTrial.P16074Q32c.valid (s := BoxTrial.TQ16074Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ16074Q32.target (floorOfK 4000 16074 BoxTrial.TQ16074Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt16074Q32
