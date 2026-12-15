import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11254L0
namespace BoxTrial.TLAt11254L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11254L0` (staged quad 71065650596e-15) -/
def floorAt : ℚ := 71/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11254L0.target floorAt :=
  taylorMarginAt BoxTrial.P11254L0b.valid BoxTrial.P11254L0c.valid (s := BoxTrial.TL11254L0.sc) (by decide +kernel)
end BoxTrial.TLAt11254L0
