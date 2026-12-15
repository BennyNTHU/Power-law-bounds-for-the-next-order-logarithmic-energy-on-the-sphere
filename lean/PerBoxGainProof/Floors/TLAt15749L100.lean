import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15749L100
namespace BoxTrial.TLAt15749L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15749L100` (staged quad 2496823535e-15) -/
def floorAt : ℚ := 3/1250000
theorem marginAt : BoxMarginAt BoxTrial.TL15749L100.target floorAt :=
  taylorMarginAt BoxTrial.P15749L100b.valid BoxTrial.P15749L100c.valid (s := BoxTrial.TL15749L100.sc) (by decide +kernel)
end BoxTrial.TLAt15749L100
