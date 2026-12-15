import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15618L11
namespace BoxTrial.TLAt15618L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15618L11` (staged quad 247545694e-15) -/
def floorAt : ℚ := 3/12500000
theorem marginAt : BoxMarginAt BoxTrial.TL15618L11.target floorAt :=
  taylorMarginAt BoxTrial.P15618L11b.valid BoxTrial.P15618L11c.valid (s := BoxTrial.TL15618L11.sc) (by decide +kernel)
end BoxTrial.TLAt15618L11
