import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10252
namespace BoxTrial.TAt10252
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10252` (q1) -/
def floorAt : ℚ := 23/100000
theorem marginAt : BoxMarginAt BoxTrial.T10252.target floorAt :=
  taylorMarginAt BoxTrial.T10252.vb BoxTrial.P10252c.valid (s := BoxTrial.T10252.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10252.target (floorOfK 4000 10252 BoxTrial.T10252.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10252
