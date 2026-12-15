import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15838L0110
namespace BoxTrial.TLAt15838L0110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15838L0110` (staged quad 7557003e-15) -/
def floorAt : ℚ := 3/400000000
theorem marginAt : BoxMarginAt BoxTrial.TL15838L0110.target floorAt :=
  taylorMarginAt BoxTrial.P15838L0110b.valid BoxTrial.P15838L0110c.valid (s := BoxTrial.TL15838L0110.sc) (by decide +kernel)
end BoxTrial.TLAt15838L0110
