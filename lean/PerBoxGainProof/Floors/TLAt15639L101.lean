import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15639L101
namespace BoxTrial.TLAt15639L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15639L101` (staged quad 724654941e-15) -/
def floorAt : ℚ := 9/12500000
theorem marginAt : BoxMarginAt BoxTrial.TL15639L101.target floorAt :=
  taylorMarginAt BoxTrial.P15639L101b.valid BoxTrial.P15639L101c.valid (s := BoxTrial.TL15639L101.sc) (by decide +kernel)
end BoxTrial.TLAt15639L101
