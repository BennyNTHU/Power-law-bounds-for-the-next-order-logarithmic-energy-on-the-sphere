import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11164
namespace BoxTrial.TAt11164
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11164` (q1) -/
def floorAt : ℚ := 1/15625
theorem marginAt : BoxMarginAt BoxTrial.T11164.target floorAt :=
  taylorMarginAt BoxTrial.T11164.vb BoxTrial.P11164c.valid (s := BoxTrial.T11164.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11164.target (floorOfK 4000 11164 BoxTrial.T11164.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11164
