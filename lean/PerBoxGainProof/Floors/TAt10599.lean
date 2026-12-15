import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10599
namespace BoxTrial.TAt10599
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10599` (q1) -/
def floorAt : ℚ := 31/500000
theorem marginAt : BoxMarginAt BoxTrial.T10599.target floorAt :=
  taylorMarginAt BoxTrial.T10599.vb BoxTrial.P10599c.valid (s := BoxTrial.T10599.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10599.target (floorOfK 4000 10599 BoxTrial.T10599.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10599
