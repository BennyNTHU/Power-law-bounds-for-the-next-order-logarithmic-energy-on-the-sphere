import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ103Q32
namespace BoxTrial.TQAt103Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ103Q32` (staged quad 10160449976713e-15) -/
def floorAt : ℚ := 1/100
theorem marginAt : BoxMarginAt BoxTrial.TQ103Q32.target floorAt :=
  taylorMarginAt BoxTrial.P103Q32b.valid BoxTrial.P103Q32c.valid (s := BoxTrial.TQ103Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ103Q32.target (floorOfK 4000 103 BoxTrial.TQ103Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt103Q32
