import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11255L1
namespace BoxTrial.TLAt11255L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11255L1` (staged quad 56144406593e-15) -/
def floorAt : ℚ := 7/125000
theorem marginAt : BoxMarginAt BoxTrial.TL11255L1.target floorAt :=
  taylorMarginAt BoxTrial.P11255L1b.valid BoxTrial.P11255L1c.valid (s := BoxTrial.TL11255L1.sc) (by decide +kernel)
end BoxTrial.TLAt11255L1
