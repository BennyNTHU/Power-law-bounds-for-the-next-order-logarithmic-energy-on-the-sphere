import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11255L0
namespace BoxTrial.TLAt11255L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11255L0` (staged quad 74102411864e-15) -/
def floorAt : ℚ := 37/500000
theorem marginAt : BoxMarginAt BoxTrial.TL11255L0.target floorAt :=
  taylorMarginAt BoxTrial.P11255L0b.valid BoxTrial.P11255L0c.valid (s := BoxTrial.TL11255L0.sc) (by decide +kernel)
end BoxTrial.TLAt11255L0
