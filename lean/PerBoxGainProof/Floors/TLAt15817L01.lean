import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15817L01
namespace BoxTrial.TLAt15817L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15817L01` (staged quad 172756229e-15) -/
def floorAt : ℚ := 17/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15817L01.target floorAt :=
  taylorMarginAt BoxTrial.P15817L01b.valid BoxTrial.P15817L01c.valid (s := BoxTrial.TL15817L01.sc) (by decide +kernel)
end BoxTrial.TLAt15817L01
