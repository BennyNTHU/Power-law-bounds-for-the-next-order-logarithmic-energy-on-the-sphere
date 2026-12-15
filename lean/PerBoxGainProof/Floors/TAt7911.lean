import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7911
namespace BoxTrial.TAt7911
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7911` (q1) -/
def floorAt : ℚ := 29/100000
theorem marginAt : BoxMarginAt BoxTrial.T7911.target floorAt :=
  taylorMarginAt BoxTrial.T7911.vb BoxTrial.P7911c.valid (s := BoxTrial.T7911.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7911.target (floorOfK 4000 7911 BoxTrial.T7911.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7911
