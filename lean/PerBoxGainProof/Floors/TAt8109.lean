import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8109
namespace BoxTrial.TAt8109
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8109` (q1) -/
def floorAt : ℚ := 21/100000
theorem marginAt : BoxMarginAt BoxTrial.T8109.target floorAt :=
  taylorMarginAt BoxTrial.T8109.vb BoxTrial.P8109c.valid (s := BoxTrial.T8109.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8109.target (floorOfK 4000 8109 BoxTrial.T8109.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8109
