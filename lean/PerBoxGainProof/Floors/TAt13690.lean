import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13690
namespace BoxTrial.TAt13690
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13690` (q1) -/
def floorAt : ℚ := 11/50000
theorem marginAt : BoxMarginAt BoxTrial.T13690.target floorAt :=
  taylorMarginAt BoxTrial.T13690.vb BoxTrial.P13690c.valid (s := BoxTrial.T13690.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13690.target (floorOfK 4000 13690 BoxTrial.T13690.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13690
