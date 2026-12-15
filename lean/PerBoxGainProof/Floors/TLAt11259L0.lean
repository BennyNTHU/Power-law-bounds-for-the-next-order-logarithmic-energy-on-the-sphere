import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11259L0
namespace BoxTrial.TLAt11259L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11259L0` (staged quad 54911756428e-15) -/
def floorAt : ℚ := 27/500000
theorem marginAt : BoxMarginAt BoxTrial.TL11259L0.target floorAt :=
  taylorMarginAt BoxTrial.P11259L0b.valid BoxTrial.P11259L0c.valid (s := BoxTrial.TL11259L0.sc) (by decide +kernel)
end BoxTrial.TLAt11259L0
