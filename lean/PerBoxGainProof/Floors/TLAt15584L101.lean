import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15584L101
namespace BoxTrial.TLAt15584L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15584L101` (staged quad 2235747940e-15) -/
def floorAt : ℚ := 11/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15584L101.target floorAt :=
  taylorMarginAt BoxTrial.P15584L101b.valid BoxTrial.P15584L101c.valid (s := BoxTrial.TL15584L101.sc) (by decide +kernel)
end BoxTrial.TLAt15584L101
