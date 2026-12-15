import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10729
namespace BoxTrial.TAt10729
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10729` (q1) -/
def floorAt : ℚ := 7/50000
theorem marginAt : BoxMarginAt BoxTrial.T10729.target floorAt :=
  taylorMarginAt BoxTrial.T10729.vb BoxTrial.P10729c.valid (s := BoxTrial.T10729.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10729.target (floorOfK 4000 10729 BoxTrial.T10729.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10729
