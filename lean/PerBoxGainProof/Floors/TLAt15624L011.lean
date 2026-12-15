import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15624L011
namespace BoxTrial.TLAt15624L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15624L011` (staged quad 2806545398e-15) -/
def floorAt : ℚ := 7/2500000
theorem marginAt : BoxMarginAt BoxTrial.TL15624L011.target floorAt :=
  taylorMarginAt BoxTrial.P15624L011b.valid BoxTrial.P15624L011c.valid (s := BoxTrial.TL15624L011.sc) (by decide +kernel)
end BoxTrial.TLAt15624L011
