import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10987
namespace BoxTrial.TAt10987
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10987` (q1) -/
def floorAt : ℚ := 47/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10987.target floorAt :=
  taylorMarginAt BoxTrial.T10987.vb BoxTrial.P10987c.valid (s := BoxTrial.T10987.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10987.target (floorOfK 4000 10987 BoxTrial.T10987.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10987
