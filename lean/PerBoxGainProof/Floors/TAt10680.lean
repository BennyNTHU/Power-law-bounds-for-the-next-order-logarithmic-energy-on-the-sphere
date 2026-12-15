import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10680
namespace BoxTrial.TAt10680
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10680` (q1) -/
def floorAt : ℚ := 63/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10680.target floorAt :=
  taylorMarginAt BoxTrial.T10680.vb BoxTrial.P10680c.valid (s := BoxTrial.T10680.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10680.target (floorOfK 4000 10680 BoxTrial.T10680.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10680
