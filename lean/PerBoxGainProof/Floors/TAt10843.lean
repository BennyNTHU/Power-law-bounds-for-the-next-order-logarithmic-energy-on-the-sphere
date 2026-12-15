import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10843
namespace BoxTrial.TAt10843
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10843` (q1) -/
def floorAt : ℚ := 1/10000
theorem marginAt : BoxMarginAt BoxTrial.T10843.target floorAt :=
  taylorMarginAt BoxTrial.T10843.vb BoxTrial.P10843c.valid (s := BoxTrial.T10843.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10843.target (floorOfK 4000 10843 BoxTrial.T10843.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10843
