import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15837L10
namespace BoxTrial.TLAt15837L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15837L10` (staged quad 16112071e-15) -/
def floorAt : ℚ := 1/62500000
theorem marginAt : BoxMarginAt BoxTrial.TL15837L10.target floorAt :=
  taylorMarginAt BoxTrial.P15837L10b.valid BoxTrial.P15837L10c.valid (s := BoxTrial.TL15837L10.sc) (by decide +kernel)
end BoxTrial.TLAt15837L10
