import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11688
namespace BoxTrial.TAt11688
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11688` (q1) -/
def floorAt : ℚ := 3/20000
theorem marginAt : BoxMarginAt BoxTrial.T11688.target floorAt :=
  taylorMarginAt BoxTrial.T11688.vb BoxTrial.P11688c.valid (s := BoxTrial.T11688.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11688.target (floorOfK 4000 11688 BoxTrial.T11688.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11688
