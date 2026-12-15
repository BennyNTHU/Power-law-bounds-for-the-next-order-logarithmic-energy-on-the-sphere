import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14809
namespace BoxTrial.TAt14809
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T14809` (q1) -/
def floorAt : ℚ := 3/20000
theorem marginAt : BoxMarginAt BoxTrial.T14809.target floorAt :=
  taylorMarginAt BoxTrial.T14809.vb BoxTrial.P14809c.valid (s := BoxTrial.T14809.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T14809.target (floorOfK 4000 14809 BoxTrial.T14809.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt14809
