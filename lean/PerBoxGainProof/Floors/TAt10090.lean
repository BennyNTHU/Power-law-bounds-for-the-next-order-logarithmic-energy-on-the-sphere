import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10090
namespace BoxTrial.TAt10090
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10090` (q1) -/
def floorAt : ℚ := 53/100000
theorem marginAt : BoxMarginAt BoxTrial.T10090.target floorAt :=
  taylorMarginAt BoxTrial.T10090.vb BoxTrial.P10090c.valid (s := BoxTrial.T10090.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10090.target (floorOfK 4000 10090 BoxTrial.T10090.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10090
