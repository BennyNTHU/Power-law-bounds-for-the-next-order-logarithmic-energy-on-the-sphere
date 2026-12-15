import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15794L110
namespace BoxTrial.TLAt15794L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15794L110` (staged quad 205740734e-15) -/
def floorAt : ℚ := 1/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15794L110.target floorAt :=
  taylorMarginAt BoxTrial.P15794L110b.valid BoxTrial.P15794L110c.valid (s := BoxTrial.TL15794L110.sc) (by decide +kernel)
end BoxTrial.TLAt15794L110
