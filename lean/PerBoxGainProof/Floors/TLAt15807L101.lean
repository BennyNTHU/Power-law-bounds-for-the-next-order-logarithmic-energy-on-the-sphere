import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15807L101
namespace BoxTrial.TLAt15807L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15807L101` (staged quad 26776259e-15) -/
def floorAt : ℚ := 13/500000000
theorem marginAt : BoxMarginAt BoxTrial.TL15807L101.target floorAt :=
  taylorMarginAt BoxTrial.P15807L101b.valid BoxTrial.P15807L101c.valid (s := BoxTrial.TL15807L101.sc) (by decide +kernel)
end BoxTrial.TLAt15807L101
