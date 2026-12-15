import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14718
namespace BoxTrial.TAt14718
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T14718` (q1) -/
def floorAt : ℚ := 1/62500
theorem marginAt : BoxMarginAt BoxTrial.T14718.target floorAt :=
  taylorMarginAt BoxTrial.T14718.vb BoxTrial.P14718c.valid (s := BoxTrial.T14718.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T14718.target (floorOfK 4000 14718 BoxTrial.T14718.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt14718
