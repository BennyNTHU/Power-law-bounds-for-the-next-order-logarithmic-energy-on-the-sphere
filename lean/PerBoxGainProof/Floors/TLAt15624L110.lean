import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15624L110
namespace BoxTrial.TLAt15624L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15624L110` (staged quad 2961604204e-15) -/
def floorAt : ℚ := 29/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15624L110.target floorAt :=
  taylorMarginAt BoxTrial.P15624L110b.valid BoxTrial.P15624L110c.valid (s := BoxTrial.TL15624L110.sc) (by decide +kernel)
end BoxTrial.TLAt15624L110
