import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13569
namespace BoxTrial.TAt13569
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13569` (q1) -/
def floorAt : ℚ := 1/2500
theorem marginAt : BoxMarginAt BoxTrial.T13569.target floorAt :=
  taylorMarginAt BoxTrial.T13569.vb BoxTrial.P13569c.valid (s := BoxTrial.T13569.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13569.target (floorOfK 4000 13569 BoxTrial.T13569.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13569
