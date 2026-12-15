import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15622L001
namespace BoxTrial.TLAt15622L001
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15622L001` (staged quad 342720698e-15) -/
def floorAt : ℚ := 17/50000000
theorem marginAt : BoxMarginAt BoxTrial.TL15622L001.target floorAt :=
  taylorMarginAt BoxTrial.P15622L001b.valid BoxTrial.P15622L001c.valid (s := BoxTrial.TL15622L001.sc) (by decide +kernel)
end BoxTrial.TLAt15622L001
