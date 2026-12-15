import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15630L10
namespace BoxTrial.TLAt15630L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15630L10` (staged quad 854478457e-15) -/
def floorAt : ℚ := 17/20000000
theorem marginAt : BoxMarginAt BoxTrial.TL15630L10.target floorAt :=
  taylorMarginAt BoxTrial.P15630L10b.valid BoxTrial.P15630L10c.valid (s := BoxTrial.TL15630L10.sc) (by decide +kernel)
end BoxTrial.TLAt15630L10
