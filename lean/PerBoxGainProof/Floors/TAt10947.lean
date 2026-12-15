import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10947
namespace BoxTrial.TAt10947
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10947` (q1) -/
def floorAt : ℚ := 1/4000
theorem marginAt : BoxMarginAt BoxTrial.T10947.target floorAt :=
  taylorMarginAt BoxTrial.T10947.vb BoxTrial.P10947c.valid (s := BoxTrial.T10947.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10947.target (floorOfK 4000 10947 BoxTrial.T10947.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10947
