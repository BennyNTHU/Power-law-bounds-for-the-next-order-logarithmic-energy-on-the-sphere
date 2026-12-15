import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13642
namespace BoxTrial.TAt13642
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13642` (q1) -/
def floorAt : ℚ := 27/100000
theorem marginAt : BoxMarginAt BoxTrial.T13642.target floorAt :=
  taylorMarginAt BoxTrial.T13642.vb BoxTrial.P13642c.valid (s := BoxTrial.T13642.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13642.target (floorOfK 4000 13642 BoxTrial.T13642.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13642
