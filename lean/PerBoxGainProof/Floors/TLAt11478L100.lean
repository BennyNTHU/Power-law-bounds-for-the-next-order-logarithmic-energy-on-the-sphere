import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11478L100
namespace BoxTrial.TLAt11478L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11478L100` (staged quad 3183591788e-15) -/
def floorAt : ℚ := 31/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11478L100.target floorAt :=
  taylorMarginAt BoxTrial.P11478L100b.valid BoxTrial.P11478L100c.valid (s := BoxTrial.TL11478L100.sc) (by decide +kernel)
end BoxTrial.TLAt11478L100
