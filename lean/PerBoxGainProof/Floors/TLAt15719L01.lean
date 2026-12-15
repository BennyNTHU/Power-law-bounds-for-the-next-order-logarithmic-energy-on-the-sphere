import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15719L01
namespace BoxTrial.TLAt15719L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15719L01` (staged quad 3445821445e-15) -/
def floorAt : ℚ := 17/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15719L01.target floorAt :=
  taylorMarginAt BoxTrial.P15719L01b.valid BoxTrial.P15719L01c.valid (s := BoxTrial.TL15719L01.sc) (by decide +kernel)
end BoxTrial.TLAt15719L01
