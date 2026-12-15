import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10887
namespace BoxTrial.TAt10887
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10887` (q1) -/
def floorAt : ℚ := 39/500000
theorem marginAt : BoxMarginAt BoxTrial.T10887.target floorAt :=
  taylorMarginAt BoxTrial.T10887.vb BoxTrial.P10887c.valid (s := BoxTrial.T10887.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10887.target (floorOfK 4000 10887 BoxTrial.T10887.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10887
