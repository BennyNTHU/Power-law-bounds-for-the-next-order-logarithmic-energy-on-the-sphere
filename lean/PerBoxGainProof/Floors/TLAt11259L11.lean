import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11259L11
namespace BoxTrial.TLAt11259L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11259L11` (staged quad 41938306102e-15) -/
def floorAt : ℚ := 41/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11259L11.target floorAt :=
  taylorMarginAt BoxTrial.P11259L11b.valid BoxTrial.P11259L11c.valid (s := BoxTrial.TL11259L11.sc) (by decide +kernel)
end BoxTrial.TLAt11259L11
