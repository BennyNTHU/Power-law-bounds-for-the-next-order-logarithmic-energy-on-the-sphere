import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11204
namespace BoxTrial.TAt11204
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11204` (q1) -/
def floorAt : ℚ := 41/1000000
theorem marginAt : BoxMarginAt BoxTrial.T11204.target floorAt :=
  taylorMarginAt BoxTrial.T11204.vb BoxTrial.P11204c.valid (s := BoxTrial.T11204.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11204.target (floorOfK 4000 11204 BoxTrial.T11204.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11204
