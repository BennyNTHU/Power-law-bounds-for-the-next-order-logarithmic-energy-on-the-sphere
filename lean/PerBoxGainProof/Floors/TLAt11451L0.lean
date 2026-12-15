import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11451L0
namespace BoxTrial.TLAt11451L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11451L0` (staged quad 14607888460e-15) -/
def floorAt : ℚ := 7/500000
theorem marginAt : BoxMarginAt BoxTrial.TL11451L0.target floorAt :=
  taylorMarginAt BoxTrial.P11451L0b.valid BoxTrial.P11451L0c.valid (s := BoxTrial.TL11451L0.sc) (by decide +kernel)
end BoxTrial.TLAt11451L0
