import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10663
namespace BoxTrial.TAt10663
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10663` (q1) -/
def floorAt : ℚ := 11/50000
theorem marginAt : BoxMarginAt BoxTrial.T10663.target floorAt :=
  taylorMarginAt BoxTrial.T10663.vb BoxTrial.P10663c.valid (s := BoxTrial.T10663.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10663.target (floorOfK 4000 10663 BoxTrial.T10663.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10663
