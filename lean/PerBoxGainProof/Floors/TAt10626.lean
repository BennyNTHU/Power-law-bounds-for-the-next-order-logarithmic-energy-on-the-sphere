import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10626
namespace BoxTrial.TAt10626
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10626` (q1) -/
def floorAt : ℚ := 27/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10626.target floorAt :=
  taylorMarginAt BoxTrial.T10626.vb BoxTrial.P10626c.valid (s := BoxTrial.T10626.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10626.target (floorOfK 4000 10626 BoxTrial.T10626.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10626
