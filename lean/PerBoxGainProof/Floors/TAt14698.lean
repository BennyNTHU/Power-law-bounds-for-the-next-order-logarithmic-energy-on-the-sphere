import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14698
namespace BoxTrial.TAt14698
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T14698` (q1) -/
def floorAt : ℚ := 19/1000000
theorem marginAt : BoxMarginAt BoxTrial.T14698.target floorAt :=
  taylorMarginAt BoxTrial.T14698.vb BoxTrial.P14698c.valid (s := BoxTrial.T14698.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T14698.target (floorOfK 4000 14698 BoxTrial.T14698.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt14698
