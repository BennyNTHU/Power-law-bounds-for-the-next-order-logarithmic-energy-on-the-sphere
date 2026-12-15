import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15570L01
namespace BoxTrial.TLAt15570L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15570L01` (staged quad 5367465240e-15) -/
def floorAt : ℚ := 53/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15570L01.target floorAt :=
  taylorMarginAt BoxTrial.P15570L01b.valid BoxTrial.P15570L01c.valid (s := BoxTrial.TL15570L01.sc) (by decide +kernel)
end BoxTrial.TLAt15570L01
