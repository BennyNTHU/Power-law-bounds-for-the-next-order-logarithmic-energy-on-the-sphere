import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11458L0
namespace BoxTrial.TLAt11458L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11458L0` (staged quad 12429900071e-15) -/
def floorAt : ℚ := 3/250000
theorem marginAt : BoxMarginAt BoxTrial.TL11458L0.target floorAt :=
  taylorMarginAt BoxTrial.P11458L0b.valid BoxTrial.P11458L0c.valid (s := BoxTrial.TL11458L0.sc) (by decide +kernel)
end BoxTrial.TLAt11458L0
