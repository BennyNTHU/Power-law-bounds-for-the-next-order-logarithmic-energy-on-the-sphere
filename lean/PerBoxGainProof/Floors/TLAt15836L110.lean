import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15836L110
namespace BoxTrial.TLAt15836L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15836L110` (staged quad 14449310e-15) -/
def floorAt : ℚ := 7/500000000
theorem marginAt : BoxMarginAt BoxTrial.TL15836L110.target floorAt :=
  taylorMarginAt BoxTrial.P15836L110b.valid BoxTrial.P15836L110c.valid (s := BoxTrial.TL15836L110.sc) (by decide +kernel)
end BoxTrial.TLAt15836L110
