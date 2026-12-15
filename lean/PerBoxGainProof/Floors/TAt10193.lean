import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10193
namespace BoxTrial.TAt10193
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10193` (q1) -/
def floorAt : ℚ := 9/50000
theorem marginAt : BoxMarginAt BoxTrial.T10193.target floorAt :=
  taylorMarginAt BoxTrial.T10193.vb BoxTrial.P10193c.valid (s := BoxTrial.T10193.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10193.target (floorOfK 4000 10193 BoxTrial.T10193.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10193
