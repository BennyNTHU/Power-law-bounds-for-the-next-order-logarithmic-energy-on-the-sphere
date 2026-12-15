import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15787L110
namespace BoxTrial.TLAt15787L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15787L110` (staged quad 256555530e-15) -/
def floorAt : ℚ := 1/4000000
theorem marginAt : BoxMarginAt BoxTrial.TL15787L110.target floorAt :=
  taylorMarginAt BoxTrial.P15787L110b.valid BoxTrial.P15787L110c.valid (s := BoxTrial.TL15787L110.sc) (by decide +kernel)
end BoxTrial.TLAt15787L110
