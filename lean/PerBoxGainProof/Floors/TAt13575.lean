import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13575
namespace BoxTrial.TAt13575
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13575` (q1) -/
def floorAt : ℚ := 1/2500
theorem marginAt : BoxMarginAt BoxTrial.T13575.target floorAt :=
  taylorMarginAt BoxTrial.T13575.vb BoxTrial.P13575c.valid (s := BoxTrial.T13575.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13575.target (floorOfK 4000 13575 BoxTrial.T13575.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13575
