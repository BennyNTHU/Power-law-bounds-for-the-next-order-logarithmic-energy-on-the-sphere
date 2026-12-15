import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15844L0
namespace BoxTrial.TLAt15844L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15844L0` (staged quad 3925145e-15) -/
def floorAt : ℚ := 39/10000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15844L0.target floorAt :=
  taylorMarginAt BoxTrial.P15844L0b.valid BoxTrial.P15844L0c.valid (s := BoxTrial.TL15844L0.sc) (by decide +kernel)
end BoxTrial.TLAt15844L0
