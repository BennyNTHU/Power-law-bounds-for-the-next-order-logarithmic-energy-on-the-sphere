import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.T1918
namespace BoxTrial.TAt1918
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T1918` (q1) -/
def floorAt : ℚ := 19/25000
theorem marginAt : BoxMarginAt BoxTrial.T1918.target floorAt :=
  taylorMarginAt BoxTrial.T1918.vb BoxTrial.P1918c.valid (s := BoxTrial.T1918.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T1918.target (floorOfK 4000 1918 BoxTrial.T1918.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt1918
