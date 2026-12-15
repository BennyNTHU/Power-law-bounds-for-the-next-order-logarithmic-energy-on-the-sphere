import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11258L11
namespace BoxTrial.TLAt11258L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11258L11` (staged quad 38851738598e-15) -/
def floorAt : ℚ := 19/500000
theorem marginAt : BoxMarginAt BoxTrial.TL11258L11.target floorAt :=
  taylorMarginAt BoxTrial.P11258L11b.valid BoxTrial.P11258L11c.valid (s := BoxTrial.TL11258L11.sc) (by decide +kernel)
end BoxTrial.TLAt11258L11
