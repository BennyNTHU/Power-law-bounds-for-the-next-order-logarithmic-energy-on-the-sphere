import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11226
namespace BoxTrial.TAt11226
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11226` (q1) -/
def floorAt : ℚ := 11/250000
theorem marginAt : BoxMarginAt BoxTrial.T11226.target floorAt :=
  taylorMarginAt BoxTrial.T11226.vb BoxTrial.P11226c.valid (s := BoxTrial.T11226.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11226.target (floorOfK 4000 11226 BoxTrial.T11226.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11226
