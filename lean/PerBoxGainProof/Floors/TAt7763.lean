import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7763
namespace BoxTrial.TAt7763
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7763` (q1) -/
def floorAt : ℚ := 19/100000
theorem marginAt : BoxMarginAt BoxTrial.T7763.target floorAt :=
  taylorMarginAt BoxTrial.T7763.vb BoxTrial.P7763c.valid (s := BoxTrial.T7763.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7763.target (floorOfK 4000 7763 BoxTrial.T7763.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7763
