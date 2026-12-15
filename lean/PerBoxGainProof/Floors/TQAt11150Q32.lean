import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ11150Q32
namespace BoxTrial.TQAt11150Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ11150Q32` (staged quad 26869104194e-15) -/
def floorAt : ℚ := 13/500000
theorem marginAt : BoxMarginAt BoxTrial.TQ11150Q32.target floorAt :=
  taylorMarginAt BoxTrial.P11150Q32b.valid BoxTrial.P11150Q32c.valid (s := BoxTrial.TQ11150Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ11150Q32.target (floorOfK 4000 11150 BoxTrial.TQ11150Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt11150Q32
