import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14689
namespace BoxTrial.TAt14689
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T14689` (q1) -/
def floorAt : ℚ := 37/1000000
theorem marginAt : BoxMarginAt BoxTrial.T14689.target floorAt :=
  taylorMarginAt BoxTrial.T14689.vb BoxTrial.P14689c.valid (s := BoxTrial.T14689.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T14689.target (floorOfK 4000 14689 BoxTrial.T14689.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt14689
