import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15570L11
namespace BoxTrial.TLAt15570L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15570L11` (staged quad 4029798577e-15) -/
def floorAt : ℚ := 1/250000
theorem marginAt : BoxMarginAt BoxTrial.TL15570L11.target floorAt :=
  taylorMarginAt BoxTrial.P15570L11b.valid BoxTrial.P15570L11c.valid (s := BoxTrial.TL15570L11.sc) (by decide +kernel)
end BoxTrial.TLAt15570L11
