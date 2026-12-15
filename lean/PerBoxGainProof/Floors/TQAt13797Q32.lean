import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ13797Q32
namespace BoxTrial.TQAt13797Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ13797Q32` (staged quad 31713909182e-15) -/
def floorAt : ℚ := 31/1000000
theorem marginAt : BoxMarginAt BoxTrial.TQ13797Q32.target floorAt :=
  taylorMarginAt BoxTrial.P13797Q32b.valid BoxTrial.P13797Q32c.valid (s := BoxTrial.TQ13797Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ13797Q32.target (floorOfK 4000 13797 BoxTrial.TQ13797Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt13797Q32
