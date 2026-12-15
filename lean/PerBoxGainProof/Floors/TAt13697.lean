import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13697
namespace BoxTrial.TAt13697
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13697` (q1) -/
def floorAt : ℚ := 7/50000
theorem marginAt : BoxMarginAt BoxTrial.T13697.target floorAt :=
  taylorMarginAt BoxTrial.T13697.vb BoxTrial.P13697c.valid (s := BoxTrial.T13697.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13697.target (floorOfK 4000 13697 BoxTrial.T13697.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13697
