import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10797
namespace BoxTrial.TAt10797
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10797` (q1) -/
def floorAt : ℚ := 13/100000
theorem marginAt : BoxMarginAt BoxTrial.T10797.target floorAt :=
  taylorMarginAt BoxTrial.T10797.vb BoxTrial.P10797c.valid (s := BoxTrial.T10797.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10797.target (floorOfK 4000 10797 BoxTrial.T10797.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10797
