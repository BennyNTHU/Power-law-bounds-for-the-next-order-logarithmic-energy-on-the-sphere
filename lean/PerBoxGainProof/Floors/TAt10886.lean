import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10886
namespace BoxTrial.TAt10886
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10886` (q1) -/
def floorAt : ℚ := 69/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10886.target floorAt :=
  taylorMarginAt BoxTrial.T10886.vb BoxTrial.P10886c.valid (s := BoxTrial.T10886.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10886.target (floorOfK 4000 10886 BoxTrial.T10886.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10886
