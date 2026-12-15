import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2181
namespace BoxTrial.TAt2181
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2181` (q1) -/
def floorAt : ℚ := 71/10000
theorem marginAt : BoxMarginAt BoxTrial.T2181.target floorAt :=
  taylorMarginAt BoxTrial.T2181.vb BoxTrial.P2181c.valid (s := BoxTrial.T2181.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2181.target (floorOfK 4000 2181 BoxTrial.T2181.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2181
