import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10809
namespace BoxTrial.TAt10809
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10809` (q1) -/
def floorAt : ℚ := 7/50000
theorem marginAt : BoxMarginAt BoxTrial.T10809.target floorAt :=
  taylorMarginAt BoxTrial.T10809.vb BoxTrial.P10809c.valid (s := BoxTrial.T10809.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10809.target (floorOfK 4000 10809 BoxTrial.T10809.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10809
