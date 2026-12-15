import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11469L0
namespace BoxTrial.TLAt11469L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11469L0` (staged quad 9615936607e-15) -/
def floorAt : ℚ := 3/312500
theorem marginAt : BoxMarginAt BoxTrial.TL11469L0.target floorAt :=
  taylorMarginAt BoxTrial.P11469L0b.valid BoxTrial.P11469L0c.valid (s := BoxTrial.TL11469L0.sc) (by decide +kernel)
end BoxTrial.TLAt11469L0
