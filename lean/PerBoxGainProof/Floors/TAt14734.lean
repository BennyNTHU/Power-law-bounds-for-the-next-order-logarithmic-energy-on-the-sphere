import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14734
namespace BoxTrial.TAt14734
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T14734` (q1) -/
def floorAt : ℚ := 3/125000
theorem marginAt : BoxMarginAt BoxTrial.T14734.target floorAt :=
  taylorMarginAt BoxTrial.T14734.vb BoxTrial.P14734c.valid (s := BoxTrial.T14734.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T14734.target (floorOfK 4000 14734 BoxTrial.T14734.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt14734
