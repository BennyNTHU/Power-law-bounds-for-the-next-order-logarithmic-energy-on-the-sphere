import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11180
namespace BoxTrial.TAt11180
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11180` (q1) -/
def floorAt : ℚ := 27/500000
theorem marginAt : BoxMarginAt BoxTrial.T11180.target floorAt :=
  taylorMarginAt BoxTrial.T11180.vb BoxTrial.P11180c.valid (s := BoxTrial.T11180.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11180.target (floorOfK 4000 11180 BoxTrial.T11180.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11180
