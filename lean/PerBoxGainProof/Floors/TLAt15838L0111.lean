import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15838L0111
namespace BoxTrial.TLAt15838L0111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15838L0111` (staged quad 9303593e-15) -/
def floorAt : ℚ := 93/10000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15838L0111.target floorAt :=
  taylorMarginAt BoxTrial.P15838L0111b.valid BoxTrial.P15838L0111c.valid (s := BoxTrial.TL15838L0111.sc) (by decide +kernel)
end BoxTrial.TLAt15838L0111
