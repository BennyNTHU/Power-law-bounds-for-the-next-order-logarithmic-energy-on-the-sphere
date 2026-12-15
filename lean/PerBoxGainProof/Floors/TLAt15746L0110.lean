import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15746L0110
namespace BoxTrial.TLAt15746L0110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15746L0110` (staged quad 700771803e-15) -/
def floorAt : ℚ := 7/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15746L0110.target floorAt :=
  taylorMarginAt BoxTrial.P15746L0110b.valid BoxTrial.P15746L0110c.valid (s := BoxTrial.TL15746L0110.sc) (by decide +kernel)
end BoxTrial.TLAt15746L0110
