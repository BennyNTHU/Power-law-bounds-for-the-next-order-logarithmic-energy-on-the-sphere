import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15659L011
namespace BoxTrial.TLAt15659L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15659L011` (staged quad 315088861e-15) -/
def floorAt : ℚ := 31/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15659L011.target floorAt :=
  taylorMarginAt BoxTrial.P15659L011b.valid BoxTrial.P15659L011c.valid (s := BoxTrial.TL15659L011.sc) (by decide +kernel)
end BoxTrial.TLAt15659L011
