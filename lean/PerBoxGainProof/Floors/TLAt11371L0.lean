import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11371L0
namespace BoxTrial.TLAt11371L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11371L0` (staged quad 9778546211e-15) -/
def floorAt : ℚ := 97/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11371L0.target floorAt :=
  taylorMarginAt BoxTrial.P11371L0b.valid BoxTrial.P11371L0c.valid (s := BoxTrial.TL11371L0.sc) (by decide +kernel)
end BoxTrial.TLAt11371L0
