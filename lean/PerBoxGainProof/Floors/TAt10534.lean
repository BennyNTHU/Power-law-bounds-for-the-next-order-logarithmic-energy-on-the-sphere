import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10534
namespace BoxTrial.TAt10534
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10534` (q1) -/
def floorAt : ℚ := 3/20000
theorem marginAt : BoxMarginAt BoxTrial.T10534.target floorAt :=
  taylorMarginAt BoxTrial.T10534.vb BoxTrial.P10534c.valid (s := BoxTrial.T10534.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10534.target (floorOfK 4000 10534 BoxTrial.T10534.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10534
