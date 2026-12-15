import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ16100Q32
namespace BoxTrial.TQAt16100Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ16100Q32` (staged quad 88050675458e-15) -/
def floorAt : ℚ := 11/125000
theorem marginAt : BoxMarginAt BoxTrial.TQ16100Q32.target floorAt :=
  taylorMarginAt BoxTrial.P16100Q32b.valid BoxTrial.P16100Q32c.valid (s := BoxTrial.TQ16100Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ16100Q32.target (floorOfK 4000 16100 BoxTrial.TQ16100Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt16100Q32
