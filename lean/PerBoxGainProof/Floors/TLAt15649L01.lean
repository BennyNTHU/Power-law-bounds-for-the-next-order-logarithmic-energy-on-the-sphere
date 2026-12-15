import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15649L01
namespace BoxTrial.TLAt15649L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15649L01` (staged quad 53773199e-15) -/
def floorAt : ℚ := 53/1000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15649L01.target floorAt :=
  taylorMarginAt BoxTrial.P15649L01b.valid BoxTrial.P15649L01c.valid (s := BoxTrial.TL15649L01.sc) (by decide +kernel)
end BoxTrial.TLAt15649L01
