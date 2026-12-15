import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10990
namespace BoxTrial.TAt10990
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10990` (q1) -/
def floorAt : ℚ := 51/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10990.target floorAt :=
  taylorMarginAt BoxTrial.T10990.vb BoxTrial.P10990c.valid (s := BoxTrial.T10990.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10990.target (floorOfK 4000 10990 BoxTrial.T10990.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10990
