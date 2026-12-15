import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13584
namespace BoxTrial.TAt13584
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13584` (q1) -/
def floorAt : ℚ := 31/100000
theorem marginAt : BoxMarginAt BoxTrial.T13584.target floorAt :=
  taylorMarginAt BoxTrial.T13584.vb BoxTrial.P13584c.valid (s := BoxTrial.T13584.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13584.target (floorOfK 4000 13584 BoxTrial.T13584.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13584
