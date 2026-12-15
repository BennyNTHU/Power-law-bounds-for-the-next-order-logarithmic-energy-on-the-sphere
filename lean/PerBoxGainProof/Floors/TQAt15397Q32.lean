import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ15397Q32
namespace BoxTrial.TQAt15397Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ15397Q32` (staged quad 7135073769e-15) -/
def floorAt : ℚ := 71/10000000
theorem marginAt : BoxMarginAt BoxTrial.TQ15397Q32.target floorAt :=
  taylorMarginAt BoxTrial.P15397Q32b.valid BoxTrial.P15397Q32c.valid (s := BoxTrial.TQ15397Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ15397Q32.target (floorOfK 4000 15397 BoxTrial.TQ15397Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt15397Q32
