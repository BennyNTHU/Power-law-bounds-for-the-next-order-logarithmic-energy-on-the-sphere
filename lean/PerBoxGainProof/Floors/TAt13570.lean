import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13570
namespace BoxTrial.TAt13570
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13570` (q1) -/
def floorAt : ℚ := 9/25000
theorem marginAt : BoxMarginAt BoxTrial.T13570.target floorAt :=
  taylorMarginAt BoxTrial.T13570.vb BoxTrial.P13570c.valid (s := BoxTrial.T13570.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13570.target (floorOfK 4000 13570 BoxTrial.T13570.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13570
