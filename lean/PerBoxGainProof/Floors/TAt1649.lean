import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.T1649
namespace BoxTrial.TAt1649
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T1649` (q1) -/
def floorAt : ℚ := 49/10000
theorem marginAt : BoxMarginAt BoxTrial.T1649.target floorAt :=
  taylorMarginAt BoxTrial.T1649.vb BoxTrial.P1649c.valid (s := BoxTrial.T1649.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T1649.target (floorOfK 4000 1649 BoxTrial.T1649.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt1649
