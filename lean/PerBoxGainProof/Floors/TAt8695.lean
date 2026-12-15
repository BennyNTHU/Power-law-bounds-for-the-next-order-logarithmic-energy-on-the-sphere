import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8695
namespace BoxTrial.TAt8695
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8695` (q1) -/
def floorAt : ℚ := 3/10000
theorem marginAt : BoxMarginAt BoxTrial.T8695.target floorAt :=
  taylorMarginAt BoxTrial.T8695.vb BoxTrial.P8695c.valid (s := BoxTrial.T8695.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8695.target (floorOfK 4000 8695 BoxTrial.T8695.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8695
