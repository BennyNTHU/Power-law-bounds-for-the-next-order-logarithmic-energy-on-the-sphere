import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15616L10
namespace BoxTrial.TLAt15616L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15616L10` (staged quad 658492147e-15) -/
def floorAt : ℚ := 13/20000000
theorem marginAt : BoxMarginAt BoxTrial.TL15616L10.target floorAt :=
  taylorMarginAt BoxTrial.P15616L10b.valid BoxTrial.P15616L10c.valid (s := BoxTrial.TL15616L10.sc) (by decide +kernel)
end BoxTrial.TLAt15616L10
