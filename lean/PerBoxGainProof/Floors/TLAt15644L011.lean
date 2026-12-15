import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15644L011
namespace BoxTrial.TLAt15644L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15644L011` (staged quad 296542931e-15) -/
def floorAt : ℚ := 29/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15644L011.target floorAt :=
  taylorMarginAt BoxTrial.P15644L011b.valid BoxTrial.P15644L011c.valid (s := BoxTrial.TL15644L011.sc) (by decide +kernel)
end BoxTrial.TLAt15644L011
