import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2177
namespace BoxTrial.TAt2177
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2177` (q1) -/
def floorAt : ℚ := 11/1000
theorem marginAt : BoxMarginAt BoxTrial.T2177.target floorAt :=
  taylorMarginAt BoxTrial.T2177.vb BoxTrial.P2177c.valid (s := BoxTrial.T2177.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2177.target (floorOfK 4000 2177 BoxTrial.T2177.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2177
