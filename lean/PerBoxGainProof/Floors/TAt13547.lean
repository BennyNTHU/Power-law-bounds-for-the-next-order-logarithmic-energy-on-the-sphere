import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13547
namespace BoxTrial.TAt13547
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13547` (q1) -/
def floorAt : ℚ := 19/50000
theorem marginAt : BoxMarginAt BoxTrial.T13547.target floorAt :=
  taylorMarginAt BoxTrial.T13547.vb BoxTrial.P13547c.valid (s := BoxTrial.T13547.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13547.target (floorOfK 4000 13547 BoxTrial.T13547.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13547
