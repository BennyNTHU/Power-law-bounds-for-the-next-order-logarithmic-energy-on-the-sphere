import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13704
namespace BoxTrial.TAt13704
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13704` (q1) -/
def floorAt : ℚ := 17/100000
theorem marginAt : BoxMarginAt BoxTrial.T13704.target floorAt :=
  taylorMarginAt BoxTrial.T13704.vb BoxTrial.P13704c.valid (s := BoxTrial.T13704.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13704.target (floorOfK 4000 13704 BoxTrial.T13704.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13704
