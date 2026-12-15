import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7764
namespace BoxTrial.TAt7764
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7764` (q1) -/
def floorAt : ℚ := 13/100000
theorem marginAt : BoxMarginAt BoxTrial.T7764.target floorAt :=
  taylorMarginAt BoxTrial.T7764.vb BoxTrial.P7764c.valid (s := BoxTrial.T7764.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7764.target (floorOfK 4000 7764 BoxTrial.T7764.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7764
