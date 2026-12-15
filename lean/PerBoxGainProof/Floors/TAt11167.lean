import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11167
namespace BoxTrial.TAt11167
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11167` (q1) -/
def floorAt : ℚ := 3/25000
theorem marginAt : BoxMarginAt BoxTrial.T11167.target floorAt :=
  taylorMarginAt BoxTrial.T11167.vb BoxTrial.P11167c.valid (s := BoxTrial.T11167.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11167.target (floorOfK 4000 11167 BoxTrial.T11167.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11167
