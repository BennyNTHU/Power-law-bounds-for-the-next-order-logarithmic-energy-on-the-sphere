import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14748
namespace BoxTrial.TAt14748
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T14748` (q1) -/
def floorAt : ℚ := 79/10000000
theorem marginAt : BoxMarginAt BoxTrial.T14748.target floorAt :=
  taylorMarginAt BoxTrial.T14748.vb BoxTrial.P14748c.valid (s := BoxTrial.T14748.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T14748.target (floorOfK 4000 14748 BoxTrial.T14748.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt14748
