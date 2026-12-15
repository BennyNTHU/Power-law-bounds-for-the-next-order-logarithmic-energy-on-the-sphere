import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11469L10
namespace BoxTrial.TLAt11469L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11469L10` (staged quad 11456108462e-15) -/
def floorAt : ℚ := 11/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11469L10.target floorAt :=
  taylorMarginAt BoxTrial.P11469L10b.valid BoxTrial.P11469L10c.valid (s := BoxTrial.TL11469L10.sc) (by decide +kernel)
end BoxTrial.TLAt11469L10
