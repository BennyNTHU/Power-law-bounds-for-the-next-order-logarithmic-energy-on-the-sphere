import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13686
namespace BoxTrial.TAt13686
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13686` (q1) -/
def floorAt : ℚ := 3/25000
theorem marginAt : BoxMarginAt BoxTrial.T13686.target floorAt :=
  taylorMarginAt BoxTrial.T13686.vb BoxTrial.P13686c.valid (s := BoxTrial.T13686.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13686.target (floorOfK 4000 13686 BoxTrial.T13686.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13686
