import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15624L100
namespace BoxTrial.TLAt15624L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15624L100` (staged quad 2466338036e-15) -/
def floorAt : ℚ := 3/1250000
theorem marginAt : BoxMarginAt BoxTrial.TL15624L100.target floorAt :=
  taylorMarginAt BoxTrial.P15624L100b.valid BoxTrial.P15624L100c.valid (s := BoxTrial.TL15624L100.sc) (by decide +kernel)
end BoxTrial.TLAt15624L100
