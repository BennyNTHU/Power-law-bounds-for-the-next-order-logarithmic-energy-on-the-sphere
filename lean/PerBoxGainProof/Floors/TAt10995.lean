import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10995
namespace BoxTrial.TAt10995
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10995` (q1) -/
def floorAt : ℚ := 49/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10995.target floorAt :=
  taylorMarginAt BoxTrial.T10995.vb BoxTrial.P10995c.valid (s := BoxTrial.T10995.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10995.target (floorOfK 4000 10995 BoxTrial.T10995.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10995
