import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10744
namespace BoxTrial.TAt10744
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10744` (q1) -/
def floorAt : ℚ := 93/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10744.target floorAt :=
  taylorMarginAt BoxTrial.T10744.vb BoxTrial.P10744c.valid (s := BoxTrial.T10744.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10744.target (floorOfK 4000 10744 BoxTrial.T10744.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10744
