import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15670L1110
namespace BoxTrial.TLAt15670L1110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15670L1110` (staged quad 474837241e-15) -/
def floorAt : ℚ := 47/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15670L1110.target floorAt :=
  taylorMarginAt BoxTrial.P15670L1110b.valid BoxTrial.P15670L1110c.valid (s := BoxTrial.TL15670L1110.sc) (by decide +kernel)
end BoxTrial.TLAt15670L1110
