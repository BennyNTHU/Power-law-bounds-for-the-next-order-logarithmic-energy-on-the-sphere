import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11157
namespace BoxTrial.TAt11157
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11157` (q1) -/
def floorAt : ℚ := 93/1000000
theorem marginAt : BoxMarginAt BoxTrial.T11157.target floorAt :=
  taylorMarginAt BoxTrial.T11157.vb BoxTrial.P11157c.valid (s := BoxTrial.T11157.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11157.target (floorOfK 4000 11157 BoxTrial.T11157.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11157
