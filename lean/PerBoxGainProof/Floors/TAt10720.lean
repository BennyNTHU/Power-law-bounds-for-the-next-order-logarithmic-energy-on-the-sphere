import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10720
namespace BoxTrial.TAt10720
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10720` (q1) -/
def floorAt : ℚ := 27/100000
theorem marginAt : BoxMarginAt BoxTrial.T10720.target floorAt :=
  taylorMarginAt BoxTrial.T10720.vb BoxTrial.P10720c.valid (s := BoxTrial.T10720.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10720.target (floorOfK 4000 10720 BoxTrial.T10720.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10720
