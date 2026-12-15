import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15621L01
namespace BoxTrial.TLAt15621L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15621L01` (staged quad 767933151e-15) -/
def floorAt : ℚ := 19/25000000
theorem marginAt : BoxMarginAt BoxTrial.TL15621L01.target floorAt :=
  taylorMarginAt BoxTrial.P15621L01b.valid BoxTrial.P15621L01c.valid (s := BoxTrial.TL15621L01.sc) (by decide +kernel)
end BoxTrial.TLAt15621L01
