import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15951L011
namespace BoxTrial.TLAt15951L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15951L011` (staged quad 5961678934e-15) -/
def floorAt : ℚ := 59/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15951L011.target floorAt :=
  taylorMarginAt BoxTrial.P15951L011b.valid BoxTrial.P15951L011c.valid (s := BoxTrial.TL15951L011.sc) (by decide +kernel)
end BoxTrial.TLAt15951L011
