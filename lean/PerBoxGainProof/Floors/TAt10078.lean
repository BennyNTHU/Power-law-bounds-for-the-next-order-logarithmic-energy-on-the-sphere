import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10078
namespace BoxTrial.TAt10078
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10078` (q1) -/
def floorAt : ℚ := 19/50000
theorem marginAt : BoxMarginAt BoxTrial.T10078.target floorAt :=
  taylorMarginAt BoxTrial.T10078.vb BoxTrial.P10078c.valid (s := BoxTrial.T10078.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10078.target (floorOfK 4000 10078 BoxTrial.T10078.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10078
