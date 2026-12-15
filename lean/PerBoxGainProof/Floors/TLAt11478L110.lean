import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11478L110
namespace BoxTrial.TLAt11478L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11478L110` (staged quad 3281400779e-15) -/
def floorAt : ℚ := 1/312500
theorem marginAt : BoxMarginAt BoxTrial.TL11478L110.target floorAt :=
  taylorMarginAt BoxTrial.P11478L110b.valid BoxTrial.P11478L110c.valid (s := BoxTrial.TL11478L110.sc) (by decide +kernel)
end BoxTrial.TLAt11478L110
