import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15652L110
namespace BoxTrial.TLAt15652L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15652L110` (staged quad 71164365e-15) -/
def floorAt : ℚ := 71/1000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15652L110.target floorAt :=
  taylorMarginAt BoxTrial.P15652L110b.valid BoxTrial.P15652L110c.valid (s := BoxTrial.TL15652L110.sc) (by decide +kernel)
end BoxTrial.TLAt15652L110
