import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11361L11
namespace BoxTrial.TLAt11361L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11361L11` (staged quad 16553973667e-15) -/
def floorAt : ℚ := 1/62500
theorem marginAt : BoxMarginAt BoxTrial.TL11361L11.target floorAt :=
  taylorMarginAt BoxTrial.P11361L11b.valid BoxTrial.P11361L11c.valid (s := BoxTrial.TL11361L11.sc) (by decide +kernel)
end BoxTrial.TLAt11361L11
