import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10769
namespace BoxTrial.TAt10769
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10769` (q1) -/
def floorAt : ℚ := 1/4000
theorem marginAt : BoxMarginAt BoxTrial.T10769.target floorAt :=
  taylorMarginAt BoxTrial.T10769.vb BoxTrial.P10769c.valid (s := BoxTrial.T10769.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10769.target (floorOfK 4000 10769 BoxTrial.T10769.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10769
