import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15806L101
namespace BoxTrial.TLAt15806L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15806L101` (staged quad 46017405e-15) -/
def floorAt : ℚ := 23/500000000
theorem marginAt : BoxMarginAt BoxTrial.TL15806L101.target floorAt :=
  taylorMarginAt BoxTrial.P15806L101b.valid BoxTrial.P15806L101c.valid (s := BoxTrial.TL15806L101.sc) (by decide +kernel)
end BoxTrial.TLAt15806L101
