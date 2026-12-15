import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15807L110
namespace BoxTrial.TLAt15807L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15807L110` (staged quad 64145740e-15) -/
def floorAt : ℚ := 1/15625000
theorem marginAt : BoxMarginAt BoxTrial.TL15807L110.target floorAt :=
  taylorMarginAt BoxTrial.P15807L110b.valid BoxTrial.P15807L110c.valid (s := BoxTrial.TL15807L110.sc) (by decide +kernel)
end BoxTrial.TLAt15807L110
