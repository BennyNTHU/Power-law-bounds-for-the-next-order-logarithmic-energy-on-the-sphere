import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7860
namespace BoxTrial.TAt7860
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7860` (q1) -/
def floorAt : ℚ := 7/25000
theorem marginAt : BoxMarginAt BoxTrial.T7860.target floorAt :=
  taylorMarginAt BoxTrial.T7860.vb BoxTrial.P7860c.valid (s := BoxTrial.T7860.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7860.target (floorOfK 4000 7860 BoxTrial.T7860.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7860
