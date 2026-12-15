import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15660L101
namespace BoxTrial.TLAt15660L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15660L101` (staged quad 296293445e-15) -/
def floorAt : ℚ := 29/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15660L101.target floorAt :=
  taylorMarginAt BoxTrial.P15660L101b.valid BoxTrial.P15660L101c.valid (s := BoxTrial.TL15660L101.sc) (by decide +kernel)
end BoxTrial.TLAt15660L101
