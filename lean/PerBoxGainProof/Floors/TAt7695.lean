import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7695
namespace BoxTrial.TAt7695
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7695` (q1) -/
def floorAt : ℚ := 39/100000
theorem marginAt : BoxMarginAt BoxTrial.T7695.target floorAt :=
  taylorMarginAt BoxTrial.T7695.vb BoxTrial.P7695c.valid (s := BoxTrial.T7695.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7695.target (floorOfK 4000 7695 BoxTrial.T7695.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7695
