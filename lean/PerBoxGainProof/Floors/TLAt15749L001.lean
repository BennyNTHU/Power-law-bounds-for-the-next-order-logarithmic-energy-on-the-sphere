import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15749L001
namespace BoxTrial.TLAt15749L001
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15749L001` (staged quad 1361024749e-15) -/
def floorAt : ℚ := 13/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15749L001.target floorAt :=
  taylorMarginAt BoxTrial.P15749L001b.valid BoxTrial.P15749L001c.valid (s := BoxTrial.TL15749L001.sc) (by decide +kernel)
end BoxTrial.TLAt15749L001
