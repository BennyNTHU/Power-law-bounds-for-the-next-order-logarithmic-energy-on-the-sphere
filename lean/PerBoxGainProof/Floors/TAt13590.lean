import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13590
namespace BoxTrial.TAt13590
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13590` (q1) -/
def floorAt : ℚ := 51/100000
theorem marginAt : BoxMarginAt BoxTrial.T13590.target floorAt :=
  taylorMarginAt BoxTrial.T13590.vb BoxTrial.P13590c.valid (s := BoxTrial.T13590.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13590.target (floorOfK 4000 13590 BoxTrial.T13590.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13590
