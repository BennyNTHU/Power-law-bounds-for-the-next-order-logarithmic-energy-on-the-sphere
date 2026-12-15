import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15683L001
namespace BoxTrial.TLAt15683L001
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15683L001` (staged quad 2463311773e-15) -/
def floorAt : ℚ := 3/1250000
theorem marginAt : BoxMarginAt BoxTrial.TL15683L001.target floorAt :=
  taylorMarginAt BoxTrial.P15683L001b.valid BoxTrial.P15683L001c.valid (s := BoxTrial.TL15683L001.sc) (by decide +kernel)
end BoxTrial.TLAt15683L001
