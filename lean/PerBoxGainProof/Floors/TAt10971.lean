import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10971
namespace BoxTrial.TAt10971
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10971` (q1) -/
def floorAt : ℚ := 19/500000
theorem marginAt : BoxMarginAt BoxTrial.T10971.target floorAt :=
  taylorMarginAt BoxTrial.T10971.vb BoxTrial.P10971c.valid (s := BoxTrial.T10971.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10971.target (floorOfK 4000 10971 BoxTrial.T10971.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10971
