import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13554
namespace BoxTrial.TAt13554
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13554` (q1) -/
def floorAt : ℚ := 19/50000
theorem marginAt : BoxMarginAt BoxTrial.T13554.target floorAt :=
  taylorMarginAt BoxTrial.T13554.vb BoxTrial.P13554c.valid (s := BoxTrial.T13554.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13554.target (floorOfK 4000 13554 BoxTrial.T13554.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13554
