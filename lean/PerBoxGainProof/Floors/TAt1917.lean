import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.T1917
namespace BoxTrial.TAt1917
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T1917` (q1) -/
def floorAt : ℚ := 1/625
theorem marginAt : BoxMarginAt BoxTrial.T1917.target floorAt :=
  taylorMarginAt BoxTrial.T1917.vb BoxTrial.P1917c.valid (s := BoxTrial.T1917.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T1917.target (floorOfK 4000 1917 BoxTrial.T1917.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt1917
