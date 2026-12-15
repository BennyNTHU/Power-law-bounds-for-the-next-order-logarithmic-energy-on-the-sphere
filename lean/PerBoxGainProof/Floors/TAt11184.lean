import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11184
namespace BoxTrial.TAt11184
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11184` (q1) -/
def floorAt : ℚ := 1/25000
theorem marginAt : BoxMarginAt BoxTrial.T11184.target floorAt :=
  taylorMarginAt BoxTrial.T11184.vb BoxTrial.P11184c.valid (s := BoxTrial.T11184.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11184.target (floorOfK 4000 11184 BoxTrial.T11184.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11184
