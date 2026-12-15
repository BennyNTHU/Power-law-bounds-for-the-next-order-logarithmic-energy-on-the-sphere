import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10756
namespace BoxTrial.TAt10756
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10756` (q1) -/
def floorAt : ℚ := 11/100000
theorem marginAt : BoxMarginAt BoxTrial.T10756.target floorAt :=
  taylorMarginAt BoxTrial.T10756.vb BoxTrial.P10756c.valid (s := BoxTrial.T10756.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10756.target (floorOfK 4000 10756 BoxTrial.T10756.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10756
