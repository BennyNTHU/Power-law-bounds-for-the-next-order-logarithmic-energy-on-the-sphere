import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11488L0
namespace BoxTrial.TLAt11488L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11488L0` (staged quad 1055908345e-15) -/
def floorAt : ℚ := 1/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11488L0.target floorAt :=
  taylorMarginAt BoxTrial.P11488L0b.valid BoxTrial.P11488L0c.valid (s := BoxTrial.TL11488L0.sc) (by decide +kernel)
end BoxTrial.TLAt11488L0
