import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13649
namespace BoxTrial.TAt13649
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13649` (q1) -/
def floorAt : ℚ := 27/100000
theorem marginAt : BoxMarginAt BoxTrial.T13649.target floorAt :=
  taylorMarginAt BoxTrial.T13649.vb BoxTrial.P13649c.valid (s := BoxTrial.T13649.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13649.target (floorOfK 4000 13649 BoxTrial.T13649.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13649
