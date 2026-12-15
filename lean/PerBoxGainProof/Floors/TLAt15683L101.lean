import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15683L101
namespace BoxTrial.TLAt15683L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15683L101` (staged quad 2539018922e-15) -/
def floorAt : ℚ := 1/400000
theorem marginAt : BoxMarginAt BoxTrial.TL15683L101.target floorAt :=
  taylorMarginAt BoxTrial.P15683L101b.valid BoxTrial.P15683L101c.valid (s := BoxTrial.TL15683L101.sc) (by decide +kernel)
end BoxTrial.TLAt15683L101
