import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7856
namespace BoxTrial.TAt7856
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7856` (q1) -/
def floorAt : ℚ := 21/100000
theorem marginAt : BoxMarginAt BoxTrial.T7856.target floorAt :=
  taylorMarginAt BoxTrial.T7856.vb BoxTrial.P7856c.valid (s := BoxTrial.T7856.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7856.target (floorOfK 4000 7856 BoxTrial.T7856.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7856
