import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15649L11
namespace BoxTrial.TLAt15649L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15649L11` (staged quad 48843239e-15) -/
def floorAt : ℚ := 3/62500000
theorem marginAt : BoxMarginAt BoxTrial.TL15649L11.target floorAt :=
  taylorMarginAt BoxTrial.P15649L11b.valid BoxTrial.P15649L11c.valid (s := BoxTrial.TL15649L11.sc) (by decide +kernel)
end BoxTrial.TLAt15649L11
