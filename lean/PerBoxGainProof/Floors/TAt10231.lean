import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10231
namespace BoxTrial.TAt10231
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10231` (q1) -/
def floorAt : ℚ := 17/50000
theorem marginAt : BoxMarginAt BoxTrial.T10231.target floorAt :=
  taylorMarginAt BoxTrial.T10231.vb BoxTrial.P10231c.valid (s := BoxTrial.T10231.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10231.target (floorOfK 4000 10231 BoxTrial.T10231.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10231
