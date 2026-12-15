import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15619L0110
namespace BoxTrial.TLAt15619L0110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15619L0110` (staged quad 88089463e-15) -/
def floorAt : ℚ := 11/125000000
theorem marginAt : BoxMarginAt BoxTrial.TL15619L0110.target floorAt :=
  taylorMarginAt BoxTrial.P15619L0110b.valid BoxTrial.P15619L0110c.valid (s := BoxTrial.TL15619L0110.sc) (by decide +kernel)
end BoxTrial.TLAt15619L0110
