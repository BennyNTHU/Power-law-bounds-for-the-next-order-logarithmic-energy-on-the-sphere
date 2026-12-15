import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10824
namespace BoxTrial.TAt10824
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10824` (q1) -/
def floorAt : ℚ := 19/100000
theorem marginAt : BoxMarginAt BoxTrial.T10824.target floorAt :=
  taylorMarginAt BoxTrial.T10824.vb BoxTrial.P10824c.valid (s := BoxTrial.T10824.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10824.target (floorOfK 4000 10824 BoxTrial.T10824.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10824
