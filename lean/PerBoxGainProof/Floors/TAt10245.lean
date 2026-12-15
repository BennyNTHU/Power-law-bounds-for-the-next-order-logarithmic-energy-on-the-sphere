import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10245
namespace BoxTrial.TAt10245
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10245` (q1) -/
def floorAt : ℚ := 19/50000
theorem marginAt : BoxMarginAt BoxTrial.T10245.target floorAt :=
  taylorMarginAt BoxTrial.T10245.vb BoxTrial.P10245c.valid (s := BoxTrial.T10245.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10245.target (floorOfK 4000 10245 BoxTrial.T10245.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10245
