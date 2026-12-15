import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15844L1
namespace BoxTrial.TLAt15844L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15844L1` (staged quad 5686441e-15) -/
def floorAt : ℚ := 7/1250000000
theorem marginAt : BoxMarginAt BoxTrial.TL15844L1.target floorAt :=
  taylorMarginAt BoxTrial.P15844L1b.valid BoxTrial.P15844L1c.valid (s := BoxTrial.TL15844L1.sc) (by decide +kernel)
end BoxTrial.TLAt15844L1
