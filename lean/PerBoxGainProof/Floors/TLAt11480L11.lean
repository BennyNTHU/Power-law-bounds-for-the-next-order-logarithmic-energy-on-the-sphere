import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11480L11
namespace BoxTrial.TLAt11480L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11480L11` (staged quad 4429944952e-15) -/
def floorAt : ℚ := 11/2500000
theorem marginAt : BoxMarginAt BoxTrial.TL11480L11.target floorAt :=
  taylorMarginAt BoxTrial.P11480L11b.valid BoxTrial.P11480L11c.valid (s := BoxTrial.TL11480L11.sc) (by decide +kernel)
end BoxTrial.TLAt11480L11
