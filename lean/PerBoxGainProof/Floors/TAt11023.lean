import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11023
namespace BoxTrial.TAt11023
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11023` (q1) -/
def floorAt : ℚ := 1/25000
theorem marginAt : BoxMarginAt BoxTrial.T11023.target floorAt :=
  taylorMarginAt BoxTrial.T11023.vb BoxTrial.P11023c.valid (s := BoxTrial.T11023.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11023.target (floorOfK 4000 11023 BoxTrial.T11023.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11023
