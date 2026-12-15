import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10740
namespace BoxTrial.TAt10740
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10740` (q1) -/
def floorAt : ℚ := 11/100000
theorem marginAt : BoxMarginAt BoxTrial.T10740.target floorAt :=
  taylorMarginAt BoxTrial.T10740.vb BoxTrial.P10740c.valid (s := BoxTrial.T10740.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10740.target (floorOfK 4000 10740 BoxTrial.T10740.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10740
