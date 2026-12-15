import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10652
namespace BoxTrial.TAt10652
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10652` (q1) -/
def floorAt : ℚ := 1/5000
theorem marginAt : BoxMarginAt BoxTrial.T10652.target floorAt :=
  taylorMarginAt BoxTrial.T10652.vb BoxTrial.P10652c.valid (s := BoxTrial.T10652.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10652.target (floorOfK 4000 10652 BoxTrial.T10652.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10652
