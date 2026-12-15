import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15838L1100
namespace BoxTrial.TLAt15838L1100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15838L1100` (staged quad 12073785e-15) -/
def floorAt : ℚ := 3/250000000
theorem marginAt : BoxMarginAt BoxTrial.TL15838L1100.target floorAt :=
  taylorMarginAt BoxTrial.P15838L1100b.valid BoxTrial.P15838L1100c.valid (s := BoxTrial.TL15838L1100.sc) (by decide +kernel)
end BoxTrial.TLAt15838L1100
