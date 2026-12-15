import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15837L111
namespace BoxTrial.TLAt15837L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15837L111` (staged quad 17650117e-15) -/
def floorAt : ℚ := 17/1000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15837L111.target floorAt :=
  taylorMarginAt BoxTrial.P15837L111b.valid BoxTrial.P15837L111c.valid (s := BoxTrial.TL15837L111.sc) (by decide +kernel)
end BoxTrial.TLAt15837L111
