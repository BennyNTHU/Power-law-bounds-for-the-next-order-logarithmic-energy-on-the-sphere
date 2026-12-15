import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11391L0
namespace BoxTrial.TLAt11391L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11391L0` (staged quad 6957099935e-15) -/
def floorAt : ℚ := 69/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11391L0.target floorAt :=
  taylorMarginAt BoxTrial.P11391L0b.valid BoxTrial.P11391L0c.valid (s := BoxTrial.TL11391L0.sc) (by decide +kernel)
end BoxTrial.TLAt11391L0
