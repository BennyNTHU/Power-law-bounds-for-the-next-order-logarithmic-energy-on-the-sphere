import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11214
namespace BoxTrial.TAt11214
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11214` (q1) -/
def floorAt : ℚ := 21/1000000
theorem marginAt : BoxMarginAt BoxTrial.T11214.target floorAt :=
  taylorMarginAt BoxTrial.T11214.vb BoxTrial.P11214c.valid (s := BoxTrial.T11214.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11214.target (floorOfK 4000 11214 BoxTrial.T11214.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11214
