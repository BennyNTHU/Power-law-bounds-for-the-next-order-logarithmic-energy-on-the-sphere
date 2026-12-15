import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10132
namespace BoxTrial.TAt10132
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10132` (q1) -/
def floorAt : ℚ := 7/20000
theorem marginAt : BoxMarginAt BoxTrial.T10132.target floorAt :=
  taylorMarginAt BoxTrial.T10132.vb BoxTrial.P10132c.valid (s := BoxTrial.T10132.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10132.target (floorOfK 4000 10132 BoxTrial.T10132.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10132
