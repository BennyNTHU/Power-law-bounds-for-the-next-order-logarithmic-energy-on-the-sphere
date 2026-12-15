import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10816
namespace BoxTrial.TAt10816
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10816` (q1) -/
def floorAt : ℚ := 13/100000
theorem marginAt : BoxMarginAt BoxTrial.T10816.target floorAt :=
  taylorMarginAt BoxTrial.T10816.vb BoxTrial.P10816c.valid (s := BoxTrial.T10816.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10816.target (floorOfK 4000 10816 BoxTrial.T10816.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10816
