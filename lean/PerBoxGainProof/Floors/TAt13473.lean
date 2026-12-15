import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13473
namespace BoxTrial.TAt13473
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13473` (q1) -/
def floorAt : ℚ := 3/5000
theorem marginAt : BoxMarginAt BoxTrial.T13473.target floorAt :=
  taylorMarginAt BoxTrial.T13473.vb BoxTrial.P13473c.valid (s := BoxTrial.T13473.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13473.target (floorOfK 4000 13473 BoxTrial.T13473.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13473
