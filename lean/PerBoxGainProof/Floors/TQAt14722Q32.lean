import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.QMBoxes.TQ14722Q32
namespace BoxTrial.TQAt14722Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TQ14722Q32` (staged quad 99964722412e-15) -/
def floorAt : ℚ := 99/1000000
theorem marginAt : BoxMarginAt BoxTrial.TQ14722Q32.target floorAt :=
  taylorMarginAt BoxTrial.P14722Q32b.valid BoxTrial.P14722Q32c.valid (s := BoxTrial.TQ14722Q32.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.TQ14722Q32.target (floorOfK 4000 14722 BoxTrial.TQ14722Q32.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TQAt14722Q32
